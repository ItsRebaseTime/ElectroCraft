// Editing operations on device art, used by the editor: outlines (vertices, straight and quarter-circle edges, mirrored pairs),
// configuration sizes and shapes. Pure functions on copies: they return new objects.
import { emptyConfig, insidePolygon, mirrorOutline, newShape, outlinePolygon, rectOutline, widenConfig } from './deviceArt';
import type { ConfigOutlines, DeviceArt, DeviceShape, FaceName, Outline, OutlinePoint } from './types';

export const GRID = 0.5;
export const snap = (v: number, grid = GRID) => Math.round((Math.round(v / grid) * grid) * 1000) / 1000;

/** The outline drawn for a face is one of left, top and front; the other three are mirror images. */
export const SOURCE_OF: Record<FaceName, 'front' | 'left' | 'top'> = { front: 'front', back: 'front', left: 'left', right: 'left', top: 'top', bottom: 'top' };
export const isMirrored = (face: FaceName) => face === 'back' || face === 'right' || face === 'bottom';
export const MIRROR_OF: Record<FaceName, FaceName> = { front: 'back', back: 'front', left: 'right', right: 'left', top: 'bottom', bottom: 'top' };

/** Size of the drawing of a face. */
export function faceSize(c: Pick<ConfigOutlines, 'w' | 'h' | 'd'>, face: FaceName): { w: number; h: number } {
  const s = SOURCE_OF[face];
  return s === 'front' ? { w: c.w, h: c.h } : s === 'left' ? { w: c.d, h: c.h } : { w: c.w, h: c.d };
}

/** The outline shown on a face: the drawn one, or the mirror image of it. */
export function outlineOfFace(c: ConfigOutlines, face: FaceName): Outline {
  const s = SOURCE_OF[face];
  if (!isMirrored(face)) return c[s];
  return s === 'front' ? mirrorOutline(c.front, 'u', c.w) : s === 'left' ? mirrorOutline(c.left, 'u', c.d) : mirrorOutline(c.top, 'v', c.d);
}

/** Replace the outline shown on a face; on a mirrored face the change is made on the drawn one (mirrored back). */
export function withFaceOutline(c: ConfigOutlines, face: FaceName, outline: Outline): ConfigOutlines {
  const s = SOURCE_OF[face];
  if (!isMirrored(face)) return { ...c, [s]: outline };
  const back = s === 'front' ? mirrorOutline(outline, 'u', c.w) : s === 'left' ? mirrorOutline(outline, 'u', c.d) : mirrorOutline(outline, 'v', c.d);
  return { ...c, [s]: back };
}

// ---------------------------------------------------------------- vertices and edges

const clone = (o: Outline): Outline => ({ points: o.points.map((p) => ({ ...p })) });

/** Move a vertex (snapped to the grid, kept inside the drawing). */
export function moveVertex(o: Outline, i: number, x: number, y: number, size: { w: number; h: number }, grid = GRID): Outline {
  const out = clone(o);
  if (!out.points[i]) return out;
  out.points[i].x = Math.min(size.w, Math.max(0, snap(x, grid)));
  out.points[i].y = Math.min(size.h, Math.max(0, snap(y, grid)));
  return out;
}

/** Put a new vertex into the middle of edge `i` (from vertex i to the next); a quarter-circle edge is split into two straight ones. */
export function insertVertex(o: Outline, i: number, at?: { x: number; y: number }): Outline {
  const out = clone(o);
  const p = out.points[i];
  const q = out.points[(i + 1) % out.points.length];
  const pt: OutlinePoint = at ? { x: snap(at.x), y: snap(at.y) } : { x: snap((p.x + q.x) / 2), y: snap((p.y + q.y) / 2) };
  delete p.arc;
  out.points.splice(i + 1, 0, pt);
  return out;
}

/** Is the straight edge leaving vertex `i` horizontal (`h`) or vertical (`v`)? Arcs, diagonals and zero-length edges are neither. */
export function edgeAxis(o: Outline, i: number): 'h' | 'v' | null {
  const p = o.points[i];
  const q = o.points[(i + 1) % o.points.length];
  if (!p || !q || p.arc) return null;
  const dx = Math.abs(p.x - q.x);
  const dy = Math.abs(p.y - q.y);
  if (dx < 1e-6 && dy > 1e-6) return 'v';
  if (dy < 1e-6 && dx > 1e-6) return 'h';
  return null;
}

/** Move a vertex and keep the right angles: its horizontal or vertical neighbours follow, so the edges stay horizontal or vertical. */
export function moveVertexOrtho(o: Outline, i: number, x: number, y: number, size: { w: number; h: number }, grid = GRID): Outline {
  const out = moveVertex(o, i, x, y, size, grid);
  const n = o.points.length;
  const me = out.points[i];
  if (!me) return out;
  const prev = (i + n - 1) % n;
  const next = (i + 1) % n;
  const a = edgeAxis(o, prev);
  if (a === 'v') out.points[prev].x = me.x;
  else if (a === 'h') out.points[prev].y = me.y;
  const b = edgeAxis(o, i);
  if (b === 'v') out.points[next].x = me.x;
  else if (b === 'h') out.points[next].y = me.y;
  return out;
}

/** Move a horizontal or vertical edge sideways (both its corners), the edges next to it get longer or shorter. */
export function moveEdge(o: Outline, i: number, dx: number, dy: number, size: { w: number; h: number }, grid = GRID): Outline {
  const axis = edgeAxis(o, i);
  if (!axis) return o;
  const out = clone(o);
  const j = (i + 1) % o.points.length;
  for (const k of [i, j]) {
    if (axis === 'h') out.points[k].y = Math.min(size.h, Math.max(0, snap(o.points[k].y + dy, grid)));
    else out.points[k].x = Math.min(size.w, Math.max(0, snap(o.points[k].x + dx, grid)));
  }
  return out;
}

/** Make a notch in a horizontal or vertical edge (4 new corners, cut `depth` mm into the shape): its bottom can be dragged sideways to make a step. Other edges get one corner. */
export function insertStep(o: Outline, i: number, at: { x: number; y: number }, len = 4, depth = 3): Outline {
  const axis = edgeAxis(o, i);
  if (!axis) return insertVertex(o, i, at);
  const out = clone(o);
  const p = out.points[i];
  const q = out.points[(i + 1) % out.points.length];
  const along = axis === 'h' ? 'x' : 'y';
  const across = axis === 'h' ? 'y' : 'x';
  const lo = Math.min(p[along], q[along]);
  const hi = Math.max(p[along], q[along]);
  const half = Math.min(len, (hi - lo) / 3) / 2;
  const c = Math.min(hi - half, Math.max(lo + half, snap(at[along])));
  const dir = q[along] > p[along] ? 1 : -1;
  // into the shape: the side of the edge where the polygon is
  const poly = outlinePolygon(o, 6);
  const mid = { x: axis === 'h' ? c : p.x, y: axis === 'h' ? p.y : c };
  const probe = { x: mid.x + (axis === 'h' ? 0 : 0.01), y: mid.y + (axis === 'h' ? 0.01 : 0) };
  const inward = insidePolygon(poly, probe.x, probe.y) ? 1 : -1;
  const pt = (al: number, off: number) => ({ [along]: al, [across]: p[across] + inward * off }) as unknown as OutlinePoint;
  const pts = [pt(c - dir * half, 0), pt(c - dir * half, depth), pt(c + dir * half, depth), pt(c + dir * half, 0)];
  delete p.arc;
  out.points.splice(i + 1, 0, ...pts);
  return out;
}

/** Remove a vertex; an outline keeps at least three. */
export function removeVertex(o: Outline, i: number): Outline {
  if (o.points.length <= 3) return o;
  const out = clone(o);
  out.points.splice(i, 1);
  return out;
}

/** The edge leaving vertex `i` becomes straight (null) or a quarter circle bulging one way or the other. */
export function setEdge(o: Outline, i: number, arc: 1 | -1 | null): Outline {
  const out = clone(o);
  if (!out.points[i]) return out;
  if (arc) out.points[i].arc = arc;
  else delete out.points[i].arc;
  return out;
}

/** The nearest edge to a point within `tol` mm and the position along it: for clicking an edge to add a vertex. */
export function nearestEdge(o: Outline, x: number, y: number, tol: number): { index: number; t: number; dist: number } | null {
  let best: { index: number; t: number; dist: number } | null = null;
  const n = o.points.length;
  for (let i = 0; i < n; i++) {
    const a = o.points[i];
    const b = o.points[(i + 1) % n];
    const dx = b.x - a.x;
    const dy = b.y - a.y;
    const l2 = dx * dx + dy * dy || 1;
    const t = Math.min(1, Math.max(0, ((x - a.x) * dx + (y - a.y) * dy) / l2));
    const d = Math.hypot(a.x + t * dx - x, a.y + t * dy - y);
    if (d <= tol && (!best || d < best.dist)) best = { index: i, t, dist: d };
  }
  return best;
}

/** Corner points of a quarter circle that rounds a corner: used to round a vertex of a polygon with radius `r`. */
export function roundVertex(o: Outline, i: number, r: number): Outline {
  const n = o.points.length;
  const p = o.points[i];
  const prev = o.points[(i - 1 + n) % n];
  const next = o.points[(i + 1) % n];
  const l1 = Math.hypot(prev.x - p.x, prev.y - p.y);
  const l2 = Math.hypot(next.x - p.x, next.y - p.y);
  const k = Math.min(r, l1 * 0.5, l2 * 0.5);
  if (k < 0.2) return o;
  // a quarter circle needs the corner to be a right angle; other corners are rounded with the chord between the cut points
  const a: OutlinePoint = { x: snap(p.x + ((prev.x - p.x) / l1) * k, 0.01), y: snap(p.y + ((prev.y - p.y) / l1) * k, 0.01) };
  const b: OutlinePoint = { x: snap(p.x + ((next.x - p.x) / l2) * k, 0.01), y: snap(p.y + ((next.y - p.y) / l2) * k, 0.01) };
  // which way it bulges: away from the inside of the corner (the cross product tells the turn)
  const cross = (p.x - prev.x) * (next.y - p.y) - (p.y - prev.y) * (next.x - p.x);
  const out = clone(o);
  out.points.splice(i, 1, { ...a, arc: cross > 0 ? -1 : 1 }, b);
  return out;
}

// ---------------------------------------------------------------- configurations

/** Change the height and depth of a configuration: its outlines are scaled to the new size. */
export function resizeConfig(c: ConfigOutlines, h: number, d: number): ConfigOutlines {
  const fy = h / c.h;
  const fd = d / c.d;
  const sc = (o: Outline, fx: number, fyy: number): Outline => ({ points: o.points.map((p) => ({ ...p, x: Math.round(p.x * fx * 100) / 100, y: Math.round(p.y * fyy * 100) / 100 })) });
  return { ...c, h, d, left: sc(c.left, fd, fy), top: sc(c.top, 1, fd), front: sc(c.front, 1, fy) };
}

/** The keys of the configurations a device has: its pole configurations, or `default`. */
export function configKeysOf(dev: { poleMode: 'config' | 'count' | 'none'; poleConfigs?: string[] }): string[] {
  return dev.poleMode === 'config' ? [...(dev.poleConfigs ?? ['1P'])] : ['default'];
}

/** The number of pole tiles in a configuration key (`3P+N` has four). */
export const POLES_OF: Record<string, number> = { '1P': 1, '1P+N': 2, '2P': 2, '3P': 3, '3P+N': 4, '4P': 4, '2P+N': 3, '4P+N': 5 };

/**
 * Make the configurations of a device match what it offers: a configuration is created (from the nearest drawn one, widened to
 * its poles) for every key it lacks, and the ones it no longer offers are dropped.
 */
export function syncConfigs(art: DeviceArt, dev: { poleMode: 'config' | 'count' | 'none'; poleConfigs?: string[]; count?: { default: number }; tileAxis?: 'x' | 'y' }): DeviceArt {
  const keys = configKeysOf(dev);
  const have = Object.entries(art.configs);
  const first = have[0]?.[1] ?? emptyConfig(art.tile.w, art.tile.h, 60);
  const configs: Record<string, ConfigOutlines> = {};
  const axisY = dev.tileAxis === 'y';
  for (const key of keys) {
    const tiles = dev.poleMode === 'config' ? (POLES_OF[key] ?? 1) : dev.poleMode === 'count' ? (dev.count?.default ?? 1) : 1;
    const w = Math.round((axisY ? art.tile.w : art.tile.w * tiles) * 100) / 100;
    const h = Math.round((axisY ? art.tile.h * tiles : art.tile.h) * 100) / 100;
    const own = art.configs[key];
    if (own && Math.abs(own.w - w) < 0.01 && Math.abs(own.h - h) < 0.01) {
      configs[key] = own;
      continue;
    }
    // the nearest drawn configuration, widened (or heightened for stacked poles)
    const base = own ?? have.find(([k]) => (POLES_OF[k] ?? 1) <= tiles)?.[1] ?? first;
    configs[key] = axisY ? resizeConfig({ ...base, w }, h, base.d) : resizeConfig(widenConfig(base, w), h, base.d);
  }
  return { ...art, configs };
}

// ---------------------------------------------------------------- shapes

export function shapeBounds(s: DeviceShape): { x0: number; y0: number; x1: number; y1: number } {
  switch (s.kind) {
    case 'rect':
      return { x0: Math.min(s.x, s.x + s.w), y0: Math.min(s.y, s.y + s.h), x1: Math.max(s.x, s.x + s.w), y1: Math.max(s.y, s.y + s.h) };
    case 'circle':
    case 'terminal':
      return { x0: s.x - s.r, y0: s.y - s.r, x1: s.x + s.r, y1: s.y + s.r };
    case 'line':
      return { x0: Math.min(s.x, s.x + s.w), y0: Math.min(s.y, s.y + s.h), x1: Math.max(s.x, s.x + s.w), y1: Math.max(s.y, s.y + s.h) };
    case 'polygon': {
      const xs = s.points.filter((_v, i) => i % 2 === 0).map((v) => s.x + v);
      const ys = s.points.filter((_v, i) => i % 2 === 1).map((v) => s.y + v);
      return { x0: Math.min(...xs), y0: Math.min(...ys), x1: Math.max(...xs), y1: Math.max(...ys) };
    }
    case 'text': {
      const w = Math.max(s.fontSize, s.text.length * s.fontSize * 0.55);
      const x0 = s.anchor === 'start' ? s.x : s.anchor === 'end' ? s.x - w : s.x - w / 2;
      return { x0, y0: s.y - s.fontSize * 0.8, x1: x0 + w, y1: s.y + s.fontSize * 0.2 };
    }
  }
}

export const moveShape = (s: DeviceShape, dx: number, dy: number): DeviceShape => ({ ...s, x: snap(s.x + dx, 0.1), y: snap(s.y + dy, 0.1) });

/** The size handle of a shape (the point dragged to resize it), or null when it has none. */
export function resizeHandle(s: DeviceShape): { x: number; y: number } | null {
  switch (s.kind) {
    case 'rect':
    case 'line':
      return { x: s.x + s.w, y: s.y + s.h };
    case 'circle':
    case 'terminal':
      return { x: s.x + s.r, y: s.y };
    default:
      return null;
  }
}

export function dragHandle(s: DeviceShape, x: number, y: number): DeviceShape {
  switch (s.kind) {
    case 'rect':
      return { ...s, w: Math.max(0.2, snap(x - s.x, 0.1)), h: Math.max(0.2, snap(y - s.y, 0.1)) };
    case 'line':
      return { ...s, w: snap(x - s.x, 0.1), h: snap(y - s.y, 0.1) };
    case 'circle':
    case 'terminal':
      return { ...s, r: Math.max(0.2, snap(Math.hypot(x - s.x, y - s.y), 0.1)) };
    default:
      return s;
  }
}

/** The topmost shape under a point (later shapes are drawn above earlier ones). */
export function shapeAt(shapes: DeviceShape[], x: number, y: number, slack = 0.8): DeviceShape | null {
  for (let i = shapes.length - 1; i >= 0; i--) {
    const b = shapeBounds(shapes[i]);
    if (x >= b.x0 - slack && x <= b.x1 + slack && y >= b.y0 - slack && y <= b.y1 + slack) return shapes[i];
  }
  return null;
}

/** A new shape of a kind at a point; terminals get a free name. */
export function shapeAtPoint(kind: DeviceShape['kind'], x: number, y: number, existing: DeviceShape[]): DeviceShape {
  const s = newShape(kind, { x: snap(x, 0.5), y: snap(y, 0.5) });
  if (kind === 'terminal') {
    const names = new Set(existing.filter((e) => e.kind === 'terminal').map((e) => e.terminal?.name));
    let n = 1;
    while (names.has(`T${n}`)) n++;
    s.terminal = { name: `T${n}`, dir: y > 45 ? 'down' : 'up', label: String(n), net: '' };
    s.name = `Terminal ${n}`;
  }
  return s;
}

export { rectOutline };
