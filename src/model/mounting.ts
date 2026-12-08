// Rules for what is fixed to the walls and the ceiling: sockets, switches, outlets, lights and the ends of pipes. Each one is on the face of a
// wall (never in the air), keeps away from the edge of its wall (corners), from the frame of a door or a window and from the others, and the
// lights of a ceiling keep apart and away from the walls. The suggestions are placed by these rules and the review reports what breaks them.
import { floorKind, pointCount } from './floor';
import { endPlace } from './plumbEndPlace';
import { fixtureConnections } from './plumbing';
import { fixtureEnd } from './plumbEnds';
import { nearestFace, pointHeightMm } from './route3d';
import { toWorld } from './floor3d';
import { ceilingHeight, flatOpenings, mmToPx } from './walls';
import type { FloorPlan } from './types';

/** The rules, mm. */
export const MOUNT = {
  /** From the corner or the end of a wall to the edge of the plate. */
  edge: 100,
  /** From the frame of a door or a window to the edge of the plate. */
  frame: 100,
  /** From a corner to the edge of a pipe end: the device is where it stands, so only the fitting itself must clear the corner. */
  pipeEdge: 30,
  /** Between plates. */
  gap: 20,
  /** The width of one socket plate (a row of them is count x this). */
  plate: 80,
  /** How far an item may be from a wall surface and still count as on it. */
  reach: 250,
  /** Between the centres of two ceiling lights. */
  lights: 400,
  /** From a wall surface to the centre of a ceiling light. */
  lightWall: 150,
  /** The same for the other things on a ceiling (a socket and a data outlet of a ceiling unit): between centres and from a wall. */
  ceilingGap: 150,
  ceilingWall: 100,
} as const;

const LAMPS = new Set(['light', 'wifi', 'camera']);
/** The least distance between two things on the ceiling: lamps keep wide apart, a socket by its data outlet only a hand. */
const apart = (a: string, b: string): number => (LAMPS.has(a) && LAMPS.has(b) ? MOUNT.lights : MOUNT.ceilingGap);
const wallGap = (k: string): number => (LAMPS.has(k) ? MOUNT.lightWall : MOUNT.ceilingWall);

export interface MountIssue {
  text: string;
  /** The point or fixture it is about. */
  point?: string;
  fixture?: string;
}

interface Item {
  name: string;
  point?: string;
  fixture?: string;
  wallId: string;
  /** Which face (side) of the wall. */
  side: 1 | -1;
  s: number;
  y: number;
  w: number;
  len: number;
  /** The edge rule of its kind: a pipe end may be nearer a corner than a plate. */
  edge: number;
}

export function mountIssues(plan: FloorPlan): MountIssue[] {
  const out: MountIssue[] = [];
  const ceil = ceilingHeight(plan);
  const items: Item[] = [];
  const ceilingLights: { name: string; point: string; kind: string; x: number; z: number }[] = [];
  for (const p of plan.points) {
    const k = floorKind(p.kind);
    const y = pointHeightMm(plan, p);
    const name = `${k.label} ${p.label}`.trim();
    const w = toWorld(plan, p);
    if (y >= ceil - 50) {
      ceilingLights.push({ name, point: p.id, kind: p.kind, x: w.x, z: w.z });
      continue;
    }
    const near = nearestFace(plan, w, MOUNT.reach);
    if (!near) {
      out.push({ text: `${name} hangs in the air: no wall within reach.`, point: p.id });
      continue;
    }
    items.push({ name, point: p.id, wallId: near.face.wall.id, side: near.face.side, s: near.s, y, w: MOUNT.plate * pointCount(p), len: near.face.len, edge: MOUNT.edge });
  }
  for (const f of plan.plumbing?.fixtures ?? []) {
    for (const c of fixtureConnections(f)) {
      const e = endPlace(plan, f, c.service);
      if (e.heightMm >= ceil - 100) continue;
      if (!e.face) continue;
      const dn = fixtureEnd(f, c.service)?.dn ?? 16;
      items.push({ name: `${f.label} ${c.label.toLowerCase()} end`, fixture: f.id, wallId: e.face.wall.id, side: e.face.side, s: e.s, y: e.heightMm, w: Math.max(40, dn), len: e.face.len, edge: MOUNT.pipeEdge });
    }
  }
  const openings = flatOpenings(plan);
  for (const it of items) {
    // the edge of the wall
    if (it.s - it.w / 2 < it.edge - 1 || it.s + it.w / 2 > it.len - it.edge + 1) out.push({ text: `${it.name} is too close to the edge of its wall (keep ${it.edge} mm).`, point: it.point, fixture: it.fixture });
    // the frame of a door or window
    for (const o of openings.filter((q) => q.wallId === it.wallId)) {
      const c = o.t * it.len;
      const s0 = c - o.widthMm / 2 - MOUNT.frame;
      const s1 = c + o.widthMm / 2 + MOUNT.frame;
      const y0 = o.sillMm - MOUNT.frame;
      const y1 = o.sillMm + o.heightMm + MOUNT.frame;
      if (it.s + it.w / 2 > s0 && it.s - it.w / 2 < s1 && it.y > y0 && it.y < y1) out.push({ text: `${it.name} is in or too close to a ${o.kind}.`, point: it.point, fixture: it.fixture });
    }
  }
  // against each other
  for (let i = 0; i < items.length; i++) {
    for (let j = i + 1; j < items.length; j++) {
      const [a, b] = [items[i], items[j]];
      if (a.wallId !== b.wallId || a.side !== b.side) continue;
      if (Math.abs(a.s - b.s) < (a.w + b.w) / 2 + MOUNT.gap && Math.abs(a.y - b.y) < MOUNT.plate + MOUNT.gap) out.push({ text: `${a.name} and ${b.name} lie on each other.`, point: a.point ?? b.point, fixture: a.fixture ?? b.fixture });
    }
  }
  // ceiling lights
  for (let i = 0; i < ceilingLights.length; i++) {
    const a = ceilingLights[i];
    for (let j = i + 1; j < ceilingLights.length; j++) {
      const b = ceilingLights[j];
      if (Math.hypot(a.x - b.x, a.z - b.z) < apart(a.kind, b.kind)) out.push({ text: `${a.name} and ${b.name} are on top of each other on the ceiling.`, point: a.point });
    }
    const near = nearestFace(plan, { x: a.x, z: a.z }, wallGap(a.kind));
    if (near && near.dist - near.face.wall.thicknessMm / 2 < wallGap(a.kind)) out.push({ text: `${a.name} is too close to a wall (keep ${wallGap(a.kind)} mm).`, point: a.point });
  }
  return out;
}

// ---------------------------------------------------------------- placing by the rules

/** Does an item at `s` on its face break the rules against the wall, its openings and the items already there? */
function fits(it: Item, s: number, others: Item[], openings: ReturnType<typeof flatOpenings>): boolean {
  if (s - it.w / 2 < it.edge || s + it.w / 2 > it.len - it.edge) return false;
  for (const o of openings) {
    if (o.wallId !== it.wallId) continue;
    const c = o.t * it.len;
    if (s + it.w / 2 > c - o.widthMm / 2 - MOUNT.frame && s - it.w / 2 < c + o.widthMm / 2 + MOUNT.frame && it.y > o.sillMm - MOUNT.frame && it.y < o.sillMm + o.heightMm + MOUNT.frame) return false;
  }
  for (const b of others) {
    if (b === it || b.wallId !== it.wallId || b.side !== it.side) continue;
    if (Math.abs(s - b.s) < (it.w + b.w) / 2 + MOUNT.gap && Math.abs(it.y - b.y) < MOUNT.plate + MOUNT.gap) return false;
  }
  return true;
}

/**
 * Put the outlets and the lights by the rules: an outlet slides along its wall to the nearest place that keeps the edge of the wall, the frame
 * of a door or window and the other plates and pipe ends clear; a ceiling light moves off the walls and from the other lights. `only` limits
 * what may be moved (the others stay and are kept clear of); returns how many were moved.
 */
export function settlePoints(plan: FloorPlan, only?: ReadonlySet<string>): number {
  let moved = 0;
  const ceil = ceilingHeight(plan);
  const openings = flatOpenings(plan);
  const items: (Item & { px: number; py: number; ux: number; uz: number; free: boolean })[] = [];
  for (const p of plan.points) {
    const y = pointHeightMm(plan, p);
    if (y >= ceil - 50) continue;
    const near = nearestFace(plan, toWorld(plan, p), MOUNT.reach);
    if (!near) continue;
    items.push({ name: p.label, point: p.id, wallId: near.face.wall.id, side: near.face.side, s: near.s, y, w: MOUNT.plate * pointCount(p), len: near.face.len, edge: MOUNT.edge, px: p.x, py: p.y, ux: near.face.u.x, uz: near.face.u.z, free: !only || only.has(p.id) });
  }
  for (const f of plan.plumbing?.fixtures ?? []) {
    for (const c of fixtureConnections(f)) {
      const e = endPlace(plan, f, c.service);
      if (!e.face || e.heightMm >= ceil - 100) continue;
      items.push({ name: f.label, fixture: f.id, wallId: e.face.wall.id, side: e.face.side, s: e.s, y: e.heightMm, w: Math.max(40, fixtureEnd(f, c.service)?.dn ?? 16), len: e.face.len, edge: MOUNT.pipeEdge, px: 0, py: 0, ux: 0, uz: 0, free: false });
    }
  }
  for (const it of items) {
    if (!it.free || fits(it, it.s, items, openings)) continue;
    for (let d = 10; d <= 3000; d += 10) {
      const s = [it.s + d, it.s - d].find((v) => fits(it, v, items, openings));
      if (s === undefined) continue;
      const pt = plan.points.find((q) => q.id === it.point)!;
      const k = mmToPx(plan, s - it.s);
      pt.x = Math.round((pt.x + it.ux * k) * 100) / 100;
      pt.y = Math.round((pt.y + it.uz * k) * 100) / 100;
      it.s = s;
      moved++;
      break;
    }
  }
  // the lights of a ceiling
  const lights = plan.points.filter((p) => pointHeightMm(plan, p) >= ceil - 50 && (!only || only.has(p.id)));
  const all = plan.points.filter((p) => pointHeightMm(plan, p) >= ceil - 50);
  const wp = (p: { x: number; y: number }) => toWorld(plan, p);
  const mv = (p: { x: number; y: number }, dx: number, dz: number) => {
    p.x = Math.round((p.x + mmToPx(plan, dx)) * 100) / 100;
    p.y = Math.round((p.y + mmToPx(plan, dz)) * 100) / 100;
  };
  for (let round = 0; round < 8; round++) {
    let changed = false;
    for (const a of lights) {
      const need = wallGap(a.kind);
      const near = nearestFace(plan, wp(a), need + 100);
      if (near) {
        const gap = near.dist - near.face.wall.thicknessMm / 2;
        if (gap < need) {
          mv(a, near.face.n.x * (need - gap), near.face.n.z * (need - gap));
          moved++;
          changed = true;
        }
      }
      for (const b of all) {
        if (b === a) continue;
        const [pa, pb] = [wp(a), wp(b)];
        const d = Math.hypot(pa.x - pb.x, pa.z - pb.z);
        const least = apart(a.kind, b.kind);
        if (d >= least) continue;
        // away from the other: along the line between them (or sideways when they are on one spot)
        const ux = d > 1 ? (pa.x - pb.x) / d : 1;
        const uz = d > 1 ? (pa.z - pb.z) / d : 0;
        mv(a, ux * (least - d), uz * (least - d));
        moved++;
        changed = true;
      }
    }
    if (!changed) break;
  }
  return moved;
}
