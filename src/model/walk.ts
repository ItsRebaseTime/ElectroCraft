// Walking through a floor plan in 3D: where a person standing in it may go. Walls stop them; doors and plain openings let
// them through, windows do not. Millimetres, in world coordinates (x, z = the plan's y).
import { toWorld } from './floor3d';
import type { FloorPlan } from './types';
import { detectRooms, flatOpenings, wallLengthMm, flatWalls } from './walls';

/** Radius of the person (mm). */
export const BODY = 220;
/** Eye height above the floor (mm). */
export const EYE = 1600;

/** May a person with this radius stand at (x, z)? Free of walls, except in the clear width of a door or opening. */
export function canStand(plan: FloorPlan, x: number, z: number, radius = BODY): boolean {
  for (const w of flatWalls(plan)) {
    const a = toWorld(plan, { x: w.x1, y: w.y1 });
    const b = toWorld(plan, { x: w.x2, y: w.y2 });
    const len = Math.hypot(b.x - a.x, b.z - a.z);
    if (len < 1) continue;
    const ux = (b.x - a.x) / len;
    const uz = (b.z - a.z) / len;
    const s = (x - a.x) * ux + (z - a.z) * uz;
    const sc = Math.min(len, Math.max(0, s));
    const d = Math.hypot(x - (a.x + ux * sc), z - (a.z + uz * sc));
    if (d >= w.thicknessMm / 2 + radius) continue;
    // inside the wall's reach: only a door or opening (the person fits in its width) lets them through
    const L = wallLengthMm(plan, w);
    const passes = flatOpenings(plan).some((o) => {
      if (o.wallId !== w.id || o.kind === 'window') return false;
      if ((w.baseMm ?? 0) > 0 || o.sillMm > 300) return false;
      const c = o.t * L;
      return s >= c - o.widthMm / 2 + radius * 0.5 && s <= c + o.widthMm / 2 - radius * 0.5;
    });
    if (!passes) return false;
  }
  return true;
}

/**
 * Move from (x, z) by (dx, dz) in small steps, sliding along walls: when the straight move is blocked each axis is tried alone.
 * Returns the new position.
 */
export function walk(plan: FloorPlan, x: number, z: number, dx: number, dz: number, radius = BODY): { x: number; z: number } {
  const steps = Math.max(1, Math.ceil(Math.hypot(dx, dz) / 50));
  let cx = x;
  let cz = z;
  for (let i = 0; i < steps; i++) {
    const sx = dx / steps;
    const sz = dz / steps;
    if (canStand(plan, cx + sx, cz + sz, radius)) {
      cx += sx;
      cz += sz;
    } else if (canStand(plan, cx + sx, cz, radius)) cx += sx;
    else if (canStand(plan, cx, cz + sz, radius)) cz += sz;
    else break;
  }
  return { x: cx, z: cz };
}

/** A good place to start: the middle of the biggest room, else the middle of the plan. */
export function startPosition(plan: FloorPlan): { x: number; z: number } {
  const rooms = detectRooms(plan).sort((a, b) => b.areaM2 - a.areaM2);
  if (rooms[0]) return toWorld(plan, rooms[0].centre);
  const w = plan.image?.w ?? plan.w;
  const h = plan.image?.h ?? plan.h;
  return toWorld(plan, { x: w / 2, y: h / 2 });
}
