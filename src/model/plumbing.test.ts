import { describe, expect, it } from 'vitest';
import { createFloorPlan } from './floor';
import { createProject, parseProject, serializeProject } from './project';
import { createDevice, createPlumbPanel, connectPorts, devicePassages } from './plumbDevices';
import { plumbingBom, deflection, standardAngle } from './plumbBom';
import { simulatePlumbing } from './plumbSim';
import { syncPlumbingLinks } from './plumbSync';
import { addFixture, addPipe, addPlumbMarker, nearestSize, pipePath, pipeSpec, removeNode, removePipe, splitPipe, pipesAt, pipeDemand, markerEnd, addNode, wasteWithoutExit, materialsFor, PIPE_MATERIALS, APPLIANCES, plumbingOf, addAppliance, setAppliance, fixtureConnections, fixtureDn } from './plumbing';
import type { PlumbPipe, Project } from './types';

function house(): { project: Project; shower: string; basin: string; showerTrap: string; basinTrap: string; marker: string; panelId: string } {
  const project = createProject('t');
  const plan = createFloorPlan('Ground');
  plan.pxPerM = 100;
  project.floorPlans.push(plan);
  const panel = createPlumbPanel('Water');
  project.plumbingPanels = [panel];
  const m = addPlumbMarker(plan, panel.id, 100, 100);
  const shower = addFixture(plan, 'faucet', 400, 100, 'shower');
  const basin = addFixture(plan, 'faucet', 400, 300, 'basin');
  const showerTrap = addFixture(plan, 'siphon', 400, 140, 'shower');
  const basinTrap = addFixture(plan, 'siphon', 400, 340, 'basin');
  return { project, shower: shower.id, basin: basin.id, showerTrap: showerTrap.id, basinTrap: basinTrap.id, marker: m.id, panelId: panel.id };
}

describe('materials', () => {
  it('cover supply and waste with metric outer diameters', () => {
    for (const s of ['cold', 'hot', 'waste'] as const) expect(materialsFor(s).length).toBeGreaterThanOrEqual(4);
    for (const id of ['pvcu', 'copper', 'stainless', 'pex']) expect(PIPE_MATERIALS.some((m) => m.id === id)).toBe(true);
    expect(nearestSize('pex', 21)).toBe(20);
    expect(pipeSpec('waste', 'pex', 22).material).toBe('pvc-waste'); // supply pipe is not a drain
    expect(APPLIANCES.every((a) => a.supply || a.wasteLpm > 0)).toBe(true);
  });
});

describe('the pipe network of a plan', () => {
  it('connects a fixture to a panel, and a service only to its own connection', () => {
    const { project, shower, marker } = house();
    const plan = project.floorPlans[0];
    expect(typeof addPipe(plan, 'waste', { fixture: shower, service: 'cold' }, { marker })).toBe('string');
    const p = addPipe(plan, 'cold', { fixture: shower, service: 'cold' }, { marker }, [{ x: 300, y: 100 }]) as PlumbPipe;
    expect(p.id).toBeTruthy();
    expect(typeof addPipe(plan, 'cold', { fixture: shower, service: 'cold' }, { marker })).toBe('string'); // already used
    expect(pipePath(plan, p)!.length).toBe(3);
  });

  it('splits a pipe with a junction so other pipes can branch off, and merges again when it is removed', () => {
    const { project, shower, basin, marker } = house();
    const plan = project.floorPlans[0];
    const main = addPipe(plan, 'cold', { fixture: shower, service: 'cold' }, { marker }, [{ x: 250, y: 100 }]) as PlumbPipe;
    const node = splitPipe(plan, main.id, { x: 250, y: 100 })!;
    const pl = plumbingOf(plan);
    expect(pl.pipes.length).toBe(2);
    const branch = addPipe(plan, 'cold', { fixture: basin, service: 'cold' }, { node: node.id }, [{ x: 250, y: 300 }]);
    expect(typeof branch).not.toBe('string');
    expect(pipesAt(pl, { node: node.id }).length).toBe(3);
    // the pipe from the panel carries the demand of both fixtures
    const toPanel = pl.pipes.find((p) => markerEnd(p))!;
    expect(pipeDemand(pl, toPanel)).toBeGreaterThan(9);
    removePipe(plan, (branch as PlumbPipe).id);
    removeNode(plan, node.id);
    expect(pl.pipes.length).toBe(1);
    expect(pl.nodes.length).toBe(0);
  });
});

describe('parts list', () => {
  it('counts pipe, bends of different angles, tees and reducers', () => {
    const { project, shower, basin, marker } = house();
    const plan = project.floorPlans[0];
    const main = addPipe(plan, 'cold', { fixture: shower, service: 'cold' }, { marker }, [{ x: 250, y: 100 }]) as PlumbPipe;
    main.dn = 25;
    const node = splitPipe(plan, main.id, { x: 200, y: 100 })!;
    const branch = addPipe(plan, 'cold', { fixture: basin, service: 'cold' }, { node: node.id }, [{ x: 200, y: 280 }, { x: 300, y: 300 }]) as PlumbPipe;
    branch.dn = 16;
    const bom = plumbingBom(project).map((l) => l.text);
    expect(bom.some((t) => /tee/.test(t))).toBe(true);
    expect(bom.some((t) => /reducer to Ø16/.test(t))).toBe(true);
    expect(bom.some((t) => /bend 90°/.test(t))).toBe(true);
    expect(deflection({ x: 0, y: 0 }, { x: 10, y: 0 }, { x: 20, y: 10 })).toBeCloseTo(45);
    expect(standardAngle(44)).toBe(45);
  });
});

describe('the plumbing panel', () => {
  it('gets a connection device for every pipe that arrives at it, and loses it with the pipe', () => {
    const { project, shower, marker, panelId } = house();
    const plan = project.floorPlans[0];
    const pipe = addPipe(plan, 'cold', { fixture: shower, service: 'cold' }, { marker }) as PlumbPipe;
    expect(syncPlumbingLinks(project)).toBe(true);
    const panel = project.plumbingPanels!.find((p) => p.id === panelId)!;
    expect(panel.devices.filter((d) => d.link?.pipe === pipe.id).length).toBe(1);
    removePipe(plan, pipe.id);
    syncPlumbingLinks(project);
    expect(panel.devices.length).toBe(0);
  });

  it('carries the demand through open valves and a meter, and stops at a closed valve', () => {
    const { project, shower, marker, panelId } = house();
    const plan = project.floorPlans[0];
    addPipe(plan, 'cold', { fixture: shower, service: 'cold' }, { marker });
    syncPlumbingLinks(project);
    const panel = project.plumbingPanels!.find((p) => p.id === panelId)!;
    const end = panel.devices[0];
    const inlet = createDevice('inlet', 400, 0);
    const meter = createDevice('meter-cold', 200, 0);
    const valve = createDevice('ball', 300, 0);
    panel.devices.push(inlet, meter, valve);
    const spec = { service: 'cold' as const, material: 'pex', dn: 25 };
    expect(connectPorts(panel, { device: end.id, port: 'p' }, { device: meter.id, port: 'a' }, spec)).toBeNull();
    expect(connectPorts(panel, { device: meter.id, port: 'b' }, { device: valve.id, port: 'a' }, spec)).toBeNull();
    expect(connectPorts(panel, { device: valve.id, port: 'b' }, { device: inlet.id, port: 'out' }, spec)).toBeNull();
    let flow = simulatePlumbing(project, panel);
    expect(flow.deviceFlow[meter.id]).toBeCloseTo(9);
    expect(flow.issues).toEqual([]);
    valve.on = false;
    flow = simulatePlumbing(project, panel);
    expect(flow.deviceFlow[meter.id] ?? 0).toBe(0);
    expect(flow.issues.length).toBe(1);
  });

  it('hot water comes through a heater, not past it', () => {
    const { project, marker, panelId } = house();
    const plan = project.floorPlans[0];
    const basin = plumbingOf(plan).fixtures[1];
    addPipe(plan, 'hot', { fixture: basin.id, service: 'hot' }, { marker });
    syncPlumbingLinks(project);
    const panel = project.plumbingPanels!.find((p) => p.id === panelId)!;
    const end = panel.devices[0];
    const heater = createDevice('heater', 100, 100);
    const inlet = createDevice('inlet', 300, 100);
    panel.devices.push(heater, inlet);
    expect(connectPorts(panel, { device: end.id, port: 'p' }, { device: heater.id, port: 'hot' }, { service: 'hot', material: 'copper', dn: 22 })).toBeNull();
    expect(connectPorts(panel, { device: heater.id, port: 'cold' }, { device: inlet.id, port: 'out' }, { service: 'cold', material: 'copper', dn: 22 })).toBeNull();
    expect(simulatePlumbing(project, panel).issues).toEqual([]);
    heater.on = false;
    expect(devicePassages(heater)).toEqual([]);
    expect(simulatePlumbing(project, panel).issues.length).toBe(1);
  });

  it('a powered device is a load in the electrical panel, and goes with the device', () => {
    const { project, panelId } = house();
    const panel = project.plumbingPanels!.find((p) => p.id === panelId)!;
    const valve = createDevice('evalve', 0, 0);
    panel.devices.push(valve);
    syncPlumbingLinks(project);
    const electrical = project.panels[0];
    const load = electrical.items.find((i) => i.link?.circuit === `plumb:${valve.id}`);
    expect(load?.defId).toBe('load');
    expect(load?.params.P).toBe(10);
    panel.devices = [];
    syncPlumbingLinks(project);
    expect(electrical.items.some((i) => i.link?.circuit.startsWith('plumb:'))).toBe(false);
  });
});

describe('the waste exit', () => {
  it('stands alone: drains run to it without a plumbing panel, and a drain that goes nowhere is reported', () => {
    const { project, showerTrap: shower, basinTrap: basin } = house();
    const plan = project.floorPlans[0];
    const pl = plumbingOf(plan);
    expect(wasteWithoutExit(pl).map((f) => f.id).sort()).toEqual([basin, shower].sort());
    const exit = addNode(plan, 'exit', 'waste', 600, 200);
    expect(exit.service).toBe('waste');
    expect(addPipe(plan, 'waste', { fixture: shower, service: 'waste' }, { node: exit.id }, [{ x: 600, y: 100 }])).toHaveProperty('id');
    expect(wasteWithoutExit(pl).map((f) => f.id)).toEqual([basin]);
    const j = splitPipe(plan, pl.pipes[0].id, { x: 500, y: 100 }, 'junction')!;
    expect(addPipe(plan, 'waste', { fixture: basin, service: 'waste' }, { node: j.id })).toHaveProperty('id');
    expect(wasteWithoutExit(pl)).toEqual([]);
    expect(plumbingBom(project).some((l) => l.text.includes('waste exit connection'))).toBe(true);
    // it survives a save
    const back = parseProject(serializeProject(project)).project;
    expect(back.floorPlans[0].plumbing!.nodes.find((n) => n.kind === 'exit')?.service).toBe('waste');
  });

  it('is where a waste pipe leaves a panel: the panel drains through it, not through an outlet', () => {
    const { project, showerTrap: shower, marker, panelId } = house();
    const plan = project.floorPlans[0];
    const exit = addNode(plan, 'exit', 'waste', 600, 600);
    addPipe(plan, 'waste', { fixture: shower, service: 'waste' }, { marker });
    addPipe(plan, 'waste', { marker }, { node: exit.id });
    syncPlumbingLinks(project);
    const panel = project.plumbingPanels!.find((p) => p.id === panelId)!;
    const [inn, out] = panel.devices.filter((d) => d.link);
    const outEnd = panel.devices.find((d) => d.params.out === true)!;
    const inEnd = panel.devices.find((d) => d.link && d.params.out !== true)!;
    expect(inn && out && outEnd.id !== inEnd.id).toBe(true);
    const trap = createDevice('trap', 200, 0);
    panel.devices.push(trap);
    const spec = { service: 'waste' as const, material: 'pvc-waste', dn: 50 };
    expect(connectPorts(panel, { device: inEnd.id, port: 'p' }, { device: trap.id, port: 'a' }, spec)).toBeNull();
    expect(connectPorts(panel, { device: trap.id, port: 'b' }, { device: outEnd.id, port: 'p' }, spec)).toBeNull();
    const flow = simulatePlumbing(project, panel);
    expect(flow.issues).toEqual([]);
    expect(flow.deviceFlow[trap.id]).toBeGreaterThan(0);
    // cut the way out: the waste has nowhere to go
    panel.pipes = panel.pipes.filter((p) => p.from.device !== outEnd.id && p.to.device !== outEnd.id);
    expect(simulatePlumbing(project, panel).issues.length).toBeGreaterThan(0);
  });
});

describe('devices and what is connected to them', () => {
  it('are a valve, a faucet and a siphon; the appliance sets diameter and valve type, and the user can override them', () => {
    const { project } = house();
    const plan = project.floorPlans[0];
    const [tap, trap] = addAppliance(plan, 'basin', 100, 500);
    expect([tap.kind, trap.kind]).toEqual(['faucet', 'siphon']);
    expect(fixtureConnections(tap).map((c) => c.service)).toEqual(['cold', 'hot']);
    expect(fixtureConnections(trap).map((c) => c.service)).toEqual(['waste']);
    const [wcValve, wcTrap] = addAppliance(plan, 'wc', 200, 500);
    expect(wcValve.kind).toBe('valve');
    expect(fixtureConnections(wcValve).map((c) => c.service)).toEqual(['cold']);
    expect(fixtureDn(wcTrap)).toBe(110);
    // a pipe to the device takes the diameter of the appliance; connecting another appliance resizes it
    const mk = plumbingOf(plan).markers[0];
    const pipe = addPipe(plan, 'waste', { fixture: wcTrap.id, service: 'waste' }, { marker: mk.id }, [], { dn: fixtureDn(wcTrap) }) as PlumbPipe;
    expect(pipe.dn).toBe(110);
    setAppliance(plan, wcTrap.id, 'basin');
    expect(plumbingOf(plan).pipes.find((p) => p.id === pipe.id)!.dn).toBe(40);
    // an unusual appliance: set by hand
    wcTrap.dn = 75;
    expect(fixtureDn(wcTrap)).toBe(75);
  });

  it('are made from the fixtures of older files: a basin becomes a faucet and a siphon, and its waste pipe follows the siphon', () => {
    const { project, marker } = house();
    const plan = project.floorPlans[0];
    const pl = plumbingOf(plan);
    pl.fixtures = [];
    pl.pipes = [];
    const old = JSON.parse(serializeProject(project));
    old.floorPlans[0].plumbing.fixtures = [{ id: 'f1', kind: 'basin', x: 400, y: 300, label: 'WB1' }, { id: 'f2', kind: 'wc', x: 500, y: 300, label: 'WC1' }];
    old.floorPlans[0].plumbing.pipes = [
      { id: 'p1', service: 'waste', material: 'pvc-waste', dn: 40, a: { fixture: 'f1', service: 'waste' }, b: { marker } },
      { id: 'p2', service: 'cold', material: 'pex', dn: 16, a: { fixture: 'f2', service: 'cold' }, b: { marker } },
    ];
    const got = parseProject(JSON.stringify(old)).project.floorPlans[0].plumbing!;
    expect(got.fixtures.map((f) => f.kind).sort()).toEqual(['faucet', 'siphon', 'siphon', 'valve']);
    expect(got.pipes.length).toBe(2);
    const waste = got.pipes.find((p) => p.service === 'waste')!;
    expect(got.fixtures.find((f) => 'fixture' in waste.a && f.id === waste.a.fixture)?.kind).toBe('siphon');
    const cold = got.pipes.find((p) => p.service === 'cold')!;
    expect(got.fixtures.find((f) => 'fixture' in cold.a && f.id === cold.a.fixture)?.kind).toBe('valve');
  });
});

describe('files', () => {
  it('keep the plumbing through save and load', () => {
    const { project, shower, marker } = house();
    addPipe(project.floorPlans[0], 'cold', { fixture: shower, service: 'cold' }, { marker }, [{ x: 250, y: 100 }]);
    syncPlumbingLinks(project);
    const again = parseProject(serializeProject(project));
    expect(again.warnings).toEqual([]);
    expect(again.project.floorPlans[0].plumbing?.pipes.length).toBe(1);
    expect(again.project.plumbingPanels?.[0].devices.length).toBe(1);
    expect(syncPlumbingLinks(again.project)).toBe(false);
  });
  it('drop what is unknown', () => {
    const { project } = house();
    const raw = JSON.parse(serializeProject(project));
    raw.floorPlans[0].plumbing.fixtures.push({ id: 'zz', kind: 'nope', x: 1, y: 1, label: 'x' });
    raw.floorPlans[0].plumbing.pipes.push({ id: 'pz', service: 'cold', material: 'pex', dn: 20, a: { fixture: 'missing', service: 'cold' }, b: { marker: 'missing' } });
    const { project: p } = parseProject(JSON.stringify(raw));
    expect(p.floorPlans[0].plumbing?.fixtures.length).toBe(4);
    expect(p.floorPlans[0].plumbing?.pipes.length).toBe(0);
  });
});

describe('linked pipes and the router', () => {
  it('are straight links until routed, then run at right angles and cross a wall only once', async () => {
    const { routePlanPipes } = await import('./plumbRouter');
    const { addWall } = await import('./walls');
    const { project, shower, marker } = house();
    const plan = project.floorPlans[0];
    addWall(plan, 250, 20, 250, 400);
    const p = addPipe(plan, 'cold', { fixture: shower, service: 'cold' }, { marker }, [], undefined, true) as PlumbPipe;
    expect(p.routed).toBe(false);
    expect(pipePath(plan, p)!.length).toBe(2);
    expect(routePlanPipes(plan)).toBe(1);
    expect(p.routed).toBeUndefined();
    const path = pipePath(plan, p)!;
    expect(path.length).toBeGreaterThan(2);
    for (let i = 1; i < path.length; i++) expect(path[i].x === path[i - 1].x || path[i].y === path[i - 1].y).toBe(true);
    // the file keeps a link
    const q = addPipe(plan, 'hot', { fixture: shower, service: 'hot' }, { marker }, [], undefined, true) as PlumbPipe;
    const back = parseProject(serializeProject(project));
    expect(back.project.floorPlans[0].plumbing!.pipes.find((x) => x.id === q.id)?.routed).toBe(false);
  });

  it('route the drains first and never let a drain cross a drain (gravity: no going over), while supply pipes may cross a drain', async () => {
    const { routePlanPipes } = await import('./plumbRouter');
    const project = createProject('t');
    const plan = createFloorPlan('G');
    plan.pxPerM = 100;
    plan.w = 800;
    plan.h = 800;
    project.floorPlans.push(plan);
    const ex1 = addNode(plan, 'exit', 'waste', 600, 300);
    const ex2 = addNode(plan, 'exit', 'waste', 300, 600);
    const t1 = addFixture(plan, 'siphon', 100, 300 - 40, 'basin');
    const t2 = addFixture(plan, 'siphon', 300, 100 - 40, 'basin');
    // drain A runs along y = 300 to x = 600, drain B down x = 300 to y = 600: a straight B would cross A at (300, 300)
    const A = addPipe(plan, 'waste', { fixture: t1.id, service: 'waste' }, { node: ex1.id }, [], { dn: 50 }, true) as PlumbPipe;
    const B = addPipe(plan, 'waste', { fixture: t2.id, service: 'waste' }, { node: ex2.id }, [], { dn: 50 }, true) as PlumbPipe;
    const water = addFixture(plan, 'valve', 450, 100, 'wc');
    const wv = addFixture(plan, 'valve', 450, 700, 'wc');
    const C = addPipe(plan, 'cold', { fixture: water.id, service: 'cold' }, { fixture: wv.id, service: 'cold' }, [], { dn: 16 }, true) as PlumbPipe;
    expect(routePlanPipes(plan)).toBe(3);
    const segs = (p: PlumbPipe) => {
      const path = pipePath(plan, p)!;
      return path.slice(1).map((q, i) => [path[i], q] as const);
    };
    const crosses = (p: PlumbPipe, q: PlumbPipe) => {
      const o = (a: { x: number; y: number }, b: { x: number; y: number }, c: { x: number; y: number }) => Math.sign((b.x - a.x) * (c.y - a.y) - (b.y - a.y) * (c.x - a.x));
      return segs(p).some(([a, b]) => segs(q).some(([c, d]) => o(a, b, c) * o(a, b, d) < 0 && o(c, d, a) * o(c, d, b) < 0));
    };
    expect(crosses(A, B)).toBe(false);
    void C;
  });
});
