// The roof: its corners (nodes), surfaces (faces) and real measures; what a face is (slope, direction, true area), and the usual roof
// shapes (flat, mono-pitch, gable, hip) drawn from a rectangle.
import { SLAB_MM } from './stairs';
import { ceilingHeight, flatWalls, pxToMm } from './walls';
import type { FloorPlan, Project, Roof, RoofFace, RoofNode, Vec } from './types';

let counter = 0;
export const roofUid = (prefix: string): string => `${prefix}${Date.now().toString(36).slice(-4)}${(counter++).toString(36)}${Math.random().toString(36).slice(2, 5)}`;

export const createRoof = (): Roof => ({ nodes: [], faces: [], lengths: [], thicknessMm: 250, overhangMm: 400 });

export const roofNode = (roof: Pick<Roof, 'nodes'>, id: string): RoofNode | undefined => roof.nodes.find((n) => n.id === id);
export const faceNodes = (roof: Pick<Roof, 'nodes'>, f: RoofFace): RoofNode[] => f.nodes.map((id) => roofNode(roof, id)).filter((n): n is RoofNode => !!n);

export function addRoofNode(roof: Roof, x: number, y: number, h = 0, fixed = false): RoofNode {
  const n: RoofNode = { id: roofUid('n'), x: Math.round(x), y: Math.round(y), h, ...(fixed ? { fixed: true as const } : {}) };
  roof.nodes.push(n);
  return n;
}
export function addRoofFace(roof: Roof, nodes: string[], opts: Partial<Omit<RoofFace, 'id' | 'nodes'>> = {}): RoofFace {
  const f: RoofFace = { id: roofUid('f'), nodes, ...opts };
  roof.faces.push(f);
  return f;
}

/** Remove a node with the faces and measures that use it. */
export function removeRoofNode(roof: Roof, id: string) {
  roof.nodes = roof.nodes.filter((n) => n.id !== id);
  roof.faces = roof.faces.filter((f) => !f.nodes.includes(id));
  roof.lengths = roof.lengths.filter((l) => l.a !== id && l.b !== id);
  dropLoose(roof);
}
export function removeRoofFace(roof: Roof, id: string) {
  roof.faces = roof.faces.filter((f) => f.id !== id);
  dropLoose(roof);
}
/** Nodes no face uses (and measures to them) go. */
function dropLoose(roof: Roof) {
  const used = new Set(roof.faces.flatMap((f) => f.nodes));
  roof.nodes = roof.nodes.filter((n) => used.has(n.id));
  roof.lengths = roof.lengths.filter((l) => used.has(l.a) && used.has(l.b));
}

/** The plane h = a x + b y + c through the corners of a face (least squares, x and y in metres). */
export function facePlane(roof: Pick<Roof, 'nodes'>, f: RoofFace): { a: number; b: number; c: number } {
  const pts = faceNodes(roof, f);
  const n = pts.length;
  if (n < 3) return { a: 0, b: 0, c: pts[0]?.h ?? 0 };
  const mx = pts.reduce((s, p) => s + p.x, 0) / n / 1000;
  const my = pts.reduce((s, p) => s + p.y, 0) / n / 1000;
  const mh = pts.reduce((s, p) => s + p.h, 0) / n;
  let sxx = 0, sxy = 0, syy = 0, sxh = 0, syh = 0;
  for (const p of pts) {
    const x = p.x / 1000 - mx;
    const y = p.y / 1000 - my;
    const h = p.h - mh;
    sxx += x * x;
    sxy += x * y;
    syy += y * y;
    sxh += x * h;
    syh += y * h;
  }
  const det = sxx * syy - sxy * sxy;
  if (Math.abs(det) < 1e-9) return { a: 0, b: 0, c: mh };
  const a = (sxh * syy - syh * sxy) / det; // mm of height per metre of plan
  const b = (syh * sxx - sxh * sxy) / det;
  return { a, b, c: mh - a * mx - b * my };
}

export interface FaceStats {
  /** Area on the plan, m2, and the real area of the sloping surface. */
  planAreaM2: number;
  areaM2: number;
  /** The angle with the horizontal, degrees. */
  pitchDeg: number;
  /** The direction the water runs off to, degrees clockwise from the top of the plan (0 = up on the plan); `null` on a flat face. */
  azimuthDeg: number | null;
  centroid: { x: number; y: number; h: number };
  /** Height of the lowest and highest corner above the eaves, mm. */
  low: number;
  high: number;
}

export const polygonAreaMm2 = (p: Vec[]): number => Math.abs(p.reduce((s, a, i) => s + (a.x * p[(i + 1) % p.length].y - p[(i + 1) % p.length].x * a.y), 0) / 2);

export function faceStats(roof: Pick<Roof, 'nodes'>, f: RoofFace): FaceStats {
  const pts = faceNodes(roof, f);
  const plan = polygonAreaMm2(pts.map((p) => ({ x: p.x, y: p.y }))) / 1e6;
  const { a, b } = facePlane(roof, f);
  const slope = Math.hypot(a, b) / 1000; // rise per run
  const flat = slope < 1e-3;
  const n = Math.max(1, pts.length);
  const cx = pts.reduce((s, p) => s + p.x, 0) / n;
  const cy = pts.reduce((s, p) => s + p.y, 0) / n;
  const ch = pts.reduce((s, p) => s + p.h, 0) / n;
  // the water runs downhill: against the gradient (a east, b south); compass: 0 = north = up on the plan (-y)
  const az = flat ? null : (((Math.atan2(-a, b) * 180) / Math.PI) + 360) % 360;
  return {
    planAreaM2: plan,
    areaM2: plan * Math.sqrt(1 + slope * slope),
    pitchDeg: (Math.atan(slope) * 180) / Math.PI,
    azimuthDeg: az,
    centroid: { x: cx, y: cy, h: ch },
    low: Math.min(...pts.map((p) => p.h), 0),
    high: Math.max(...pts.map((p) => p.h), 0),
  };
}

/** Height of the roof surface above the eaves at a place on the plan (mm), by the face that covers it; null = no face there. */
export function roofHeightAt(roof: Roof, x: number, y: number): number | null {
  for (const f of roof.faces) {
    const poly = faceNodes(roof, f).map((p) => ({ x: p.x, y: p.y }));
    if (!pointIn(poly, { x, y })) continue;
    const { a, b, c } = facePlane(roof, f);
    return a * (x / 1000) + b * (y / 1000) + c;
  }
  return null;
}
const pointIn = (poly: Vec[], p: Vec): boolean => {
  let inside = false;
  for (let i = 0, j = poly.length - 1; i < poly.length; j = i++) {
    if (poly[i].y > p.y !== poly[j].y > p.y && p.x < ((poly[j].x - poly[i].x) * (p.y - poly[i].y)) / (poly[j].y - poly[i].y) + poly[i].x) inside = !inside;
  }
  return inside;
};

export interface RoofEdge {
  a: string;
  b: string;
  faces: string[];
}
/** The edges of the faces, each once, with the faces that share it (a ridge or hip has two). */
export function roofEdges(roof: Roof): RoofEdge[] {
  const map = new Map<string, RoofEdge>();
  for (const f of roof.faces) {
    f.nodes.forEach((a, i) => {
      const b = f.nodes[(i + 1) % f.nodes.length];
      const key = a < b ? `${a}|${b}` : `${b}|${a}`;
      const e = map.get(key) ?? map.set(key, { a: a < b ? a : b, b: a < b ? b : a, faces: [] }).get(key)!;
      e.faces.push(f.id);
    });
  }
  return [...map.values()];
}

export function edgeLength(roof: Pick<Roof, 'nodes'>, a: string, b: string): { planMm: number; trueMm: number } {
  const p = roofNode(roof, a);
  const q = roofNode(roof, b);
  if (!p || !q) return { planMm: 0, trueMm: 0 };
  const plan = Math.hypot(p.x - q.x, p.y - q.y);
  return { planMm: plan, trueMm: Math.hypot(plan, p.h - q.h) };
}

/** The angle at a corner of a face (degrees, in the plane of the face's plan), between its two edges. */
export function cornerAngle(roof: Pick<Roof, 'nodes'>, f: RoofFace, index: number): number {
  const pts = faceNodes(roof, f);
  const [p, c, n] = [pts[(index + pts.length - 1) % pts.length], pts[index], pts[(index + 1) % pts.length]];
  const u = { x: p.x - c.x, y: p.y - c.y, h: p.h - c.h };
  const v = { x: n.x - c.x, y: n.y - c.y, h: n.h - c.h };
  const dot = u.x * v.x + u.y * v.y + u.h * v.h;
  return (Math.acos(Math.max(-1, Math.min(1, dot / ((Math.hypot(u.x, u.y, u.h) * Math.hypot(v.x, v.y, v.h)) || 1)))) * 180) / Math.PI;
}

export const roofTopMm = (roof: Pick<Roof, 'nodes'>): number => Math.max(0, ...roof.nodes.map((n) => n.h));
export function roofBounds(roof: Pick<Roof, 'nodes'>): { x1: number; y1: number; x2: number; y2: number } {
  if (!roof.nodes.length) return { x1: 0, y1: 0, x2: 1000, y2: 1000 };
  return { x1: Math.min(...roof.nodes.map((n) => n.x)), y1: Math.min(...roof.nodes.map((n) => n.y)), x2: Math.max(...roof.nodes.map((n) => n.x)), y2: Math.max(...roof.nodes.map((n) => n.y)) };
}

// ---------------------------------------------------------------- the usual shapes

export interface RoofRect {
  x: number;
  y: number;
  w: number;
  h: number;
}
export type RoofShape = 'flat' | 'mono' | 'gable' | 'hip';

/**
 * A roof of a usual shape over a rectangle (the outer walls, mm) with an overhang. The eave corners are at the eaves (height 0), the ridge and
 * the high edge are found from the pitch (call `solveRoof` after). `ridge` is the direction of the ridge: 'x' (along the long way east-west) or 'y'.
 */
export function makeRoof(shape: RoofShape, rect: RoofRect, opts: { pitchDeg?: number; overhangMm?: number; ridge?: 'x' | 'y'; parapetMm?: number } = {}): Roof {
  const roof = createRoof();
  const o = opts.overhangMm ?? roof.overhangMm;
  roof.overhangMm = o;
  const x1 = rect.x - o, y1 = rect.y - o, x2 = rect.x + rect.w + o, y2 = rect.y + rect.h + o;
  const pitch = opts.pitchDeg ?? 30;
  const corner = (x: number, y: number) => addRoofNode(roof, x, y, 0, true);
  const nw = corner(x1, y1), ne = corner(x2, y1), se = corner(x2, y2), sw = corner(x1, y2);
  if (shape === 'flat') {
    addRoofFace(roof, [nw.id, ne.id, se.id, sw.id], { flat: true, name: 'Flat roof' });
    roof.parapetMm = opts.parapetMm ?? 300;
    return roof;
  }
  if (shape === 'mono') {
    // the north edge is the high one
    delete nw.fixed;
    delete ne.fixed;
    nw.h = ne.h = ((y2 - y1) / 1000) * Math.tan((pitch * Math.PI) / 180) * 1000;
    addRoofFace(roof, [nw.id, ne.id, se.id, sw.id], { pitchDeg: pitch, name: 'Roof surface' });
    return roof;
  }
  const alongX = (opts.ridge ?? (x2 - x1 >= y2 - y1 ? 'x' : 'y')) === 'x';
  const tan = Math.tan((pitch * Math.PI) / 180);
  if (shape === 'gable') {
    if (alongX) {
      const ym = (y1 + y2) / 2;
      const rh = ((y2 - y1) / 2) * tan;
      const rw = addRoofNode(roof, x1, ym, rh), re = addRoofNode(roof, x2, ym, rh);
      addRoofFace(roof, [nw.id, ne.id, re.id, rw.id], { pitchDeg: pitch, name: 'North slope' });
      addRoofFace(roof, [rw.id, re.id, se.id, sw.id], { pitchDeg: pitch, name: 'South slope' });
    } else {
      const xm = (x1 + x2) / 2;
      const rh = ((x2 - x1) / 2) * tan;
      const rn = addRoofNode(roof, xm, y1, rh), rs = addRoofNode(roof, xm, y2, rh);
      addRoofFace(roof, [nw.id, rn.id, rs.id, sw.id], { pitchDeg: pitch, name: 'West slope' });
      addRoofFace(roof, [rn.id, ne.id, se.id, rs.id], { pitchDeg: pitch, name: 'East slope' });
    }
    return roof;
  }
  // hip: the ridge is shortened by the half width at each end
  const short = Math.min(x2 - x1, y2 - y1);
  const rh = (short / 2) * tan;
  if (alongX) {
    const ym = (y1 + y2) / 2;
    const rw = addRoofNode(roof, x1 + short / 2, ym, rh), re = addRoofNode(roof, x2 - short / 2, ym, rh);
    addRoofFace(roof, [nw.id, ne.id, re.id, rw.id], { pitchDeg: pitch, name: 'North slope' });
    addRoofFace(roof, [ne.id, se.id, re.id], { pitchDeg: pitch, name: 'East hip' });
    addRoofFace(roof, [rw.id, re.id, se.id, sw.id], { pitchDeg: pitch, name: 'South slope' });
    addRoofFace(roof, [nw.id, rw.id, sw.id], { pitchDeg: pitch, name: 'West hip' });
  } else {
    const xm = (x1 + x2) / 2;
    const rn = addRoofNode(roof, xm, y1 + short / 2, rh), rs = addRoofNode(roof, xm, y2 - short / 2, rh);
    addRoofFace(roof, [nw.id, rn.id, rs.id, sw.id], { pitchDeg: pitch, name: 'West slope' });
    addRoofFace(roof, [nw.id, ne.id, rn.id], { pitchDeg: pitch, name: 'North hip' });
    addRoofFace(roof, [rn.id, ne.id, se.id, rs.id], { pitchDeg: pitch, name: 'East slope' });
    addRoofFace(roof, [sw.id, rs.id, se.id], { pitchDeg: pitch, name: 'South hip' });
  }
  return roof;
}

// ---------------------------------------------------------------- the roof on the building


/** The highest floor plan: the roof is on it. */
export function topPlan(project: Pick<Project, 'floorPlans'>): FloorPlan | null {
  return [...project.floorPlans].sort((a, b) => (b.elevationMm ?? 0) - (a.elevationMm ?? 0))[0] ?? null;
}
/** The outer rectangle of the walls of the top plan, in the frame of the building (mm east, south); null without walls. */
export function buildingRect(project: Pick<Project, 'floorPlans'>): RoofRect | null {
  const plan = topPlan(project);
  if (!plan) return null;
  const walls = flatWalls(plan);
  if (!walls.length) return null;
  const xs = walls.flatMap((w) => [w.x1, w.x2]).map((px) => pxToMm(plan, px) + (plan.offsetMm?.x ?? 0));
  const ys = walls.flatMap((w) => [w.y1, w.y2]).map((px) => pxToMm(plan, px) + (plan.offsetMm?.z ?? 0));
  const x = Math.min(...xs);
  const y = Math.min(...ys);
  return { x, y, w: Math.max(...xs) - x, h: Math.max(...ys) - y };
}
/** Height of the eaves above the ground (mm): the floor of the top plan, its ceiling and the slab. */
export function roofBaseMm(project: Pick<Project, 'floorPlans'>): number {
  const plan = topPlan(project);
  return plan ? (plan.elevationMm ?? 0) + ceilingHeight(plan) + SLAB_MM : 3000;
}
