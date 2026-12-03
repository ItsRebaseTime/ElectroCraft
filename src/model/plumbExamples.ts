// Builds the plumbing of the example projects (a dev tool: plumbExamples.test.ts runs it with WRITE_EXAMPLES=1 to rewrite the .ec files).
// A plan gets fixtures, one trunk pipe per service from the plumbing panel with a junction wherever a fixture branches off, and the
// plumbing panel gets the usual chain: supply, isolation valve, electric shut-off valve, meter, backflow preventer, filter, pressure
// reducer, descaler, manifold, water heater with its hot meter and manifold, and the waste header with meter, clean-out and backwater valve.
import { createDevice, connectPorts, createPlumbPanel } from './plumbDevices';
import { addFixture, addPipe, addPlumbMarker, connectionOffset, fixtureConnections, markerOffset, nearestOnPipe, plumbingOf, splitPipe } from './plumbing';
import { syncPlumbingLinks } from './plumbSync';
import type { FloorPlan, PlumbDevice, PlumbPanel, PlumbPipe, PlumbService, Project, Vec } from './types';

export interface PlanPlumbingSpec {
  planId: string;
  /** The panel marker (the board): its place on this plan. */
  marker: Vec;
  /** The y of the trunk line of each service on this plan. */
  trunks: Record<PlumbService, number>;
  fixtures: [kind: string, x: number, y: number, label?: string][];
}

const R = 14;
const SPEC: Record<PlumbService, { trunk: { material: string; dn: number }; branch: { material: string; dn: number } }> = {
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
    const f = addFixture(plan, kind, x, y);
    if (label) f.label = label;
    return f;
  });
  for (const service of ['cold', 'hot', 'waste'] as const) {
    const users = fixtures.filter((f) => fixtureConnections(f).some((c) => c.service === service));
    if (!users.length) continue;
    const port = { x: marker.x + markerOffset(service, R * 1.2).x, y: marker.y + markerOffset(service, R * 1.2).y };
    const conn = (f: (typeof users)[number]) => ({ x: f.x + connectionOffset(service, R).x, y: f.y + connectionOffset(service, R).y });
    const ty = spec.trunks[service];
    // fixtures on both sides of the panel: one trunk runs to the far end of each side, from a junction at the corner of the first
    const east = users.filter((f) => conn(f).x >= port.x);
    const west = users.filter((f) => conn(f).x < port.x);
    const sides = [east, west].filter((g) => g.length).sort((x, y) => y.length - x.length);
    const pieces = new Set<string>();
    let corner: Vec | null = null;
    let first = true;
    for (const group of sides) {
      const far = group.reduce((a, b) => (Math.abs(conn(b).x - port.x) > Math.abs(conn(a).x - port.x) ? b : a));
      const fc = conn(far);
      let trunk: PlumbPipe | string;
      if (first) {
        // a drain trunk above the panel leaves the panel's bottom connection sideways, not through the board itself
        const bends = service === 'waste' && ty < port.y + 14
          ? [{ x: port.x, y: port.y + 14 }, { x: port.x - 40, y: port.y + 14 }, { x: port.x - 40, y: ty }, { x: fc.x, y: ty }]
          : [{ x: port.x, y: ty }, { x: fc.x, y: ty }];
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
        const dn = service === 'waste' ? (f.kind === 'wc' ? 110 : ['bath', 'shower', 'kitchen-sink', 'washer', 'utility-sink'].includes(f.kind) ? 50 : 40) : SPEC[service].branch.dn;
        const branch = addPipe(plan, service, { fixture: f.id, service }, { node: node.id }, [], { material: SPEC[service].branch.material, dn });
        if (typeof branch === 'string') throw new Error(branch);
      }
    }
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
  const waste = { service: 'waste' as const, material: 'pvc-waste', dn: 110 };
  const link = (a: PlumbDevice, ap: string, b: PlumbDevice, bp: string, sp: { service: PlumbService; material: string; dn: number }) => {
    const msg = connectPorts(panel, { device: a.id, port: ap }, { device: b.id, port: bp }, sp);
    if (msg) throw new Error(`${panel.name}: ${a.kind}.${ap} -> ${b.kind}.${bp}: ${msg}`);
  };

  // pipe ends of the plans: a column on the right, turned so their port faces the devices
  const column = 1100;
  const coldEnds = by('cold');
  const hotEnds = by('hot');
  const wasteEnds = by('waste');
  coldEnds.forEach((d, i) => Object.assign(d, { x: column, y: 20 + i * 44, rot: 180 as const }));
  hotEnds.forEach((d, i) => Object.assign(d, { x: column, y: 170 + i * 44, rot: 180 as const }));
  wasteEnds.forEach((d, i) => Object.assign(d, { x: column, y: 380 + i * 44, rot: 180 as const }));

  // cold: supply to the manifold
  const inlet = add('inlet', 20, 40, { label: 'Mains' });
  const ball = add('ball', 120, 48, { label: 'Main valve' });
  const shut = add('evalve', 200, 48, { label: 'Leak shut-off' });
  const meter = add('meter-cold', 290, 44, { label: 'Cold meter' });
  const back = add('backflow', 370, 48);
  const filter = add('filter-sediment', 450, 44);
  const prv = add('prv', 540, 48, { params: { bar: 3 } });
  const tee = add('tee', 640, 44);
  const descaler = add('descaler', 700, 40, { label: 'Descaler' });
  const manifoldC = add('manifold', 810, 20, { label: 'Cold manifold', params: { outlets: Math.max(2, coldEnds.length), thread: 'G 3/4" eurocone', flow: false } });
  link(inlet, 'out', ball, 'a', cold);
  link(ball, 'b', shut, 'a', cold);
  link(shut, 'b', meter, 'a', cold);
  link(meter, 'b', back, 'a', cold);
  link(back, 'b', filter, 'a', cold);
  link(filter, 'b', prv, 'a', cold);
  link(prv, 'b', tee, 'a', cold);
  link(tee, 'b', descaler, 'a', cold);
  link(descaler, 'b', manifoldC, 'in', cold);
  coldEnds.forEach((d, i) => link(manifoldC, `o${i + 1}`, d, 'p', { service: 'cold', material: 'pex-al', dn: 26 }));

  // hot: from the tee through the heater to its own manifold
  const heater = add('heater', 700, 130, { label: 'Water heater', params: { litres: spec.litres, energy: 'Electric', watts: spec.litres > 100 ? 3000 : 2000 } });
  const hmeter = add('meter-hot', 830, 190, { label: 'Hot meter' });
  const manifoldH = add('manifold', 940, 150, { label: 'Hot manifold', params: { outlets: Math.max(2, hotEnds.length), thread: 'G 3/4" eurocone', flow: false } });
  link(tee, 'c', heater, 'cold', cold);
  link(heater, 'hot', hmeter, 'a', hot);
  link(hmeter, 'b', manifoldH, 'in', hot);
  hotEnds.forEach((d, i) => link(manifoldH, `o${i + 1}`, d, 'p', { service: 'hot', material: 'copper', dn: 22 }));

  // waste: the pipes of the plans into a header, then meter, clean-out, backwater valve and the sewer
  const header = add('header', 940, 370, { rot: 180, label: 'Waste header', params: { inlets: Math.max(2, wasteEnds.length) } });
  const wmeter = add('meter-waste', 830, 380, { label: 'Waste meter' });
  const cleanout = add('cleanout', 740, 384);
  const bw = add('backwater', 650, 384);
  const outlet = add('outlet', 520, 376, { rot: 180, label: 'Sewer' });
  wasteEnds.forEach((d, i) => link(d, 'p', header, `i${i + 1}`, waste));
  link(header, 'out', wmeter, 'b', waste);
  link(wmeter, 'a', cleanout, 'b', waste);
  link(cleanout, 'a', bw, 'b', waste);
  link(bw, 'a', outlet, 'in', waste);
  void spec;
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
