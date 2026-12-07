// The air in the ducts: how much flows through every duct, how fast, and what the run costs in pressure. The leaves of a duct network are the
// diffusers, grilles and fans (each with its airflow, m³/h); the roots are the ports of the ventilation unit. A duct fan has an `in` and
// an `out` port: the air goes through it and it adds pressure.
import { furnitureDef, objectsOf } from './furniture';
import { applianceOf, endKey, fixtureConnections, isAir, pipeMetres, AIR_SERVICES } from './plumbing';
import { deflection } from './plumbBom';
import type { FloorPlan, PlumbFixture, PlumbPipe, PlumbService, Project } from './types';

const RHO = 1.2; // kg/m³
const LAMBDA = 0.02; // friction of a smooth duct
const BEND_ZETA = 0.3;
const TEE_ZETA = 0.5;
/** Pressure of a diffuser or grille at its airflow, Pa (a rule of thumb). */
const TERMINAL_PA = 15;

/** The size of a duct as width and height, mm (a round duct is as high as it is wide). */
export const ductDims = (p: Pick<PlumbPipe, 'material' | 'dn' | 'ductH'>): { w: number; h: number } =>
  p.material === 'duct-flat' ? { w: 204, h: 60 } : p.material === 'duct-rect' ? { w: p.dn, h: p.ductH ?? 100 } : { w: p.dn, h: p.dn };
/** The diameter of a round duct with the same friction as a rectangular one. */
export const equivalentDiameter = (p: Pick<PlumbPipe, 'material' | 'dn' | 'ductH'>): number => {
  const { w, h } = ductDims(p);
  return w === h ? w : (1.3 * (w * h) ** 0.625) / (w + h) ** 0.25;
};
/** Air speed in m/s at a flow in m³/h in a duct. */
export const airSpeed = (m3h: number, p: Pick<PlumbPipe, 'material' | 'dn' | 'ductH'>): number => {
  const { w, h } = ductDims(p);
  const area = p.material === 'duct-rect' || p.material === 'duct-flat' ? (w * h) / 1e6 : (Math.PI * (w / 1000) ** 2) / 4;
  return m3h / 3600 / area;
};

/** The airflow of a connection, m³/h: its own setting, else the usual one of what is connected. */
export const airFlow = (f: PlumbFixture): number => (typeof f.airM3h === 'number' ? f.airM3h : applianceOf(f).airM3h ?? 0);

export interface DuctInfo {
  flow: number;
  speed: number;
  lengthM: number;
  /** Pressure lost in this duct, Pa. */
  loss: number;
}
export interface DuctReport {
  pipes: Record<string, DuctInfo>;
  /** For every end of the network that is not a unit port: the airflow and the pressure lost from the unit to it, Pa. */
  leaves: { fixture: string; service: PlumbService; flow: number; loss: number }[];
  /** Per service: the airflow of everything connected, and what the unit gives (m³/h) and can push against (Pa). */
  totals: Record<string, { demand: number; capacity: number; pressure: number }>;
}

const isFan = (f: PlumbFixture) => f.appliance === 'duct-fan';
const portOf = (f: PlumbFixture): 'in' | 'out' | null => (f.source?.need?.endsWith('-in') ? 'in' : f.source?.need?.endsWith('-out') ? 'out' : null);

export function analyseDucts(project: Project, plan: FloorPlan): DuctReport {
  const rep: DuctReport = { pipes: {}, leaves: [], totals: {} };
  const pl = plan.plumbing;
  if (!pl) return rep;
  for (const service of AIR_SERVICES) {
    const pipes = pl.pipes.filter((p) => p.service === service);
    if (!pipes.length) continue;
    // the graph: ends of the pipes, and through every fan from its in port to its out port
    type Edge = { to: string; pipe?: PlumbPipe; boost?: number };
    const adj = new Map<string, Edge[]>();
    const link = (a: string, b: string, e: Omit<Edge, 'to'>) => {
      (adj.get(a) ?? adj.set(a, []).get(a)!).push({ to: b, ...e });
      (adj.get(b) ?? adj.set(b, []).get(b)!).push({ to: a, ...e });
    };
    for (const p of pipes) link(endKey(p.a), endKey(p.b), { pipe: p });
    const fixtureKey = (f: PlumbFixture) => endKey({ fixture: f.id, service });
    const fans = pl.fixtures.filter((f) => isFan(f) && fixtureConnections(f).some((c) => c.service === service));
    for (const f of fans) {
      const mate = fans.find((g) => g !== f && g.source?.object === f.source?.object && portOf(f) === 'in' && portOf(g) === 'out');
      if (mate) link(fixtureKey(f), fixtureKey(mate), { boost: fanBoost(project, plan, f) });
    }
    const units = pl.fixtures.filter((f) => f.appliance === 'hvac-unit' && fixtureConnections(f).some((c) => c.service === service));
    const capacity = units.reduce((a, f) => a + unitParam(project, plan, f, 'airflow', 350), 0);
    const pressure = units.length ? Math.min(...units.map((f) => unitParam(project, plan, f, 'pressure', 150))) : 0;
    // a tree from the unit ports
    const parent = new Map<string, { from: string; edge: Edge }>();
    const order: string[] = [];
    const seen = new Set<string>();
    for (const u of units) {
      seen.add(fixtureKey(u));
      order.push(fixtureKey(u));
    }
    for (let i = 0; i < order.length; i++) {
      for (const e of adj.get(order[i]) ?? []) {
        if (seen.has(e.to)) continue;
        seen.add(e.to);
        parent.set(e.to, { from: order[i], edge: e });
        order.push(e.to);
      }
    }
    // the airflow beyond each end, from the leaves inwards
    const flowAt = new Map<string, number>();
    const leafOf = new Map<string, PlumbFixture>();
    for (const f of pl.fixtures) if (f.appliance !== 'hvac-unit' && !isFan(f) && fixtureConnections(f).some((c) => c.service === service)) leafOf.set(fixtureKey(f), f);
    let demand = 0;
    for (const [k, f] of leafOf) if (seen.has(k)) (flowAt.set(k, airFlow(f)), (demand += airFlow(f)));
    for (let i = order.length - 1; i > 0; i--) {
      const k = order[i];
      const up = parent.get(k)!.from;
      flowAt.set(up, (flowAt.get(up) ?? 0) + (flowAt.get(k) ?? 0));
    }
    // the loss of each duct, and from the unit to each leaf
    const lossTo = new Map<string, number>(units.map((u) => [fixtureKey(u), 0]));
    for (let i = 1; i < order.length; i++) {
      const k = order[i];
      const { from, edge } = parent.get(k)!;
      let loss = 0;
      if (edge.pipe) {
        const p = edge.pipe;
        const flow = flowAt.get(k) ?? 0;
        const v = airSpeed(flow, p);
        const L = pipeMetres(plan, p) ?? 0;
        const dyn = (RHO * v * v) / 2;
        const bends = (p.bends ?? []).filter((_, j, a) => deflection(j ? a[j - 1] : { x: 0, y: 0 }, a[j], a[j + 1] ?? a[j]) >= 8).length;
        loss = (LAMBDA * L * 1000 / equivalentDiameter(p) + bends * BEND_ZETA + (k.startsWith('n') ? TEE_ZETA : 0)) * dyn;
        rep.pipes[p.id] = { flow, speed: v, lengthM: L, loss };
      } else loss = -(edge.boost ?? 0);
      lossTo.set(k, (lossTo.get(from) ?? 0) + loss);
    }
    for (const [k, f] of leafOf) if (seen.has(k)) rep.leaves.push({ fixture: f.id, service, flow: airFlow(f), loss: (lossTo.get(k) ?? 0) + TERMINAL_PA });
    rep.totals[service] = { demand, capacity, pressure };
  }
  return rep;
}

function unitParam(project: Project, plan: FloorPlan, f: PlumbFixture, key: string, fallback: number): number {
  const o = objectsOf(plan).find((x) => x.id === f.source?.object);
  const def = o && furnitureDef(project, o.def);
  const v = o?.params?.[key] ?? def?.params.find((p) => p.key === key)?.default;
  return typeof v === 'number' ? v : fallback;
}
const fanBoost = (project: Project, plan: FloorPlan, f: PlumbFixture) => unitParam(project, plan, f, 'boost', 200);

/** What is wrong with the air: ducts too fast, a run the unit cannot push through, supply and extract out of balance, a unit too small. */
export function ductIssues(project: Project, plan: FloorPlan): { text: string; fixture?: string }[] {
  const rep = analyseDucts(project, plan);
  const out: { text: string; fixture?: string }[] = [];
  const pl = plan.plumbing;
  if (!pl) return out;
  for (const p of pl.pipes.filter((q) => isAir(q.service))) {
    const i = rep.pipes[p.id];
    if (i && i.speed > 5) out.push({ text: `A ${p.service.slice(4)} air duct (${Math.round(equivalentDiameter(p))} mm) carries ${Math.round(i.flow)} m³/h at ${i.speed.toFixed(1)} m/s: use a bigger duct (under 5 m/s, quiet under 3).` });
  }
  for (const l of rep.leaves) {
    const t = rep.totals[l.service];
    const f = pl.fixtures.find((x) => x.id === l.fixture);
    if (t && t.pressure > 0 && l.loss > t.pressure) out.push({ fixture: l.fixture, text: `${f?.label ?? 'A connection'}: the ${l.service.slice(4)} air run loses ${Math.round(l.loss)} Pa, the unit has ${Math.round(t.pressure)} Pa: shorter or wider ducts, or a duct fan.` });
  }
  for (const [service, t] of Object.entries(rep.totals)) {
    if (t.capacity > 0 && t.demand > t.capacity * 1.02) out.push({ text: `The ${service.slice(4)} air ends ask for ${Math.round(t.demand)} m³/h, the unit gives ${Math.round(t.capacity)} m³/h.` });
  }
  const s = rep.totals['air-supply']?.demand;
  const e = rep.totals['air-extract']?.demand;
  if (s !== undefined && e !== undefined && Math.abs(s - e) > 0.1 * Math.max(s, e)) out.push({ text: `Supply air (${Math.round(s)} m³/h) and extract air (${Math.round(e)} m³/h) are out of balance by more than 10 %.` });
  return out;
}
