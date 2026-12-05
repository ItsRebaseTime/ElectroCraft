// Dimensions from devices to walls: a device snaps to a wall when it is dragged close to it, and a dimension keeps its distance to
// the face of a wall when the wall or the device moves.
import type { FloorDimension, FloorPlan, FloorWall, Vec } from './types';
import { mmToPx, pxToMm, wallsOf, flatWalls } from './walls';
import { nearestOnWall, wallTangentAt } from './wallGeom';

const uid = () => `d${Math.random().toString(36).slice(2, 9)}`;

/** The unit direction of a wall and its left normal (the way (-dy, dx) points, in plan pixels). */
export function wallFrame(w: Pick<FloorWall, 'x1' | 'y1' | 'x2' | 'y2'>) {
  const len = Math.hypot(w.x2 - w.x1, w.y2 - w.y1) || 1;
  const u = { x: (w.x2 - w.x1) / len, y: (w.y2 - w.y1) / len };
  return { len, u, n: { x: -u.y, y: u.x } };
}

/**
 * Signed distance of a point from the middle line of a wall (px, positive on the side of the left normal) and where along it. For a curved
 * wall the frame is the one at the nearest point of the arc (`origin`); a straight wall's frame starts at its first end.
 */
function relative(w: FloorWall, p: Vec) {
  if (w.bulge) {
    const n = nearestOnWall(w, p);
    const t = wallTangentAt(w, n.t);
    const f = { len: 0, u: t, n: { x: -t.y, y: t.x } };
    return { along: 0, off: (p.x - n.point.x) * f.n.x + (p.y - n.point.y) * f.n.y, f, origin: n.point };
  }
  const f = wallFrame(w);
  const dx = p.x - w.x1;
  const dy = p.y - w.y1;
  return { along: dx * f.u.x + dy * f.u.y, off: dx * f.n.x + dy * f.n.y, f, origin: { x: w.x1, y: w.y1 } };
}

/** Distance from the face of a wall (the side the point is on) to a point, mm; 0 on the face, negative inside the wall. */
export function distanceToFaceMm(plan: FloorPlan, w: FloorWall, p: Vec): number {
  const r = relative(w, p);
  return pxToMm(plan, Math.abs(r.off) - mmToPx(plan, w.thicknessMm / 2));
}

/** Which side of a wall's middle line a point is on. */
export const sideOf = (w: FloorWall, p: Vec): 1 | -1 => (relative(w, p).off >= 0 ? 1 : -1);

/** A point dragged close to a wall lands flush on its face (the side it came from); null when no wall is near. */
export function snapToWalls(plan: FloorPlan, p: Vec, tolerancePx: number): { x: number; y: number; wall: string } | null {
  let best: { x: number; y: number; wall: string; d: number } | null = null;
  for (const w of flatWalls(plan)) {
    const r = relative(w, p);
    const len = r.f.len;
    if (r.along < -tolerancePx || r.along > len + tolerancePx) continue;
    const half = mmToPx(plan, w.thicknessMm / 2);
    const d = Math.abs(Math.abs(r.off) - half);
    if (d > tolerancePx || (best && d >= best.d)) continue;
    const side = r.off >= 0 ? 1 : -1;
    const along = Math.min(len, Math.max(0, r.along));
    best = { x: w.x1 + r.f.u.x * along + r.f.n.x * side * half, y: w.y1 + r.f.u.y * along + r.f.n.y * side * half, wall: w.id, d };
  }
  return best ? { x: best.x, y: best.y, wall: best.wall } : null;
}

/**
 * A panel dragged close to a wall hangs on its face: half the depth of the enclosure off the face, its front turned into the room
 * (`rot` as in the 3D view: 0 = front to the south). Null when no wall is near.
 */
export function snapPanelToWall(plan: FloorPlan, p: Vec, tolerancePx: number, depthMm = 200): { x: number; y: number; rot: number; wall: string } | null {
  const s = snapToWalls(plan, p, tolerancePx);
  const w = s && flatWalls(plan).find((q) => q.id === s.wall);
  if (!s || !w) return null;
  const r = relative(w, s);
  const f = { x: r.f.n.x * (r.off >= 0 ? 1 : -1), y: r.f.n.y * (r.off >= 0 ? 1 : -1) }; // away from the wall
  const off = mmToPx(plan, depthMm / 2);
  const rot = ((Math.round((Math.atan2(-f.x, f.y) * 180) / Math.PI) % 360) + 360) % 360;
  return { x: Math.round((s.x + f.x * off) * 100) / 100, y: Math.round((s.y + f.y * off) * 100) / 100, rot, wall: s.wall };
}

/** Add a dimension from a device to a wall at the distance it has now. */
export function addDimension(plan: FloorPlan, pointId: string, wallId: string): FloorDimension | null {
  const p = plan.points.find((q) => q.id === pointId);
  const w = wallsOf(plan).find((q) => q.id === wallId);
  if (!p || !w) return null;
  const mm = Math.max(0, Math.round(distanceToFaceMm(plan, w, p)));
  const dims = plan.dimensions ?? [];
  const have = dims.find((d) => d.point === pointId && d.wall === wallId);
  if (have) {
    have.mm = mm;
    have.side = sideOf(w, p);
    return have;
  }
  const d: FloorDimension = { id: uid(), point: pointId, wall: wallId, side: sideOf(w, p), mm };
  plan.dimensions = [...dims, d];
  return d;
}

export function removeDimension(plan: FloorPlan, id: string) {
  plan.dimensions = (plan.dimensions ?? []).filter((d) => d.id !== id);
  if (!plan.dimensions.length) delete plan.dimensions;
}

/** Move every device so that it has the distance of its dimensions to the walls (the position along the wall stays). Drops dimensions whose device or wall is gone. */
export function applyDimensions(plan: FloorPlan) {
  if (!plan.dimensions?.length) return;
  const walls = wallsOf(plan);
  plan.dimensions = plan.dimensions.filter((d) => plan.points.some((p) => p.id === d.point) && walls.some((w) => w.id === d.wall));
  if (!plan.dimensions.length) {
    delete plan.dimensions;
    return;
  }
  for (const d of plan.dimensions) {
    const p = plan.points.find((q) => q.id === d.point)!;
    const w = walls.find((q) => q.id === d.wall)!;
    const r = relative(w, p);
    const target = d.side * (mmToPx(plan, w.thicknessMm / 2) + mmToPx(plan, d.mm));
    if (Math.abs(r.off - target) < 0.005) continue;
    p.x = Math.round((r.origin.x + r.f.u.x * r.along + r.f.n.x * target) * 100) / 100;
    p.y = Math.round((r.origin.y + r.f.u.y * r.along + r.f.n.y * target) * 100) / 100;
  }
}

/** The line of a dimension on the plan: from the device to the foot of the perpendicular on the wall face. */
export function dimensionLine(plan: FloorPlan, d: FloorDimension): { a: Vec; b: Vec; mm: number } | null {
  const p = plan.points.find((q) => q.id === d.point);
  const w = wallsOf(plan).find((q) => q.id === d.wall);
  if (!p || !w) return null;
  const r = relative(w, p);
  const half = mmToPx(plan, w.thicknessMm / 2);
  const foot = { x: r.origin.x + r.f.u.x * r.along + r.f.n.x * d.side * half, y: r.origin.y + r.f.u.y * r.along + r.f.n.y * d.side * half };
  return { a: { x: p.x, y: p.y }, b: foot, mm: d.mm };
}
