// Cables of a floor plan in 3D (millimetres; x, height y, z = the plan's y). A cable follows the faces of the walls: it climbs
// from an outlet along the wall to its run (at the height of its layer, or the height of its outlets), snaps onto the wall
// face where it passes one, and goes around doors and windows (over the lintel, under the sill, or beside them) with the fewest
// bends it can. Where it goes from one wall to another it crosses straight (through the wall) and the crossings are counted.
import { circuitEntry, circuitLayer, circuitPaths, mainMarkerOf, markerPort, circuitPoints, circuitTopology, floorKind, mediumInfo, pointCountFor } from './floor';
import { layerElevation, toWorld } from './floor3d';
import { enclosureRect } from './geometry';
import { segsTo3D } from './routing/autoroute';
import type { FloorCircuit, FloorPlan, FloorWall, Project, RouteSeg, Vec } from './types';
import { inPolygon, slabOpenings } from './stairs';
import { ceilingHeight, flatOpenings, wallLengthMm, flatWalls } from './walls';

export interface Vec3 {
  x: number;
  y: number;
  z: number;
}

/** A cable sits this far off the wall surface. */
export const CLEARANCE = 12;
/** Space kept free around a door or window. */
export const OPENING_MARGIN = 80;
/** Spacing of the routing grid on a wall face. */
export const GRID = 100;
/** Bend penalty in mm of cable: a bend is worth this much extra length. */
export const BEND_COST = 150;

/** What the router needs of a project: the panels, and the plans of the building when there are stair openings to keep out of. */
export type RouteProject = Pick<Project, 'panels'> & Partial<Pick<Project, 'floorPlans'>>;

const dist3 = (a: Vec3, b: Vec3) => Math.hypot(a.x - b.x, a.y - b.y, a.z - b.z);

// ---------------------------------------------------------------- heights

/** Height of an outlet above the floor (mm): its own, else the height of its layer, else the usual one of its kind. */
export function pointHeightMm(plan: FloorPlan, p: { kind: string; layer?: string; heightMm?: number }): number {
  if (typeof p.heightMm === 'number') return p.heightMm;
  const le = layerElevation(plan, plan.layers.find((l) => l.id === p.layer));
  if (le > 0) return le;
  const k = floorKind(p.kind).height;
  return k === 'ceiling' ? ceilingHeight(plan) : k;
}

/** Bottom of the enclosure of a panel marker above the floor (mm). */
export function markerBottomMm(plan: FloorPlan, markerId: string): number {
  const mk = plan.panels.find((m) => m.id === markerId);
  const layer = plan.layers.find((l) => l.id === mk?.layer) ?? plan.layers.find((l) => l.id === 'walls') ?? plan.layers[0];
  return layerElevation(plan, layer) + (mk?.heightMm ?? 1000);
}

/** Top of the enclosure of a panel marker above the floor (mm). */
export function markerTopMm(plan: FloorPlan, project: RouteProject, markerId: string): number {
  const mk = plan.panels.find((m) => m.id === markerId);
  const panel = mk && project.panels.find((p) => p.id === mk.panelId);
  if (!mk || !panel) return 1500;
  const layer = plan.layers.find((l) => l.id === mk.layer) ?? plan.layers.find((l) => l.id === 'walls') ?? plan.layers[0];
  return layerElevation(plan, layer) + (mk.heightMm ?? 1000) + enclosureRect(panel).h;
}

// ---------------------------------------------------------------- wall faces

export interface Face {
  wall: FloorWall;
  /** Which side of the wall (+1 = left of its direction in the plan). */
  side: 1 | -1;
  a: { x: number; z: number };
  u: { x: number; z: number };
  n: { x: number; z: number };
  len: number;
  off: number;
}

export function faceFrame(plan: FloorPlan, wall: FloorWall, side: 1 | -1): Face {
  const a = toWorld(plan, { x: wall.x1, y: wall.y1 });
  const b = toWorld(plan, { x: wall.x2, y: wall.y2 });
  const len = Math.hypot(b.x - a.x, b.z - a.z) || 1;
  const u = { x: (b.x - a.x) / len, z: (b.z - a.z) / len };
  return { wall, side, a, u, n: { x: -u.z * side, z: u.x * side }, len, off: wall.thicknessMm / 2 + CLEARANCE };
}

/** A point of a wall face: s mm along the wall, y above the floor. */
export const facePoint = (f: Face, s: number, y: number): Vec3 => ({ x: f.a.x + f.u.x * s + f.n.x * f.off, y, z: f.a.z + f.u.z * s + f.n.z * f.off });

/** The wall face nearest to a point (world mm), when it is within `tol` of the wall's surface. */
export function nearestFace(plan: FloorPlan, p: { x: number; z: number }, tol: number): { face: Face; s: number; dist: number } | null {
  let best: { face: Face; s: number; dist: number } | null = null;
  for (const w of flatWalls(plan)) {
    const f = faceFrame(plan, w, 1);
    if (f.len < 1) continue;
    const s = Math.min(f.len, Math.max(0, (p.x - f.a.x) * f.u.x + (p.z - f.a.z) * f.u.z));
    const px = f.a.x + f.u.x * s;
    const pz = f.a.z + f.u.z * s;
    const d = Math.hypot(p.x - px, p.z - pz);
    const surface = d - w.thicknessMm / 2;
    if (surface <= tol && (!best || d < best.dist)) {
      const side: 1 | -1 = (p.x - px) * f.n.x + (p.z - pz) * f.n.z >= 0 ? 1 : -1;
      best = { face: side === 1 ? f : faceFrame(plan, w, -1), s, dist: d };
    }
  }
  return best;
}

/** The face of the first wall the straight line from `p` towards `towards` meets (the wall the cable of an outlet in the middle of a room leaves along), else the nearest face. */
export function faceAhead(plan: FloorPlan, p: { x: number; z: number }, towards: { x: number; z: number } | undefined): { face: Face; s: number; dist: number } | null {
  const dx = towards ? towards.x - p.x : 0;
  const dz = towards ? towards.z - p.z : 0;
  const len = Math.hypot(dx, dz);
  if (len > 1) {
    const d = { x: dx / len, z: dz / len };
    let bestT = Infinity;
    for (const w of flatWalls(plan)) {
      const f = faceFrame(plan, w, 1);
      if (f.len < 1) continue;
      const den = d.x * f.u.z - d.z * f.u.x;
      if (Math.abs(den) < 1e-9) continue;
      const t = ((f.a.x - p.x) * f.u.z - (f.a.z - p.z) * f.u.x) / den;
      const u = ((f.a.x - p.x) * d.z - (f.a.z - p.z) * d.x) / den;
      if (t > 1 && u >= -1 && u <= -1 + f.len + 2 && t < bestT) bestT = t;
    }
    if (bestT < Infinity) {
      for (const w of flatWalls(plan)) {
        // the face on this side of the wall: the point just before the wall
        const q = { x: p.x + d.x * Math.max(0, bestT - w.thicknessMm / 2 - 20), z: p.z + d.z * Math.max(0, bestT - w.thicknessMm / 2 - 20) };
        const n = nearestFace(plan, q, 60);
        if (n && n.face.wall.id === w.id) return n;
      }
    }
  }
  return nearestFace(plan, p, 20000);
}

// ---------------------------------------------------------------- routing on one face

export interface Rect {
  s0: number;
  s1: number;
  y0: number;
  y1: number;
}

/** Doors and windows of a wall as keep-out rectangles (with a margin; a door reaches down to below the floor). */
export function faceObstacles(plan: FloorPlan, wall: FloorWall, margin = OPENING_MARGIN): Rect[] {
  const L = wallLengthMm(plan, wall);
  return flatOpenings(plan)
    .filter((o) => o.wallId === wall.id)
    .map((o) => ({
      s0: o.t * L - o.widthMm / 2 - margin,
      s1: o.t * L + o.widthMm / 2 + margin,
      y0: o.sillMm <= 0 ? -1e6 : o.sillMm - margin,
      y1: o.sillMm + o.heightMm + margin,
    }));
}

class Heap {
  private a: { k: number; v: number }[] = [];
  get size() {
    return this.a.length;
  }
  push(k: number, v: number) {
    const a = this.a;
    a.push({ k, v });
    let i = a.length - 1;
    while (i > 0) {
      const p = (i - 1) >> 1;
      if (a[p].k <= a[i].k) break;
      [a[p], a[i]] = [a[i], a[p]];
      i = p;
    }
  }
  pop(): { k: number; v: number } {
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
        if (l < a.length && a[l].k < a[m].k) m = l;
        if (r < a.length && a[r].k < a[m].k) m = r;
        if (m === i) break;
        [a[m], a[i]] = [a[i], a[m]];
        i = m;
      }
    }
    return top;
  }
}

const uniqueSorted = (v: number[]) => {
  const s = [...v].sort((x, y) => x - y);
  return s.filter((x, i) => i === 0 || Math.abs(x - s[i - 1]) > 0.01);
};

/**
 * The shortest route along a wall face between two points (s along the wall, y up, mm), with the fewest bends, that keeps out of
 * the rectangles. Moves are horizontal and vertical on a grid that includes the points and the rectangles' edges. Null when
 * a point is inside a keep-out area or there is no way.
 */
export function routeInFace(L: number, y0: number, y1: number, obstacles: Rect[], from: { s: number; y: number }, to: { s: number; y: number }, grid = GRID): { s: number; y: number }[] | null {
  const clampS = (s: number) => Math.min(L, Math.max(0, s));
  const clampY = (y: number) => Math.min(y1, Math.max(y0, y));
  const sx = [0, L, clampS(from.s), clampS(to.s)];
  for (let s = grid; s < L; s += grid) sx.push(s);
  const sy = [y0, y1, clampY(from.y), clampY(to.y)];
  for (let y = Math.ceil(y0 / grid) * grid; y < y1; y += grid) sy.push(y);
  for (const o of obstacles) {
    sx.push(clampS(o.s0), clampS(o.s1));
    sy.push(clampY(o.y0), clampY(o.y1));
  }
  const xs = uniqueSorted(sx);
  const ys = uniqueSorted(sy);
  const nx = xs.length;
  const ny = ys.length;
  const inside = (s: number, y: number) => obstacles.some((o) => s > o.s0 + 0.01 && s < o.s1 - 0.01 && y > o.y0 + 0.01 && y < o.y1 - 0.01);
  const blocked = new Uint8Array(nx * ny);
  for (let j = 0; j < ny; j++) for (let i = 0; i < nx; i++) blocked[j * nx + i] = inside(xs[i], ys[j]) ? 1 : 0;
  const find = (v: number, arr: number[]) => arr.findIndex((x) => Math.abs(x - v) < 0.02);
  const si = find(clampS(from.s), xs);
  const sj = find(clampY(from.y), ys);
  const ei = find(clampS(to.s), xs);
  const ej = find(clampY(to.y), ys);
  if (si < 0 || sj < 0 || ei < 0 || ej < 0 || blocked[sj * nx + si] || blocked[ej * nx + ei]) return null;
  // state = node * 5 + direction (4 = no direction yet)
  const DX = [1, -1, 0, 0];
  const DY = [0, 0, 1, -1];
  const cost = new Float64Array(nx * ny * 5).fill(Infinity);
  const prev = new Int32Array(nx * ny * 5).fill(-1);
  const heap = new Heap();
  const start = (sj * nx + si) * 5 + 4;
  cost[start] = 0;
  heap.push(0, start);
  let goal = -1;
  while (heap.size) {
    const { k, v } = heap.pop();
    if (k > cost[v]) continue;
    const node = Math.floor(v / 5);
    const dir = v % 5;
    const i = node % nx;
    const j = Math.floor(node / nx);
    if (i === ei && j === ej) {
      goal = v;
      break;
    }
    for (let d = 0; d < 4; d++) {
      const ni = i + DX[d];
      const nj = j + DY[d];
      if (ni < 0 || nj < 0 || ni >= nx || nj >= ny || blocked[nj * nx + ni]) continue;
      // an edge lying in a keep-out area (both ends on its boundary) is blocked too
      if (inside((xs[i] + xs[ni]) / 2, (ys[j] + ys[nj]) / 2)) continue;
      const step = Math.abs(xs[ni] - xs[i]) + Math.abs(ys[nj] - ys[j]);
      const c = k + step + (dir !== 4 && dir !== d ? BEND_COST : 0);
      const to2 = (nj * nx + ni) * 5 + d;
      if (c < cost[to2]) {
        cost[to2] = c;
        prev[to2] = v;
        heap.push(c, to2);
      }
    }
  }
  if (goal < 0) return null;
  const path: { s: number; y: number }[] = [];
  for (let v = goal; v >= 0; v = prev[v]) {
    const node = Math.floor(v / 5);
    path.push({ s: xs[node % nx], y: ys[Math.floor(node / nx)] });
  }
  path.reverse();
  // only the corners
  return path.filter((p, i) => i === 0 || i === path.length - 1 || (path[i - 1].s - p.s) * (p.y - path[i + 1].y) !== (p.s - path[i + 1].s) * (path[i - 1].y - p.y));
}

// ---------------------------------------------------------------- a cable

export interface CableRoute3D {
  pts: Vec3[];
  /** Length in mm. */
  length: number;
  /** Walls the cable goes through between faces. */
  crossings: number;
}

interface Waypoint {
  x: number;
  z: number;
  y: number;
  face?: { face: Face; s: number };
  /** A bend that follows a wall face with the rest of the run; it drops to the floor or ceiling when the wall is in the way. */
  bend?: true;
  /** Leave this waypoint at the same height (not down to the floor or up to the ceiling first). */
  hold?: true;
}

type XZ = { x: number; z: number };

/** Where the segment a-b meets the segment c-d: the fraction along each, or null. */
function meet(a: XZ, b: XZ, c: XZ, d: XZ): { t: number; u: number } | null {
  const rx = b.x - a.x;
  const rz = b.z - a.z;
  const sx = d.x - c.x;
  const sz = d.z - c.z;
  const den = rx * sz - rz * sx;
  if (Math.abs(den) < 1e-9) return null;
  const t = ((c.x - a.x) * sz - (c.z - a.z) * sx) / den;
  const u = ((c.x - a.x) * rz - (c.z - a.z) * rx) / den;
  return t >= 0 && t <= 1 && u >= 0 && u <= 1 ? { t, u } : null;
}

/** Space kept beside a door, window or opening where a cable may not pass through the wall, and round a stair hole. */
export const SPAN_MARGIN = 100;

/** Spans along a wall (mm from its start) that a cable may not cross: the doors, windows and openings with a margin, merged. */
export function blockedSpans(plan: FloorPlan, wall: FloorWall): [number, number][] {
  const L = wallLengthMm(plan, wall);
  const raw = flatOpenings(plan)
    .filter((o) => o.wallId === wall.id)
    .map((o): [number, number] => [o.t * L - o.widthMm / 2 - SPAN_MARGIN, o.t * L + o.widthMm / 2 + SPAN_MARGIN])
    .sort((x, y) => x[0] - y[0]);
  const out: [number, number][] = [];
  for (const r of raw) {
    const last = out[out.length - 1];
    if (last && r[0] <= last[1]) last[1] = Math.max(last[1], r[1]);
    else out.push([...r]);
  }
  return out;
}

/**
 * The way from a to b over the floor or the ceiling (mm in the plan's world): the points after a up to b, and the walls it goes
 * through. It does not go through a wall inside the span of a door, window or opening (it turns to the nearest place beside it
 * and goes through there), and it goes round the holes of stairs in the floor or the ceiling.
 */
/** A point of a detour; where the cable goes through a wall beside a door, window or opening, the wall. */
export type DetourPoint = XZ & { wall?: FloorWall };

export function detour(plan: FloorPlan, plans: FloorPlan[], a: XZ, b: XZ, ceiling: boolean, depth = 0): { pts: DetourPoint[]; crossings: number } {
  const len = Math.hypot(b.x - a.x, b.z - a.z);
  if (depth > 6 || len < 1) return { pts: [b], crossings: 0 };
  let crossings = 0;
  // the first wall that is crossed inside a blocked span
  let hit: { t: number; wall: FloorWall; s: number; spans: [number, number][] } | null = null;
  for (const wall of flatWalls(plan)) {
    const w1 = toWorld(plan, { x: wall.x1, y: wall.y1 });
    const w2 = toWorld(plan, { x: wall.x2, y: wall.y2 });
    const m = meet(a, b, w1, w2);
    if (!m || m.t * len < 1 || (1 - m.t) * len < 1) continue;
    const L = wallLengthMm(plan, wall);
    const spans = blockedSpans(plan, wall);
    const s = m.u * L;
    if (spans.some(([lo, hi]) => s > lo && s < hi)) {
      if (!hit || m.t < hit.t) hit = { t: m.t, wall, s, spans };
    } else crossings++;
  }
  if (hit) {
    const { wall, spans, s } = hit;
    const w1 = toWorld(plan, { x: wall.x1, y: wall.y1 });
    const w2 = toWorld(plan, { x: wall.x2, y: wall.y2 });
    const L = wallLengthMm(plan, wall);
    const span = spans.find(([lo, hi]) => s > lo && s < hi)!;
    const cands = [span[0], span[1]].filter((c) => c >= 0 && c <= L);
    // nowhere beside the span: the wall is all door or window; go through its middle rather than fail
    if (!cands.length) cands.push(s);
    let best: XZ | null = null;
    let bestLen = Infinity;
    for (const c of cands) {
      const p = { x: w1.x + ((w2.x - w1.x) * c) / L, z: w1.z + ((w2.z - w1.z) * c) / L };
      const l = Math.hypot(p.x - a.x, p.z - a.z) + Math.hypot(b.x - p.x, b.z - p.z);
      if (l < bestLen) [best, bestLen] = [p, l];
    }
    const p: DetourPoint = { ...best!, wall };
    const d1 = detour(plan, plans, a, p, ceiling, depth + 1);
    const d2 = detour(plan, plans, p, b, ceiling, depth + 1);
    return { pts: [...d1.pts.slice(0, -1), p, ...d2.pts], crossings: d1.crossings + d2.crossings + 1 };
  }
  // stair holes
  const holes = slabOpenings(plans, plan)
    .filter((o) => (ceiling ? o.through === 'ceiling' : true))
    .map((o) => o.outline)
    .filter((poly) => !inPolygon(poly, a) && !inPolygon(poly, b));
  const crosses = (poly: XZ[], p: XZ, q: XZ) => poly.some((v, i) => meet(p, q, v, poly[(i + 1) % poly.length]) !== null);
  for (const poly of holes) {
    if (!crosses(poly, a, b)) continue;
    const cx = poly.reduce((acc, v) => acc + v.x, 0) / poly.length;
    const cz = poly.reduce((acc, v) => acc + v.z, 0) / poly.length;
    const out = poly.map((v) => {
      const l = Math.hypot(v.x - cx, v.z - cz) || 1;
      return { x: v.x + ((v.x - cx) / l) * SPAN_MARGIN * 1.5, z: v.z + ((v.z - cz) / l) * SPAN_MARGIN * 1.5 };
    });
    const dd = (p: XZ, q: XZ) => Math.hypot(p.x - q.x, p.z - q.z);
    let best: XZ[] | null = null;
    let bestLen = Infinity;
    for (const v1 of out) {
      if (!crosses(poly, a, v1) && !crosses(poly, v1, b) && dd(a, v1) + dd(v1, b) < bestLen) [best, bestLen] = [[v1], dd(a, v1) + dd(v1, b)];
      if (crosses(poly, a, v1)) continue;
      for (const v2 of out) {
        if (v2 === v1 || crosses(poly, v1, v2) || crosses(poly, v2, b)) continue;
        const l = dd(a, v1) + dd(v1, v2) + dd(v2, b);
        if (l < bestLen) [best, bestLen] = [[v1, v2], l];
      }
    }
    if (best) {
      const chain = [a, ...best, b];
      const pts: XZ[] = [];
      let n = 0;
      for (let i = 1; i < chain.length; i++) {
        const d = detour(plan, plans, chain[i - 1], chain[i], ceiling, depth + 1);
        pts.push(...d.pts);
        n += d.crossings;
      }
      return { pts, crossings: n };
    }
  }
  return { pts: [b], crossings };
}

/**
 * One cable along a drawn path (the polyline of the 2D plan, in pixels). Outlets on the path (within 1.5 px) get a drop to their
 * height, a panel at its end gets a rise to the top of its enclosure; the run itself is at `trunkY`.
 */
export function routeCable3D(plan: FloorPlan, project: RouteProject, path: Vec[], opts: { trunkY: number; faceTol?: number; outlets?: string[]; markers?: string[]; stops?: (number | null)[] }): CableRoute3D {
  const tol = opts.faceTol ?? 250;
  const plans = project.floorPlans ?? [plan];
  const ceil = ceilingHeight(plan);
  const trunk = Math.min(ceil, Math.max(0, opts.trunkY));
  // a cable never floats: away from a wall face it lies on the floor or on the ceiling, whichever its run is nearer to
  const surfaceY = trunk >= ceil / 2 ? ceil - CLEARANCE : CLEARANCE;
  const wps: Waypoint[] = [];
  // A bend is led up to the run height on a wall only when it continues the cable along that same wall face from an outlet or the
  // panel; any other bend (a corner in the room, where the cable leaves a wall) stays on the floor or the ceiling, else the cable
  // would climb the wall and come down again right there, a spike.
  const nears = path.map((v) => nearestFace(plan, toWorld(plan, v), tol));
  const isStop = path.map((v, i) => {
    if (opts.stops?.[i] != null) return true;
    if (plan.points.some((p) => (!opts.outlets || opts.outlets.includes(p.id)) && Math.hypot(p.x - v.x, p.y - v.y) < 1.5)) return true;
    return plan.panels.some((m) => (!opts.markers || opts.markers.includes(m.id)) && (['top', 'bottom'] as const).some((e) => Math.hypot(markerPort(plan, m, e).x - v.x, markerPort(plan, m, e).y - v.y) < 1.5));
  });
  const sameWall = (x: ReturnType<typeof nearestFace>, y: ReturnType<typeof nearestFace>) => !!x && !!y && x.face.wall.id === y.face.wall.id && x.face.side === y.face.side;
  const lifted = isStop.map((x, i) => x && !!nears[i]);
  for (let sweep = 0; sweep < 2; sweep++) {
    const idx = path.map((_, i) => (sweep === 0 ? i : path.length - 1 - i));
    for (const i of idx) {
      const n = sweep === 0 ? i - 1 : i + 1;
      if (!lifted[i] && nears[i] && n >= 0 && n < path.length && lifted[n] && sameWall(nears[i], nears[n])) lifted[i] = true;
    }
  }
  path.forEach((v, i) => {
    const w = toWorld(plan, v);
    // only the outlets and the panel this cable belongs to (when known): passing another outlet is not a stop
    const outlet = plan.points.find((p) => (!opts.outlets || opts.outlets.includes(p.id)) && Math.hypot(p.x - v.x, p.y - v.y) < 1.5);
    // a panel is entered at its top or bottom connection point
    let marker: { id: string; entry: 'top' | 'bottom' } | undefined;
    if (!outlet) {
      for (const m of plan.panels) {
        if (opts.markers && !opts.markers.includes(m.id)) continue;
        for (const entry of ['top', 'bottom'] as const) if (!marker && Math.hypot(markerPort(plan, m, entry).x - v.x, markerPort(plan, m, entry).y - v.y) < 1.5) marker = { id: m.id, entry };
      }
    }
    const first = i === 0;
    const last = i === path.length - 1;
    const levels: number[] = [];
    const bends: boolean[] = [];
    // `stops`: heights of connections the caller knows (a fixture, a junction), for runs that are not cables
    const fixed = opts.stops?.[i] ?? null;
    const own = outlet ? Math.max(CLEARANCE, pointHeightMm(plan, outlet)) : marker ? (marker.entry === 'top' ? markerTopMm(plan, project, marker.id) : markerBottomMm(plan, marker.id)) : fixed;
    if (own === null) levels.push(trunk), bends.push(true);
    else if (first) levels.push(own, trunk), bends.push(false, true);
    else if (last) levels.push(trunk, own), bends.push(true, false);
    else levels.push(trunk, own, trunk), bends.push(true, false, true);
    const near = lifted[i] ? nears[i] : null;
    // an outlet away from the walls (an access point in the middle of a ceiling): the cable leaves it along the ceiling or the floor
    // to the nearest wall and runs down or up along that, instead of hanging in the middle of the room
    const side = !near && outlet && own !== null && Math.abs(own - surfaceY) > 300 ? faceAhead(plan, w, path[i + 1] ? toWorld(plan, path[i + 1]) : path[i - 1] ? toWorld(plan, path[i - 1]) : undefined) : null;
    if (side) {
      const ownC = Math.min(own!, ceil - CLEARANCE); // an access point on the ceiling: the cable lies on the ceiling
      const at = (y: number, hold?: true): Waypoint => {
        const q = facePoint(side.face, side.s, y);
        return { x: q.x, z: q.z, y, face: { face: side.face, s: side.s }, ...(hold ? { hold } : {}) };
      };
      const here: Waypoint = { x: w.x, z: w.z, y: ownC, hold: true };
      if (first) wps.push(here, at(ownC), at(trunk));
      else if (last) wps.push(at(trunk), at(ownC, true), here);
      else wps.push(at(trunk), at(ownC, true), here, at(ownC), at(trunk));
      return;
    }
    for (const [k, y] of levels.entries()) {
      if (near) {
        const p = facePoint(near.face, near.s, y);
        wps.push({ x: p.x, z: p.z, y, face: { face: near.face, s: near.s }, ...(own === null ? { bend: true } : {}) });
      } else wps.push({ x: w.x, z: w.z, y: bends[k] ? surfaceY : y });
    }
  });
  const pts: Vec3[] = [];
  const add = (p: Vec3) => {
    const l = pts[pts.length - 1];
    if (!l || dist3(l, p) > 0.5) pts.push(p);
  };
  let crossings = 0;
  for (let i = 0; i < wps.length; i++) {
    let b = wps[i];
    const a = wps[i - 1];
    if (!a) {
      add({ x: b.x, y: b.y, z: b.z });
      continue;
    }
    const sameFace = a.face && b.face && a.face.face.wall.id === b.face.face.wall.id && a.face.face.side === b.face.face.side;
    if (sameFace) {
      const f = a.face!.face;
      const r = routeInFace(f.len, f.wall.baseMm ?? 0, (f.wall.baseMm ?? 0) + f.wall.heightMm, faceObstacles(plan, f.wall), { s: a.face!.s, y: a.y }, { s: b.face!.s, y: b.y });
      if (r) {
        for (const q of r) add(facePoint(f, q.s, q.y));
        continue;
      }
      // the wall is in the way (a door): a bend that was to lead the cable along it stays on the floor or the ceiling instead
      if (b.bend) b = wps[i] = { x: b.x, z: b.z, y: surfaceY };
    }
    // across: from the first along the floor or the ceiling (down or up its wall face first), then up or down at the second
    // (along its wall face when it has one)
    let ay = a.y;
    if (a.face && !a.hold && Math.abs(a.y - surfaceY) > 0.5 && Math.hypot(b.x - a.x, b.z - a.z) > 0.5) {
      const f = a.face.face;
      const r = routeInFace(f.len, f.wall.baseMm ?? 0, (f.wall.baseMm ?? 0) + f.wall.heightMm, faceObstacles(plan, f.wall), { s: a.face.s, y: a.y }, { s: a.face.s, y: surfaceY });
      if (r) for (const q of r) add(facePoint(f, q.s, q.y));
      else add({ x: a.x, y: surfaceY, z: a.z });
      ay = surfaceY;
    } else if (!a.face && !a.hold && Math.abs(a.y - surfaceY) > 0.5 && Math.hypot(b.x - a.x, b.z - a.z) > 0.5) {
      add({ x: a.x, y: surfaceY, z: a.z });
      ay = surfaceY;
    }
    const hop: Waypoint = { x: b.x, z: b.z, y: ay, face: b.face ? { face: b.face.face, s: b.face.s } : undefined };
    if (Math.hypot(hop.x - a.x, hop.z - a.z) > 0.5) {
      // keep out of the spans of doors, windows and openings in the walls, and out of the stair holes in the floor or ceiling
      const d = detour(plan, plans, a, hop, ay > ceil / 2);
      crossings += d.crossings;
      for (const q of d.pts) add({ x: q.x, y: ay, z: q.z });
    }
    if (Math.abs(b.y - ay) > 0.5) {
      const f = b.face?.face;
      const r = f && routeInFace(f.len, f.wall.baseMm ?? 0, (f.wall.baseMm ?? 0) + f.wall.heightMm, faceObstacles(plan, f.wall), { s: b.face!.s, y: ay }, { s: b.face!.s, y: b.y });
      if (f && r) for (const q of r) add(facePoint(f, q.s, q.y));
      else add({ x: b.x, y: b.y, z: b.z });
    }
  }
  let length = 0;
  for (let i = 1; i < pts.length; i++) length += dist3(pts[i - 1], pts[i]);
  return { pts, length, crossings };
}


/** Height the run of a circuit follows: the height of its layer, else the average height of its outlets (so sockets run along their own height). */
export function trunkHeight(plan: FloorPlan, c: FloorCircuit): number {
  const layer = plan.layers.find((l) => l.id === circuitLayer(plan, c));
  const le = layerElevation(plan, layer);
  if (le > 0) return Math.max(100, Math.min(ceilingHeight(plan) - 100, le));
  const pts = circuitPoints(plan, c);
  if (!pts.length) return 300;
  // the usual (median) height of its outlets, so the run does not wander up and down at every outlet
  const hs = pts.map((p) => pointHeightMm(plan, p)).sort((a, b) => a - b);
  const med = hs.length % 2 ? hs[(hs.length - 1) / 2] : (hs[hs.length / 2 - 1] + hs[hs.length / 2]) / 2;
  return Math.max(100, Math.min(ceilingHeight(plan) - 100, med));
}

/**
 * Where the cable of a circuit goes on from the panel marker it ends at, when that is only a riser (the panel itself is on
 * another floor): down or up to the connection point of the panel, in the frame of this plan. Null when the marker is the panel.
 */
export function riserTarget(plan: FloorPlan, project: RouteProject, c: FloorCircuit): Vec3 | null {
  const marker = plan.panels.find((m) => m.id === c.panel);
  const main = marker && project.floorPlans ? mainMarkerOf(project.floorPlans, plan, marker) : null;
  if (!marker || !main) return null;
  const entry = circuitEntry(plan, c);
  const port = toWorld(main.plan, markerPort(main.plan, main.marker, entry));
  const y = (main.plan.elevationMm ?? 0) - (plan.elevationMm ?? 0) + (entry === 'top' ? markerTopMm(main.plan, project, main.marker.id) : markerBottomMm(main.plan, main.marker.id));
  return { x: port.x + (main.plan.offsetMm?.x ?? 0) - (plan.offsetMm?.x ?? 0), y, z: port.z + (main.plan.offsetMm?.z ?? 0) - (plan.offsetMm?.z ?? 0) };
}

/** The cable of a circuit that runs on from a riser to the panel on another floor, in metres, for all its cables (0 when its marker is the panel itself). */
export function riserMetres(plan: FloorPlan, project: RouteProject, c: FloorCircuit): number {
  const target = riserTarget(plan, project, c);
  if (!target) return 0;
  const marker = plan.panels.find((m) => m.id === c.panel)!;
  const own = toWorld(plan, markerPort(plan, marker, circuitEntry(plan, c)));
  const own3 = { x: own.x, y: (circuitEntry(plan, c) === 'top' ? markerTopMm(plan, project, marker.id) : markerBottomMm(plan, marker.id)), z: own.z };
  return ((Math.abs(target.y - own3.y) + Math.hypot(target.x - own3.x, target.z - own3.z)) * circuitPaths(plan, c).length) / 1000;
}

/** Every cable of a circuit in 3D, on this plan; with `riser` the ones to a riser to the panel on another floor: straight down or up, then across. */
export function circuitRoutes3D(plan: FloorPlan, project: RouteProject, c: FloorCircuit, riser = false): CableRoute3D[] {
  // routed inside the building: the route is what it is (in the walls, under the floor, above the ceiling)
  if (c.legs?.length && c.routed !== false) {
    const flat = new Map(flatWalls(plan).map((w) => [w.id, w]));
    const target = riser ? riserTarget(plan, project, c) : null;
    const mk = (segs: RouteSeg[][], toPanel = false): CableRoute3D => {
      const pts = segs.flatMap((s) => segsTo3D(plan, flat, s, c.medium));
      // the panel is on another floor: the cable goes straight down (or up) from the panel end of its route, then across to the panel
      if (toPanel && target && pts.length) {
        const end = pts[pts.length - 1];
        for (const q of [{ x: end.x, y: target.y, z: end.z }, target]) if (dist3(pts[pts.length - 1], q) > 0.5) pts.push(q);
      }
      let length = 0;
      for (let i = 1; i < pts.length; i++) length += dist3(pts[i - 1], pts[i]);
      return { pts, length, crossings: 0 };
    };
    // a chain is one cable through its outlets, its panel cable another; a star has one cable per outlet
    if (circuitTopology(c) === 'star') return c.legs.map((s) => mk([s], !!c.panel));
    const hasPanelLeg = !!c.panel && c.legs.length === circuitPoints(plan, c).length;
    return c.legs.length > 1 ? [mk(c.legs.slice(0, hasPanelLeg ? -1 : undefined)), ...(hasPanelLeg ? [mk([c.legs[c.legs.length - 1]], true)] : [])] : [mk(c.legs, hasPanelLeg)];
  }
  const trunkY = trunkHeight(plan, c);
  const outlets = [...circuitPoints(plan, c).map((p) => p.id), ...(c.hub ? [c.hub] : [])];
  const markers = c.panel ? [c.panel] : [];
  const target = riser ? riserTarget(plan, project, c) : null;
  // only linked: a straight line from outlet to outlet to the panel, at their own heights
  if (c.routed === false) {
    return circuitPaths(plan, c).map((path) => {
      const pts: Vec3[] = path.map((v) => {
        const w = toWorld(plan, v);
        const outlet = plan.points.find((p) => outlets.includes(p.id) && Math.hypot(p.x - v.x, p.y - v.y) < 1.5);
        const marker = plan.panels.find((m) => markers.includes(m.id) && (['top', 'bottom'] as const).some((e) => Math.hypot(markerPort(plan, m, e).x - v.x, markerPort(plan, m, e).y - v.y) < 1.5));
        const entry = marker ? (circuitEntry(plan, c)) : undefined;
        const y = outlet ? Math.max(CLEARANCE, pointHeightMm(plan, outlet)) : marker ? (entry === 'top' ? markerTopMm(plan, project, marker.id) : markerBottomMm(plan, marker.id)) : trunkY;
        return { x: w.x, y, z: w.z };
      });
      let length = 0;
      for (let i = 1; i < pts.length; i++) length += dist3(pts[i - 1], pts[i]);
      return { pts, length, crossings: 0 };
    });
  }
  return circuitPaths(plan, c).map((path) => {
    const route = routeCable3D(plan, project, path, { trunkY, outlets, markers });
    if (!target || !route.pts.length) return route;
    // the panel end of the path: the end nearest to the riser's connection point (a chain fed in the middle starts there)
    const port = toWorld(plan, markerPort(plan, plan.panels.find((m) => m.id === c.panel)!, circuitEntry(plan, c)));
    const first = route.pts[0];
    const last = route.pts[route.pts.length - 1];
    const atStart = Math.hypot(first.x - port.x, first.z - port.z) < Math.hypot(last.x - port.x, last.z - port.z);
    const pts = atStart ? [...route.pts].reverse() : [...route.pts];
    const end = pts[pts.length - 1];
    const extra = [{ x: end.x, y: target.y, z: end.z }, target];
    let length = route.length;
    for (const q of extra) {
      const l = pts[pts.length - 1];
      if (dist3(l, q) > 0.5) {
        length += dist3(l, q);
        pts.push(q);
      }
    }
    if (atStart) pts.reverse();
    return { ...route, pts, length };
  });
}

/** Total length of the cable of a circuit in metres, following the walls in 3D (a data outlet with several ports has a cable for each). */
export function circuitMetres3D(plan: FloorPlan, project: RouteProject, c: FloorCircuit): number {
  const perPort = circuitTopology(c) === 'star' && !mediumInfo(c.medium).chainable;
  const pts = circuitPoints(plan, c);
  return circuitRoutes3D(plan, project, c, true).reduce((a, r, i) => a + r.length * (perPort && pts[i] ? pointCountFor(pts[i], c.medium) : 1), 0) / 1000;
}

