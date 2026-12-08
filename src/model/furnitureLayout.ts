// Is the furniture where it can stand? Pieces do not overlap each other or a wall, nothing stands in the swing of a door or in front of
// a window it would cover, and every piece is inside a room. Pieces at different heights (a wall cabinet above a counter, a radiator under a
// shelf) may share a place; a piece that is as tall as a radiator may not stand in front of it.
import { objectFootprint, furnitureDef, objectsOf, resolveFurniture } from './furniture';
import './furnitureLibrary';
import { ceilingHeight, detectRooms, flatOpenings, flatWalls, mmToPx, pointInPolygon, wallOutline } from './walls';
import type { FloorObject, FloorPlan, Project, Vec } from './types';

export interface LayoutIssue {
  text: string;
  object?: string;
}

interface Piece {
  o: FloorObject;
  name: string;
  poly: Vec[];
  /** Vertical extent above the floor, mm. */
  lo: number;
  hi: number;
  mount: 'floor' | 'wall' | 'ceiling';
  tall: number;
}

/** Do two convex polygons overlap (separating axis test)? Touching edges do not count. */
export function polygonsOverlap(a: Vec[], b: Vec[], eps = 0.5): boolean {
  for (const poly of [a, b]) {
    for (let i = 0; i < poly.length; i++) {
      const p = poly[i];
      const q = poly[(i + 1) % poly.length];
      const ax = -(q.y - p.y);
      const ay = q.x - p.x;
      const len = Math.hypot(ax, ay) || 1;
      const project = (pts: Vec[]) => pts.map((v) => (v.x * ax + v.y * ay) / len);
      const [pa, pb] = [project(a), project(b)];
      if (Math.max(...pa) <= Math.min(...pb) + eps || Math.max(...pb) <= Math.min(...pa) + eps) return false;
    }
  }
  return true;
}

const shrink = (poly: Vec[], by: number): Vec[] => {
  const c = { x: poly.reduce((s, p) => s + p.x, 0) / poly.length, y: poly.reduce((s, p) => s + p.y, 0) / poly.length };
  return poly.map((p) => {
    const d = Math.hypot(p.x - c.x, p.y - c.y) || 1;
    return { x: p.x - ((p.x - c.x) / d) * by, y: p.y - ((p.y - c.y) / d) * by };
  });
};

/** What belongs outside or to the building and is not checked against the rooms: equipment of the HVAC and solar lists. */
const NOT_IN_ROOMS = new Set(['HVAC', 'Solar']);

export function layoutIssues(project: Project, plan: FloorPlan): LayoutIssue[] {
  const out: LayoutIssue[] = [];
  const ceil = ceilingHeight(plan);
  const pieces: Piece[] = [];
  for (const o of objectsOf(plan)) {
    const d = furnitureDef(project, o.def);
    if (!d) continue;
    const r = resolveFurniture(d, o.params);
    const mount = d.mount === 'wall' ? 'wall' : d.mount === 'ceiling' ? 'ceiling' : 'floor';
    const lo = mount === 'ceiling' ? ceil - r.height : mount === 'wall' ? r.mountY : 0;
    pieces.push({ o, name: o.label || d.name, poly: objectFootprint(plan, o, r).corners, lo, hi: lo + r.height, mount, tall: r.height });
  }
  const px = (mm: number) => mmToPx(plan, mm);
  // pieces against each other: the same place and the same heights
  for (let i = 0; i < pieces.length; i++) {
    for (let j = i + 1; j < pieces.length; j++) {
      const [a, b] = [pieces[i], pieces[j]];
      if (a.hi <= b.lo || b.hi <= a.lo) continue;
      if (a.mount === 'ceiling' && b.mount === 'ceiling') {
        if (!polygonsOverlap(shrink(a.poly, px(20)), shrink(b.poly, px(20)))) continue;
      } else if (!polygonsOverlap(shrink(a.poly, px(15)), shrink(b.poly, px(15)))) continue;
      out.push({ text: `${a.name} and ${b.name} stand on the same place.`, object: a.o.id });
    }
  }
  // pieces against the walls
  const walls = flatWalls(plan).map((w) => ({ w, poly: wallOutline(plan, w) }));
  for (const p of pieces) {
    if (p.mount === 'ceiling') continue;
    const inner = shrink(p.poly, px(20));
    for (const { w, poly } of walls) {
      // a wall hung piece may touch the wall it hangs on, but not stand in it
      if (polygonsOverlap(inner, poly)) {
        out.push({ text: `${p.name} stands in a wall.`, object: p.o.id });
        void w;
        break;
      }
    }
  }
  // the swing of a door: a square of the width of the door on each side of it, kept free of anything that stands on the floor
  const flat = new Map(flatWalls(plan).map((w) => [w.id, w]));
  for (const op of flatOpenings(plan)) {
    const w = flat.get(op.wallId);
    if (!w) continue;
    const len = Math.hypot(w.x2 - w.x1, w.y2 - w.y1) || 1;
    const u = { x: (w.x2 - w.x1) / len, y: (w.y2 - w.y1) / len };
    const n = { x: -u.y, y: u.x };
    const c = { x: w.x1 + (w.x2 - w.x1) * op.t, y: w.y1 + (w.y2 - w.y1) * op.t };
    const half = px(op.widthMm) / 2;
    // a swinging door needs its width in front of it; a window, a sliding door and an opening only a hand's breadth
    const depth = op.kind === 'window' ? px(150) : op.kind === 'opening' || op.swing === 'none' ? px(300) : px(op.widthMm);
    for (const side of [1, -1]) {
      const area: Vec[] = [
        { x: c.x - u.x * half + n.x * side * px(w.thicknessMm / 2), y: c.y - u.y * half + n.y * side * px(w.thicknessMm / 2) },
        { x: c.x + u.x * half + n.x * side * px(w.thicknessMm / 2), y: c.y + u.y * half + n.y * side * px(w.thicknessMm / 2) },
        { x: c.x + u.x * half + n.x * side * (px(w.thicknessMm / 2) + depth), y: c.y + u.y * half + n.y * side * (px(w.thicknessMm / 2) + depth) },
        { x: c.x - u.x * half + n.x * side * (px(w.thicknessMm / 2) + depth), y: c.y - u.y * half + n.y * side * (px(w.thicknessMm / 2) + depth) },
      ];
      for (const p of pieces) {
        if (p.mount === 'ceiling') continue;
        if (op.kind === 'window' && p.mount !== 'floor') continue;
        // a window is only covered by what is a good half metre above its sill; a door by anything on the floor
        if (op.kind === 'window' && p.hi < op.sillMm + 500) continue;
        if (polygonsOverlap(shrink(area, px(30)), shrink(p.poly, px(10)))) out.push({ text: op.kind === 'window' ? `${p.name} stands in front of a window.` : `${p.name} blocks the door at ${(c.x / plan.pxPerM).toFixed(1)}, ${(c.y / plan.pxPerM).toFixed(1)} m.`, object: p.o.id });
      }
    }
  }
  // every piece in a room (the equipment of the HVAC and solar lists may stand outside)
  const rooms = detectRooms(plan);
  if (rooms.length) {
    for (const p of pieces) {
      const d = furnitureDef(project, p.o.def);
      if (!d || NOT_IN_ROOMS.has(d.category)) continue;
      if (!rooms.some((r) => pointInPolygon(r.polygon, { x: p.o.x, y: p.o.y }))) out.push({ text: `${p.name} is not in a room.`, object: p.o.id });
    }
  }
  return dedupe(out);
}

const dedupe = (l: LayoutIssue[]): LayoutIssue[] => {
  const seen = new Set<string>();
  return l.filter((i) => (seen.has(i.text) ? false : (seen.add(i.text), true)));
};
