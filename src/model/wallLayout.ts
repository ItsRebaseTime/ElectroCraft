// The walls of a room unfolded into elevations: what is on each wall face (doors, windows, outlets, cables, panels) with
// real sizes, ready to draw and print. Pure functions on the plan; the drawing is render/WallLayout.tsx.
import { floorKind, mediumInfo, pointCount } from './floor';
import { enclosureRect } from './geometry';
import { circuitRoutes3D, faceFrame, nearestFace, pointHeightMm, type Face } from './route3d';
import { toWorld } from './floor3d';
import { fixtureEnds } from './plumbEnds';
import type { FloorMedium, FloorPlan, PlumbService, Project } from './types';
import { flatOpenings, pointInPolygon, pxToMm, wallLengthMm, flatWalls, type Room } from './walls';

export interface ElevationOpening {
  id: string;
  kind: 'door' | 'window' | 'opening';
  s0: number;
  s1: number;
  y0: number;
  y1: number;
  widthMm: number;
  heightMm: number;
  sillMm: number;
}
export interface ElevationOutlet {
  id: string;
  label: string;
  kind: string;
  kindLabel: string;
  medium: FloorMedium;
  s: number;
  y: number;
  count: number;
}
/** The end of a pipe that comes out of the wall to meet a device (a valve, a mixer, a trap). */
export interface ElevationPipeEnd {
  /** The fixture and which of its ends. */
  id: string;
  fixture: string;
  device: string;
  service: PlumbService;
  label: string;
  s: number;
  y: number;
  fitting: string;
  thread?: string;
  dn: number;
  text: string;
}
export interface ElevationCable {
  circuitId: string;
  name: string;
  medium: FloorMedium;
  color: string;
  /** Runs along the face: polylines of (s, y) in mm. */
  lines: { s: number; y: number }[][];
}
export interface ElevationPanel {
  id: string;
  name: string;
  s0: number;
  s1: number;
  y0: number;
  y1: number;
}
/** One wall as seen from inside the room. */
export interface FaceElevation {
  wallId: string;
  /** A, B, C ... in the order round the room. */
  label: string;
  lengthMm: number;
  baseMm: number;
  topMm: number;
  thicknessMm: number;
  openings: ElevationOpening[];
  outlets: ElevationOutlet[];
  pipeEnds: ElevationPipeEnd[];
  cables: ElevationCable[];
  panels: ElevationPanel[];
  /** The ends of the stretch on the floor, in plan mm: where the elevation starts (a) and ends (b), as seen from inside the room. */
  a: { x: number; z: number };
  b: { x: number; z: number };
}

const letter = (i: number) => (i < 26 ? String.fromCharCode(65 + i) : `W${i + 1}`);

/** The walls round a room in order, each with the side that faces the room. */
export function roomWalls(plan: FloorPlan, room: Room): { wallId: string; side: 1 | -1; from: number; to: number }[] {
  const out: { wallId: string; side: 1 | -1; from: number; to: number }[] = [];
  const centre = toWorld(plan, room.centre);
  const poly = room.polygon;
  for (let i = 0; i < poly.length; i++) {
    const a = poly[i];
    const b = poly[(i + 1) % poly.length];
    const mid = { x: (a.x + b.x) / 2, y: (a.y + b.y) / 2 };
    // the wall whose middle line the edge lies on
    const w = flatWalls(plan).find((q) => {
      const dx = q.x2 - q.x1;
      const dy = q.y2 - q.y1;
      const l2 = dx * dx + dy * dy;
      if (l2 < 1e-9) return false;
      const t = ((mid.x - q.x1) * dx + (mid.y - q.y1) * dy) / l2;
      return t >= -0.01 && t <= 1.01 && Math.hypot(q.x1 + t * dx - mid.x, q.y1 + t * dy - mid.y) < 1.5;
    });
    if (!w) continue;
    // where along the wall this edge lies (mm from the wall's start)
    const len = Math.hypot(w.x2 - w.x1, w.y2 - w.y1) || 1;
    const along = (q: { x: number; y: number }) => pxToMm(plan, ((q.x - w.x1) * (w.x2 - w.x1) + (q.y - w.y1) * (w.y2 - w.y1)) / len);
    const lo = Math.max(0, Math.min(along(a), along(b)));
    const hi = Math.min(wallLengthMm(plan, w), Math.max(along(a), along(b)));
    const have = out.find((x) => x.wallId === w.id);
    if (have) {
      have.from = Math.min(have.from, lo);
      have.to = Math.max(have.to, hi);
      continue;
    }
    const f = faceFrame(plan, w, 1);
    const m = toWorld(plan, mid);
    out.push({ wallId: w.id, side: (centre.x - m.x) * f.n.x + (centre.z - m.z) * f.n.z >= 0 ? 1 : -1, from: lo, to: hi });
  }
  return out;
}

/** The elevations of all walls of a room, with what is on them. */
export function roomElevations(plan: FloorPlan, project: Pick<Project, 'panels'>, room: Room): FaceElevation[] {
  const faces = roomWalls(plan, room);
  const routes = plan.circuits.map((c) => ({ c, routes: circuitRoutes3D(plan, project, c) }));
  return faces.map(({ wallId, side, from, to }, i): FaceElevation => {
    const wall = flatWalls(plan).find((w) => w.id === wallId)!;
    const f: Face = faceFrame(plan, wall, side);
    const Lfull = wallLengthMm(plan, wall);
    const L = to - from;
    const base = wall.baseMm ?? 0;
    const w1 = toWorld(plan, { x: wall.x1, y: wall.y1 });
    const w2 = toWorld(plan, { x: wall.x2, y: wall.y2 });
    const wl = Math.hypot(w2.x - w1.x, w2.z - w1.z) || 1;
    const ud = { x: (w2.x - w1.x) / wl, z: (w2.z - w1.z) / wl };
    const pa = { x: w1.x + ud.x * from, z: w1.z + ud.z * from };
    const pb = { x: w1.x + ud.x * to, z: w1.z + ud.z * to };
    const el: FaceElevation = { wallId, label: letter(i), lengthMm: L, baseMm: base, topMm: base + wall.heightMm, thicknessMm: wall.thicknessMm, openings: [], outlets: [], pipeEnds: [], cables: [], panels: [], a: side === 1 ? pa : pb, b: side === 1 ? pb : pa };
    for (const o of flatOpenings(plan).filter((q) => q.wallId === wallId)) {
      // seen from the side that faces the room, the wall runs the other way when that is the far side
      const c = o.t * Lfull;
      const s0 = c - o.widthMm / 2;
      if (s0 + o.widthMm <= from || s0 >= to) continue;
      el.openings.push({ id: o.id, kind: o.kind, s0, s1: s0 + o.widthMm, y0: o.sillMm, y1: o.sillMm + o.heightMm, widthMm: o.widthMm, heightMm: o.heightMm, sillMm: o.sillMm });
    }
    for (const p of plan.points) {
      const w = toWorld(plan, p);
      const near = nearestFace(plan, w, 250);
      if (!near || near.face.wall.id !== wallId || near.face.side !== side) continue;
      if (!pointInPolygon(room.polygon, p) && !nearPolygon(room, p, wall.thicknessMm / 1000 * (plan.pxPerM > 0 ? plan.pxPerM : 50) + 25)) continue;
      const kind = floorKind(p.kind);
      if (near.s < from - 1 || near.s > to + 1) continue;
      el.outlets.push({ id: p.id, label: p.label, kind: kind.id, kindLabel: kind.label, medium: kind.medium, s: near.s, y: pointHeightMm(plan, p), count: pointCount(p) });
    }
    // the ends of the pipes at the devices on this wall: hot on the left, cold on the right as you face the wall
    for (const fx of plan.plumbing?.fixtures ?? []) {
      const w = toWorld(plan, fx);
      const near = nearestFace(plan, w, 250);
      if (!near || near.face.wall.id !== wallId || near.face.side !== side) continue;
      if (!pointInPolygon(room.polygon, fx) && !nearPolygon(room, fx, wall.thicknessMm / 1000 * (plan.pxPerM > 0 ? plan.pxPerM : 50) + 25)) continue;
      for (const e of fixtureEnds(fx)) {
        const along = near.s + side * e.dxMm;
        if (along < from - 1 || along > to + 1) continue;
        el.pipeEnds.push({ id: `${fx.id}:${e.service}`, fixture: fx.id, device: fx.label, service: e.service, label: e.label, s: along, y: e.heightMm, fitting: e.fitting, ...(e.thread ? { thread: e.thread } : {}), dn: e.dn, text: e.text });
      }
    }
    for (const mk of plan.panels) {
      const panel = project.panels.find((q) => q.id === mk.panelId);
      if (!panel) continue;
      const near = nearestFace(plan, toWorld(plan, mk), 400);
      if (!near || near.face.wall.id !== wallId || near.face.side !== side) continue;
      const enc = enclosureRect(panel);
      const layer = plan.layers.find((l) => l.id === mk.layer);
      const bottom = (layer?.elevationMm ?? 0) + (mk.heightMm ?? 1000);
      if (near.s < from || near.s > to) continue;
      el.panels.push({ id: mk.id, name: panel.code || panel.name, s0: near.s - enc.w / 2, s1: near.s + enc.w / 2, y0: bottom, y1: bottom + enc.h });
    }
    for (const { c, routes: rs } of routes) {
      const lines: { s: number; y: number }[][] = [];
      for (const r of rs) {
        let cur: { s: number; y: number }[] = [];
        const onFace = (p: { x: number; z: number }) => {
          const dx = p.x - f.a.x;
          const dz = p.z - f.a.z;
          const along = dx * f.u.x + dz * f.u.z;
          const off = dx * f.n.x + dz * f.n.z;
          return Math.abs(off - f.off) < 2 && along >= from - 1 && along <= to + 1 ? along : null;
        };
        for (const p of r.pts) {
          const s = onFace(p);
          if (s === null) {
            if (cur.length > 1) lines.push(cur);
            cur = [];
          } else cur.push({ s, y: p.y });
        }
        if (cur.length > 1) lines.push(cur);
      }
      if (lines.length) el.cables.push({ circuitId: c.id, name: c.name, medium: c.medium, color: c.color || mediumInfo(c.medium).color, lines });
    }
    // measured from the start of the stretch that borders the room
    const shift = (v: number) => v - from;
    for (const o of el.openings) [o.s0, o.s1] = [shift(o.s0), shift(o.s1)];
    for (const o of el.outlets) o.s = shift(o.s);
    for (const o of el.pipeEnds) o.s = shift(o.s);
    for (const q of el.panels) [q.s0, q.s1] = [shift(q.s0), shift(q.s1)];
    for (const c of el.cables) for (const line of c.lines) for (const q of line) q.s = shift(q.s);
    // seen from inside the room the wall's start is on the left only when the room is on the + side; otherwise mirror it
    if (side === -1) {
      const flip = (v: number) => L - v;
      for (const o of el.openings) [o.s0, o.s1] = [flip(o.s1), flip(o.s0)];
      for (const o of el.outlets) o.s = flip(o.s);
      for (const o of el.pipeEnds) o.s = flip(o.s);
      for (const q of el.panels) [q.s0, q.s1] = [flip(q.s1), flip(q.s0)];
      for (const c of el.cables) for (const line of c.lines) for (const q of line) q.s = flip(q.s);
    }
    return el;
  });
}

function nearPolygon(room: Room, p: { x: number; y: number }, tol: number): boolean {
  const poly = room.polygon;
  for (let i = 0; i < poly.length; i++) {
    const a = poly[i];
    const b = poly[(i + 1) % poly.length];
    const dx = b.x - a.x;
    const dy = b.y - a.y;
    const l2 = dx * dx + dy * dy || 1;
    const t = Math.min(1, Math.max(0, ((p.x - a.x) * dx + (p.y - a.y) * dy) / l2));
    if (Math.hypot(a.x + t * dx - p.x, a.y + t * dy - p.y) <= tol) return true;
  }
  return false;
}
