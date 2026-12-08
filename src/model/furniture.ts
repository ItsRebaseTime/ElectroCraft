// Furniture and appliances: pieces made of simple solids whose sizes are formulas in a few parameters (width, depth, height, how many
// sections or seats ...). `resolveFurniture` turns a definition and the user's settings into numbers; the 3D view and the plan
// drawing are made from those. Objects stand on a floor plan, snap to the wall behind them and keep that wall when it moves.
import { calc, CalcError, type Scope } from './calc';
import { floorUid } from './floor';
import { nearestOnWall, wallNormalAt } from './wallGeom';
import { flatWalls, mmToPx } from './walls';
import type { FloorObject, FloorPlan, FurnitureDef, FurnNeed, FurnPart, NeedKind, ParamValue, Project, Vec } from './types';

export interface ResolvedPart {
  id: string;
  shape: 'box' | 'cylinder';
  op: FurnPart['op'];
  color: string;
  /** Corner with the smallest values, and size, mm, in the frame of the piece. */
  x: number;
  y: number;
  z: number;
  w: number;
  h: number;
  d: number;
}

export interface ResolvedNeed {
  id: string;
  kind: NeedKind;
  side: FurnNeed['side'];
  count: number;
  note?: string;
  /** Along the width from the left, and above the floor (mm). */
  x: number;
  y: number;
}

export interface ResolvedFurniture {
  params: Record<string, number>;
  parts: ResolvedPart[];
  needs: ResolvedNeed[];
  width: number;
  depth: number;
  height: number;
  /** Height of its bottom above the floor, mm. */
  mountY: number;
  /** Where the light of a lamp is (mm from the left, the bottom and the back of the piece) and its power. */
  light?: { x: number; y: number; z: number; watts: number };
  /** What was wrong in formulas (the part or need and the message); the parts with an error are left out. */
  errors: string[];
}

const num = (v: ParamValue | undefined, fb: number): number => (typeof v === 'number' && Number.isFinite(v) ? v : typeof v === 'boolean' ? Number(v) : typeof v === 'string' && v !== '' && Number.isFinite(Number(v)) ? Number(v) : fb);
const MAX_REPEAT = 60;

/** The numbers of a piece with the user's settings: each parameter, in the order they are listed (an `auto` one follows the others until set). */
export function paramValues(def: FurnitureDef, overrides: Record<string, ParamValue> | undefined): Record<string, number> {
  const out: Record<string, number> = {};
  for (const p of def.params) {
    const set = overrides?.[p.key];
    if (set !== undefined && set !== '') out[p.key] = num(set, num(p.default, 0));
    else if (p.auto) {
      try {
        out[p.key] = calc(p.auto, out);
      } catch {
        out[p.key] = num(p.default, 0);
      }
    } else out[p.key] = num(p.default, 0);
  }
  return out;
}

export function resolveFurniture(def: FurnitureDef, overrides?: Record<string, ParamValue>): ResolvedFurniture {
  const params = paramValues(def, overrides);
  const errors: string[] = [];
  const parts: ResolvedPart[] = [];
  const scope: Scope = { ...params };
  const ev = (src: string | undefined, fb: number, where: string): number => {
    if (src === undefined || src === '') return fb;
    try {
      return calc(src, scope);
    } catch (e) {
      errors.push(`${where}: ${e instanceof CalcError ? e.message : 'wrong formula'} in "${src}"`);
      throw e;
    }
  };
  for (const p of def.parts) {
    try {
      if (p.show && !ev(p.show, 1, `${p.id} show`)) continue;
      const n = p.repeat ? Math.max(0, Math.min(MAX_REPEAT, Math.round(ev(p.repeat.n, 1, `${p.id} repeat`)))) : 1;
      const dx = p.repeat ? ev(p.repeat.dx, 0, `${p.id} repeat`) : 0;
      const dy = p.repeat ? ev(p.repeat.dy, 0, `${p.id} repeat`) : 0;
      const dz = p.repeat ? ev(p.repeat.dz, 0, `${p.id} repeat`) : 0;
      const x = ev(p.x, 0, `${p.id} x`);
      const y = ev(p.y, 0, `${p.id} y`);
      const z = ev(p.z, 0, `${p.id} z`);
      const w = Math.max(0.1, ev(p.w, 0, `${p.id} w`));
      const h = Math.max(0.1, ev(p.h, 0, `${p.id} h`));
      const d = Math.max(0.1, p.shape === 'cylinder' ? ev(p.d || p.w, 0, `${p.id} d`) : ev(p.d, 0, `${p.id} d`));
      for (let i = 0; i < n; i++) parts.push({ id: n > 1 ? `${p.id}${i + 1}` : p.id, shape: p.shape, op: p.op, color: p.color, x: x + dx * i, y: y + dy * i, z: z + dz * i, w, h, d });
      // later parts can refer to this one (the first copy of a repeated part)
      scope[`${p.id}.x`] = x;
      scope[`${p.id}.y`] = y;
      scope[`${p.id}.z`] = z;
      scope[`${p.id}.w`] = w;
      scope[`${p.id}.h`] = h;
      scope[`${p.id}.d`] = d;
      scope[`${p.id}.x2`] = x + w + dx * (n - 1);
      scope[`${p.id}.y2`] = y + h + dy * (n - 1);
      scope[`${p.id}.z2`] = z + d + dz * (n - 1);
    } catch {
      /* the message is in errors; the part is left out */
    }
  }
  const needs: ResolvedNeed[] = [];
  for (const n of def.needs) {
    try {
      if (n.show && !ev(n.show, 1, `${n.id} show`)) continue;
      needs.push({ id: n.id, kind: n.kind, side: n.side, count: Math.max(1, Math.min(12, Math.round(n.count ?? 1))), note: n.note, x: ev(n.x, 0, `${n.id} x`), y: ev(n.y, 0, `${n.id} y`) });
    } catch {
      /* left out */
    }
  }
  const width = params.width ?? 0;
  const depth = params.depth ?? 0;
  const height = params.height ?? 0;
  let mountY = 0;
  try {
    mountY = def.mountY ? calc(def.mountY, scope) : 0;
  } catch {
    errors.push(`mount height: wrong formula in "${def.mountY}"`);
  }
  let light: ResolvedFurniture['light'];
  if (def.light) {
    try {
      light = { watts: def.light.watts, x: ev(def.light.x, width / 2, 'light x'), y: ev(def.light.y, height / 2, 'light y'), z: ev(def.light.z, depth / 2, 'light z') };
    } catch {
      /* no light */
    }
  }
  return { params, parts, needs, width, depth, height, mountY, light, errors };
}

// ---------------------------------------------------------------- the library and the project's own

let builtins: FurnitureDef[] = [];
/** Register the pieces that come with the program (see furnitureLibrary.ts). */
export function registerBuiltinFurniture(defs: FurnitureDef[]) {
  builtins = defs.map((d) => ({ ...d, builtin: true }));
}
export const builtinFurniture = (): FurnitureDef[] => builtins;
export const allFurniture = (project: Pick<Project, 'furnitureDefs'>): FurnitureDef[] => [...builtins, ...(project.furnitureDefs ?? [])];
export const furnitureDef = (project: Pick<Project, 'furnitureDefs'>, id: string): FurnitureDef | undefined => (project.furnitureDefs ?? []).find((d) => d.id === id) ?? builtins.find((d) => d.id === id);
export const FURNITURE_CATEGORIES = ['Bedroom', 'Living room', 'Dining and office', 'Kitchen', 'Bathroom', 'Climate', 'Lighting', 'Other', 'HVAC', 'Solar'];

// ---------------------------------------------------------------- objects on a plan

export const objectsOf = (plan: Pick<FloorPlan, 'objects'>): FloorObject[] => plan.objects ?? [];

/** The footprint of an object in plan px: the corners of its box turned by `rot`, and its size in px. */
export function objectFootprint(plan: Pick<FloorPlan, 'pxPerM'>, o: FloorObject, r: Pick<ResolvedFurniture, 'width' | 'depth'>): { corners: Vec[]; w: number; d: number } {
  const w = mmToPx(plan, r.width);
  const d = mmToPx(plan, r.depth);
  const a = (o.rot * Math.PI) / 180;
  const cos = Math.cos(a);
  const sin = Math.sin(a);
  // local x to the right, z from the back (north at rot 0) to the front (south): x' = x cos - z sin, y' = x sin + z cos
  const at = (lx: number, lz: number): Vec => ({ x: o.x + lx * cos - lz * sin, y: o.y + lx * sin + lz * cos });
  return { corners: [at(-w / 2, -d / 2), at(w / 2, -d / 2), at(w / 2, d / 2), at(-w / 2, d / 2)], w, d };
}

/** The direction the front of an object faces in the plan (unit vector). */
export const objectFront = (o: Pick<FloorObject, 'rot'>): Vec => {
  const a = (o.rot * Math.PI) / 180;
  return { x: -Math.sin(a), y: Math.cos(a) };
};

export function nextObjectLabel(plan: Pick<FloorPlan, 'objects'>, def: Pick<FurnitureDef, 'name'>): string {
  const base = def.name.split(/[\s(]/)[0].slice(0, 12);
  const used = new Set(objectsOf(plan).map((o) => o.label));
  for (let n = 1; ; n++) if (!used.has(`${base} ${n}`)) return `${base} ${n}`;
}

export function addObject(plan: FloorPlan, def: FurnitureDef, x: number, y: number, params?: Record<string, ParamValue>): FloorObject {
  const o: FloorObject = { id: floorUid('o'), def: def.id, x: Math.round(x * 100) / 100, y: Math.round(y * 100) / 100, rot: 0, label: nextObjectLabel(plan, def) };
  if (params && Object.keys(params).length) o.params = { ...params };
  (plan.objects ??= []).push(o);
  return o;
}

export function removeObject(plan: FloorPlan, id: string) {
  plan.objects = objectsOf(plan).filter((o) => o.id !== id);
  if (!plan.objects.length) delete plan.objects;
}

/**
 * Put an object (its centre near `p`) with its back flush against the nearest wall face within `tolerancePx`: turned to face into the
 * room, its back on the face. Returns the new pose and the wall, or null when no wall is near.
 */
export function snapObjectToWall(plan: FloorPlan, depthMm: number, p: Vec, tolerancePx: number): { x: number; y: number; rot: number; wall: string; side: 1 | -1 } | null {
  const half = mmToPx(plan, depthMm) / 2;
  let best: { x: number; y: number; rot: number; wall: string; side: 1 | -1; d: number } | null = null;
  for (const w of flatWalls(plan)) {
    const n = nearestOnWall(w, p);
    const l = Math.hypot(w.x2 - w.x1, w.y2 - w.y1) || 1;
    const nx = (w.y2 - w.y1) / l;
    const ny = -(w.x2 - w.x1) / l;
    const off = (p.x - n.point.x) * nx + (p.y - n.point.y) * ny;
    const side: 1 | -1 = off >= 0 ? 1 : -1;
    const wallHalf = mmToPx(plan, w.thicknessMm) / 2;
    // the centre of the piece is `half` off the face; how far is it from there?
    const d = Math.abs(Math.abs(off) - (wallHalf + half));
    // only the perpendicular offset was checked: beside the end of a wall (or of a wall in another room along the same line) it looked near
    const along = Math.hypot(p.x - n.point.x, p.y - n.point.y);
    if (d > tolerancePx || along > wallHalf + half + tolerancePx || (best && d >= best.d)) continue;
    const fx = side * nx;
    const fy = side * ny;
    best = { x: n.point.x + fx * (wallHalf + half), y: n.point.y + fy * (wallHalf + half), rot: normalizeAngle((Math.atan2(-fx, fy) * 180) / Math.PI), wall: w.id.split('~')[0], side, d };
  }
  return best ? { x: Math.round(best.x * 100) / 100, y: Math.round(best.y * 100) / 100, rot: Math.round(best.rot * 10) / 10, wall: best.wall, side: best.side } : null;
}

/** Kitchen pieces that stand in a run (cabinets, sink unit, appliances) snap together. */
const inRun = (def: FurnitureDef | undefined) => def?.category === 'Kitchen';

/**
 * Snap a kitchen piece to the side of another one of the same kind of mount (floor or wall) that is near: side by side, backs flush,
 * turned the way the neighbour is. `pose` is where the piece would be (centre, rotation); returns the new pose (and the wall the
 * neighbour stands against, so the run stays against it), or null when no neighbour is near enough (`tolerancePx`).
 */
export function snapObjectToNeighbour(
  project: Pick<Project, 'furnitureDefs'>,
  plan: FloorPlan,
  self: { id?: string; def: FurnitureDef; params?: Record<string, ParamValue> },
  pose: { x: number; y: number; rot: number },
  tolerancePx: number,
): { x: number; y: number; rot: number; attach?: { wall: string; side: 1 | -1 } } | null {
  if (!inRun(self.def)) return null;
  const mine = resolveFurniture(self.def, self.params);
  const Wc = mmToPx(plan, mine.width);
  const Dc = mmToPx(plan, mine.depth);
  let best: { x: number; y: number; rot: number; attach?: { wall: string; side: 1 | -1 }; d: number } | null = null;
  for (const o of objectsOf(plan)) {
    if (o.id === self.id) continue;
    const def = furnitureDef(project, o.def);
    if (!def || !inRun(def) || (def.mount ?? 'floor') !== (self.def.mount ?? 'floor')) continue;
    const r = resolveFurniture(def, o.params);
    const Wn = mmToPx(plan, r.width);
    const Dn = mmToPx(plan, r.depth);
    const a = (o.rot * Math.PI) / 180;
    const right = { x: Math.cos(a), y: Math.sin(a) };
    const front = objectFront(o);
    // turned about the same way as the neighbour (a quarter turn off is another run)
    const dr = Math.abs(((pose.rot - o.rot + 540) % 360) - 180);
    if (dr > 20 && Math.abs(dr - 180) > 20) continue;
    const dx = pose.x - o.x;
    const dy = pose.y - o.y;
    const lx = dx * right.x + dy * right.y;
    const lz = dx * front.x + dy * front.y;
    const gap = (Wn + Wc) / 2;
    const side = lx >= 0 ? 1 : -1;
    const dSide = Math.abs(Math.abs(lx) - gap);
    const dBack = Math.abs(lz - (Dc - Dn) / 2);
    // near enough along the run, and its back roughly in line (a piece that stands off the wall is not snapped)
    if (dSide > tolerancePx || dBack > tolerancePx + Math.max(Dn, Dc) / 2) continue;
    const d = dSide + dBack;
    if (best && d >= best.d) continue;
    const tx = side * gap;
    const tz = (Dc - Dn) / 2;
    best = { x: o.x + right.x * tx + front.x * tz, y: o.y + right.y * tx + front.y * tz, rot: o.rot, attach: o.attach ? { ...o.attach } : undefined, d };
  }
  if (!best) return null;
  return { x: Math.round(best.x * 100) / 100, y: Math.round(best.y * 100) / 100, rot: best.rot, ...(best.attach ? { attach: best.attach } : {}) };
}

const normalizeAngle = (a: number): number => ((a % 360) + 360) % 360;

/** Keep objects that stand against a wall against it when the wall moves or turns: they slide along it to the nearest place. */
export function applyObjectAttachments(project: Project) {
  for (const plan of project.floorPlans) {
    for (const o of objectsOf(plan)) {
      if (!o.attach) continue;
      const def = furnitureDef(project, o.def);
      const wall = (plan.walls ?? []).find((w) => w.id === o.attach!.wall);
      if (!def || !wall) {
        delete o.attach;
        continue;
      }
      const r = resolveFurniture(def, o.params);
      const n = nearestOnWall(wall, { x: o.x, y: o.y });
      const { x: nx, y: ny } = wallNormalAt(wall, n.t); // the normal at the nearest point (a curved wall turns)
      const side = o.attach.side;
      const dist = mmToPx(plan, wall.thicknessMm) / 2 + mmToPx(plan, r.depth) / 2;
      o.x = Math.round((n.point.x + side * nx * dist) * 100) / 100;
      o.y = Math.round((n.point.y + side * ny * dist) * 100) / 100;
      o.rot = Math.round(normalizeAngle((Math.atan2(-side * nx, side * ny) * 180) / Math.PI) * 10) / 10;
    }
  }
}
