// The plumbing panel of the example homes: the usual chain of supply, isolation valve, electric shut-off valve, meter, backflow preventer,
// filter, pressure reducer, manifold, the hot water from the heater of the plan with its hot meter and manifold, and the heating (the furnace,
// heat pump or district heating unit of the plan, a pump and vessel, flow and return manifolds). The pipes of the plans arrive as pipe ends.
import { createDevice, connectPorts, deviceSize, panelSize, portGeometry } from './plumbDevices';
import { fitAdapters, screwOn } from './plumbAssembly';
import { HEAT_SOURCES } from './plumbing';
import type { PlumbDevice, PlumbPanel, PlumbService, Project } from './types';

export interface PanelSpec {
  name: string;
  code: string;
  room: string;
  litres: number;
  /** Floor heating zones: a motorised valve on every outlet of the flow manifold. */
  electricValves?: boolean;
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

  addHeatingToPanel(project, panel, { electricValves: spec.electricValves });
  fitAdapters(panel);
}

/** The label of the pipe a device of a panel stands for ("Supply" / "Return" for floor heating). */
function linkedLabel(project: Project, d: PlumbDevice): string {
  for (const plan of project.floorPlans) {
    const p = plan.plumbing?.pipes.find((q) => q.id === d.link?.pipe);
    if (p) return p.label ?? '';
  }
  return '';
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
