// Builds the plumbing of the example projects (a dev tool: plumbExamples.test.ts runs it with WRITE_EXAMPLES=1 to rewrite the .ec files).
// A plan gets fixtures, one trunk pipe per service from the plumbing panel with a junction wherever a fixture branches off, and the
// plumbing panel gets the usual chain: supply, isolation valve, electric shut-off valve, meter, backflow preventer, filter, pressure
// reducer, descaler, manifold, water heater with its hot meter and manifold. The drains do not go to the panel: they run to a waste exit.
import { createDevice, connectPorts, createPlumbPanel, deviceSize, panelSize, portGeometry } from './plumbDevices';
import { fitAdapters, screwOn } from './plumbAssembly';
import { HEAT_SOURCES, addAppliance, addNode, addPipe, addPlumbMarker, connectionOffset, fixtureConnections, fixtureDn, markerOffset, nearestOnPipe, plumbingOf, splitPipe } from './plumbing';
import { syncPlumbingLinks } from './plumbSync';
import type { FloorPlan, PlumbDevice, PlumbPanel, PlumbPipe, PlumbService, Project, Vec } from './types';

export interface PlanPlumbingSpec {
  planId: string;
  /** The panel marker (the board): its place on this plan. */
  marker: Vec;
  /** The y of the trunk line of each service on this plan. */
  trunks: Record<'cold' | 'hot' | 'waste', number>;
  fixtures: [kind: string, x: number, y: number, label?: string][];
  /** Name of the waste exit that the drains of this plan lead to (default "Waste exit"). */
  exitLabel?: string;
  /** Where the waste exit stands (x on the trunk line); by default just beyond the easternmost drain. Put it on a wall. */
  exitX?: number;
}

const R = 14;
const SPEC: Record<'cold' | 'hot' | 'waste', { trunk: { material: string; dn: number }; branch: { material: string; dn: number } }> = {
  cold: { trunk: { material: 'pex-al', dn: 26 }, branch: { material: 'pex-al', dn: 16 } },
  hot: { trunk: { material: 'copper', dn: 22 }, branch: { material: 'pex', dn: 16 } },
  waste: { trunk: { material: 'pvc-waste', dn: 110 }, branch: { material: 'pvc-waste', dn: 50 } },
};

function pipeAt(plan: FloorPlan, ids: Set<string>, at: Vec): PlumbPipe | undefined {
  return plumbingOf(plan).pipes.filter((p) => ids.has(p.id)).find((p) => (nearestOnPipe(plan, p, at)?.dist ?? 9) < 0.6);
}

/** Fixtures, trunk pipes and branches of one plan. */
export function buildPlanPlumbing(project: Project, panelId: string, spec: PlanPlumbingSpec) {
  const plan = project.floorPlans.find((f) => f.id === spec.planId)!;
  const marker = addPlumbMarker(plan, panelId, spec.marker.x, spec.marker.y);
  const fixtures = spec.fixtures.map(([kind, x, y, label]) => {
    return addAppliance(plan, kind, x, y, label);
  }).flat();
  for (const service of ['cold', 'hot', 'waste'] as const) {
    // a water heater gives the hot water: its hot pipe goes to the panel on its own, the other hot users share the trunk
    const users = fixtures.filter((f) => fixtureConnections(f).some((c) => c.service === service) && !(service === 'hot' && f.appliance === 'water-heater'));
    if (!users.length) continue;
    const port = { x: marker.x + markerOffset(service, R * 1.2).x, y: marker.y + markerOffset(service, R * 1.2).y };
    const conn = (f: (typeof users)[number]) => ({ x: f.x + connectionOffset(service, R).x, y: f.y + connectionOffset(service, R).y });
    const ty = spec.trunks[service];
    // fixtures on both sides of the panel: one trunk runs to the far end of each side, from a junction at the corner of the first
    const east = users.filter((f) => conn(f).x >= port.x);
    const west = users.filter((f) => conn(f).x < port.x);
    // the drains do not go to the panel: one trunk from the waste exit (just beyond the easternmost drain) to the westernmost one
    const sides = service === 'waste' ? [users] : [east, west].filter((g) => g.length).sort((x, y) => y.length - x.length);
    const pieces = new Set<string>();
    let corner: Vec | null = null;
    let exit: ReturnType<typeof addNode> | null = null;
    let first = true;
    for (const group of sides) {
      const farX = service === 'waste' ? (spec.exitX ?? Math.max(...group.map((f) => conn(f).x)) + 45) : port.x;
      const far = group.reduce((a, b) => (Math.abs(conn(b).x - farX) > Math.abs(conn(a).x - farX) ? b : a));
      const fc = conn(far);
      let trunk: PlumbPipe | string;
      if (service === 'waste') {
        // the waste does not go to the panel: it leaves through its own exit, which every side of the trunk starts from
        if (!exit) {
          exit = addNode(plan, 'exit', 'waste', farX, ty);
          exit.label = spec.exitLabel ?? 'Waste exit';
        }
        trunk = addPipe(plan, service, { node: exit.id }, { fixture: far.id, service }, [{ x: fc.x, y: ty }], SPEC[service].trunk);
        first = false;
      } else if (first) {
        const bends = [{ x: port.x, y: ty }, { x: fc.x, y: ty }];
        corner = bends[bends.length - 2];
        trunk = addPipe(plan, service, { marker: marker.id }, { fixture: far.id, service }, bends, SPEC[service].trunk);
        first = false;
      } else {
        const host = pipeAt(plan, pieces, corner!);
        if (!host) throw new Error(`no trunk at the corner ${corner!.x},${corner!.y}`);
        const node = splitPipe(plan, host.id, corner!, 'junction')!;
        for (const q of plumbingOf(plan).pipes) if (('node' in q.a && q.a.node === node.id) || ('node' in q.b && q.b.node === node.id)) pieces.add(q.id);
        trunk = addPipe(plan, service, { node: node.id }, { fixture: far.id, service }, [{ x: fc.x, y: ty }], SPEC[service].trunk);
      }
      if (typeof trunk === 'string') throw new Error(trunk);
      pieces.add(trunk.id);
      for (const f of group) {
        if (f === far) continue;
        const c = conn(f);
        const host = pipeAt(plan, pieces, { x: c.x, y: ty });
        if (!host) throw new Error(`no trunk at ${c.x},${ty}`);
        const node = splitPipe(plan, host.id, { x: c.x, y: ty }, 'junction')!;
        for (const q of plumbingOf(plan).pipes) if (('node' in q.a && q.a.node === node.id) || ('node' in q.b && q.b.node === node.id)) pieces.add(q.id);
        const dn = fixtureDn(f);
        const branch = addPipe(plan, service, { fixture: f.id, service }, { node: node.id }, [], { material: SPEC[service].branch.material, dn });
        if (typeof branch === 'string') throw new Error(branch);
      }
    }
  }
  for (const h of fixtures.filter((f) => f.appliance === 'water-heater')) {
    const hot = addPipe(plan, 'hot', { marker: marker.id }, { fixture: h.id, service: 'hot' }, [], SPEC.hot.trunk);
    if (typeof hot === 'string') throw new Error(hot);
  }
}

export interface PanelSpec {
  name: string;
  code: string;
  room: string;
  litres: number;
}

/** The devices of a plumbing panel, connected, with the pipe ends of the plans. Call after the plans are built and the links synced. */
export function buildPanelDevices(project: Project, panel: PlumbPanel, spec: PanelSpec) {
  const add = (kind: string, x: number, y: number, init: Partial<PlumbDevice> = {}) => {
    const d = createDevice(kind, x, y, init);
    panel.devices.push(d);
    return d;
  };
  const ends = panel.devices.filter((d) => d.link);
  const pipeService = (d: PlumbDevice): PlumbService => {
    for (const plan of project.floorPlans) {
      const p = plan.plumbing?.pipes.find((q) => q.id === d.link!.pipe);
      if (p) return p.service;
    }
    return 'cold';
  };
  const by = (s: PlumbService) => ends.filter((d) => pipeService(d) === s);
  const cold = { service: 'cold' as const, material: 'copper', dn: 35 };
  const hot = { service: 'hot' as const, material: 'copper', dn: 22 };
  const link = (a: PlumbDevice, ap: string, b: PlumbDevice, bp: string, sp: { service: PlumbService; material: string; dn: number }) => {
    const msg = connectPorts(panel, { device: a.id, port: ap }, { device: b.id, port: bp }, sp);
    if (msg) throw new Error(`${panel.name}: ${a.kind}.${ap} -> ${b.kind}.${bp}: ${msg}`);
  };

  // the board is built like a plant room wall: a row of threaded parts screwed together, brass nipples between them, pipes (press fittings
  // on brass adapters) to the manifolds and to the pipes of the plans
  panel.size = { w: 1900, h: 1400, d: 500 };
  const column = 1650;
  const coldEnds = by('cold');
  const hotEnds = by('hot').filter((d) => d.params.src !== true);
  const srcEnd = ends.find((d) => d.params.src === true);
  const baseline = 230;
  const inlet = add('inlet', 20, baseline - 35, { label: 'Mains' });
  const ball = add('ball', 200, 0, { label: 'Main valve' });
  ball.y = Math.round(baseline - portGeometry(ball, 'a')!.at.y);
  let last = ball;
  const next = (kind: string, init: Partial<PlumbDevice> = {}, inPort = 'a', outPort = 'b') => {
    const d = createDevice(kind, 0, 0, init);
    screwOn(panel, last, outPort, d, inPort);
    last = d;
    return d;
  };
  next('evalve', { label: 'Leak shut-off' });
  next('meter-cold', { label: 'Cold meter', params: { class: 'R160', nominal: 1.5 } });
  next('backflow');
  next('filter-sediment');
  next('prv', { params: { bar: 3 } });
  const manifoldC = next('manifold', { label: 'Cold manifold', params: { outlets: Math.max(2, coldEnds.length), thread: 'G 3/4"', inThread: 'G 3/4"', flow: false } }, 'in');
  link(inlet, 'out', ball, 'a', cold);
  // the pipes of the plans on the outlets of the manifold, level with them
  const outletY = (m: PlumbDevice, i: number) => portGeometry(m, `o${i + 1}`)!.at.y;
  coldEnds.forEach((d, i) => Object.assign(d, { x: column, y: Math.round(outletY(manifoldC, i) - 15), rot: 180 as const }));
  coldEnds.forEach((d, i) => link(manifoldC, `o${i + 1}`, d, 'p', { service: 'cold', material: 'pex-al', dn: 25 }));

  // hot: the pipe of the water heater on the plan comes in, through the hot meter, onto its own manifold
  const hmeter = add('meter-hot', 400, 0, { label: 'Hot meter', params: { class: 'R160', nominal: 1.5 } });
  hmeter.y = 700;
  if (srcEnd) {
    Object.assign(srcEnd, { x: 20, y: Math.round(portGeometry(hmeter, 'a')!.at.y) - 15 });
    link(srcEnd, 'p', hmeter, 'a', hot);
  }
  const manifoldH = createDevice('manifold', 0, 0, { label: 'Hot manifold', params: { outlets: Math.max(2, hotEnds.length), thread: 'G 3/4"', inThread: 'G 3/4"', flow: false } });
  screwOn(panel, hmeter, 'b', manifoldH, 'in');
  hotEnds.forEach((d, i) => Object.assign(d, { x: column, y: Math.round(outletY(manifoldH, i) - 15), rot: 180 as const }));
  hotEnds.forEach((d, i) => link(manifoldH, `o${i + 1}`, d, 'p', { service: 'hot', material: 'copper', dn: 22 }));

  addHeatingToPanel(project, panel);
  fitAdapters(panel);
  void spec;
}

/** The label of the pipe a device of a panel stands for ("Supply" / "Return" for floor heating). */
function linkedLabel(project: Project, d: PlumbDevice): string {
  for (const plan of project.floorPlans) {
    const p = plan.plumbing?.pipes.find((q) => q.id === d.link?.pipe);
    if (p) return p.label ?? '';
  }
  return '';
}

/** The whole job for a project: plumbing on the given plans, one plumbing panel with its devices. */
export function addExamplePlumbing(project: Project, spec: { panel: PanelSpec; plans: PlanPlumbingSpec[] }) {
  const panel = createPlumbPanel(spec.panel.name, { code: spec.panel.code, room: spec.panel.room, floor: 'Ground floor' });
  (project.plumbingPanels ??= []).push(panel);
  for (const p of spec.plans) buildPlanPlumbing(project, panel.id, p);
  syncPlumbingLinks(project);
  buildPanelDevices(project, panel, spec.panel);
  syncPlumbingLinks(project);
}


/** Is the pipe end of a panel the connection of a heat source on the plan (a furnace or a heat pump), and not of something that takes heat? */
function fromHeatSource(project: Project, d: PlumbDevice): boolean {
  for (const plan of project.floorPlans) {
    const pl = plan.plumbing;
    const p = pl?.pipes.find((q) => q.id === d.link?.pipe);
    if (!pl || !p) continue;
    return [p.a, p.b].some((e) => 'fixture' in e && HEAT_SOURCES.includes(pl.fixtures.find((f) => f.id === e.fixture)?.appliance ?? ''));
  }
  return false;
}

/**
 * Heating in a plumbing panel: the heat source (the furnace or heat pump of the plan comes in through a circulation pump, with a heat source
 * connection when there is none on the plan), an expansion vessel, a flow and a return manifold, and the pipes of the plans (supply and return:
 * radiator trunks, floor heating loops) on them. `electricValves`: a motorised valve on every outlet of the flow manifold (floor heating zones).
 */
export function addHeatingToPanel(project: Project, panel: PlumbPanel, opts: { electricValves?: boolean; source?: string } = {}) {
  const ends = panel.devices.filter((d) => d.link && !panel.pipes.some((p) => p.from.device === d.id || p.to.device === d.id));
  const service = (d: PlumbDevice): PlumbService | null => {
    for (const plan of project.floorPlans) {
      const p = plan.plumbing?.pipes.find((q) => q.id === d.link?.pipe);
      if (p) return p.service;
    }
    return null;
  };
  const heatEnds = ends.filter((d) => service(d) === 'heat');
  if (!heatEnds.length) return;
  const add = (kind: string, x: number, y: number, init: Partial<PlumbDevice> = {}) => {
    const d = createDevice(kind, x, y, init);
    panel.devices.push(d);
    return d;
  };
  const heat = { service: 'heat' as const, material: 'pert', dn: 20 };
  const link = (a: PlumbDevice, ap: string, b: PlumbDevice, bp: string) => {
    const msg = connectPorts(panel, { device: a.id, port: ap }, { device: b.id, port: bp }, heat);
    if (msg) throw new Error(`${panel.name}: ${a.kind}.${ap} -> ${b.kind}.${bp}: ${msg}`);
  };
  const isFlow = (d: PlumbDevice) => /supply/i.test(linkedLabel(project, d));
  const sources = heatEnds.filter((d) => fromHeatSource(project, d));
  const loads = heatEnds.filter((d) => !sources.includes(d));
  const flows = loads.filter(isFlow);
  const returns = loads.filter((d) => !flows.includes(d));
  const srcFlow = sources.find(isFlow);
  const srcReturn = sources.find((d) => !isFlow(d));
  const column = 1650;
  const size = panelSize(panel);
  if (size.w < 1900 || size.h < 1400) panel.size = { w: Math.max(size.w, 1900), h: Math.max(size.h, 1400), d: Math.max(size.d, 500) };
  const withVessel = !!(srcFlow && srcReturn);
  const mf = add('manifold', 700, 800, { label: 'Heating flow', params: { outlets: Math.max(2, flows.length + (withVessel ? 1 : 0)), thread: 'G 3/4"', inThread: 'G 1"', flow: false, ...(opts.electricValves ? { valves: 'Electric valves', volts: 24 } : {}) } });
  const mr = add('manifold', 700, 800 + deviceSize(mf).h + 40, { label: 'Heating return', params: { outlets: Math.max(2, returns.length), thread: 'G 3/4"', inThread: 'G 1"', flow: false } });
  if (withVessel) {
    // the furnace or heat pump of the plan: its flow through a circulation pump to the flow manifold, the return from the return manifold
    Object.assign(srcFlow!, { x: 20, y: 950 });
    Object.assign(srcReturn!, { x: 20, y: 1120 });
    const pump = add('pump-circ', 300, 800, { label: 'Heating pump' });
    link(srcFlow!, 'p', pump, 'a');
    link(pump, 'b', mf, 'in');
    link(mr, 'in', srcReturn!, 'p');
    // an expansion vessel on the last outlet of the flow manifold
    const vessel = add('vessel', 560, 1000, { label: 'Expansion vessel', params: { litres: 24 } });
    link(mf, `o${Math.max(2, flows.length + 1)}`, vessel, 'a');
  } else {
    const src = add('heatsrc', 40, 1000, { label: opts.source === 'Gas boiler' ? 'Furnace' : 'Heat pump', params: { source: opts.source ?? 'Heat pump', kw: 6 } });
    link(src, 'flow', mf, 'in');
    link(src, 'return', mr, 'in');
  }
  flows.forEach((d, i) => {
    Object.assign(d, { x: column, y: Math.round(portGeometry(mf, `o${i + 1}`)!.at.y - 15), rot: 180 as const });
    link(mf, `o${i + 1}`, d, 'p');
  });
  returns.forEach((d, i) => {
    Object.assign(d, { x: column, y: Math.round(portGeometry(mr, `o${i + 1}`)!.at.y - 15), rot: 180 as const });
    link(mr, `o${i + 1}`, d, 'p');
  });
  fitAdapters(panel);
}
