// Outlets built into one frame: sockets and switches side by side (a row), stacked (a column) or in rows and columns (a grid),
// 71 mm apart as the usual multi-gang plates are. The members stay separate outlets: each is wired on its own and all the wiring
// rules apply; the frame only decides where they are (along the wall, and one above the other).
import { floorKind, floorUid, pointCount } from './floor';
import { pointHeightMm } from './route3d';
import { nearestWall, mmToPx } from './walls';
import type { FloorGroup, FloorPlan, FloorPoint, Vec } from './types';

/** Distance between the centres of neighbouring outlets in a frame, mm. */
export const GROUP_PITCH_MM = 71;

export const groupOf = (plan: FloorPlan, pointId: string): FloorGroup | undefined => plan.groups?.find((g) => g.members.includes(pointId));

/** Outlets per row of a frame. */
export const groupCols = (g: Pick<FloorGroup, 'layout' | 'cols' | 'members'>): number => (g.layout === 'h' ? g.members.length : g.layout === 'v' ? 1 : Math.max(1, Math.min(g.cols, g.members.length)));

/** Only what is built into a wall can share a frame: sockets, switches, data outlets (not a light on the ceiling). */
export const canGroup = (p: Pick<FloorPoint, 'kind'>): boolean => floorKind(p.kind).height !== 'ceiling';

/** Where every member of a frame is: along the wall from the anchor, and rising by rows (the plan position is the same up a column). */
export function groupSlots(plan: FloorPlan, g: FloorGroup): { id: string; x: number; y: number; heightMm: number }[] {
  const anchor = plan.points.find((p) => p.id === g.members[0]);
  if (!anchor) return [];
  const cols = groupCols(g);
  const pitch = mmToPx(plan, GROUP_PITCH_MM);
  const base = pointHeightMm(plan, anchor);
  return g.members.map((id, i) => {
    const col = i % cols;
    const row = Math.floor(i / cols);
    return { id, x: anchor.x + g.dir.x * pitch * col, y: anchor.y + g.dir.y * pitch * col, heightMm: base + row * GROUP_PITCH_MM };
  });
}

/** Put the members where the frame says. */
export function applyGroup(plan: FloorPlan, g: FloorGroup) {
  for (const s of groupSlots(plan, g)) {
    const p = plan.points.find((q) => q.id === s.id);
    if (!p) continue;
    p.x = Math.round(s.x * 100) / 100;
    p.y = Math.round(s.y * 100) / 100;
    p.heightMm = Math.round(s.heightMm);
  }
}

/** The direction of the wall nearest to a place (a row runs along it), else along x. */
function wallDirection(plan: FloorPlan, at: Vec): Vec {
  const w = nearestWall(plan, at, 60)?.wall;
  if (!w) return { x: 1, y: 0 };
  const l = Math.hypot(w.x2 - w.x1, w.y2 - w.y1) || 1;
  let d = { x: (w.x2 - w.x1) / l, y: (w.y2 - w.y1) / l };
  if (d.x < -1e-9 || (Math.abs(d.x) < 1e-9 && d.y < 0)) d = { x: -d.x, y: -d.y }; // a row reads left to right, a wall going up reads downwards
  return d;
}

/** Build a frame from outlets (the first is the anchor). Returns the frame, or what is wrong. */
export function createGroup(plan: FloorPlan, ids: string[], layout: FloorGroup['layout'], cols = 2): FloorGroup | string {
  const pts = ids.map((id) => plan.points.find((p) => p.id === id)).filter((p): p is FloorPoint => !!p);
  if (pts.length < 2) return 'A frame needs at least two outlets.';
  if (pts.some((p) => !canGroup(p))) return 'Lights on the ceiling cannot share a frame.';
  if (pts.some((p) => groupOf(plan, p.id))) return 'An outlet is already in a frame: take it out first.';
  if (pts.some((p) => pointCount(p) > 1)) return 'An outlet that stands for several in a row cannot join a frame: split it first.';
  const g: FloorGroup = { id: floorUid('g'), layout, cols: Math.max(2, Math.min(12, Math.round(cols))), members: pts.map((p) => p.id), dir: wallDirection(plan, pts[0]) };
  (plan.groups ??= []).push(g);
  applyGroup(plan, g);
  return g;
}

export function setGroupLayout(plan: FloorPlan, g: FloorGroup, layout: FloorGroup['layout'], cols?: number) {
  g.layout = layout;
  if (cols) g.cols = Math.max(2, Math.min(12, Math.round(cols)));
  applyGroup(plan, g);
}

/** Take a frame apart: the outlets stay where they are. */
export function ungroup(plan: FloorPlan, groupId: string) {
  if (!plan.groups) return;
  plan.groups = plan.groups.filter((g) => g.id !== groupId);
  if (!plan.groups.length) delete plan.groups;
}

/** Take one outlet out of its frame (the frame is gone when only one is left); the others close up. */
export function leaveGroup(plan: FloorPlan, pointId: string) {
  const g = groupOf(plan, pointId);
  if (!g) return;
  g.members = g.members.filter((m) => m !== pointId);
  if (g.members.length < 2) ungroup(plan, g.id);
  else applyGroup(plan, g);
}

export function joinGroup(plan: FloorPlan, groupId: string, pointId: string): string | null {
  const g = plan.groups?.find((q) => q.id === groupId);
  const p = plan.points.find((q) => q.id === pointId);
  if (!g || !p) return 'No such frame.';
  if (!canGroup(p)) return 'Lights on the ceiling cannot share a frame.';
  if (groupOf(plan, pointId)) return 'That outlet is already in a frame.';
  if (pointCount(p) > 1) return 'An outlet that stands for several in a row cannot join a frame: split it first.';
  g.members.push(pointId);
  applyGroup(plan, g);
  return null;
}

/** The frame whose next free place is near `at` (plan px): a dragged outlet dropped there joins it. */
export function groupSlotNear(plan: FloorPlan, at: Vec, tolerancePx: number, ignore?: string): FloorGroup | null {
  let best: { g: FloorGroup; d: number } | null = null;
  const pitch = mmToPx(plan, GROUP_PITCH_MM);
  for (const g of plan.groups ?? []) {
    if (ignore && g.members.includes(ignore)) continue;
    const slots = groupSlots(plan, g);
    const cols = groupCols(g);
    // the next place: the end of the row for a row or a grid that has room, the top of a column
    const i = g.members.length;
    const a = slots[0];
    if (!a) continue;
    const next = g.layout === 'v' ? { x: a.x, y: a.y } : { x: a.x + g.dir.x * pitch * (i % cols), y: a.y + g.dir.y * pitch * (i % cols) };
    const d = Math.hypot(at.x - next.x, at.y - next.y);
    if (d <= tolerancePx && (!best || d < best.d)) best = { g, d };
  }
  return best?.g ?? null;
}
