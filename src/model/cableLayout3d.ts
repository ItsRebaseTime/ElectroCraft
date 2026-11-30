// The cables of a floor plan in 3D drawn like in 2D (cableLayout.ts): cables of different chains that lie on top of each other take
// lanes side by side on their surface, and where one crosses another it arches over it. Drawing only; lengths are the real routes.
import { toWorld } from './floor3d';
import { planBounds } from './floor3d';
import { CLEARANCE, nearestFace, type Vec3 } from './route3d';
import type { FloorPlan } from './types';
import { ceilingHeight } from './walls';

export interface Cable3D {
  group: string;
  pts: Vec3[];
}

/** Space between neighbouring cables (centre to centre) and the arch of a hop, mm. */
export const LANE_GAP_3D = 20;
export const HOP_HALF_WIDTH = 30;
export const HOP_HEIGHT = 22;

const EPS = 0.5;
const AXES = ['x', 'y', 'z'] as const;
type Axis = 0 | 1 | 2;
const get = (p: Vec3, a: Axis) => p[AXES[a]];

function simplify(pts: Vec3[]): Vec3[] {
  const out: Vec3[] = [];
  for (const p of pts) {
    const l = out[out.length - 1];
    if (l && Math.abs(l.x - p.x) < EPS && Math.abs(l.y - p.y) < EPS && Math.abs(l.z - p.z) < EPS) continue;
    out.push({ ...p });
  }
  return out;
}

/** The axis a stretch runs along, when it runs along exactly one. */
function axisOf(a: Vec3, b: Vec3): Axis | null {
  const d = ([0, 1, 2] as Axis[]).filter((i) => Math.abs(get(a, i) - get(b, i)) > EPS);
  return d.length === 1 ? d[0] : null;
}

interface Seg {
  line: number;
  i: number;
  axis: Axis;
  /** The axis its lane moves it along (across the surface it lies on). */
  across: Axis;
  lo: number;
  hi: number;
}

const apart = (a: { line: number; i: number }, b: { line: number; i: number }) => a.line !== b.line || Math.abs(a.i - b.i) > 1;

export function layoutCables3D(plan: FloorPlan, cables: Cable3D[], gap = LANE_GAP_3D): Vec3[][] {
  const ceil = ceilingHeight(plan);
  const lines = cables.map((c) => simplify(c.pts));
  const segs: Seg[] = [];
  lines.forEach((pts, line) => {
    for (let i = 0; i + 1 < pts.length; i++) {
      const axis = axisOf(pts[i], pts[i + 1]);
      if (axis === null) continue;
      const mid = { x: (pts[i].x + pts[i + 1].x) / 2, y: (pts[i].y + pts[i + 1].y) / 2, z: (pts[i].z + pts[i + 1].z) / 2 };
      let across: Axis;
      if (axis === 1) {
        // up a wall: across it, along the wall
        const near = nearestFace(plan, { x: mid.x, z: mid.z }, 60);
        across = near && Math.abs(near.face.n.x) > Math.abs(near.face.n.z) ? 2 : 0;
      } else if (mid.y <= CLEARANCE + 1 || mid.y >= ceil - CLEARANCE - 1) across = axis === 0 ? 2 : 0; // on the floor or the ceiling
      else across = 1; // along a wall: up and down
      const [p, q] = [get(pts[i], axis), get(pts[i + 1], axis)];
      segs.push({ line, i, axis, across, lo: Math.min(p, q), hi: Math.max(p, q) });
    }
  });
  const shift = lines.map((pts) => pts.slice(0, -1).map(() => 0));
  const acrossOf = lines.map((pts) => pts.slice(0, -1).map(() => 1 as Axis));
  for (const s of segs) acrossOf[s.line][s.i] = s.across;

  const near = (a: Seg, b: Seg) => {
    const [pa, pb] = [lines[a.line][a.i], lines[b.line][b.i]];
    return ([0, 1, 2] as Axis[]).every((ax) => ax === a.axis || Math.abs(get(pa, ax) - get(pb, ax)) < gap * 0.6);
  };
  const conflict = (a: Seg, b: Seg) => a.axis === b.axis && a.across === b.across && apart(a, b) && near(a, b) && Math.min(a.hi, b.hi) - Math.max(a.lo, b.lo) > 5;
  const parent = segs.map((_, i) => i);
  const find = (i: number): number => (parent[i] === i ? i : (parent[i] = find(parent[i])));
  for (let i = 0; i < segs.length; i++) for (let j = i + 1; j < segs.length; j++) if (conflict(segs[i], segs[j])) parent[find(i)] = find(j);
  const comps = new Map<number, number[]>();
  segs.forEach((_, i) => comps.set(find(i), [...(comps.get(find(i)) ?? []), i]));
  for (const members of comps.values()) {
    if (members.length < 2) continue;
    const ordered = [...members].sort((x, y) => segs[x].lo - segs[y].lo || segs[x].line - segs[y].line);
    const lane = new Map<number, number>();
    for (const m of ordered) {
      const taken = new Set<number>();
      for (const o of ordered) if (lane.has(o) && conflict(segs[m], segs[o])) taken.add(lane.get(o)!);
      let l = 0;
      while (taken.has(l)) l++;
      lane.set(m, l);
    }
    const lanes = Math.max(...lane.values()) + 1;
    if (lanes < 2) continue;
    const at = (m: number) => get(lines[segs[m].line][segs[m].i], segs[m].across);
    const mean = members.reduce((a, m) => a + at(m), 0) / members.length;
    for (const m of members) shift[segs[m].line][segs[m].i] = mean + (lane.get(m)! - (lanes - 1) / 2) * gap - at(m);
  }

  // apply: inner vertices move with both stretches; the ends stay (outlet, panel) and get a small jog
  const moved: Vec3[][] = lines.map((pts, li) => {
    const add = (p: Vec3, ax: Axis, v: number): Vec3 => ({ ...p, [AXES[ax]]: get(p, ax) + v });
    const out: Vec3[] = [];
    pts.forEach((p, j) => {
      const prev = j > 0 ? shift[li][j - 1] : 0;
      const next = j < pts.length - 1 ? shift[li][j] : 0;
      if (j === 0) {
        out.push({ ...p });
        if (next) out.push(add(p, acrossOf[li][0], next));
      } else if (j === pts.length - 1) {
        if (prev) out.push(add(p, acrossOf[li][j - 1], prev));
        out.push({ ...p });
      } else {
        let q = p;
        if (prev) q = add(q, acrossOf[li][j - 1], prev);
        if (next) q = add(q, acrossOf[li][j], next);
        out.push(q);
      }
    });
    return simplify(out);
  });

  // where one cable crosses another (in line with it across the surface), it arches over
  const b = planBounds(plan);
  const centre = toWorld(plan, { x: 0, y: 0 });
  const mid = { x: (b.x0 + b.x1) / 2, y: 0, z: (b.z0 + b.z1) / 2 };
  void centre;
  const rank: Record<number, number> = { 0: 0, 2: 1, 1: 2 };
  const hops: { at: number; base: Vec3; dir: number; normal: Axis; sign: number }[][][] = moved.map((pts) => pts.slice(0, -1).map(() => []));
  const all: { line: number; i: number; axis: Axis }[] = [];
  moved.forEach((pts, line) => {
    for (let i = 0; i + 1 < pts.length; i++) {
      const axis = axisOf(pts[i], pts[i + 1]);
      if (axis !== null) all.push({ line, i, axis });
    }
  });
  for (const s1 of all) {
    for (const s2 of all) {
      if (s1.axis === s2.axis || rank[s1.axis] > rank[s2.axis] || !apart(s1, s2)) continue;
      const [a1, b1] = [moved[s1.line][s1.i], moved[s1.line][s1.i + 1]];
      const [a2, b2] = [moved[s2.line][s2.i], moved[s2.line][s2.i + 1]];
      const n = (3 - s1.axis - s2.axis) as Axis;
      const t = get(a2, s1.axis); // where the other one crosses along the first
      const u = get(a1, s2.axis); // and where the first crosses along the other
      const m = HOP_HALF_WIDTH + 5;
      const [l1, h1] = [Math.min(get(a1, s1.axis), get(b1, s1.axis)), Math.max(get(a1, s1.axis), get(b1, s1.axis))];
      const [l2, h2] = [Math.min(get(a2, s2.axis), get(b2, s2.axis)), Math.max(get(a2, s2.axis), get(b2, s2.axis))];
      if (!(t > l1 + m && t < h1 - m && u > l2 + m && u < h2 - m)) continue;
      if (Math.abs(get(a1, n) - get(a2, n)) > 14) continue;
      const base = { ...a1, [AXES[s1.axis]]: t } as Vec3;
      const sign = n === 1 ? (a1.y < ceil / 2 ? 1 : -1) : (get(mid, n) - get(base, n) >= 0 ? 1 : -1);
      hops[s1.line][s1.i].push({ at: t, base, dir: get(b1, s1.axis) >= get(a1, s1.axis) ? 1 : -1, normal: n, sign });
    }
  }
  return moved.map((pts, li) => {
    const out: Vec3[] = [];
    pts.forEach((p, j) => {
      out.push(p);
      const list = (hops[li][j] ?? []).sort((a, c) => a.dir * (a.at - c.at));
      let lastAt = -Infinity * (list[0]?.dir ?? 1);
      for (const h of list) {
        if (Math.abs(h.at - lastAt) < 2 * HOP_HALF_WIDTH + 2) continue;
        lastAt = h.at;
        const ax = AXES[pts[j] && axisOf(pts[j], pts[j + 1]) !== null ? (axisOf(pts[j], pts[j + 1]) as Axis) : 0];
        const at = (d: number, up: number) => ({ ...h.base, [ax]: h.at + h.dir * d, [AXES[h.normal]]: get(h.base, h.normal) + h.sign * up }) as Vec3;
        out.push(at(-HOP_HALF_WIDTH, 0), at(-HOP_HALF_WIDTH * 0.6, HOP_HEIGHT * 0.75), at(0, HOP_HEIGHT), at(HOP_HALF_WIDTH * 0.6, HOP_HEIGHT * 0.75), at(HOP_HALF_WIDTH, 0));
      }
    });
    return out;
  });
}
