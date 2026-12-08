// A small kit for drawing the example homes in code: coordinates are in metres (the centre lines of the walls), the plan is 100 px to the
// metre. Walls, doors, windows, rooms and furniture (against a wall, in the middle of a room) are added with a call each; `finish` then runs the
// stages of the workflow (suggest and accept the devices, connect, route) like a user would.
import { createFloorPlan, placeFloorPanel } from '../floor';
import { addObject, builtinFurniture, resolveFurniture, snapObjectToWall } from '../furniture';
import '../furnitureLibrary';
import { addNode, addPlumbMarker } from '../plumbing';
import { addOpening, addWall, mmToPx } from '../walls';
import type { FloorObject, FloorOpening, FloorPlan, FloorWall, ParamValue, Project } from '../types';

export type P = [number, number];
/** Metres to plan pixels. */
export const px = (v: number): number => Math.round(v * 100);

export function newPlan(project: Project, name: string, o: { w: number; h: number; elevationMm?: number; ceilingMm?: number }): FloorPlan {
  const plan = createFloorPlan(name);
  plan.pxPerM = 100;
  plan.w = px(o.w);
  plan.h = px(o.h);
  if (o.elevationMm) plan.elevationMm = o.elevationMm;
  if (o.ceilingMm) plan.ceilingHeightMm = o.ceilingMm;
  project.floorPlans.push(plan);
  return plan;
}

/** Walls along a path of points (m); `closed` joins the last to the first. */
export function walls(plan: FloorPlan, pts: P[], t = 150, closed = false): FloorWall[] {
  const out: FloorWall[] = [];
  const n = closed ? pts.length : pts.length - 1;
  for (let i = 0; i < n; i++) {
    const a = pts[i];
    const b = pts[(i + 1) % pts.length];
    const w = addWall(plan, px(a[0]), px(a[1]), px(b[0]), px(b[1]));
    w.thicknessMm = t;
    out.push(w);
  }
  return out;
}

const hit = (kind: 'door' | 'window' | 'opening', plan: FloorPlan, at: P, preset: Partial<FloorOpening>): FloorOpening => {
  const o = addOpening(plan, kind, { x: px(at[0]), y: px(at[1]) }, 20, preset);
  if (!o) throw new Error(`no room for a ${kind} at ${at}`);
  return o;
};
export const door = (plan: FloorPlan, at: P, widthMm = 900, swing: 'left' | 'right' | 'none' = 'right') => hit('door', plan, at, { widthMm, heightMm: 2100, sillMm: 0, swing });
export const window = (plan: FloorPlan, at: P, widthMm = 1200, sillMm = 900, heightMm = 1200) => hit('window', plan, at, { widthMm, heightMm, sillMm });
export const opening = (plan: FloorPlan, at: P, widthMm = 1000) => hit('opening', plan, at, { widthMm, heightMm: 2100, sillMm: 0 });

export function name(plan: FloorPlan, label: string, at: P) {
  (plan.rooms ??= []).push({ id: `r${plan.rooms?.length ?? 0}${label.length}`, x: px(at[0]), y: px(at[1]), name: label });
}

const def = (id: string) => {
  const d = builtinFurniture().find((x) => x.id === id);
  if (!d) throw new Error(`no furniture ${id}`);
  return d;
};

/** A piece with its back against the nearest wall, near the place (m): it stands where the wall is nearest to it. */
export function against(plan: FloorPlan, id: string, at: P, params?: Record<string, ParamValue>): FloorObject {
  const d = def(id);
  const o = addObject(plan, d, px(at[0]), px(at[1]), params);
  const r = resolveFurniture(d, o.params);
  const s = snapObjectToWall(plan, r.depth, { x: px(at[0]), y: px(at[1]) }, 60 + (r.depth * plan.pxPerM) / 2000);
  if (!s) throw new Error(`${id} at ${at} is not near a wall`);
  Object.assign(o, { x: s.x, y: s.y, rot: s.rot, attach: { wall: s.wall, side: s.side } });
  return o;
}
/** A piece in the middle of a room, turned by `rot` degrees (0: its back to the north). */
export function free(plan: FloorPlan, id: string, at: P, rot = 0, params?: Record<string, ParamValue>): FloorObject {
  const o = addObject(plan, def(id), px(at[0]), px(at[1]), params);
  o.rot = rot;
  return o;
}

/** The panel marker (electrical), the plumbing marker and the waste exit: the places the user chooses. */
export function addMarkers(project: Project, plan: FloorPlan, o: { electrical?: { panel: string; at: P }; plumbing?: { panel: string; at: P }; exit?: P }) {
  if (o.electrical) placeFloorPanel(plan, o.electrical.panel, px(o.electrical.at[0]), px(o.electrical.at[1]));
  if (o.plumbing) addPlumbMarker(plan, o.plumbing.panel, px(o.plumbing.at[0]), px(o.plumbing.at[1]));
  if (o.exit) addNode(plan, 'exit', 'waste', px(o.exit[0]), px(o.exit[1]));
  void project;
  void mmToPx;
}

/**
 * Pieces side by side along a wall, from `start` (m along the wall), each against it: `side` is the wall they stand on ('n' = the north wall of
 * the room, y = `line`; 'w' = the west wall, x = `line`). Returns the objects and where the row ends (m).
 */
export function row(plan: FloorPlan, side: 'n' | 's' | 'e' | 'w', line: number, start: number, ids: (string | [string, Record<string, ParamValue>])[], gap = 0): { objects: FloorObject[]; end: number } {
  let cursor = start;
  const objects: FloorObject[] = [];
  for (const it of ids) {
    const [id, params] = Array.isArray(it) ? it : [it, undefined];
    const r = resolveFurniture(def(id), params);
    const w = r.width / 1000;
    const c = cursor + w / 2;
    // the middle of the piece stands half its depth (and half a wall) from the wall: that is where the snap to the wall looks
    const off = r.depth / 2000 + 0.075;
    const at: P = side === 'n' ? [c, line + off] : side === 's' ? [c, line - off] : side === 'w' ? [line + off, c] : [line - off, c];
    objects.push(against(plan, id, at, params));
    cursor += w + gap;
  }
  return { objects, end: cursor };
}
