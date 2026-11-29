// The art of a device as data: outlines (straight lines and quarter circles) for left, top and front with their mirror images
// for right, bottom and back, a colour for every face and shapes on the faces. Pure functions: outline geometry, mirroring,
// validation, the flat drawing of a face as primitives (shared by the editor, the 3D textures and the exports), terminals.
import { evalShow, resolveTokens, type EvalContext } from './expr';
import { FACE_NAMES, type ConfigOutlines, type DeviceArt, type DeviceShape, type FaceArt, type FaceName, type Outline, type OutlinePoint, type ShapeKind } from './types';

// ---------------------------------------------------------------- outlines

/** The centre and radius of the quarter circle of an edge (null for a straight edge or a zero-length one). */
export function arcOf(p: OutlinePoint, q: OutlinePoint): { cx: number; cy: number; r: number; a0: number; delta: number } | null {
  if (!p.arc) return null;
  const dx = q.x - p.x;
  const dy = q.y - p.y;
  const L = Math.hypot(dx, dy);
  if (L < 1e-9) return null;
  // the left of the direction of travel on a screen with y down is (dy, -dx)
  const nx = dy / L;
  const ny = -dx / L;
  const side = p.arc === 1 ? 1 : -1;
  const cx = (p.x + q.x) / 2 + side * (L / 2) * nx;
  const cy = (p.y + q.y) / 2 + side * (L / 2) * ny;
  const r = L / Math.SQRT2;
  const a0 = Math.atan2(p.y - cy, p.x - cx);
  let delta = Math.atan2(q.y - cy, q.x - cx) - a0;
  while (delta > Math.PI) delta -= 2 * Math.PI;
  while (delta <= -Math.PI) delta += 2 * Math.PI;
  return { cx, cy, r, a0, delta };
}

/** The outline as a polygon: arcs are sampled in `steps` pieces. */
export function outlinePolygon(o: Outline, steps = 10): { x: number; y: number }[] {
  const out: { x: number; y: number }[] = [];
  const n = o.points.length;
  for (let i = 0; i < n; i++) {
    const p = o.points[i];
    const q = o.points[(i + 1) % n];
    out.push({ x: p.x, y: p.y });
    const a = arcOf(p, q);
    if (a) for (let k = 1; k < steps; k++) out.push({ x: a.cx + a.r * Math.cos(a.a0 + (a.delta * k) / steps), y: a.cy + a.r * Math.sin(a.a0 + (a.delta * k) / steps) });
  }
  return out;
}

/** SVG path data of an outline (arcs as `A`). */
export function outlinePathData(o: Outline): string {
  const n = o.points.length;
  if (n < 2) return '';
  const f = (v: number) => (Math.round(v * 1000) / 1000).toString();
  let d = `M${f(o.points[0].x)} ${f(o.points[0].y)}`;
  for (let i = 0; i < n; i++) {
    const p = o.points[i];
    const q = o.points[(i + 1) % n];
    const a = arcOf(p, q);
    // with y down, sweep-flag 1 is clockwise on the screen
    d += a ? `A${f(a.r)} ${f(a.r)} 0 0 ${a.delta > 0 ? 1 : 0} ${f(q.x)} ${f(q.y)}` : `L${f(q.x)} ${f(q.y)}`;
  }
  return d + 'Z';
}

export function insidePolygon(poly: { x: number; y: number }[], u: number, v: number): boolean {
  let c = false;
  for (let i = 0, j = poly.length - 1; i < poly.length; j = i++) {
    const a = poly[i];
    const b = poly[j];
    if (a.y > v !== b.y > v && u < ((b.x - a.x) * (v - a.y)) / (b.y - a.y) + a.x) c = !c;
  }
  return c;
}

/** A function telling whether a point (u, v) is inside an outline. */
export function silhouetteOf(o: Outline): (u: number, v: number) => boolean {
  const poly = outlinePolygon(o, 12);
  if (poly.length < 3) return () => true;
  return (u, v) => insidePolygon(poly, u, v);
}

/**
 * Signed distance to an outline (negative inside) and the outward normal there, for smoothing the carved surface. Along arcs
 * (neighbouring edges that turn by less than 35 degrees) the normal is blended between the edges, elsewhere it is the edge normal.
 */
export function sdfOf(o: Outline): (u: number, v: number) => { d: number; nu: number; nv: number } {
  const poly = outlinePolygon(o, 16);
  const n = poly.length;
  if (n < 3) return () => ({ d: 1e9, nu: 0, nv: 0 });
  // outward unit normal of every edge
  const en: [number, number][] = [];
  for (let i = 0; i < n; i++) {
    const a = poly[i];
    const b = poly[(i + 1) % n];
    const dx = b.x - a.x;
    const dy = b.y - a.y;
    const L = Math.hypot(dx, dy) || 1;
    let nu = dy / L;
    let nv = -dx / L;
    if (insidePolygon(poly, (a.x + b.x) / 2 + nu * 1e-3, (a.y + b.y) / 2 + nv * 1e-3)) {
      nu = -nu;
      nv = -nv;
    }
    en.push([nu, nv]);
  }
  // the normal at the start of edge i: the average with the previous edge when the turn is gentle
  const start = (i: number): [number, number] => {
    const p = en[(i + n - 1) % n];
    const q = en[i];
    if (p[0] * q[0] + p[1] * q[1] < Math.cos((35 * Math.PI) / 180)) return q;
    const x = p[0] + q[0];
    const y = p[1] + q[1];
    const L = Math.hypot(x, y) || 1;
    return [x / L, y / L];
  };
  return (u, v) => {
    let best = Infinity;
    let bi = 0;
    let bt = 0;
    for (let i = 0; i < n; i++) {
      const a = poly[i];
      const b = poly[(i + 1) % n];
      const dx = b.x - a.x;
      const dy = b.y - a.y;
      const L2 = dx * dx + dy * dy;
      if (L2 < 1e-12) continue;
      const t = Math.max(0, Math.min(1, ((u - a.x) * dx + (v - a.y) * dy) / L2));
      const dist = Math.hypot(u - (a.x + t * dx), v - (a.y + t * dy));
      if (dist < best) {
        best = dist;
        bi = i;
        bt = t;
      }
    }
    const s0 = start(bi);
    const s1 = start((bi + 1) % n);
    let nu = s0[0] * (1 - bt) + s1[0] * bt;
    let nv = s0[1] * (1 - bt) + s1[1] * bt;
    const L = Math.hypot(nu, nv) || 1;
    nu /= L;
    nv /= L;
    return { d: insidePolygon(poly, u, v) ? -best : best, nu, nv };
  };
}

/** Mirror an outline across the vertical line `u = W / 2` (`axis` u) or the horizontal line `v = H / 2` (`axis` v). Arcs keep their meaning. */
export function mirrorOutline(o: Outline, axis: 'u' | 'v', size: number): Outline {
  return { points: o.points.map((p) => ({ x: axis === 'u' ? size - p.x : p.x, y: axis === 'v' ? size - p.y : p.y, ...(p.arc ? { arc: (-p.arc) as 1 | -1 } : {}) })) };
}

/** A rectangle, clockwise on the screen, with quarter-circle corners of radius `r` when given. */
export const rectOutline = (w: number, h: number, r = 0): Outline => {
  if (r <= 0) return { points: [{ x: 0, y: 0 }, { x: w, y: 0 }, { x: w, y: h }, { x: 0, y: h }] };
  const k = Math.min(r, w / 2, h / 2);
  return {
    points: [
      { x: k, y: 0 },
      { x: w - k, y: 0, arc: -1 },
      { x: w, y: k },
      { x: w, y: h - k, arc: -1 },
      { x: w - k, y: h },
      { x: k, y: h, arc: -1 },
      { x: 0, y: h - k },
      { x: 0, y: k, arc: -1 },
    ],
  };
};

// ---------------------------------------------------------------- the outlines of the six faces

export interface FaceView {
  name: FaceName;
  /** Size of the drawing of the face. */
  w: number;
  h: number;
  outline: Outline;
}

/** The six faces of a configuration with their outlines (right, bottom and back mirrored from left, top and front). */
export function facesOf(c: ConfigOutlines): Record<FaceName, FaceView> {
  return {
    front: { name: 'front', w: c.w, h: c.h, outline: c.front },
    back: { name: 'back', w: c.w, h: c.h, outline: mirrorOutline(c.front, 'u', c.w) },
    left: { name: 'left', w: c.d, h: c.h, outline: c.left },
    right: { name: 'right', w: c.d, h: c.h, outline: mirrorOutline(c.left, 'u', c.d) },
    top: { name: 'top', w: c.w, h: c.d, outline: c.top },
    bottom: { name: 'bottom', w: c.w, h: c.d, outline: mirrorOutline(c.top, 'v', c.d) },
  };
}

/**
 * The configuration of a device for a key: the exact one, else `default`, else the first one. When the key is not drawn but the
 * device has another width (more poles) the outlines are widened: what lies right of the middle moves by the difference, so the
 * ends keep their shape.
 */
export function configFor(art: DeviceArt, key: string | undefined, width?: number): ConfigOutlines {
  const exact = key !== undefined ? art.configs[key] : undefined;
  const base = exact ?? art.configs.default ?? Object.values(art.configs)[0];
  if (!base) return emptyConfig(art.tile.w, art.tile.h, 60);
  if (width === undefined || Math.abs(width - base.w) < 0.01 || exact) return base;
  return widenConfig(base, width);
}

export function emptyConfig(w: number, h: number, d: number): ConfigOutlines {
  return { w, h, d, left: rectOutline(d, h), top: rectOutline(w, d), front: rectOutline(w, h) };
}

const widenOutline = (o: Outline, w0: number, w1: number): Outline => ({ points: o.points.map((p) => (p.x > w0 / 2 ? { ...p, x: p.x + (w1 - w0) } : { ...p })) });
export function widenConfig(c: ConfigOutlines, w: number): ConfigOutlines {
  return { ...c, w, top: widenOutline(c.top, c.w, w), front: widenOutline(c.front, c.w, w) };
}

// ---------------------------------------------------------------- shapes

const uid = () => Math.random().toString(36).slice(2, 9);

export function newShape(kind: ShapeKind, init: Partial<DeviceShape> = {}): DeviceShape {
  const base: DeviceShape = {
    id: uid(),
    name: kind === 'terminal' ? 'Terminal' : kind[0].toUpperCase() + kind.slice(1),
    kind,
    x: 0,
    y: 0,
    w: kind === 'rect' ? 10 : kind === 'line' ? 10 : 0,
    points: kind === 'polygon' ? [0, 0, 8, 0, 4, 7] : [],
    h: kind === 'rect' ? 6 : 0,
    r: kind === 'circle' ? 3 : kind === 'terminal' ? 3 : 0,
    fill: kind === 'line' || kind === 'text' ? 'none' : kind === 'terminal' ? '#9aa4af' : '#d3d9e0',
    stroke: kind === 'rect' || kind === 'line' ? '#69747f' : kind === 'terminal' ? '#4c5560' : 'none',
    strokeWidth: kind === 'rect' || kind === 'circle' ? 0.4 : kind === 'terminal' ? 0.5 : 0.6,
    opacity: 1,
    text: kind === 'text' ? 'Text' : '',
    fontSize: 3,
    anchor: 'middle',
    bold: false,
    rotate: 0,
    repeat: 'once',
    show: '',
    activeWhen: '',
    activeFill: '#2e9e44',
    anim: '',
    animX: 0,
    animY: 0,
  };
  if (kind === 'text') base.fill = '#59636e';
  if (kind === 'terminal') base.terminal = { name: 'top', dir: 'up', label: '', net: '' };
  return { ...base, ...init };
}

export const emptyFace = (fill = '#e8ebef'): FaceArt => ({ fill, stroke: '#69747f', strokeWidth: 0.5, shapes: [] });

/** A device art from one size: a plain box with the given front. */
export function boxArt(w: number, h: number, d: number, fill = '#e8ebef'): DeviceArt {
  return {
    tile: { w, h },
    configs: { default: emptyConfig(w, h, d) },
    faces: Object.fromEntries(FACE_NAMES.map((n) => [n, emptyFace(fill)])) as Record<FaceName, FaceArt>,
  };
}

// ---------------------------------------------------------------- drawing a face

/** What a face is drawn with: plain primitives, so the editor (React), the 3D textures and the exports (SVG text) agree. */
export interface PrimAnim {
  kind: 'pulse' | 'spin';
  /** The point a spinning primitive turns about. */
  cx: number;
  cy: number;
}

export type Prim =
  | { tag: 'path'; d: string; fill: string; stroke: string; strokeWidth: number }
  | { tag: 'rect'; x: number; y: number; w: number; h: number; rx: number; fill: string; stroke: string; strokeWidth: number; opacity: number; shape?: string; anim?: PrimAnim }
  | { tag: 'circle'; x: number; y: number; r: number; fill: string; stroke: string; strokeWidth: number; opacity: number; shape?: string; anim?: PrimAnim }
  | { tag: 'polygon'; points: string; fill: string; stroke: string; strokeWidth: number; opacity: number; shape?: string; anim?: PrimAnim }
  | { tag: 'line'; x1: number; y1: number; x2: number; y2: number; stroke: string; strokeWidth: number; opacity: number; shape?: string; anim?: PrimAnim }
  | { tag: 'text'; x: number; y: number; text: string; fontSize: number; anchor: string; fill: string; bold: boolean; rotate: number; opacity: number; shape?: string; anim?: PrimAnim };

export interface DrawOptions {
  ctx: EvalContext;
  /** Number of pole tiles and the axis they repeat along. */
  tiles: number;
  axis: 'x' | 'y';
  tile: { w: number; h: number };
  /** Which pole a repeated shape is drawn for (for per-pole flags): the context for pole p. */
  poleCtx?: (pole: number) => EvalContext;
}

const FONT = 'Helvetica, Arial, sans-serif';
export const ART_FONT = FONT;
const n3 = (v: number) => (Math.round(v * 1000) / 1000).toString();

function shapePrims(s: DeviceShape, ctx: EvalContext, ox: number, oy: number, sx: number): Prim[] {
  const prims = shapePrimsPlain(s, ctx, ox, oy, sx);
  if (!s.anim) return prims;
  const cx = s.animX || s.animY ? s.animX * sx + ox : s.kind === 'rect' ? s.x * sx + ox + (s.w * sx) / 2 : s.kind === 'line' ? s.x * sx + ox + (s.w * sx) / 2 : s.x * sx + ox;
  const cy = s.animX || s.animY ? s.animY + oy : s.kind === 'rect' ? s.y + oy + s.h / 2 : s.kind === 'line' ? s.y + oy + s.h / 2 : s.y + oy;
  return prims.map((p) => (p.tag === 'path' ? p : { ...p, anim: { kind: s.anim as 'pulse' | 'spin', cx, cy } }));
}

function shapePrimsPlain(s: DeviceShape, ctx: EvalContext, ox: number, oy: number, sx: number): Prim[] {
  if (!evalShow(s.show, ctx)) return [];
  const lit = s.activeWhen && s.activeWhen !== 'never' && evalShow(s.activeWhen, ctx);
  const tok = (c: string) => (c.includes('{{') ? resolveTokens(c, ctx) : c);
  const fill = tok(lit ? s.activeFill : s.fill);
  const x = s.x * sx + ox;
  const y = s.y + oy;
  switch (s.kind) {
    case 'rect':
      return [{ tag: 'rect', x, y, w: s.w * sx, h: s.h, rx: s.r, fill, stroke: tok(s.stroke), strokeWidth: s.strokeWidth, opacity: s.opacity, shape: s.id }];
    case 'circle':
      return [{ tag: 'circle', x, y, r: s.r, fill, stroke: s.stroke, strokeWidth: s.strokeWidth, opacity: s.opacity, shape: s.id }];
    case 'polygon': {
      const pts: string[] = [];
      for (let i = 0; i + 1 < s.points.length; i += 2) pts.push(`${n3(x + s.points[i] * sx)},${n3(y + s.points[i + 1])}`);
      return pts.length >= 3 ? [{ tag: 'polygon', points: pts.join(' '), fill, stroke: tok(s.stroke), strokeWidth: s.strokeWidth, opacity: s.opacity, shape: s.id }] : [];
    }
    case 'line':
      return [{ tag: 'line', x1: x, y1: y, x2: x + s.w * sx, y2: y + s.h, stroke: s.stroke === 'none' ? fill : s.stroke, strokeWidth: s.strokeWidth, opacity: s.opacity, shape: s.id }];
    case 'text':
      return [{ tag: 'text', x, y, text: resolveTokens(s.text, ctx), fontSize: s.fontSize, anchor: s.anchor, fill, bold: s.bold, rotate: s.rotate, opacity: s.opacity, shape: s.id }];
    case 'terminal': {
      const out: Prim[] = [
        { tag: 'circle', x, y, r: s.r, fill: s.fill, stroke: s.stroke, strokeWidth: s.strokeWidth, opacity: s.opacity, shape: s.id },
        { tag: 'line', x1: x - s.r * 0.6, y1: y, x2: x + s.r * 0.6, y2: y, stroke: '#3b444d', strokeWidth: 0.7, opacity: s.opacity },
      ];
      const label = s.terminal?.label ?? '';
      if (label) {
        const below = s.terminal?.dir === 'up';
        out.push({ tag: 'text', x, y: below ? y + s.r + 2.9 : y - s.r - 1.1, text: label, fontSize: 2.5, anchor: 'middle', fill: '#4c5560', bold: false, rotate: 0, opacity: s.opacity });
      }
      return out;
    }
  }
}

/**
 * The primitives of the shapes of a face for a device of `tiles` poles: pole shapes once per pole, stretch shapes scaled over the
 * device, the others once. (The outline and the face colour are drawn by faceBackground.)
 */
export function drawShapes(shapes: DeviceShape[], o: DrawOptions): Prim[] {
  const out: Prim[] = [];
  const tiles = Math.max(1, o.tiles);
  for (const s of shapes) {
    if (s.repeat === 'pole' && o.tiles > 0) {
      for (let p = 0; p < tiles; p++) out.push(...shapePrims(s, o.poleCtx ? o.poleCtx(p) : o.ctx, o.axis === 'x' ? p * o.tile.w : 0, o.axis === 'y' ? p * o.tile.h : 0, 1));
    } else if (s.repeat === 'stretch' && o.tiles > 1) {
      out.push(...shapePrims(s, o.ctx, 0, 0, o.axis === 'x' ? tiles : 1));
    } else out.push(...shapePrims(s, o.ctx, 0, 0, 1));
  }
  return out;
}

/** The face colour inside its outline and the outline itself. */
export function faceBackground(face: FaceArt, outline: Outline, ctx?: EvalContext): Prim {
  const tok = (c: string) => (ctx && c.includes('{{') ? resolveTokens(c, ctx) : c);
  return { tag: 'path', d: outlinePathData(outline), fill: tok(face.fill), stroke: tok(face.stroke), strokeWidth: face.strokeWidth };
}

const esc = (t: string) => t.replace(/&/g, '&amp;').replace(/</g, '&lt;').replace(/>/g, '&gt;').replace(/"/g, '&quot;');

/** The primitives as SVG elements in a string. */
export function primsToSvg(prims: Prim[]): string {
  return prims
    .map((p) => {
      switch (p.tag) {
        case 'path':
          return `<path d="${p.d}" fill="${p.fill}" stroke="${p.stroke}" stroke-width="${n3(p.strokeWidth)}"/>`;
        case 'rect':
          return `<rect x="${n3(p.x)}" y="${n3(p.y)}" width="${n3(p.w)}" height="${n3(p.h)}"${p.rx ? ` rx="${n3(p.rx)}"` : ''} fill="${p.fill}" stroke="${p.stroke}" stroke-width="${n3(p.strokeWidth)}"${p.opacity < 1 ? ` opacity="${p.opacity}"` : ''}/>`;
        case 'circle':
          return `<circle cx="${n3(p.x)}" cy="${n3(p.y)}" r="${n3(p.r)}" fill="${p.fill}" stroke="${p.stroke}" stroke-width="${n3(p.strokeWidth)}"${p.opacity < 1 ? ` opacity="${p.opacity}"` : ''}/>`;
        case 'polygon':
          return `<polygon points="${p.points}" fill="${p.fill}" stroke="${p.stroke}" stroke-width="${n3(p.strokeWidth)}"${p.opacity < 1 ? ` opacity="${p.opacity}"` : ''}/>`;
        case 'line':
          return `<line x1="${n3(p.x1)}" y1="${n3(p.y1)}" x2="${n3(p.x2)}" y2="${n3(p.y2)}" stroke="${p.stroke}" stroke-width="${n3(p.strokeWidth)}"${p.opacity < 1 ? ` opacity="${p.opacity}"` : ''}/>`;
        case 'text':
          return `<text x="${n3(p.x)}" y="${n3(p.y)}" font-size="${n3(p.fontSize)}" text-anchor="${p.anchor}" fill="${p.fill}" font-family="${FONT}"${p.bold ? ' font-weight="bold"' : ''}${p.rotate ? ` transform="rotate(${n3(p.rotate)} ${n3(p.x)} ${n3(p.y)})"` : ''}${p.opacity < 1 ? ` opacity="${p.opacity}"` : ''}>${esc(p.text)}</text>`;
      }
    })
    .join('');
}

// ---------------------------------------------------------------- terminals

export interface ArtTerminal {
  name: string;
  x: number;
  y: number;
  dir: 'up' | 'down' | 'left' | 'right';
  /** pole: one per pole tile; device: one for the device. */
  scope: 'pole' | 'device';
  show?: string;
  label?: string;
  net?: string;
}

/** The terminals of a device: the terminal shapes of its front face. */
export function terminalsOf(art: DeviceArt): ArtTerminal[] {
  return art.faces.front.shapes
    .filter((s) => s.kind === 'terminal' && s.terminal)
    .map((s) => ({
      name: s.terminal!.name,
      x: s.x,
      y: s.y,
      dir: s.terminal!.dir,
      scope: s.repeat === 'pole' ? ('pole' as const) : ('device' as const),
      ...(s.show ? { show: s.show } : {}),
      ...(s.terminal!.label ? { label: s.terminal!.label } : {}),
      ...(s.terminal!.net ? { net: s.terminal!.net } : {}),
    }));
}

// ---------------------------------------------------------------- validation (files from outside)

/** A colour, `none`, or a token such as `{{color#hex}}` that takes the colour of the chosen option of a parameter. */
const COLOR = /^(#[0-9a-fA-F]{3,8}|none|transparent|\{\{[\w.]+#hex\}\})$/;
const color = (v: unknown, fb: string) => (typeof v === 'string' && COLOR.test(v) ? v : fb);
const fin = (v: unknown, lo: number, hi: number, fb: number) => {
  const x = Number(v);
  return Number.isFinite(x) ? Math.min(hi, Math.max(lo, x)) : fb;
};
const str = (v: unknown, max: number, fb = '') => (typeof v === 'string' ? v.slice(0, max) : fb);

export function sanitizeOutline(raw: unknown, w: number, h: number): Outline | null {
  const list = (raw as Outline | undefined)?.points;
  if (!Array.isArray(list)) return null;
  const points: OutlinePoint[] = [];
  for (const p of list.slice(0, 200)) {
    if (!p || typeof p !== 'object') continue;
    const q = p as OutlinePoint;
    const pt: OutlinePoint = { x: Math.round(fin(q.x, -5, w + 5, 0) * 100) / 100, y: Math.round(fin(q.y, -5, h + 5, 0) * 100) / 100 };
    if (q.arc === 1 || q.arc === -1) pt.arc = q.arc;
    points.push(pt);
  }
  return points.length >= 3 ? { points } : null;
}

export function sanitizeShape(raw: unknown): DeviceShape | null {
  if (!raw || typeof raw !== 'object') return null;
  const r = raw as Partial<DeviceShape>;
  const kinds: ShapeKind[] = ['rect', 'circle', 'text', 'line', 'polygon', 'terminal'];
  if (!kinds.includes(r.kind as ShapeKind)) return null;
  const kind = r.kind as ShapeKind;
  const base = newShape(kind);
  const s: DeviceShape = {
    ...base,
    id: str(r.id, 24, base.id) || base.id,
    name: str(r.name, 40, base.name) || base.name,
    x: fin(r.x, -2000, 2000, 0),
    y: fin(r.y, -2000, 2000, 0),
    w: fin(r.w, -2000, 2000, base.w),
    h: fin(r.h, -2000, 2000, base.h),
    r: fin(r.r, 0, 1000, base.r),
    points: Array.isArray(r.points) ? r.points.slice(0, 200).map((v) => fin(v, -2000, 2000, 0)) : base.points,
    fill: color(r.fill, base.fill),
    stroke: color(r.stroke, base.stroke),
    strokeWidth: fin(r.strokeWidth, 0, 20, base.strokeWidth),
    opacity: fin(r.opacity, 0, 1, 1),
    text: str(r.text, 120, base.text),
    fontSize: fin(r.fontSize, 0.5, 200, base.fontSize),
    anchor: r.anchor === 'start' || r.anchor === 'end' ? r.anchor : 'middle',
    bold: Boolean(r.bold),
    rotate: fin(r.rotate, -360, 360, 0),
    repeat: r.repeat === 'pole' || r.repeat === 'stretch' ? r.repeat : 'once',
    show: str(r.show, 120),
    activeWhen: str(r.activeWhen, 120),
    activeFill: color(r.activeFill, base.activeFill),
    anim: r.anim === 'pulse' || r.anim === 'spin' ? r.anim : '',
    animX: fin(r.animX, -2000, 2000, 0),
    animY: fin(r.animY, -2000, 2000, 0),
  };
  if (kind === 'terminal') {
    const t = (r.terminal ?? {}) as Partial<NonNullable<DeviceShape['terminal']>>;
    s.terminal = { name: str(t.name, 24, 'top') || 'top', dir: t.dir === 'down' || t.dir === 'left' || t.dir === 'right' ? t.dir : 'up', label: str(t.label, 12), net: str(t.net, 24) };
  } else delete s.terminal;
  return s;
}

const num2 = (v: number) => Math.round(v * 100) / 100;

/** Validate device art from a file. Null when it cannot be used. Sizes of configurations are made to agree with the tile. */
export function sanitizeArt(raw: unknown): DeviceArt | null {
  if (!raw || typeof raw !== 'object') return null;
  const r = raw as Partial<DeviceArt>;
  const tile = { w: fin(r.tile?.w, 3, 1000, 18), h: fin(r.tile?.h, 3, 1000, 90) };
  const configs: Record<string, ConfigOutlines> = {};
  for (const [key, c] of Object.entries(r.configs ?? {}).slice(0, 60)) {
    if (!c || typeof c !== 'object' || !/^[\w+.\-]{1,16}$/.test(key)) continue;
    const w = fin(c.w, 3, 2000, tile.w);
    const h = fin(c.h, 3, 1000, tile.h);
    const d = fin(c.d, 3, 600, 60);
    const left = sanitizeOutline(c.left, d, h);
    const top = sanitizeOutline(c.top, w, d);
    const front = sanitizeOutline(c.front, w, h);
    if (left && top && front) configs[key] = { w: num2(w), h: num2(h), d: num2(d), left, top, front };
  }
  if (!Object.keys(configs).length) return null;
  const faces = {} as Record<FaceName, FaceArt>;
  for (const name of FACE_NAMES) {
    const f = (r.faces?.[name] ?? {}) as Partial<FaceArt>;
    faces[name] = {
      fill: color(f.fill, '#e8ebef'),
      stroke: color(f.stroke, '#69747f'),
      strokeWidth: fin(f.strokeWidth, 0, 5, 0.5),
      shapes: (Array.isArray(f.shapes) ? f.shapes : []).map(sanitizeShape).filter((s): s is DeviceShape => s !== null).slice(0, 400),
    };
  }
  // shape ids must be unique inside a face
  for (const name of FACE_NAMES) {
    const seen = new Set<string>();
    faces[name].shapes = faces[name].shapes.map((s) => {
      let id = s.id;
      while (seen.has(id)) id = uid();
      seen.add(id);
      return id === s.id ? s : { ...s, id };
    });
  }
  return { tile, configs, faces };
}
