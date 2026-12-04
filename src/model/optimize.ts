// Shortest cabling of a circuit without breaking its chain: the outlets stay in their order, the cable keeps arriving at the same
// panel. What is adjusted: where the panel cable joins a chain, which way each stretch turns its corner (every cable runs at right
// angles, along the walls), and the bends needed to keep out of the span of doors, windows and openings and of stair holes, so
// the plan shows the route the 3D view follows. The measure is the cable in 3D: along the walls, floor and ceiling, with a penalty
// for every wall it has to go through.
import { circuitEnd, circuitEntry, circuitHub, circuitPaths, circuitPoints, circuitTopology, mediumInfo, pointCountFor } from './floor';
import { toWorld } from './floor3d';
import { circuitRoutes3D, detour, trunkHeight, type RouteProject } from './route3d';
import type { FloorCircuit, FloorNode, FloorPlan, FloorPoint, Vec } from './types';
import { blockedSpans } from './route3d';
import { ceilingHeight, mmToPx, wallLengthMm, flatWalls } from './walls';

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
export function circuitCost(plan: FloorPlan, project: RouteProject, c: FloorCircuit, others?: Vec[][]): number {
  const perPort = circuitTopology(c) === 'star' && !mediumInfo(c.medium).chainable;
  const pts = circuitPoints(plan, c);
  return circuitRoutes3D(plan, project, c).reduce((a, r, i) => a + (r.length + WALL_PENALTY * r.crossings) * (perPort && pts[i] ? pointCountFor(pts[i], c.medium) : 1), 0) + THROUGH_PENALTY * throughHits(plan, c) + CROSS_PENALTY * crossingsWith(circuitPaths(plan, c), others ?? otherPaths(plan, c)) + SPAN_PENALTY * spanViolations(plan, c) + BEND_PENALTY * circuitPaths(plan, c).reduce((a, p) => a + Math.max(0, p.length - 2), 0);
}

/** What a crossing (or an overlap) with another cable costs, in mm of cable: the fewer, the clearer the drawing. */
export const CROSS_PENALTY = 800;

/** What a cable through the span of a door, window or opening costs, in mm of cable: never acceptable. */
export const SPAN_PENALTY = 30000;
/** What each bend of a drawn route costs, in mm of cable: fewer bends, fewer zigzags. */
export const BEND_PENALTY = 120;

/** How many times the drawn routes of a circuit go through a wall inside a door, window or opening. */
export function spanViolations(plan: FloorPlan, c: FloorCircuit): number {
  let n = 0;
  for (const path of circuitPaths(plan, c))
    for (let i = 1; i < path.length; i++) {
      const [a, b] = [path[i - 1], path[i]];
      for (const w of flatWalls(plan)) {
        const d1x = b.x - a.x, d1y = b.y - a.y, d2x = w.x2 - w.x1, d2y = w.y2 - w.y1;
        const den = d1x * d2y - d1y * d2x;
        if (Math.abs(den) < 1e-9) continue;
        const t = ((w.x1 - a.x) * d2y - (w.y1 - a.y) * d2x) / den;
        const u = ((w.x1 - a.x) * d1y - (w.y1 - a.y) * d1x) / den;
        if (t <= 0.001 || t >= 0.999 || u < 0 || u > 1) continue;
        const s = u * wallLengthMm(plan, w);
        if (blockedSpans(plan, w).some(([lo, hi]) => s > lo + 60 && s < hi - 60)) n++;
      }
    }
  return n;
}

/** The drawn routes of all the other circuits of the plan. */
export function otherPaths(plan: FloorPlan, c: FloorCircuit): Vec[][] {
  return plan.circuits.filter((x) => x.id !== c.id).flatMap((x) => circuitPaths(plan, x));
}

/** How many times routes cross each other (right-angled routes as drawn; running along each other is settled by lanes in the drawing). */
export function crossingsWith(mine: Vec[][], others: Vec[][]): number {
  const segs = (paths: Vec[][]) => paths.flatMap((p) => p.slice(1).map((q, i) => [p[i], q] as const));
  const [A, B] = [segs(mine), segs(others)];
  let n = 0;
  for (const [a1, a2] of A) {
    const ah = Math.abs(a1.y - a2.y) < 0.01;
    const av = Math.abs(a1.x - a2.x) < 0.01;
    for (const [b1, b2] of B) {
      const bh = Math.abs(b1.y - b2.y) < 0.01;
      const bv = Math.abs(b1.x - b2.x) < 0.01;
      if (ah && bv) {
        if (b1.x > Math.min(a1.x, a2.x) + 2 && b1.x < Math.max(a1.x, a2.x) - 2 && a1.y > Math.min(b1.y, b2.y) + 2 && a1.y < Math.max(b1.y, b2.y) - 2) n++;
      } else if (av && bh) {
        if (a1.x > Math.min(b1.x, b2.x) + 2 && a1.x < Math.max(b1.x, b2.x) - 2 && b1.y > Math.min(a1.y, a2.y) + 2 && b1.y < Math.max(a1.y, a2.y) - 2) n++;
      }
    }
  }
  return n;
}

/**
 * A wire of a circuit where each outlet has its own cable (speakers, network ...) that runs through the place of another outlet of
 * the same circuit looks like a chain: it costs this much in mm, as a hit.
 */
export const THROUGH_PENALTY = 5000;

/** How many wires of a circuit of separate cables pass through another outlet of the circuit (within 6 px). */
export function throughHits(plan: FloorPlan, c: FloorCircuit): number {
  if (circuitTopology(c) !== 'star') return 0;
  const pts = circuitPoints(plan, c);
  let hits = 0;
  circuitPaths(plan, c).forEach((path, i) => {
    pts.forEach((q, j) => {
      if (i === j) return;
      for (let k = 1; k < path.length; k++) {
        const [a, b] = [path[k - 1], path[k]];
        const dx = b.x - a.x;
        const dy = b.y - a.y;
        const l2 = dx * dx + dy * dy || 1;
        const t = Math.min(1, Math.max(0, ((q.x - a.x) * dx + (q.y - a.y) * dy) / l2));
        if (Math.hypot(a.x + t * dx - q.x, a.y + t * dy - q.y) < 6) {
          hits++;
          return;
        }
      }
    });
  });
  return hits;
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

/** How far a straight stretch is led aside to pass an outlet that is on the way. */
const SIDESTEP = 14;

const corner = (s: Slot, option: number): Vec[] => {
  if ((option === 3 || option === 4) && (s.a.x === s.b.x || s.a.y === s.b.y)) {
    const d = option === 3 ? SIDESTEP : -SIDESTEP;
    return s.a.y === s.b.y ? [{ x: s.a.x, y: s.a.y + d }, { x: s.b.x, y: s.b.y + d }] : [{ x: s.a.x + d, y: s.a.y }, { x: s.b.x + d, y: s.b.y }];
  }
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
  const panel = circuitEnd(plan, c) ?? null;
  const chain = circuitTopology(c) === 'chain';
  const others = otherPaths(plan, c);
  const before = circuitCost(plan, project, c, others);
  if (points.length === 0 || (!chain && !panel) || (!chain && !points.length)) return { before, after: before, changed: false };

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
    // no repeated points, and no bend in the middle of a straight stretch
    const seq = [s.a, ...out.filter((p, k) => !same(p, out[k - 1] ?? s.a) && !same(p, s.b)), s.b];
    const straight = (p: Vec, q: Vec, r: Vec) => Math.abs((q.x - p.x) * (r.y - q.y) - (q.y - p.y) * (r.x - q.x)) < 1e-6 && (q.x - p.x) * (r.x - q.x) + (q.y - p.y) * (r.y - q.y) > 0;
    const kept: Vec[] = [s.a];
    for (let k = 1; k < seq.length - 1; k++) if (!straight(kept[kept.length - 1], seq[k], seq[k + 1])) kept.push(seq[k]);
    return { bends: kept.slice(1), jogs };
  };

  type Found = { cost: number; circuit: FloorCircuit; jogs: number };
  /** The best corners and panel joint for the outlets in this order. */
  const search = (pts: FloorPoint[]): Found => {
  let best: Found | null = null;
  // the places the panel cable may join a chain: any outlet (it then runs on both ways), else the one it has
  const feeds = chain && panel ? pts.map((_, i) => i) : [chain ? pts.length - 1 : 0];
  for (const feed of feeds) {
    const slots = slotsFor(c, pts, panel, feed);
    const options: number[] = slots.map((s) => (s.a.x !== s.b.x && s.a.y !== s.b.y ? 1 : 0));
    const make = (opts: number[]) => {
      const baked = slots.map((s, i) => bake(s, opts[i]));
      return { circuit: build(c, pts, panel, feed, slots, baked.map((x) => x.bends)), jogs: baked.reduce((a, x) => a + x.jogs, 0) };
    };
    let cur = make(options);
    let cost = circuitCost(plan, project, cur.circuit, others);
    // each stretch takes the corner that makes the whole circuit cheapest; twice over, as the stretches affect each other
    for (let pass = 0; pass < 2; pass++) {
      let moved = false;
      slots.forEach((s, i) => {
        // a stretch in a corner takes either corner; a straight one may step aside (either side) to keep clear of an outlet
        const aligned = s.a.x === s.b.x || s.a.y === s.b.y;
        for (const alt of aligned ? [0, 3, 4] : [1, 2]) {
          if (alt === options[i]) continue;
          const trial = [...options];
          trial[i] = alt;
          const t = make(trial);
          const tc = circuitCost(plan, project, t.circuit, others);
          if (tc < cost - 0.5) {
            options[i] = alt;
            cur = t;
            cost = tc;
            moved = true;
          }
        }
      });
      if (!moved) break;
    }
    if (!best || cost < best.cost - 0.5) best = { cost, circuit: cur.circuit, jogs: cur.jogs };
  }
  return best!;
  };

  // the order of the outlets of a chain may change too: the cheapest way through them all, from the cost of each stretch
  let orders: FloorPoint[][] = [points];
  if (chain && points.length >= 3) {
    const stretch = (pts: FloorPoint[], panelEnd: boolean) => {
      let cost = Infinity;
      const slots = panelEnd ? slotsFor(c, pts, panel, 0) : slotsFor(c, pts, null, 0);
      for (const o of slots.every((q) => q.a.x === q.b.x || q.a.y === q.b.y) ? [0] : [1, 2]) {
        const bk = slots.map((q) => bake(q, o === 0 ? 0 : o));
        cost = Math.min(cost, circuitCost(plan, project, build(c, pts, panelEnd ? panel : null, 0, slots, bk.map((x) => x.bends)), []));
      }
      return cost;
    };
    const n = points.length;
    const d: number[][] = points.map(() => points.map(() => 0));
    for (let i = 0; i < n; i++) for (let j = i + 1; j < n; j++) d[i][j] = d[j][i] = stretch([points[i], points[j]], false);
    const ord = shortestPath(d);
    if (ord.some((v, i) => v !== i)) orders = [points, ord.map((i) => points[i])];
  }
  let best: Found | null = null;
  for (const o of orders) {
    const f = search(o);
    if (!best || f.cost < best.cost - 0.5) best = f;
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

/** The cheapest way through all of them (open path, any ends) from a matrix of what each stretch costs: exact up to 11, then nearest neighbour and 2-opt. */
export function shortestPath(d: number[][]): number[] {
  const n = d.length;
  if (n <= 2) return d.map((_, i) => i);
  if (n <= 11) {
    const full = (1 << n) - 1;
    const dp = Array.from({ length: 1 << n }, () => new Array<number>(n).fill(Infinity));
    const from = Array.from({ length: 1 << n }, () => new Array<number>(n).fill(-1));
    for (let i = 0; i < n; i++) dp[1 << i][i] = 0;
    for (let mask = 1; mask <= full; mask++)
      for (let last = 0; last < n; last++) {
        const cur = dp[mask][last];
        if (!(mask & (1 << last)) || cur === Infinity) continue;
        for (let nx = 0; nx < n; nx++) {
          if (mask & (1 << nx)) continue;
          const m = mask | (1 << nx);
          const v = cur + d[last][nx];
          if (v < dp[m][nx]) {
            dp[m][nx] = v;
            from[m][nx] = last;
          }
        }
      }
    let end = 0;
    for (let i = 1; i < n; i++) if (dp[full][i] < dp[full][end]) end = i;
    const out: number[] = [];
    let mask = full;
    for (let cur = end; cur >= 0; ) {
      out.push(cur);
      const prev = from[mask][cur];
      mask &= ~(1 << cur);
      cur = prev;
    }
    return out.reverse();
  }
  const len = (p: number[]) => p.reduce((a, v, i) => (i ? a + d[p[i - 1]][v] : a), 0);
  let best: number[] = [];
  for (let s = 0; s < n; s++) {
    const p = [s];
    const left = new Set(d.map((_, i) => i).filter((i) => i !== s));
    while (left.size) {
      const last = p[p.length - 1];
      let nx = -1;
      for (const j of left) if (nx < 0 || d[last][j] < d[last][nx]) nx = j;
      p.push(nx);
      left.delete(nx);
    }
    for (let improved = true; improved; ) {
      improved = false;
      for (let i = 0; i < n - 1; i++)
        for (let j = i + 1; j < n; j++) {
          const q = [...p.slice(0, i), ...p.slice(i, j + 1).reverse(), ...p.slice(j + 1)];
          if (len(q) < len(p) - 1e-6) {
            p.splice(0, n, ...q);
            improved = true;
          }
        }
    }
    if (!best.length || len(p) < len(best)) best = p;
  }
  return best;
}

/**
 * The connection point of the panel (top or bottom) a cable is shortest to, for circuits whose entry is not set by hand: each is
 * tried with its best route, the cheaper one wins (the usual one for its kind when they are about the same). Returns true when the
 * entry changed.
 */
export function chooseEntry(plan: FloorPlan, project: RouteProject, c: FloorCircuit): { changed: boolean; result: OptimizeResult } | null {
  if (!c.panel || circuitHub(plan, c) || (c.entry && !c.entryAuto)) return null;
  const usual = circuitEntry(plan, { ...c, entry: undefined });
  const other = usual === 'top' ? 'bottom' : 'top';
  const trial = (entry: 'top' | 'bottom') => {
    const t: FloorCircuit = structuredClone(c);
    t.entry = entry;
    const result = optimizeCircuit(plan, project, t);
    return { t, result, cost: result.changed ? result.after : result.before };
  };
  const u = trial(usual);
  const o = trial(other);
  const win = o.cost < u.cost * 0.97 ? o : u; // the usual one unless the other is clearly shorter
  const changed = win.t.entry !== c.entry;
  // take over the entry and the route found with it
  c.entry = win.t.entry;
  c.entryAuto = true;
  c.nodes = win.t.nodes;
  c.run = win.t.run;
  c.bends = win.t.bends;
  c.feed = win.t.feed;
  return { changed, result: win.result };
}

/** Optimize every circuit of a plan that has outlets (or only the given ones). Returns the saving in metres. */
export function optimizePlan(plan: FloorPlan, project: RouteProject, ids?: string[]): { circuits: number; savedM: number; entries: number; routed: number } {
  let circuits = 0;
  let saved = 0;
  let entries = 0;
  // linked circuits get their route now
  let routedNow = 0;
  for (const c of plan.circuits) {
    if (c.routed === false && !c.legs && (!ids || ids.includes(c.id))) {
      delete c.routed;
      routedNow++;
    }
  }
  // twice round: what a circuit crosses depends on how the others run
  for (let pass = 0; pass < 2; pass++) {
    for (const c of plan.circuits) {
      if ((ids && !ids.includes(c.id)) || c.legs || c.routed === false) continue; // routed inside the building: not moved; a link waits for its route
      const ch = pass === 0 ? chooseEntry(plan, project, c) : null;
      if (ch?.changed) entries++;
      const r = ch ? ch.result : optimizeCircuit(plan, project, c);
      if (r.changed && pass === 0) circuits++;
      if (pass === 0) saved += Math.max(0, r.before - r.after);
    }
  }
  return { circuits: circuits + routedNow, savedM: saved / 1000, entries, routed: routedNow };
}
