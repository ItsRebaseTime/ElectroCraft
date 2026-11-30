// Stairs between the plans of a building: where they stand, how high they climb, the opening they make in the floor above (a rectangle,
// or a circle for a spiral stair) and the steps, as plain numbers in millimetres.
import { toWorld } from './floor3d';
import type { FloorPlan, FloorStair, Project, Vec } from './types';
import { ceilingHeight, mmToPx, pxToMm } from './walls';

const uid = () => `st${Math.random().toString(36).slice(2, 8)}`;
export const STEP_RISE = 175;
export const SLAB_MM = 250;

export function newStair(kind: FloorStair['kind'], at: Vec): FloorStair {
  return { id: uid(), kind, x: at.x, y: at.y, widthMm: 1000, lengthMm: 3000, radiusMm: 1000, angle: 0, turn: 'ccw' };
}

export function addStair(plan: FloorPlan, kind: FloorStair['kind'], at: Vec): FloorStair {
  const s = newStair(kind, at);
  plan.stairs = [...(plan.stairs ?? []), s];
  return s;
}

export function removeStairs(plan: FloorPlan, ids: string[]) {
  plan.stairs = (plan.stairs ?? []).filter((s) => !ids.includes(s.id));
  if (!plan.stairs.length) delete plan.stairs;
}

/** The plan above this one (the next higher floor), if the project has one. */
export function planAbove(plans: Pick<Project, 'floorPlans'>['floorPlans'], plan: FloorPlan): FloorPlan | null {
  const e = plan.elevationMm ?? 0;
  const higher = plans.filter((p) => p.id !== plan.id && (p.elevationMm ?? 0) > e + 1).sort((a, b) => (a.elevationMm ?? 0) - (b.elevationMm ?? 0));
  return higher[0] ?? null;
}

/** How high a stair of this plan climbs: up to the floor above, else one storey. */
export function stairRise(plans: FloorPlan[], plan: FloorPlan): number {
  const up = planAbove(plans, plan);
  return up ? (up.elevationMm ?? 0) - (plan.elevationMm ?? 0) : ceilingHeight(plan) + SLAB_MM;
}

export const stepsOf = (s: FloorStair, rise: number) => Math.max(2, Math.round(s.steps ?? rise / STEP_RISE));

/** Outline of the opening a stair makes in the floor above, in the world of its own plan (mm): a rectangle, or a circle for a spiral. */
export function openingOutline(plan: FloorPlan, s: FloorStair, segments = 28): { x: number; z: number }[] {
  const c = toWorld(plan, s);
  if (s.kind === 'spiral') return Array.from({ length: segments }, (_, i) => ({ x: c.x + s.radiusMm * Math.cos((2 * Math.PI * i) / segments), z: c.z + s.radiusMm * Math.sin((2 * Math.PI * i) / segments) }));
  const a = (s.angle * Math.PI) / 180;
  const u = { x: Math.cos(a), z: Math.sin(a) };
  const n = { x: -u.z, z: u.x };
  const hl = s.lengthMm / 2;
  const hw = s.widthMm / 2;
  return [
    { x: c.x - u.x * hl - n.x * hw, z: c.z - u.z * hl - n.z * hw },
    { x: c.x + u.x * hl - n.x * hw, z: c.z + u.z * hl - n.z * hw },
    { x: c.x + u.x * hl + n.x * hw, z: c.z + u.z * hl + n.z * hw },
    { x: c.x - u.x * hl + n.x * hw, z: c.z - u.z * hl + n.z * hw },
  ];
}

/** The openings that cut through the floor or the ceiling of a plan, in the plan's own world (mm): its own stairs go through its ceiling, the stairs of the plan below through its floor. */
export function slabOpenings(plans: FloorPlan[], plan: FloorPlan): { stair: FloorStair; owner: FloorPlan; through: 'floor' | 'ceiling'; outline: { x: number; z: number }[] }[] {
  const out: ReturnType<typeof slabOpenings> = [];
  const shift = (from: FloorPlan, o: { x: number; z: number }[]) => o.map((p) => ({ x: p.x + (from.offsetMm?.x ?? 0) - (plan.offsetMm?.x ?? 0), z: p.z + (from.offsetMm?.z ?? 0) - (plan.offsetMm?.z ?? 0) }));
  for (const s of plan.stairs ?? []) out.push({ stair: s, owner: plan, through: 'ceiling', outline: openingOutline(plan, s) });
  for (const below of plans) {
    if (below.id === plan.id || planAbove(plans, below)?.id !== plan.id) continue;
    for (const s of below.stairs ?? []) out.push({ stair: s, owner: below, through: 'floor', outline: shift(below, openingOutline(below, s)) });
  }
  return out;
}

/** The steps of a stair as boxes: each a polygon in plan (mm) with the height of its top and its thickness. */
export function stairSteps(plan: FloorPlan, s: FloorStair, rise: number): { poly: { x: number; z: number }[]; top: number; thick: number }[] {
  const n = stepsOf(s, rise);
  const h = rise / n;
  const c = toWorld(plan, s);
  const out: { poly: { x: number; z: number }[]; top: number; thick: number }[] = [];
  if (s.kind === 'spiral') {
    const dir = s.turn === 'cw' ? 1 : -1;
    const a0 = (s.angle * Math.PI) / 180;
    const R = s.radiusMm;
    const post = Math.min(120, R * 0.12);
    // each step turns the same angle; a stair with few steps turns less than a whole circle
    const dA = (2 * Math.PI) / Math.max(n, 12);
    const pt = (r: number, a: number) => ({ x: c.x + r * Math.cos(a), z: c.z + r * Math.sin(a) });
    for (let i = 0; i < n; i++) {
      const a = a0 + dir * dA * i;
      const a1 = a + dir * dA;
      out.push({ poly: [pt(post, a), pt(R, a), pt(R, (a + a1) / 2), pt(R, a1), pt(post, a1)], top: h * (i + 1), thick: Math.min(h, 60) });
    }
    return out;
  }
  const a = (s.angle * Math.PI) / 180;
  const u = { x: Math.cos(a), z: Math.sin(a) };
  const nv = { x: -u.z, z: u.x };
  const hl = s.lengthMm / 2;
  const hw = s.widthMm / 2;
  const tread = s.lengthMm / n;
  for (let i = 0; i < n; i++) {
    const t0 = -hl + i * tread;
    const t1 = t0 + tread;
    const P = (t: number, w: number) => ({ x: c.x + u.x * t + nv.x * w, z: c.z + u.z * t + nv.z * w });
    out.push({ poly: [P(t0, -hw), P(t1, -hw), P(t1, hw), P(t0, hw)], top: h * (i + 1), thick: h * (i + 1) });
  }
  return out;
}

/** Point in a polygon (mm). */
export function inPolygon(poly: { x: number; z: number }[], p: { x: number; z: number }): boolean {
  let c = false;
  for (let i = 0, j = poly.length - 1; i < poly.length; j = i++) {
    const a = poly[i];
    const b = poly[j];
    if (a.z > p.z !== b.z > p.z && p.x < ((b.x - a.x) * (p.z - a.z)) / (b.z - a.z) + a.x) c = !c;
  }
  return c;
}

export const stairPx = (plan: FloorPlan, mm: number) => mmToPx(plan, mm);
export const stairMm = (plan: FloorPlan, px: number) => pxToMm(plan, px);
