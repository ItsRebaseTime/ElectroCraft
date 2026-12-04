// The shape of a wall: straight between its ends, or an arc (`bulge`: how far the middle bulges to the left of the way the wall goes,
// as a fraction of the length of the chord; 0.5 is a half circle). Everything that is about where a wall is goes through here.
// Geometry that only knows straight walls (rooms, walking, routing, the 3D boxes) works on `flatPlan`, where every arc is a chain of
// short straight walls (the chain keeps the id of the wall: `id~0`, `id~1` ...) and the doors and windows stand on the piece they are in.
import type { FloorOpening, FloorPlan, FloorWall, Vec } from './types';

type Ends = Pick<FloorWall, 'x1' | 'y1' | 'x2' | 'y2'> & { bulge?: number };

/** Largest bulge: just under a full circle would be unstable, a half circle and a bit more is plenty. */
export const MAX_BULGE = 0.9;
/** An arc is drawn and flattened in chords of at most this many degrees. */
const STEP_DEG = 7.5;

export interface Arc {
  cx: number;
  cy: number;
  r: number;
  /** Angle of the start, and the signed angle swept to the end (radians, y down). */
  a0: number;
  sweep: number;
  /** Length along the arc, px. */
  length: number;
}

const chord = (w: Ends) => Math.hypot(w.x2 - w.x1, w.y2 - w.y1);
export const isArc = (w: Ends): boolean => Math.abs(w.bulge ?? 0) > 1e-4 && chord(w) > 1e-6;

/** The circle a curved wall follows; null for a straight wall. */
export function wallArc(w: Ends): Arc | null {
  if (!isArc(w)) return null;
  const c = chord(w);
  const b = Math.max(-MAX_BULGE, Math.min(MAX_BULGE, w.bulge!));
  const h = Math.abs(b) * c;
  const r = (c * c) / (8 * h) + h / 2;
  const dx = (w.x2 - w.x1) / c;
  const dy = (w.y2 - w.y1) / c;
  // left of the way the wall goes, with y down: the normal is (dy, -dx)
  const nx = dy;
  const ny = -dx;
  const s = Math.sign(b);
  const mx = (w.x1 + w.x2) / 2;
  const my = (w.y1 + w.y2) / 2;
  const cx = mx + s * nx * (h - r);
  const cy = my + s * ny * (h - r);
  const half = h <= c / 2 ? Math.asin(Math.min(1, c / (2 * r))) : Math.PI - Math.asin(Math.min(1, c / (2 * r)));
  const total = 2 * half;
  const a0 = Math.atan2(w.y1 - cy, w.x1 - cx);
  // which way round passes the apex (the middle bulges to the side `s * n`)?
  const apex = { x: mx + s * nx * h, y: my + s * ny * h };
  const at = (dir: number) => ({ x: cx + r * Math.cos(a0 + dir * total / 2), y: cy + r * Math.sin(a0 + dir * total / 2) });
  const d1 = Math.hypot(at(1).x - apex.x, at(1).y - apex.y);
  const d2 = Math.hypot(at(-1).x - apex.x, at(-1).y - apex.y);
  const dir = d1 <= d2 ? 1 : -1;
  return { cx, cy, r, a0, sweep: dir * total, length: r * total };
}

/** Length of the middle line of a wall, px. */
export function wallLength(w: Ends): number {
  const a = wallArc(w);
  return a ? a.length : chord(w);
}

/** The point at a fraction t (0 to 1) of the way along the wall. */
export function wallPointAt(w: Ends, t: number): Vec {
  const a = wallArc(w);
  if (!a) return { x: w.x1 + (w.x2 - w.x1) * t, y: w.y1 + (w.y2 - w.y1) * t };
  const ang = a.a0 + a.sweep * t;
  return { x: a.cx + a.r * Math.cos(ang), y: a.cy + a.r * Math.sin(ang) };
}

/** The direction of the wall at t (unit vector, the way the wall goes). */
export function wallTangentAt(w: Ends, t: number): Vec {
  const a = wallArc(w);
  if (!a) {
    const l = chord(w) || 1;
    return { x: (w.x2 - w.x1) / l, y: (w.y2 - w.y1) / l };
  }
  const ang = a.a0 + a.sweep * t;
  const d = Math.sign(a.sweep);
  return { x: -Math.sin(ang) * d, y: Math.cos(ang) * d };
}

/** The unit vector pointing to the left of the way the wall goes at t (y down: (dy, -dx)). */
export function wallNormalAt(w: Ends, t: number): Vec {
  const d = wallTangentAt(w, t);
  return { x: d.y, y: -d.x };
}

/** Points along the middle line, from the start to the end, in chords of a few degrees (a straight wall: the two ends). */
export function wallPolyline(w: Ends): Vec[] {
  const a = wallArc(w);
  if (!a) return [{ x: w.x1, y: w.y1 }, { x: w.x2, y: w.y2 }];
  const n = Math.max(2, Math.ceil((Math.abs(a.sweep) * 180) / Math.PI / STEP_DEG));
  return Array.from({ length: n + 1 }, (_, i) => wallPointAt(w, i / n));
}

/** The point of the wall nearest to p: where along it (0 to 1), the point and the distance. */
export function nearestOnWall(w: Ends, p: Vec): { t: number; point: Vec; dist: number } {
  const a = wallArc(w);
  if (!a) {
    const dx = w.x2 - w.x1;
    const dy = w.y2 - w.y1;
    const l2 = dx * dx + dy * dy;
    const t = l2 < 1e-9 ? 0 : Math.min(1, Math.max(0, ((p.x - w.x1) * dx + (p.y - w.y1) * dy) / l2));
    const point = { x: w.x1 + t * dx, y: w.y1 + t * dy };
    return { t, point, dist: Math.hypot(p.x - point.x, p.y - point.y) };
  }
  // the angle of p seen from the centre, brought into the swept range; outside it the nearer end is the nearest point
  const dir = Math.sign(a.sweep);
  const along = ((((Math.atan2(p.y - a.cy, p.x - a.cx) - a.a0) * dir) % (2 * Math.PI)) + 2 * Math.PI) % (2 * Math.PI); // 0..2π in the direction of the sweep
  const total = Math.abs(a.sweep);
  let t: number;
  if (along <= total) t = along / total;
  else t = along - total < (2 * Math.PI - total) / 2 ? 1 : 0;
  const point = wallPointAt(w, t);
  return { t, point, dist: Math.hypot(p.x - point.x, p.y - point.y) };
}

/** The bulge that makes the wall pass through a point (dragging the middle of an arc), limited to a sensible range. */
export function bulgeThrough(w: Ends, p: Vec): number {
  const c = chord(w);
  if (c < 1e-6) return 0;
  const nx = (w.y2 - w.y1) / c;
  const ny = -(w.x2 - w.x1) / c;
  const mx = (w.x1 + w.x2) / 2;
  const my = (w.y1 + w.y2) / 2;
  const h = (p.x - mx) * nx + (p.y - my) * ny;
  const b = Math.max(-MAX_BULGE, Math.min(MAX_BULGE, h / c));
  return Math.abs(b) < 0.01 ? 0 : b;
}

// ---------------------------------------------------------------- the plan as straight walls

/** Parts of an id of a wall that is one chord of an arc: the wall it belongs to. */
export const parentWallId = (id: string): string => id.split('~')[0];

/** Every wall as straight walls: an arc becomes a chain of chords (`id~0`, ...) with the thickness and height of the wall. */
export function flatWalls(plan: Pick<FloorPlan, 'walls'>): FloorWall[] {
  const out: FloorWall[] = [];
  for (const w of plan.walls ?? []) {
    if (!isArc(w)) {
      out.push(w);
      continue;
    }
    const pl = wallPolyline(w);
    for (let i = 0; i + 1 < pl.length; i++) {
      const { bulge: _b, ...rest } = w;
      void _b;
      out.push({ ...rest, id: `${w.id}~${i}`, x1: pl[i].x, y1: pl[i].y, x2: pl[i + 1].x, y2: pl[i + 1].y });
    }
  }
  return out;
}

/** The doors and windows on the straight walls of `flatWalls`: each stands on the chord it is in, at its place along it. */
export function flatOpenings(plan: Pick<FloorPlan, 'walls' | 'openings' | 'pxPerM'>): FloorOpening[] {
  const arcs = new Map((plan.walls ?? []).filter(isArc).map((w) => [w.id, w]));
  if (!arcs.size) return plan.openings ?? [];
  const px = plan.pxPerM > 0 ? plan.pxPerM : 50;
  return (plan.openings ?? []).map((o) => {
    const w = arcs.get(o.wallId);
    if (!w) return o;
    const pl = wallPolyline(w);
    const lens = pl.slice(1).map((p, i) => Math.hypot(p.x - pl[i].x, p.y - pl[i].y));
    const total = lens.reduce((a, b) => a + b, 0);
    let pos = o.t * total;
    let i = 0;
    while (i < lens.length - 1 && pos > lens[i]) pos -= lens[i++];
    // the opening is as wide as it is on the arc (its chord is a hair shorter); it stays inside its chord
    const widthPx = (o.widthMm / 1000) * px;
    const half = widthPx / 2 / Math.max(lens[i], 1e-6);
    return { ...o, wallId: `${w.id}~${i}`, t: Math.min(1 - Math.min(half, 0.5), Math.max(Math.min(half, 0.5), pos / lens[i])) };
  });
}

/** The plan with its curved walls flattened, for the geometry that only knows straight walls. */
export function flatPlan<T extends Pick<FloorPlan, 'walls' | 'openings' | 'pxPerM'>>(plan: T): T {
  if (!(plan.walls ?? []).some(isArc)) return plan;
  return { ...plan, walls: flatWalls(plan), openings: flatOpenings(plan) };
}
