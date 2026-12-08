// The search for a route: A* over the lattice with a cost for length, for every bend, for changing from wall to floor or ceiling, for
// crossing a wall under the floor and for lying on a route that is already there. A drain may only go down or along (never up), so it
// cannot rise in a wall, enter a wall from the floor or go into the ceiling; it may also bend at 45 degrees, which it prefers to 90.
import { GRID, decode, nodePos, wallNode, floorNode, ceilingNode, type Lattice } from './lattice';

export interface SearchOptions {
  /** Waste: only down or along, never up and over. */
  gravity: boolean;
  /** 45 degree moves in a layer (waste). */
  diag: boolean;
  /** The ceiling void may not be used (pipes). */
  noCeiling: boolean;
  /** Cost of a bend of 90 and of 45 degrees, mm of route. */
  bend90: number;
  bend45: number;
  /** Cost multiplier of a mm in the floor, the walls and the ceiling. */
  mulF: number;
  mulW: number;
  mulC: number;
  /** Walls thinner than this (mm) cannot be used: the pipe would show on their faces. */
  minWall?: number;
  /** Extra cost of a node: a route there already (crossing, or sharing a trunk). */
  occupied?: (node: number) => number;
}

const DIRS: [number, number][] = [[1, 0], [-1, 0], [0, 1], [0, -1], [1, 1], [1, -1], [-1, 1], [-1, -1]];
const TRANS = 250;
/** Cells (GRID each) of floor around a terminal that are free even in a keep-out zone. */
const FREE_R = 5;
const WALL_UNDER = 600;
/** Height up to which a drain may still rise (the connections of fixtures at floor level), mm. */
const FLOOR_LEVEL = 200;

class Heap {
  private a: [number, number][] = [];
  get size() {
    return this.a.length;
  }
  push(c: number, k: number) {
    const a = this.a;
    a.push([c, k]);
    let i = a.length - 1;
    while (i > 0) {
      const p = (i - 1) >> 1;
      if (a[p][0] <= a[i][0]) break;
      [a[p], a[i]] = [a[i], a[p]];
      i = p;
    }
  }
  pop(): [number, number] {
    const a = this.a;
    const top = a[0];
    const last = a.pop()!;
    if (a.length) {
      a[0] = last;
      let i = 0;
      for (;;) {
        const l = 2 * i + 1;
        const r = l + 1;
        let m = i;
        if (l < a.length && a[l][0] < a[m][0]) m = l;
        if (r < a.length && a[r][0] < a[m][0]) m = r;
        if (m === i) break;
        [a[m], a[i]] = [a[i], a[m]];
        i = m;
      }
    }
    return top;
  }
}

/** The cheapest path of nodes from `start` to `goal`, or null. */
export function findPath(L: Lattice, start: number, goal: number, o: SearchOptions): number[] | null {
  if (start === goal) return [start];
  const NS = 9;
  const dist = new Float32Array(L.total * NS).fill(Infinity);
  const prev = new Int32Array(L.total * NS).fill(-1);
  const gp = nodePos(L, goal);
  const h = (n: number) => {
    const p = nodePos(L, n);
    return Math.hypot(p.x - gp.x, p.y - gp.y, p.h - gp.h);
  };
  // a terminal inside a keep-out zone (a socket on a heated floor, a panel in a no-go area) may leave it: the floor around the two ends is free
  const free = new Set<number>([start, goal]);
  for (const n of [start, goal]) {
    const d = decode(L, n);
    if (d.layer === 'w') continue;
    const nodeAt = d.layer === 'f' ? floorNode : ceilingNode;
    for (let dy = -FREE_R; dy <= FREE_R; dy++) for (let dx = -FREE_R; dx <= FREE_R; dx++) {
      const x = d.ix + dx;
      const y = d.iy + dy;
      if (x >= 0 && y >= 0 && x < L.W && y < L.H) free.add(nodeAt(L, x, y));
    }
  }
  const blocked = (n: number) => !!L.blocked[n] && !free.has(n);
  const heap = new Heap();
  const s0 = start * NS + 8;
  dist[s0] = 0;
  heap.push(h(start), s0);
  const nF = L.W * L.H;
  let guard = 0;
  const relax = (from: number, to: number, nd: number, cost: number, fromState: number) => {
    const ts = to * NS + nd;
    const total = dist[fromState] + cost;
    if (total < dist[ts]) {
      dist[ts] = total;
      prev[ts] = fromState;
      heap.push(total + h(to), ts);
    }
    void from;
  };
  const turn = (d: number, nd: number): number => {
    if (d === 8 || d === nd) return 0;
    const a = DIRS[d];
    const b = DIRS[nd];
    const dot = (a[0] * b[0] + a[1] * b[1]) / (Math.hypot(a[0], a[1]) * Math.hypot(b[0], b[1]));
    if (dot > 0.99) return 0;
    if (dot > 0.7) return o.bend45;
    if (dot > -0.1) return o.bend90;
    return -1; // a reversal: not allowed
  };
  while (heap.size && guard++ < 3_000_000) {
    const [, state] = heap.pop();
    const node = Math.floor(state / NS);
    const d = state % NS;
    if (node === goal) {
      const out: number[] = [];
      for (let s = state; s >= 0; s = prev[s]) out.push(Math.floor(s / NS));
      return out.reverse();
    }
    const here = dist[state];
    void here;
    const dec = decode(L, node);
    if (dec.layer === 'w') {
      const g = dec.g;
      if (o.minWall && g.wall.thicknessMm < o.minWall) continue;
      for (let nd = 0; nd < (o.diag ? 8 : 4); nd++) {
        const [dc, dr] = DIRS[nd];
        const c = dec.col + dc;
        const r = dec.row + dr;
        // a drain only falls, but the connection of a fixture at floor level may lie a hand's breadth above the floor (up to 200 mm)
        if (o.gravity && dr > 0 && g.base + r * GRID > FLOOR_LEVEL) continue;
        if (c < 0 || r < 0 || c >= g.cols || r >= g.rows) continue;
        const to = wallNode(g, c, r);
        if (blocked(to)) continue;
        const t = turn(d, nd);
        if (t < 0) continue;
        relax(node, to, nd, GRID * (dc && dr ? Math.SQRT2 : 1) * o.mulW + t + (o.occupied?.(to) ?? 0), state);
      }
    } else {
      if (dec.layer === 'c' && o.noCeiling) continue;
      const W = L.W;
      const H = L.H;
      for (let nd = 0; nd < (o.diag ? 8 : 4); nd++) {
        const [dx, dy] = DIRS[nd];
        const x = dec.ix + dx;
        const y = dec.iy + dy;
        if (x < 0 || y < 0 || x >= W || y >= H) continue;
        const to = dec.layer === 'f' ? floorNode(L, x, y) : ceilingNode(L, x, y);
        if (blocked(to)) continue;
        const t = turn(d, nd);
        if (t < 0) continue;
        const under = L.underWall[y * W + x] ? WALL_UNDER : 0;
        relax(node, to, nd, GRID * (dx && dy ? Math.SQRT2 : 1) * (dec.layer === 'f' ? o.mulF : o.mulC) + t + under + (o.occupied?.(to) ?? 0), state);
      }
    }
    for (const l of L.links.get(node) ?? []) {
      if (blocked(l.to)) continue;
      if (o.minWall && l.to >= 2 * nF && (decode(L, l.to) as { g: { wall: { thicknessMm: number } } }).g.wall.thicknessMm < o.minWall) continue;
      const toF = l.to < nF;
      const toC = !toF && l.to < 2 * nF;
      const fromF = node < nF;
      const fromC = !fromF && node < 2 * nF;
      if (o.noCeiling && (toC || fromC)) continue;
      // a drain never goes up: not from the floor into a wall, not from a wall into the ceiling
      // (a drain may come up out of the floor into a wall only at the very bottom of it: a connection at floor level)
      if (o.gravity && ((fromF && !toF && !toC && nodePos(L, l.to).h > 150) || (!fromF && !fromC && toC))) continue;
      const layerChange = toF !== fromF || toC !== fromC;
      relax(node, l.to, 8, l.cost + (layerChange ? TRANS : 0) + (o.occupied?.(l.to) ?? 0), state);
    }
  }
  return null;
}
