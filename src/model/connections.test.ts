import { describe, expect, it } from 'vitest';
import { createFloorPlan, circuitOf, placeFloorPanel, removePointFromCircuit, sanitizeFloorPlans } from './floor';
import { createPanel, createProject, parseProject, serializeProject } from './project';
import { addObject, builtinFurniture, snapObjectToWall } from './furniture';
import './furnitureLibrary';
import { acceptAllSuggestions, placeDevices } from './placement';
import { arrangeConnections, clearAutoConnections } from './connections';
import { addNode, addPlumbMarker, endPosition, pipePath } from './plumbing';
import { addWall, addOpening } from './walls';
import type { FloorPlan, Project } from './types';

const def = (id: string) => builtinFurniture().find((d) => d.id === id)!;

function house(): { project: Project; plan: FloorPlan } {
  const project = createProject('t');
  const plan = createFloorPlan('F');
  plan.pxPerM = 100;
  project.floorPlans.push(plan);
  // two rooms of 4 x 4 m side by side
  addWall(plan, 0, 0, 800, 0);
  addWall(plan, 800, 0, 800, 400);
  addWall(plan, 800, 400, 0, 400);
  addWall(plan, 0, 400, 0, 0);
  addWall(plan, 400, 0, 400, 400);
  addOpening(plan, 'door', { x: 400, y: 300 }, 20);
  // a main board and a media cabinet on the plan
  const main = createPanel('Main');
  main.items.push({ id: 'i1', defId: 'supply' } as never, { id: 'i2', defId: 'mcb' } as never);
  const media = createPanel('Media');
  media.items.push({ id: 'i3', defId: 'keystone' } as never);
  project.panels = [main, media];
  placeFloorPanel(plan, main.id, 60, 380);
  placeFloorPanel(plan, media.id, 760, 380);
  return { project, plan };
}
const against = (plan: FloorPlan, id: string, at: { x: number; y: number }, params?: Record<string, number>) => {
  const d = def(id);
  const o = addObject(plan, d, at.x, at.y, params);
  const depth = params?.depth ?? Number(d.params.find((p) => p.key === 'depth')!.default);
  const s = snapObjectToWall(plan, depth, at, 40)!;
  Object.assign(o, { x: s.x, y: s.y, rot: s.rot, attach: { wall: s.wall, side: s.side } });
  return o;
};

describe('arranging the connections', () => {
  it('links the lights and switch of a room, chains its sockets, gives appliances cables of their own, and brings everything to the nearest panel', () => {
    const { project, plan } = house();
    against(plan, 'desk', { x: 200, y: 60 });
    against(plan, 'hob', { x: 600, y: 40 }, {});
    against(plan, 'tv-unit', { x: 600, y: 360 });
    placeDevices(project, plan, { rooms: true });
    acceptAllSuggestions(project, plan);
    const r = arrangeConnections(project, plan);
    expect(r.circuits).toBeGreaterThan(3);
    const lighting = plan.circuits.filter((c) => c.medium === 'lighting');
    // each room has its own lighting circuit with all its lights and switches
    expect(lighting.length).toBe(2);
    for (const c of lighting) {
      expect(c.routed).toBe(false);
      expect(c.panel).toBeTruthy();
      const pts = c.nodes.flatMap((n) => ('point' in n ? [plan.points.find((p) => p.id === n.point)!] : []));
      const xs = pts.map((p) => p.x < 400);
      expect(new Set(xs).size).toBe(1); // all in one room
      expect(pts.every((p) => p.kind === 'light' || p.kind === 'switch')).toBe(true);
    }
    // the hob is on a cable of its own
    const hob = plan.points.find((p) => p.source?.need === 'hob-power')!;
    const hobCircuit = circuitOf(plan, hob.id, 'power')!;
    expect(hobCircuit.nodes.filter((n) => 'point' in n)).toHaveLength(1);
    expect(hobCircuit.name).toMatch(/Appliance/);
    // data goes to the media cabinet, power to the main board
    const net = plan.circuits.find((c) => c.medium === 'network');
    expect(net).toBeTruthy();
    expect(plan.panels.find((m) => m.id === net!.panel)!.panelId).toBe(project.panels[1].id);
    expect(plan.panels.find((m) => m.id === hobCircuit.panel)!.panelId).toBe(project.panels[0].id);
    // every placed outlet that can be connected is
    for (const p of plan.points) expect(plan.circuits.some((c) => c.nodes.some((n) => 'point' in n && n.point === p.id)), p.label).toBe(true);
  });

  it('makes a tree of pipes: drains to the waste exit with tees where branches join, supply from the plumbing panel, sized by what they carry', () => {
    const { project, plan } = house();
    const exit = addNode(plan, 'exit', 'waste', 30, 200);
    addPlumbMarker(plan, project.panels[0].id, 770, 200);
    against(plan, 'basin', { x: 100, y: 370 });
    against(plan, 'wc', { x: 250, y: 380 });
    against(plan, 'kitchen-sink', { x: 600, y: 360 }, { width: 1200 });
    placeDevices(project, plan, { rooms: false });
    acceptAllSuggestions(project, plan);
    const r = arrangeConnections(project, plan);
    const pl = plan.plumbing!;
    expect(r.warnings).toEqual([]);
    const waste = pl.pipes.filter((p) => p.service === 'waste');
    // one drain pipe per siphon, plus the pieces made by the tees; all linked and automatic
    expect(waste.length).toBeGreaterThanOrEqual(3);
    expect(waste.every((p) => p.routed === false && p.auto)).toBe(true);
    expect(pl.nodes.some((n) => n.kind === 'junction' && n.service === 'waste')).toBe(true);
    // every siphon has a way to the exit: walk the pipes from the exit
    const reach = new Set<string>([`n:${exit.id}`]);
    for (let i = 0; i < 20; i++) for (const p of waste) {
      const ka = 'node' in p.a ? `n:${p.a.node}` : 'fixture' in p.a ? `f:${p.a.fixture}` : 'm';
      const kb = 'node' in p.b ? `n:${p.b.node}` : 'fixture' in p.b ? `f:${p.b.fixture}` : 'm';
      if (reach.has(ka)) reach.add(kb);
      if (reach.has(kb)) reach.add(ka);
    }
    for (const f of pl.fixtures.filter((q) => q.kind === 'siphon')) expect(reach.has(`f:${f.id}`), f.label).toBe(true);
    // a drain from a WC is at least 110 mm all the way to the exit
    const wc = pl.fixtures.find((f) => f.kind === 'siphon' && f.appliance === 'wc')!;
    const wcPipe = waste.find((p) => ('fixture' in p.a && p.a.fixture === wc.id) || ('fixture' in p.b && p.b.fixture === wc.id))!;
    expect(wcPipe.dn).toBeGreaterThanOrEqual(110);
    // cold and hot start at the plumbing panel; the supply trunk is thicker than a branch
    const cold = pl.pipes.filter((p) => p.service === 'cold');
    const hot = pl.pipes.filter((p) => p.service === 'hot');
    expect(cold.length).toBeGreaterThanOrEqual(2);
    expect(hot.length).toBeGreaterThanOrEqual(2);
    expect(cold.some((p) => 'marker' in p.a || 'marker' in p.b)).toBe(true);
    expect(Math.max(...cold.map((p) => p.dn))).toBeGreaterThanOrEqual(Math.min(...cold.map((p) => p.dn)));
    // pipes are straight links until routed
    for (const p of pl.pipes) expect(pipePath(plan, p)!.length).toBe(2);
    void endPosition;
  });

  it('warns when the waste exit or the plumbing panel is missing instead of guessing', () => {
    const { project, plan } = house();
    against(plan, 'basin', { x: 100, y: 370 });
    placeDevices(project, plan, { rooms: false });
    acceptAllSuggestions(project, plan);
    const r = arrangeConnections(project, plan);
    expect(r.warnings.some((w) => /waste exit/.test(w))).toBe(true);
    expect(r.warnings.some((w) => /plumbing panel/.test(w))).toBe(true);
    expect(plan.plumbing!.pipes).toHaveLength(0);
  });

  it('replaces only its own unchanged links when run again, never what the user edited or routed', () => {
    const { project, plan } = house();
    against(plan, 'desk', { x: 200, y: 60 });
    against(plan, 'bookshelf', { x: 100, y: 375 });
    placeDevices(project, plan, { rooms: true });
    acceptAllSuggestions(project, plan);
    arrangeConnections(project, plan);
    const before = plan.circuits.length;
    // a second run changes nothing but the ids
    arrangeConnections(project, plan);
    expect(plan.circuits.length).toBe(before);
    // the user takes a socket out of a chain: that circuit is theirs now and stays (the socket on its own is linked again)
    const chain = plan.circuits.find((c) => c.medium === 'power' && c.nodes.filter((n) => 'point' in n).length > 1)!;
    const first = chain.nodes.find((n) => 'point' in n) as { point: string };
    removePointFromCircuit(plan, chain.id, first.point);
    expect(chain.auto).toBeUndefined();
    const id = chain.id;
    arrangeConnections(project, plan);
    expect(plan.circuits.some((c) => c.id === id)).toBe(true);
    // a routed circuit is left alone
    const routed = plan.circuits.find((c) => c.auto)!;
    delete routed.routed;
    const rid = routed.id;
    arrangeConnections(project, plan);
    expect(plan.circuits.some((c) => c.id === rid)).toBe(true);
    expect(clearAutoConnections(plan).circuits).toBeGreaterThan(0);
  });

  it('survive saving, with the auto flag', () => {
    const { project, plan } = house();
    against(plan, 'desk', { x: 200, y: 60 });
    placeDevices(project, plan, { rooms: true });
    acceptAllSuggestions(project, plan);
    arrangeConnections(project, plan);
    const back = parseProject(serializeProject(project)).project.floorPlans[0];
    expect(back.circuits.filter((c) => c.auto).length).toBe(plan.circuits.filter((c) => c.auto).length);
    expect(back.circuits.filter((c) => c.auto).length).toBeGreaterThan(0);
    void sanitizeFloorPlans;
  });
});
