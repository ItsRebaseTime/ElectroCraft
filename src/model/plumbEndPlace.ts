// Where a pipe end of a device really is: the fitting comes out of the face of the wall the device stands at, hot 75 mm left and cold 75 mm
// right of the middle of the device as you face the wall, at the height of the fitting, pointing out of the wall into the room. The same
// place is used for the 2D plan, the 3D view, the wall layouts and the router. A device away from every wall has its ends beside it.
import { mmToPx } from './walls';
import { fixtureHeight, connectionOffset } from './plumbing';
import { fixtureEnd } from './plumbEnds';
import { facePoint, nearestFace } from './route3d';
import { toWorld } from './floor3d';
import type { FloorPlan, PlumbFixture, PlumbService, Vec } from './types';
import type { Face } from './route3d';

export interface EndPlace {
  /** On the plan (px). */
  pos: Vec;
  /** The way the fitting points on the plan: out of the wall into the room (unit). */
  normal: Vec;
  /** Height of the fitting above the floor, mm. */
  heightMm: number;
  /** The wall face the end is on, or null for a device away from the walls. */
  face: Face | null;
  /** Along the wall face (mm from the start of the wall), when on a wall. */
  s: number;
  /** World position (mm; y = height). */
  world: { x: number; y: number; z: number };
}

/** How far from a wall (surface) a device still counts as standing at it, mm. */
export const WALL_REACH_MM = 250;

export function endPlace(plan: FloorPlan, f: PlumbFixture, service: PlumbService): EndPlace {
  // a drain only falls: it leaves the fixture at its height or at the floor run (120 mm), whichever is higher
  const h = service === 'waste' ? Math.max(fixtureHeight(f), 120) : fixtureHeight(f);
  const hasWalls = Array.isArray((plan as { walls?: unknown }).walls);
  const w = toWorld(plan, f);
  const near = hasWalls ? nearestFace(plan, w, WALL_REACH_MM) : null;
  if (near) {
    const dx = fixtureEnd(f, service)?.dxMm ?? 0;
    // facing the wall, the right hand is along the wall's direction on its left face (side 1) and against it on the other
    const s = near.s + near.face.side * dx;
    const at = facePoint(near.face, s, h);
    const k = mmToPx(plan, 1);
    return { pos: { x: at.x * k, y: at.z * k }, normal: { x: near.face.n.x, y: near.face.n.z }, heightMm: h, face: near.face, s, world: at };
  }
  const o = connectionOffset(service);
  const len = Math.hypot(o.x, o.y) || 1;
  const pos = { x: f.x + o.x, y: f.y + o.y };
  const k = 1 / mmToPx(plan, 1);
  return { pos, normal: { x: o.x / len, y: o.y / len }, heightMm: h, face: null, s: 0, world: { x: pos.x * k, y: h, z: pos.y * k } };
}
