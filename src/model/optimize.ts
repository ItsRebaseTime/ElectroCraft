// Shortest cabling of a circuit without breaking its chain: the outlets stay in their order, the cable keeps arriving at the same
// panel. What is adjusted: where the panel cable joins a chain, which way each stretch turns its corner (every cable runs at right
// angles, along the walls), and the bends needed to keep out of the span of doors, windows and openings and of stair holes, so
// the plan shows the route the 3D view follows. The measure is the cable in 3D: along the walls, floor and ceiling, with a penalty
// for every wall it has to go through.
import { circuitHub, circuitPoints, circuitTopology, mediumInfo, pointCount } from './floor';
import { toWorld } from './floor3d';
import { circuitRoutes3D, detour, trunkHeight, type RouteProject } from './route3d';
import type { FloorCircuit, FloorNode, FloorPlan, FloorPoint, Vec } from './types';
import { ceilingHeight, mmToPx } from './walls';

/** What passing through a wall costs, in mm of cable. */
export const WALL_PENALTY = 400;

export interface OptimizeResult {
  /** Cost before and after, in mm of cable (length plus the penalties). */
  before: number;
  after: number;
  changed: boolean;
}

const same = (a: Vec, b: Vec) => Math.abs(a.x - b.x) < 0.01 && Math.abs(a.y - b.y) < 0.01;

/** The cable of a circuit in 3D, as a cost: its length (all ports) plus a penalty for each wall it goes through. */
export function circuitCost(plan: FloorPlan, project: RouteProject, c: FloorCircuit): number {
  const perPort = circuitTopology(c) === 'star' && !mediumInfo(c.medium).chainable;
  const pts = circuitPoints(plan, c);
  return circuitRoutes3D(plan, project, c).reduce((a, r, i) => a + (r.length + WALL_PENALTY * r.crossings) * (perPort && pts[i] ? pointCount(pts[i]) : 1), 0);
}

/** A stretch of cable between two places, with the corner it turns at (0 = none, 1 = x first, 2 = y first). */
interface Slot {
  a: Vec;
  b: Vec;
  /** chain: between outlet i and i + 1; run: from the feed outlet to the panel; star: from the outlet to the panel. */
  kind: 'between' | 'run' | 'star';
  index: number;
  key?: string;
}

const corner = (s: Slot, option: number): Vec[] => {
  if (option === 1 && s.a.x !== s.b.x && s.a.y !== s.b.y) return [{ x: s.a.x, y: s.b.y }];
  if (option === 2 && s.a.x !== s.b.x && s.a.y !== s.b.y) return [{ x: s.b.x, y: s.a.y }];
  return [];
};

/** The circuit with the given bends on each stretch; it is a copy, the plan is untouched. */
function build(c: FloorCircuit, points: FloorPoint[], panel: Vec | null, feed: number, slots: Slot[], bends: Vec[][]): FloorCircuit {
  const out: FloorCircuit = { ...c, run: undefined, bends: undefined, feed: undefined, nodes: [] };
  const chain = circuitTopology(c) === 'chain';
  if (chain) {
    const nodes: FloorNode[] = [];
    points.forEach((p, i) => {
      nodes.push({ point: p.id });
      const si = slots.findIndex((s) => s.kind === 'between' && s.index === i);
      if (si >= 0) nodes.push(...bends[si]);
    });
    out.nodes = nodes;
    if (panel && feed !== points.length - 1) out.feed = points[feed].id;
    const ri = slots.findIndex((s) => s.kind === 'run');
    if (ri >= 0 && bends[ri].length) out.run = bends[ri];
  } else {
    out.nodes = c.nodes.filter((n) => 'point' in n);
    const b: Record<string, Vec[]> = {};
    slots.forEach((s, i) => {
      if (s.kind === 'star' && s.key && bends[i].length) b[s.key] = bends[i];
    });
    if (Object.keys(b).length) out.bends = b;
  }
  return out;
}

function slotsFor(c: FloorCircuit, points: FloorPoint[], panel: Vec | null, feed: number): Slot[] {
  const slots: Slot[] = [];
  if (circuitTopology(c) === 'chain') {
    for (let i = 0; i + 1 < points.length; i++) slots.push({ a: points[i], b: points[i + 1], kind: 'between', index: i });
    if (panel && points[feed]) slots.push({ a: points[feed], b: panel, kind: 'run', index: 0 });
  } else if (panel) {
    points.forEach((p, i) => slots.push({ a: p, b: panel, kind: 'star', index: i, key: p.id }));
  }
  return slots;
}

/**
 * Re-route one circuit for the shortest cable. Returns what it did; the circuit is changed in place only when that is cheaper
 * (or the same with fewer bends).
 */
export function optimizeCircuit(plan: FloorPlan, project: RouteProject, c: FloorCircuit): OptimizeResult {
  const points = circuitPoints(plan, c);
  const marker = circuitHub(plan, c) ?? plan.panels.find((m) => m.id === c.panel);
  const panel = marker ? { x: marker.x, y: marker.y } : null;
  const chain = circuitTopology(c) === 'chain';
  const before = circuitCost(plan, project, c);
  if (points.length === 0 || (!chain && !panel) || (!chain && !points.length)) return { before, after: before, changed: false };

  // the places the panel cable may join a chain: any outlet (it then runs on both ways), else the one it has
  const feeds = chain && panel ? points.map((_, i) => i) : [chain ? points.length - 1 : 0];
  const ceil = ceilingHeight(plan) / 2;
  const onCeiling = trunkHeight(plan, c) >= ceil;
  const plans = project.floorPlans ?? [plan];
  const px = (p: { x: number; z: number }): Vec => ({ x: Math.round(mmToPx(plan, p.x) * 10) / 10, y: Math.round(mmToPx(plan, p.z) * 10) / 10 });
  type Pt = Vec & { wall?: boolean; horizontal?: boolean };
  // a leg ending or starting where the cable goes through a wall crosses it at a right angle; any other leg turns x first
  const link = (u: Pt, v: Pt): Vec[] => {
    if (u.x === v.x || u.y === v.y) return [];
    if (v.wall) return [v.horizontal ? { x: v.x, y: u.y } : { x: u.x, y: v.y }];
    if (u.wall) return [u.horizontal ? { x: u.x, y: v.y } : { x: v.x, y: u.y }];
    return [{ x: v.x, y: u.y }];
  };
  /** The bends of a stretch with a corner option: the corner, and the way round the doors, windows, openings and stair holes in the way. */
  const bake = (s: Slot, option: number): { bends: Vec[]; jogs: number } => {
    const via = [s.a, ...corner(s, option), s.b];
    const path: Pt[] = [s.a];
    let jogs = 0;
    for (let k = 1; k < via.length; k++) {
      const d = detour(plan, plans, toWorld(plan, via[k - 1]), toWorld(plan, via[k]), onCeiling);
      for (const q of d.pts.slice(0, -1)) {
        jogs++;
        path.push({ ...px(q), ...(q.wall ? { wall: true, horizontal: Math.abs(q.wall.y2 - q.wall.y1) < Math.abs(q.wall.x2 - q.wall.x1) } : {}) });
      }
      path.push(via[k]);
    }
    const out: Vec[] = [];
    for (let k = 1; k < path.length; k++) {
      out.push(...link(path[k - 1], path[k]));
      if (k < path.length - 1) out.push({ x: path[k].x, y: path[k].y });
    }
    return { bends: out.filter((p, k) => !same(p, out[k - 1] ?? s.a) && !same(p, s.b)), jogs };
  };

  let best: { cost: number; circuit: FloorCircuit; jogs: number } | null = null;
  for (const feed of feeds) {
    const slots = slotsFor(c, points, panel, feed);
    const options: number[] = slots.map((s) => (s.a.x !== s.b.x && s.a.y !== s.b.y ? 1 : 0));
    const make = (opts: number[]) => {
      const baked = slots.map((s, i) => bake(s, opts[i]));
      return { circuit: build(c, points, panel, feed, slots, baked.map((x) => x.bends)), jogs: baked.reduce((a, x) => a + x.jogs, 0) };
    };
    let cur = make(options);
    let cost = circuitCost(plan, project, cur.circuit);
    // each stretch takes the corner that makes the whole circuit cheapest; twice over, as the stretches affect each other
    for (let pass = 0; pass < 2; pass++) {
      let moved = false;
      slots.forEach((_, i) => {
        if (options[i] === 0) return;
        const trial = [...options];
        trial[i] = options[i] === 1 ? 2 : 1;
        const t = make(trial);
        const tc = circuitCost(plan, project, t.circuit);
        if (tc < cost - 0.5) {
          options[i] = trial[i];
          cur = t;
          cost = tc;
          moved = true;
        }
      });
      if (!moved) break;
    }
    if (!best || cost < best.cost - 0.5) best = { cost, circuit: cur.circuit, jogs: cur.jogs };
  }
  const chosen = best!;

  // A cable that now goes round a door at right angles is dearer than the diagonal jog that `before` is measured with: allow for that
  if (chosen.cost > before + 1800 * chosen.jogs + 0.5) return { before, after: before, changed: false };
  c.nodes = chosen.circuit.nodes;
  c.run = chosen.circuit.run;
  c.bends = chosen.circuit.bends;
  c.feed = chosen.circuit.feed;
  return { before, after: chosen.cost, changed: true };
}

/** Optimize every circuit of a plan that has outlets (or only the given ones). Returns the saving in metres. */
export function optimizePlan(plan: FloorPlan, project: RouteProject, ids?: string[]): { circuits: number; savedM: number } {
  let circuits = 0;
  let saved = 0;
  for (const c of plan.circuits) {
    if (ids && !ids.includes(c.id)) continue;
    const r = optimizeCircuit(plan, project, c);
    if (r.changed) circuits++;
    saved += Math.max(0, r.before - r.after);
  }
  return { circuits, savedM: saved / 1000 };
}
