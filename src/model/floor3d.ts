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
}

const EPS = 1e-6;

/** Does something else end at this end of the wall or pass through it (so the corner needs filling)? */
function joined(plan: FloorPlan, w: FloorWall, end: 1 | 2): boolean {
  const x = end === 1 ? w.x1 : w.x2;
  const y = end === 1 ? w.y1 : w.y2;
  return flatWalls(plan).some((q) => {
    if (q === w) return false;
    const dx = q.x2 - q.x1;
    const dy = q.y2 - q.y1;
    const l2 = dx * dx + dy * dy;
    if (l2 < EPS) return false;
    const t = Math.min(1, Math.max(0, ((x - q.x1) * dx + (y - q.y1) * dy) / l2));
    return Math.hypot(q.x1 + t * dx - x, q.y1 + t * dy - y) <= 0.75;
  });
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
  const ext0 = joined(plan, w, 1) ? w.thicknessMm / 2 : 0;
  const ext1 = joined(plan, w, 2) ? w.thicknessMm / 2 : 0;
  const ops = flatOpenings(plan)
    .filter((o) => o.wallId === w.id)
    .map((o) => ({ o, from: Math.max(0, o.t * L - o.widthMm / 2), to: Math.min(L, o.t * L + o.widthMm / 2) }))
    .filter((x) => x.to - x.from > 1)
    .sort((a, b) => a.from - b.from);
  let cursor = ext0 ? -ext0 : 0;
  const solid = (s0: number, s1: number, y0 = base, y1 = top) => {
    if (s1 - s0 > 0.5 && y1 - y0 > 0.5) out.push({ kind: 'wall', s0, s1, y0, y1 });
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
