// The pipe router: pipes that are only linked (a straight dashed line between their ends) get a route of right angles. A search on a
// grid of the plan: a step costs its length, a bend, a wall crossed and a free-standing run cost extra, and running along a pipe of the
// same service that is already routed is cheap, so branches gather along their trunk.
import { orthogonal } from './floor';
import { endPosition, plumbingOf } from './plumbing';
import { flatWalls } from './walls';
import type { FloorPlan, PlumbPipe, Vec } from './types';

const STEP = 10;
const BEND = 5;
const WALL = 40;
const SHARE = 0.45;
/** Cost of crossing another pipe (the one that hops over it), and of crossing a drain, which never hops. */
const CROSS = 25;
const CROSS_WASTE = 30;

const cross = (a: Vec, b: Vec, c: Vec, d: Vec) => {
  const o = (p: Vec, q: Vec, r: Vec) => Math.sign((q.x - p.x) * (r.y - p.y) - (q.y - p.y) * (r.x - p.x));
  return o(a, b, c) !== o(a, b, d) && o(c, d, a) !== o(c, d, b);
};

/** A route of right angles from `a` to `b` on the plan: the corners between them. */
export function routePipePath(plan: FloorPlan, p: PlumbPipe, a: Vec, b: Vec): Vec[] {
  const w = Math.ceil((plan.w || 1600) / STEP) + 1;
  const h = Math.ceil((plan.h || 1000) / STEP) + 1;
  const cell = (v: Vec) => ({ x: Math.max(0, Math.min(w - 1, Math.round(v.x / STEP))), y: Math.max(0, Math.min(h - 1, Math.round(v.y / STEP))) });
  const walls = flatWalls(plan).map((q) => [{ x: q.x1, y: q.y1 }, { x: q.x2, y: q.y2 }] as const);
  // cells of the pipes that already have a route, with the way they run there (1 = along x, 2 = along y) and their service
  const occ = new Map<number, { mask: number; same: number; waste: number; other: number }>();
  for (const q of plumbingOf(plan).pipes) {
    if (q.id === p.id || q.routed === false) continue;
    const pts = [endPosition(plan, q.a, q.service), ...(q.bends ?? []), endPosition(plan, q.b, q.service)].filter((v): v is Vec => !!v);
    for (let i = 1; i < pts.length; i++) {
      const dx = pts[i].x - pts[i - 1].x;
      const dy = pts[i].y - pts[i - 1].y;
      const bit = Math.abs(dx) >= Math.abs(dy) ? 1 : 2;
      const n = Math.max(1, Math.round(Math.hypot(dx, dy) / STEP));
      for (let k = 0; k <= n; k++) {
        const c = cell({ x: pts[i - 1].x + (dx * k) / n, y: pts[i - 1].y + (dy * k) / n });
        const o = occ.get(c.y * w + c.x) ?? { mask: 0, same: 0, waste: 0, other: 0 };
        // `same`: the way the pipes of this pipe's service run there; `waste`: the drains; `other`: the rest
        if (q.service === p.service) o.same |= bit;
        if (q.service === 'waste') o.waste |= bit;
        else o.other |= bit;
        o.mask |= bit;
        occ.set(c.y * w + c.x, o);
      }
    }
  }
  const s = cell(a);
  const t = cell(b);
  const DIRS = [[1, 0], [-1, 0], [0, 1], [0, -1]];
  const key = (x: number, y: number, d: number) => (y * w + x) * 5 + d;
  const dist = new Map<number, number>();
  const prev = new Map<number, number>();
  // a small binary heap
  const heap: [number, number][] = [];
  const push = (c: number, k: number) => {
    heap.push([c, k]);
    let i = heap.length - 1;
    while (i > 0) {
      const par = (i - 1) >> 1;
      if (heap[par][0] <= heap[i][0]) break;
      [heap[par], heap[i]] = [heap[i], heap[par]];
      i = par;
    }
  };
  const pop = () => {
    const top = heap[0];
    const last = heap.pop()!;
    if (heap.length) {
      heap[0] = last;
      let i = 0;
      for (;;) {
        const l = 2 * i + 1;
        const r = l + 1;
        let m = i;
        if (l < heap.length && heap[l][0] < heap[m][0]) m = l;
        if (r < heap.length && heap[r][0] < heap[m][0]) m = r;
        if (m === i) break;
        [heap[m], heap[i]] = [heap[i], heap[m]];
        i = m;
      }
    }
    return top;
  };
  const start = key(s.x, s.y, 4);
  dist.set(start, 0);
  push(0, start);
  let goal = -1;
  let guard = 0;
  while (heap.length && guard++ < 400_000) {
    const [c, k] = pop();
    if (c > (dist.get(k) ?? Infinity)) continue;
    const d = k % 5;
    const cellIdx = (k - d) / 5;
    const x = cellIdx % w;
    const y = (cellIdx - x) / w;
    if (x === t.x && y === t.y) {
      goal = k;
      break;
    }
    for (let nd = 0; nd < 4; nd++) {
      const nx = x + DIRS[nd][0];
      const ny = y + DIRS[nd][1];
      if (nx < 0 || ny < 0 || nx >= w || ny >= h) continue;
      const bit = nd < 2 ? 1 : 2;
      const o = occ.get(ny * w + nx);
      let cost = STEP;
      if (o && !(nx === t.x && ny === t.y)) {
        if (o.same & bit) cost = STEP * SHARE; // along a pipe of its own service: branches gather along their trunk
        else if (p.service === 'waste' && o.waste && !(o.waste & bit)) continue; // a drain never crosses a drain: gravity, it cannot go over
        else if (o.mask & (3 & ~bit)) cost += p.service !== 'waste' && o.waste ? CROSS_WASTE : CROSS; // a crossing: this one hops over
        else if (o.mask & bit) cost += STEP * 0.5; // on top of another pipe: keep the pipes apart
      }
      if (d !== 4 && d !== nd) cost += BEND * STEP * 0.2;
      const p0 = { x: x * STEP, y: y * STEP };
      const p1 = { x: nx * STEP, y: ny * STEP };
      for (const [c0, c1] of walls) if (cross(p0, p1, c0, c1)) cost += WALL;
      const nk = key(nx, ny, nd);
      const total = c + cost;
      if (total < (dist.get(nk) ?? Infinity)) {
        dist.set(nk, total);
        prev.set(nk, k);
        push(total, nk);
      }
    }
  }
  if (goal < 0) return [];
  const cells: Vec[] = [];
  for (let k: number | undefined = goal; k !== undefined; k = prev.get(k)) {
    const idx = (k - (k % 5)) / 5;
    cells.push({ x: (idx % w) * STEP, y: ((idx - (idx % w)) / w) * STEP });
  }
  cells.reverse();
  // the exact ends, right angles between them, straight runs merged into one segment
  const full = orthogonal([a, ...cells, b]);
  const out: Vec[] = [full[0]];
  for (let i = 1; i < full.length - 1; i++) {
    const p0 = out[out.length - 1];
    const p1 = full[i];
    const p2 = full[i + 1];
    const straight = (p0.x === p1.x && p1.x === p2.x) || (p0.y === p1.y && p1.y === p2.y);
    if (!straight) out.push(p1);
  }
  out.push(full[full.length - 1]);
  return out.slice(1, -1).map((v) => ({ x: Math.round(v.x * 100) / 100, y: Math.round(v.y * 100) / 100 }));
}

/**
 * Route every linked pipe of a plan (or the given ones). The drains go first, the ones to a waste exit and the biggest before the rest:
 * they are fed by gravity and can neither go up and over nor be crossed over by a drain, so they take the straight ways and the
 * supply pipes (which can hop over them) route round what is left. Returns how many were routed.
 */
export function routePlanPipes(plan: FloorPlan, ids?: string[]): number {
  const pl = plan.plumbing;
  if (!pl) return 0;
  const todo = pl.pipes.filter((p) => p.routed === false && (!ids || ids.includes(p.id)));
  const rank = (p: PlumbPipe) => (p.service === 'waste' ? 0 : 'marker' in p.a || 'marker' in p.b ? 1 : 2);
  todo.sort((x, y) => rank(x) - rank(y) || (x.service === 'waste' ? y.dn - x.dn : 0));
  for (const p of todo) {
    const a = endPosition(plan, p.a, p.service);
    const b = endPosition(plan, p.b, p.service);
    delete p.routed;
    if (!a || !b) continue;
    const bends = routePipePath(plan, p, a, b);
    if (bends.length) p.bends = bends;
    else delete p.bends;
  }
  return todo.length;
}
