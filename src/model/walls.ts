// Walls, doors and windows of a floor plan: drawing helpers and room detection. Pure functions on the plan data.
// Coordinates are the plan drawing's pixels; thicknesses, heights and widths are millimetres (see mmToPx).
import { floorUid } from './floor';
import { flatWalls, nearestOnWall, parentWallId, wallLength, wallPointAt, wallPolyline } from './wallGeom';
import type { FloorOpening, FloorOpeningKind, FloorPlan, FloorRoomLabel, FloorShape, FloorWall, Vec } from './types';

export const DEFAULT_WALL = { thicknessMm: 150, heightMm: 2500 };
export const DEFAULT_CEILING_MM = 2500;
/** Used when the plan has no scale yet. */
export const FALLBACK_PX_PER_M = 50;
export const MIN_WALL_MM = 100;

export const wallsOf = (plan: Pick<FloorPlan, 'walls'>): FloorWall[] => plan.walls ?? [];
export const openingsOf = (plan: Pick<FloorPlan, 'openings'>): FloorOpening[] => plan.openings ?? [];
export const ceilingHeight = (plan: Pick<FloorPlan, 'ceilingHeightMm'>): number => plan.ceilingHeightMm ?? DEFAULT_CEILING_MM;

/** Pixels per metre of the drawing, or a guess while the scale is not set. */
export const scaleOf = (plan: Pick<FloorPlan, 'pxPerM'>): number => (plan.pxPerM > 0 ? plan.pxPerM : FALLBACK_PX_PER_M);
export const mmToPx = (plan: Pick<FloorPlan, 'pxPerM'>, mm: number): number => (mm / 1000) * scaleOf(plan);
export const pxToMm = (plan: Pick<FloorPlan, 'pxPerM'>, px: number): number => (px / scaleOf(plan)) * 1000;

export const wallLengthPx = (w: Pick<FloorWall, 'x1' | 'y1' | 'x2' | 'y2' | 'bulge'>): number => wallLength(w);
export const wallLengthMm = (plan: Pick<FloorPlan, 'pxPerM'>, w: FloorWall): number => pxToMm(plan, wallLengthPx(w));

/** The walls as straight walls (an arc is a chain of chords): what geometry that only knows straight walls works on. */
export { flatWalls, flatOpenings, flatPlan, parentWallId } from './wallGeom';

export function newWallDefaults(plan: FloorPlan): { thicknessMm: number; heightMm: number } {
  return plan.wallDefaults ?? { thicknessMm: DEFAULT_WALL.thicknessMm, heightMm: ceilingHeight(plan) };
}

// ---------------------------------------------------------------- walls

export function addWall(plan: FloorPlan, x1: number, y1: number, x2: number, y2: number, layer?: string): FloorWall {
  const d = newWallDefaults(plan);
  const wall: FloorWall = { id: floorUid('w'), x1: Math.round(x1), y1: Math.round(y1), x2: Math.round(x2), y2: Math.round(y2), thicknessMm: d.thicknessMm, heightMm: d.heightMm };
  if (layer && plan.layers.some((l) => l.id === layer)) wall.layer = layer;
  (plan.walls ??= []).push(wall);
  return wall;
}

/** Remove walls with the doors and windows in them. */
export function removeWalls(plan: FloorPlan, ids: string[]) {
  const set = new Set(ids);
  plan.walls = wallsOf(plan).filter((w) => !set.has(w.id));
  plan.openings = openingsOf(plan).filter((o) => !set.has(o.wallId));
  if (plan.dimensions) {
    plan.dimensions = plan.dimensions.filter((d) => !set.has(d.wall));
    if (!plan.dimensions.length) delete plan.dimensions;
  }
}

const NEAR = 0.75; // px: ends closer than this are the same point

/** Move an end of a wall; walls that end at the same point follow (so a corner stays closed). */
export function moveWallEnd(plan: FloorPlan, id: string, end: 1 | 2, x: number, y: number, joined = true) {
  const walls = wallsOf(plan);
  const w = walls.find((q) => q.id === id);
  if (!w) return;
  const ox = end === 1 ? w.x1 : w.x2;
  const oy = end === 1 ? w.y1 : w.y2;
  const nx = Math.round(x);
  const ny = Math.round(y);
  for (const q of walls) {
    const mine = q === w;
    if (mine || (joined && Math.hypot(q.x1 - ox, q.y1 - oy) <= NEAR)) {
      if (!mine || end === 1) (q.x1 = nx), (q.y1 = ny);
    }
    if (mine || (joined && Math.hypot(q.x2 - ox, q.y2 - oy) <= NEAR)) {
      if (!mine || end === 2) (q.x2 = nx), (q.y2 = ny);
    }
  }
  for (const o of openingsOf(plan)) clampOpening(plan, o);
}

export function moveWalls(plan: FloorPlan, ids: string[], dx: number, dy: number, from: Map<string, { x1: number; y1: number; x2: number; y2: number }>) {
  for (const id of ids) {
    const w = wallsOf(plan).find((q) => q.id === id);
    const o = from.get(id);
    if (!w || !o) continue;
    w.x1 = Math.round(o.x1 + dx);
    w.y1 = Math.round(o.y1 + dy);
    w.x2 = Math.round(o.x2 + dx);
    w.y2 = Math.round(o.y2 + dy);
  }
}

/** Steps of the angle a drawn wall snaps to, degrees. */
export const ANGLE_STEP = 15;

/**
 * Where a drawn point lands, first match wins: on the end of a wall, on the middle of a wall, on a wall's middle line (a wall that
 * ends in the side of another one), in line with the previous point at a multiple of 15 degrees (0 and 90 are the usual ones),
 * or on the grid.
 */
export function snapPoint(plan: FloorPlan, p: Vec, opts: { from?: Vec; tolerance: number; grid?: number; ignore?: string[] }): Vec {
  const tol = opts.tolerance;
  const walls = wallsOf(plan).filter((w) => !opts.ignore?.includes(w.id));
  let best: Vec | null = null;
  let bd = tol;
  for (const w of walls) {
    for (const e of [{ x: w.x1, y: w.y1 }, { x: w.x2, y: w.y2 }]) {
      const d = Math.hypot(e.x - p.x, e.y - p.y);
      if (d < bd) (best = e), (bd = d);
    }
  }
  if (best) return { ...best };
  for (const w of walls) {
    const m = wallPointAt(w, 0.5);
    const d = Math.hypot(m.x - p.x, m.y - p.y);
    if (d < bd) (best = m), (bd = d);
  }
  if (best) return { x: Math.round(best.x), y: Math.round(best.y) };
  let { x, y } = p;
  let angled = false;
  if (opts.from) {
    const dx = x - opts.from.x;
    const dy = y - opts.from.y;
    const len = Math.hypot(dx, dy);
    if (len > tol * 2) {
      const step = (ANGLE_STEP * Math.PI) / 180;
      const ang = Math.round(Math.atan2(dy, dx) / step) * step;
      // distance of the point from the ray at that angle
      const off = Math.abs(-Math.sin(ang) * dx + Math.cos(ang) * dy);
      if (off <= tol) {
        const along = Math.cos(ang) * dx + Math.sin(ang) * dy;
        x = opts.from.x + Math.cos(ang) * along;
        y = opts.from.y + Math.sin(ang) * along;
        angled = true;
      }
    }
  }
  // onto the middle line of a wall (a T-junction), where the point is that close to one
  let near: { point: Vec; dist: number } | null = null;
  for (const w of walls) {
    const n = nearestOnWall(w, { x, y });
    if (n.dist <= tol && n.t > 0.001 && n.t < 0.999 && (!near || n.dist < near.dist)) near = n;
  }
  if (near) return { x: Math.round(near.point.x), y: Math.round(near.point.y) };
  if (opts.grid && opts.grid > 0) {
    if (!angled) {
      x = Math.round(x / opts.grid) * opts.grid;
      y = Math.round(y / opts.grid) * opts.grid;
    }
  }
  return { x: Math.round(x), y: Math.round(y) };
}

/** Walls from the line and rectangle shapes (a rectangle gives four); the shapes are kept. Returns the new walls. */
export function wallsFromShapes(plan: FloorPlan, shapes: FloorShape[]): FloorWall[] {
  const out: FloorWall[] = [];
  for (const s of shapes) {
    if (s.type === 'line') out.push(addWall(plan, s.x, s.y, s.x + s.w, s.y + s.h, s.layer));
    else if (s.type === 'rect') {
      const [x1, x2] = [Math.min(s.x, s.x + s.w), Math.max(s.x, s.x + s.w)];
      const [y1, y2] = [Math.min(s.y, s.y + s.h), Math.max(s.y, s.y + s.h)];
      out.push(addWall(plan, x1, y1, x2, y1, s.layer), addWall(plan, x2, y1, x2, y2, s.layer), addWall(plan, x2, y2, x1, y2, s.layer), addWall(plan, x1, y2, x1, y1, s.layer));
    }
  }
  return out;
}

// ---------------------------------------------------------------- doors and windows

export const OPENING_PRESETS: { id: string; label: string; kind: FloorOpeningKind; widthMm: number; heightMm: number; sillMm: number; swing?: 'left' | 'right' | 'none' }[] = [
  { id: 'door', label: 'Door 900 x 2100', kind: 'door', widthMm: 900, heightMm: 2100, sillMm: 0, swing: 'right' },
  { id: 'door-wide', label: 'Door 1000 x 2100', kind: 'door', widthMm: 1000, heightMm: 2100, sillMm: 0, swing: 'right' },
  { id: 'door-int', label: 'Interior door 800 x 2000', kind: 'door', widthMm: 800, heightMm: 2000, sillMm: 0, swing: 'right' },
  { id: 'door-double', label: 'Double door 1600 x 2100', kind: 'door', widthMm: 1600, heightMm: 2100, sillMm: 0, swing: 'none' },
  { id: 'door-garage', label: 'Garage door 2500 x 2125', kind: 'door', widthMm: 2500, heightMm: 2125, sillMm: 0, swing: 'none' },
  { id: 'window', label: 'Window 1200 x 1200', kind: 'window', widthMm: 1200, heightMm: 1200, sillMm: 900 },
  { id: 'window-small', label: 'Window 600 x 600', kind: 'window', widthMm: 600, heightMm: 600, sillMm: 1200 },
  { id: 'window-wide', label: 'Window 2000 x 1400', kind: 'window', widthMm: 2000, heightMm: 1400, sillMm: 800 },
  { id: 'window-french', label: 'Balcony door 900 x 2200', kind: 'window', widthMm: 900, heightMm: 2200, sillMm: 0 },
  { id: 'opening', label: 'Opening 1000 x 2100', kind: 'opening', widthMm: 1000, heightMm: 2100, sillMm: 0 },
];

/** Where along the wall (mm from its start) an opening lies. */
export function openingSpan(plan: Pick<FloorPlan, 'pxPerM'>, wall: FloorWall, o: FloorOpening): { from: number; to: number; centre: number } {
  const len = wallLengthMm(plan, wall);
  const centre = o.t * len;
  return { from: centre - o.widthMm / 2, to: centre + o.widthMm / 2, centre };
}

/** Keep an opening inside its wall: narrower when the wall is short, never above the wall, centre in range. */
export function clampOpening(plan: FloorPlan, o: FloorOpening) {
  const wall = wallsOf(plan).find((w) => w.id === o.wallId);
  if (!wall) return;
  const len = wallLengthMm(plan, wall);
  o.widthMm = Math.round(Math.max(100, Math.min(o.widthMm, Math.max(100, len - 100))));
  o.sillMm = Math.max(0, Math.round(o.sillMm));
  const top = (wall.baseMm ?? 0) + wall.heightMm;
  o.heightMm = Math.round(Math.max(100, Math.min(o.heightMm, Math.max(100, top - o.sillMm))));
  const half = o.widthMm / 2 / Math.max(len, 1);
  o.t = Math.min(1 - half, Math.max(half, o.t));
}

/** The nearest wall to a point and where on it, if within `tolerance` px (distance to the wall's middle line). */
export function nearestWall(plan: FloorPlan, p: Vec, tolerance: number): { wall: FloorWall; t: number; dist: number } | null {
  let best: { wall: FloorWall; t: number; dist: number } | null = null;
  for (const w of wallsOf(plan)) {
    if (wallLengthPx(w) < 1e-3) continue;
    const { t, dist } = nearestOnWall(w, p);
    if (dist <= tolerance && (!best || dist < best.dist)) best = { wall: w, t, dist };
  }
  return best;
}

function overlaps(plan: FloorPlan, wall: FloorWall, o: FloorOpening, ignore?: string): boolean {
  const a = openingSpan(plan, wall, o);
  return openingsOf(plan).some((q) => {
    if (q.wallId !== wall.id || q.id === o.id || q.id === ignore) return false;
    const b = openingSpan(plan, wall, q);
    return a.from < b.to && b.from < a.to;
  });
}

/** Put a door / window on the wall nearest to a point. Null when there is no wall near or no room left on it. */
export function addOpening(plan: FloorPlan, kind: FloorOpeningKind, p: Vec, tolerance: number, preset?: Partial<FloorOpening>): FloorOpening | null {
  const hit = nearestWall(plan, p, tolerance);
  if (!hit) return null;
  const base = OPENING_PRESETS.find((x) => x.kind === kind) ?? OPENING_PRESETS[0];
  const o: FloorOpening = {
    id: floorUid('o'),
    wallId: hit.wall.id,
    kind,
    t: hit.t,
    widthMm: base.widthMm,
    heightMm: base.heightMm,
    sillMm: base.sillMm,
    ...(kind === 'door' ? { swing: base.swing ?? 'right' } : {}),
    ...preset,
  };
  clampOpening(plan, o);
  if (overlaps(plan, hit.wall, o)) return null;
  (plan.openings ??= []).push(o);
  return o;
}

/** Slide an opening to the point (on its wall, or on another one when the point is nearer to that). False when it would overlap another. */
export function moveOpening(plan: FloorPlan, id: string, p: Vec, tolerance: number): boolean {
  const o = openingsOf(plan).find((q) => q.id === id);
  if (!o) return false;
  const hit = nearestWall(plan, p, tolerance);
  if (!hit) return false;
  const next: FloorOpening = { ...o, wallId: hit.wall.id, t: hit.t };
  clampOpening(plan, next);
  if (overlaps(plan, hit.wall, next, o.id)) return false;
  Object.assign(o, next);
  return true;
}

export function removeOpenings(plan: FloorPlan, ids: string[]) {
  const set = new Set(ids);
  plan.openings = openingsOf(plan).filter((o) => !set.has(o.id));
}

/** The four corners (px) of a wall's footprint: its middle line widened by half the thickness on each side. */
export function wallOutline(plan: FloorPlan, w: FloorWall): Vec[] {
  const half = mmToPx(plan, w.thicknessMm) / 2;
  const pl = wallPolyline(w);
  // each point of the middle line is moved to both sides along the normal there (at a bend of a curve, along the mean of both pieces)
  const normals = pl.map((_, i) => {
    const a = pl[Math.max(0, i - 1)];
    const b = pl[Math.min(pl.length - 1, i + 1)];
    const l = Math.hypot(b.x - a.x, b.y - a.y) || 1;
    return { x: (b.y - a.y) / l, y: -(b.x - a.x) / l };
  });
  return [...pl.map((p, i) => ({ x: p.x + normals[i].x * half, y: p.y + normals[i].y * half })), ...pl.map((p, i) => ({ x: p.x - normals[i].x * half, y: p.y - normals[i].y * half })).reverse()];
}

/** The two ends (px) of an opening along its wall. */
export function openingEnds(plan: FloorPlan, w: FloorWall, o: FloorOpening): [Vec, Vec] {
  const len = wallLengthPx(w) || 1;
  const half = mmToPx(plan, o.widthMm) / 2 / len;
  return [wallPointAt(w, Math.max(0, o.t - half)), wallPointAt(w, Math.min(1, o.t + half))];
}

// ---------------------------------------------------------------- rooms

export interface Room {
  /** Stable while the walls around do not change: made from the corner points. */
  id: string;
  /** Corners of the room along the middle lines of its walls, px. */
  polygon: Vec[];
  areaM2: number;
  /** The name pinned inside, else "Room n". */
  name: string;
  /** A point inside the room (for labels). */
  centre: Vec;
  /** Walls bounding the room (ids of the walls drawn, a wall touching two rooms is in both). */
  wallIds: string[];
}

function inside(poly: Vec[], p: Vec): boolean {
  let c = false;
  for (let i = 0, j = poly.length - 1; i < poly.length; j = i++) {
    const a = poly[i];
    const b = poly[j];
    if (a.y > p.y !== b.y > p.y && p.x < ((b.x - a.x) * (p.y - a.y)) / (b.y - a.y) + a.x) c = !c;
  }
  return c;
}

const shoelace = (poly: Vec[]) => poly.reduce((s, a, i) => s + (a.x * poly[(i + 1) % poly.length].y - poly[(i + 1) % poly.length].x * a.y), 0) / 2;

/** A point inside a (possibly concave) polygon: the middle of the longest horizontal chord through the middle of its height. */
function interiorPoint(poly: Vec[]): Vec {
  const ys = poly.map((p) => p.y);
  const y = (Math.min(...ys) + Math.max(...ys)) / 2 + 0.013;
  const xs: number[] = [];
  for (let i = 0, j = poly.length - 1; i < poly.length; j = i++) {
    const a = poly[i];
    const b = poly[j];
    if (a.y > y !== b.y > y) xs.push(a.x + ((y - a.y) / (b.y - a.y)) * (b.x - a.x));
  }
  xs.sort((a, b) => a - b);
  let best = { w: -1, x: poly[0].x };
  for (let i = 0; i + 1 < xs.length; i += 2) if (xs[i + 1] - xs[i] > best.w) best = { w: xs[i + 1] - xs[i], x: (xs[i] + xs[i + 1]) / 2 };
  return { x: best.x, y };
}

/**
 * The closed areas the walls enclose, found by splitting walls where they meet and walking the faces of the resulting graph.
 * Rooms are on the inside of the middle lines of the walls.
 */
export function detectRooms(plan: FloorPlan): Room[] {
  const walls = flatWalls(plan).filter((w) => wallLengthPx(w) > NEAR);
  if (!walls.length) return [];
  // nodes: points merged within NEAR
  const nodes: Vec[] = [];
  const nodeAt = (p: Vec): number => {
    const i = nodes.findIndex((n) => Math.hypot(n.x - p.x, n.y - p.y) <= NEAR);
    if (i >= 0) return i;
    nodes.push({ x: p.x, y: p.y });
    return nodes.length - 1;
  };
  // split every wall at the ends of the others lying on it and at crossings
  const cuts = walls.map((): number[] => []);
  walls.forEach((a, i) => {
    walls.forEach((b, j) => {
      if (i === j) return;
      const dx = a.x2 - a.x1;
      const dy = a.y2 - a.y1;
      const l2 = dx * dx + dy * dy;
      for (const e of [{ x: b.x1, y: b.y1 }, { x: b.x2, y: b.y2 }]) {
        const t = ((e.x - a.x1) * dx + (e.y - a.y1) * dy) / l2;
        if (t > 0 && t < 1 && Math.hypot(a.x1 + t * dx - e.x, a.y1 + t * dy - e.y) <= NEAR) cuts[i].push(t);
      }
      // proper crossing
      const ex = b.x2 - b.x1;
      const ey = b.y2 - b.y1;
      const den = dx * ey - dy * ex;
      if (Math.abs(den) > 1e-9) {
        const t = ((b.x1 - a.x1) * ey - (b.y1 - a.y1) * ex) / den;
        const u = ((b.x1 - a.x1) * dy - (b.y1 - a.y1) * dx) / den;
        if (t > 0 && t < 1 && u > 0 && u < 1) cuts[i].push(t);
      }
    });
  });
  const edges = new Map<string, { a: number; b: number; walls: Set<string> }>();
  walls.forEach((w, i) => {
    const ts = [0, ...cuts[i].sort((p, q) => p - q), 1];
    for (let k = 0; k + 1 < ts.length; k++) {
      const pa = nodeAt({ x: w.x1 + (w.x2 - w.x1) * ts[k], y: w.y1 + (w.y2 - w.y1) * ts[k] });
      const pb = nodeAt({ x: w.x1 + (w.x2 - w.x1) * ts[k + 1], y: w.y1 + (w.y2 - w.y1) * ts[k + 1] });
      if (pa === pb) continue;
      const key = pa < pb ? `${pa}-${pb}` : `${pb}-${pa}`;
      const e = edges.get(key) ?? { a: Math.min(pa, pb), b: Math.max(pa, pb), walls: new Set<string>() };
      e.walls.add(w.id);
      edges.set(key, e);
    }
  });
  // neighbours of every node by angle
  const adj: { to: number; angle: number }[][] = nodes.map(() => []);
  for (const e of edges.values()) {
    adj[e.a].push({ to: e.b, angle: Math.atan2(nodes[e.b].y - nodes[e.a].y, nodes[e.b].x - nodes[e.a].x) });
    adj[e.b].push({ to: e.a, angle: Math.atan2(nodes[e.a].y - nodes[e.b].y, nodes[e.a].x - nodes[e.b].x) });
  }
  adj.forEach((l) => l.sort((p, q) => p.angle - q.angle));
  const used = new Set<string>();
  const rooms: Room[] = [];
  const labels = plan.rooms ?? [];
  for (const [u0, list] of adj.entries()) {
    for (const first of list) {
      if (used.has(`${u0}>${first.to}`)) continue;
      const face: number[] = [];
      let u = u0;
      let v = first.to;
      let guard = 0;
      while (!used.has(`${u}>${v}`) && guard++ < 10_000) {
        used.add(`${u}>${v}`);
        face.push(u);
        const nb = adj[v];
        const back = nb.findIndex((x) => x.to === u);
        // the next edge: the one just before the way back in angular order (turn as far as possible in one direction)
        const next = nb[(back - 1 + nb.length) % nb.length];
        u = v;
        v = next.to;
      }
      if (face.length < 3) continue;
      const poly = face.map((i) => nodes[i]);
      const area = shoelace(poly);
      // in y-down pixel coordinates the walk above runs clockwise on the screen (positive area) around a room
      if (area <= 1) continue;
      const wallIds = new Set<string>();
      face.forEach((a, i) => {
        const b = face[(i + 1) % face.length];
        const e = edges.get(a < b ? `${a}-${b}` : `${b}-${a}`);
        e?.walls.forEach((w) => wallIds.add(parentWallId(w)));
      });
      const centre = interiorPoint(poly);
      const id = 'r' + poly.map((p) => `${Math.round(p.x)},${Math.round(p.y)}`).sort().join('|');
      const px = scaleOf(plan);
      rooms.push({ id, polygon: poly.map((p) => ({ ...p })), areaM2: area / (px * px), name: '', centre, wallIds: Array.from(wallIds) });
    }
  }
  rooms.sort((a, b) => a.centre.y - b.centre.y || a.centre.x - b.centre.x);
  let n = 0;
  for (const r of rooms) {
    const label = labels.find((l: FloorRoomLabel) => inside(r.polygon, l));
    r.name = label?.name || `Room ${++n}`;
  }
  return rooms;
}

/** Name a room: the label pinned inside it is replaced (an empty name takes it away and the room is numbered again). */
export function setRoomName(plan: FloorPlan, room: Room, name: string) {
  const labels = (plan.rooms ?? []).filter((l) => !inside(room.polygon, l));
  const clean = name.trim().slice(0, 60);
  if (clean) labels.push({ id: floorUid('rm'), x: Math.round(room.centre.x), y: Math.round(room.centre.y), name: clean });
  if (labels.length) plan.rooms = labels;
  else delete plan.rooms;
}

/** Which room (if any) holds a point. */
export const pointInPolygon = inside;
export const roomAt = (rooms: Room[], p: Vec): Room | undefined => rooms.find((r) => inside(r.polygon, p));
