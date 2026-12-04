// What the 3D view of a floor plan is made of, as plain numbers (millimetres): heights of layers, the pieces of a wall around its
// doors and windows, outlines of rooms. The three.js side only turns these into meshes.
import type { FloorLayer, FloorOpening, FloorPlan, FloorWall, Vec } from './types';
import { ceilingHeight, mmToPx, flatOpenings, pxToMm, wallLengthMm, flatWalls } from './walls';

/** Height of a layer above the floor of its plan (mm): its own, else the ceiling for the layer called ceiling, else the floor. */
export function layerElevation(plan: Pick<FloorPlan, 'ceilingHeightMm'>, layer: Pick<FloorLayer, 'id' | 'elevationMm'> | undefined): number {
  if (!layer) return 0;
  if (typeof layer.elevationMm === 'number') return layer.elevationMm;
  return layer.id === 'ceiling' ? ceilingHeight(plan) : 0;
}

/** World position (mm) of a point of the plan: x to the right, z towards the viewer (the plan's y), y is the height. */
export const toWorld = (plan: Pick<FloorPlan, 'pxPerM'>, p: Vec): { x: number; z: number } => ({ x: pxToMm(plan, p.x), z: pxToMm(plan, p.y) });

export type PieceKind = 'wall' | 'glass' | 'door';
/** A box of a wall in the wall's own frame: s along the wall from its start, y up, all mm. */
export interface WallPiece {
  kind: PieceKind;
  s0: number;
  s1: number;
  y0: number;
  y1: number;
  /** The opening this piece fills or frames. */
  opening?: string;
  /** Where the two edges of the start / end of a wall piece are along the wall ([the -z edge, the +z edge]) when the end is mitred; missing = square. */
  cut0?: [number, number];
  cut1?: [number, number];
}

const NEAR_PX = 0.75;
const cross2 = (a: Vec, b: Vec) => a.x * b.y - a.y * b.x;

/**
 * How far the two edges of a wall run past its end (px, along the wall, outwards) where it meets other walls: mitred with the wall that
 * ends there (the outer edges meet in the outer corner, the inner ones in the inner corner), cut at the middle line of a wall it ends
 * in the side of, and half a thickness past the end where three or more meet. [the -z edge, the +z edge]; z is to the right of the way
 * the wall goes (y down).
 */
export function wallEndCuts(plan: FloorPlan, w: FloorWall, end: 1 | 2): [number, number] {
  const L = Math.hypot(w.x2 - w.x1, w.y2 - w.y1);
  if (L < 1e-6) return [0, 0];
  const P: Vec = end === 1 ? { x: w.x1, y: w.y1 } : { x: w.x2, y: w.y2 };
  const dA: Vec = { x: (w.x2 - w.x1) / L, y: (w.y2 - w.y1) / L };
  const u: Vec = end === 2 ? dA : { x: -dA.x, y: -dA.y };
  const z: Vec = { x: -dA.y, y: dA.x };
  const hA = mmToPx(plan, w.thicknessMm) / 2;
  // the other walls at this end: those that end there (the way they leave) and those that pass through it
  const ends: { d: Vec; h: number }[] = [];
  const through: { d: Vec; h: number }[] = [];
  for (const q of flatWalls(plan)) {
    if (q === w || q.id === w.id) continue;
    const l = Math.hypot(q.x2 - q.x1, q.y2 - q.y1);
    if (l < 1e-6) continue;
    const dq = { x: (q.x2 - q.x1) / l, y: (q.y2 - q.y1) / l };
    const h = mmToPx(plan, q.thicknessMm) / 2;
    if (Math.hypot(q.x1 - P.x, q.y1 - P.y) <= NEAR_PX) ends.push({ d: dq, h });
    else if (Math.hypot(q.x2 - P.x, q.y2 - P.y) <= NEAR_PX) ends.push({ d: { x: -dq.x, y: -dq.y }, h });
    else {
      const t = ((P.x - q.x1) * dq.x + (P.y - q.y1) * dq.y) / l;
      const dist = Math.abs((P.x - q.x1) * dq.y - (P.y - q.y1) * dq.x);
      if (t > 0 && t < 1 && dist <= NEAR_PX) through.push({ d: dq, h });
    }
  }
  const cap = 2 * Math.max(hA, ...ends.map((e) => e.h)); // a very sharp corner does not grow a spike
  const clamp = (e: number) => Math.max(-L / 2, Math.min(cap, e));
  const edgeAt = (sigma: number, d: Vec, h: number): number | null => {
    const nb: Vec = { x: -d.y, y: d.x };
    const den = cross2(u, d);
    if (Math.abs(den) < 1e-6) return null;
    const vals = [1, -1].map((tau) => cross2({ x: tau * h * nb.x - sigma * hA * z.x, y: tau * h * nb.y - sigma * hA * z.y }, d) / den);
    // the edge on the side the other wall leaves to is the inner one of the corner
    const inner = sigma * (z.x * d.x + z.y * d.y) > 0;
    return inner ? Math.min(...vals) : Math.max(...vals);
  };
  if (ends.length === 1 && !through.length) {
    const r = ([-1, 1] as const).map((sg) => edgeAt(sg, ends[0].d, ends[0].h) ?? 0).map(clamp);
    return [r[0], r[1]];
  }
  if (!ends.length && through.length === 1) {
    // ends in the side of a wall: both edges reach its middle line
    const d = through[0].d;
    const den = cross2(u, d);
    if (Math.abs(den) < 1e-6) return [0, 0];
    const r = ([-1, 1] as const).map((sg) => clamp(cross2({ x: -sg * hA * z.x, y: -sg * hA * z.y }, d) / den));
    return [r[0], r[1]];
  }
  if (!ends.length && !through.length) return [0, 0];
  return [hA, hA];
}

/**
 * The boxes a wall is built from: solid pieces between its openings, above and below each of them, the glass of windows and
 * the leaf of doors; and a half thickness extra at an end that meets another wall, so corners are filled.
 */
export function wallPieces(plan: FloorPlan, w: FloorWall): WallPiece[] {
  const L = wallLengthMm(plan, w);
  const base = w.baseMm ?? 0;
  const top = base + w.heightMm;
  const out: WallPiece[] = [];
  const toMm = (v: number) => pxToMm(plan, v);
  // how far the two edges of each end run past it (mm): [-z edge, +z edge]
  const c0 = wallEndCuts(plan, w, 1).map(toMm) as [number, number];
  const c1 = wallEndCuts(plan, w, 2).map(toMm) as [number, number];
  const ext0 = Math.max(0, c0[0], c0[1]);
  const ext1 = Math.max(0, c1[0], c1[1]);
  const ops = flatOpenings(plan)
    .filter((o) => o.wallId === w.id)
    .map((o) => ({ o, from: Math.max(0, o.t * L - o.widthMm / 2), to: Math.min(L, o.t * L + o.widthMm / 2) }))
    .filter((x) => x.to - x.from > 1)
    .sort((a, b) => a.from - b.from);
  let cursor = ext0 ? -ext0 : 0;
  const solid = (s0: number, s1: number, y0 = base, y1 = top) => {
    if (s1 - s0 <= 0.5 || y1 - y0 <= 0.5) return;
    const piece: WallPiece = { kind: 'wall', s0, s1, y0, y1 };
    // the first and the last piece end in the mitre of the corner
    if (s0 === (ext0 ? -ext0 : 0) && y0 === base && y1 === top && (c0[0] || c0[1])) piece.cut0 = [-c0[0], -c0[1]];
    if (s1 === L + ext1 && y0 === base && y1 === top && (c1[0] || c1[1])) piece.cut1 = [L + c1[0], L + c1[1]];
    out.push(piece);
  };
  for (const { o, from, to } of ops) {
    solid(cursor, from);
    const y0 = Math.max(base, o.sillMm);
    const y1 = Math.min(top, o.sillMm + o.heightMm);
    solid(from, to, base, y0); // below
    solid(from, to, y1, top); // above
    if (y1 - y0 > 0.5) {
      if (o.kind === 'window') out.push({ kind: 'glass', s0: from, s1: to, y0, y1, opening: o.id });
      else if (o.kind === 'door') out.push({ kind: 'door', s0: from, s1: to, y0, y1, opening: o.id });
    }
    cursor = to;
  }
  solid(cursor, L + ext1);
  return out;
}

/** Everything of a plan that is above a level: the walls cut at a height (for sections). Pieces fully above are dropped, others are shortened. */
export function cutPieces(pieces: WallPiece[], level: number | null): WallPiece[] {
  if (level === null) return pieces;
  return pieces.filter((p) => p.y0 < level).map((p) => (p.y1 > level ? { ...p, y1: level } : p));
}

/** Axis-aligned bounds (mm) of the walls and image of a plan, for framing the camera. */
export function planBounds(plan: FloorPlan): { x0: number; z0: number; x1: number; z1: number } {
  const pts: Vec[] = [];
  for (const w of flatWalls(plan)) pts.push({ x: w.x1, y: w.y1 }, { x: w.x2, y: w.y2 });
  if (plan.image) pts.push({ x: 0, y: 0 }, { x: plan.image.w, y: plan.image.h });
  if (!pts.length) pts.push({ x: 0, y: 0 }, { x: plan.w, y: plan.h });
  const xs = pts.map((p) => p.x);
  const ys = pts.map((p) => p.y);
  const a = toWorld(plan, { x: Math.min(...xs), y: Math.min(...ys) });
  const b = toWorld(plan, { x: Math.max(...xs), y: Math.max(...ys) });
  return { x0: a.x, z0: a.z, x1: b.x, z1: b.z };
}

/** The opening a piece belongs to (for picking), and its record. */
export const openingOfPiece = (plan: FloorPlan, p: WallPiece): FloorOpening | undefined => (p.opening ? flatOpenings(plan).find((o) => o.id === p.opening) : undefined);

export const wallThicknessPx = mmToPx;
