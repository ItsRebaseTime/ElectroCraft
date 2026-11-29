// Sides of a device for the 3D view when the module does not bring its own drawings. Devices are sorted into families by what
// they are (the profiles were read from product photos: a modular DIN case has a stepped front and a groove for the rail, a
// rail-mount ABS box has mounting ears and a terminal strip, a switch is a rounded slab ...), and each family gets outlines to carve
// with and texture drawings for its sides, in the colour of the device's front.
import type { Silhouette, ViewName } from './carve';
import { deviceDepth } from './deviceDims';
import type { DeviceSideView, EquipmentDef } from './types';

/** Height of the part of a modular device that stands through the 45 mm cutout of a cover. */
export const CUTOUT = 45;
/** Distance of the back of the front cover from the face of the rail, and its thickness: the shoulders of devices end behind it, the faceplates pass through its slots. */
export const COVER_FRONT = 43;
export const COVER_T = 3;
/** Height of a DIN rail and how deep a device is grooved to sit on it. */
export const RAIL_WIDTH = 35;
export const RAIL_GROOVE = 7.5;

/**
 * modular: breakers, contactors, switches (stepped front, 45 mm cutout) · cased: meters and I/O units in a DIN case (front panel
 * stands proud, terminal sections set back) · railbox: wide ABS box with mounting ears and a terminal strip · slab: network
 * switches · bar: plate-mounted power supplies and controllers · box: everything else.
 */
export type Profile = 'modular' | 'cased' | 'railbox' | 'slab' | 'bar' | 'box';

type Probe = Pick<EquipmentDef, 'id' | 'vendor' | 'mount' | 'role' | 'mounting' | 'network'>;

export function profileOf(def: Probe, w: number, h: number, d: number): Profile {
  const vendor = (def.vendor ?? '').toLowerCase();
  if (def.network) return 'slab';
  if (def.mounting === 'plate') return /mean.?well|gledopto/i.test(vendor) || /^(meanwell|gledopto)/.test(def.id) ? 'bar' : 'slab';
  if (def.mount !== 'din' || def.role === 'bus' || def.role === 'patch') return 'box';
  // a wide fixed box (Waveshare's rail-mount cases); a wide multi-pole device is judged by one pole, which the caller passes as `w`
  if (w >= 100 && h >= 60 && (/waveshare/.test(vendor) || /^waveshare/.test(def.id) || d <= 45)) return 'railbox';
  if (h < 60 || d < 50) return 'box';
  if (/waveshare|shelly/.test(vendor) || /^(waveshare|shelly)/.test(def.id) || def.role === 'meter' || /iem\d/.test(def.id)) return 'cased';
  return 'modular';
}

/** Does this device have the stepped profile of a modular DIN device? */
export function isModular(def: Probe, h: number, d: number, w = 18): boolean {
  const p = profileOf(def, w, h, d);
  return p === 'modular' || p === 'cased';
}

/** Height of the front panel of a stepped device and how far the top and bottom parts are set back from it. */
export function stepOf(def: Probe, profile: Profile, d: number): { height: number; recess: number } {
  const height = profile === 'cased' && (/waveshare/i.test(def.vendor ?? '') || /^waveshare/.test(def.id)) ? 47.3 : CUTOUT;
  // the front of the shoulders is 43 mm from the rail face, just behind the cover; what is deeper passes through its slot
  return { height, recess: Math.max(10, d - COVER_FRONT) };
}

/**
 * The height of the recessed shoulders above and below the faceplate. In a real panel the front cover has a slot 45 mm high for
 * the faceplates, centred on the rail, so every stepped device has a faceplate of exactly that height (47.3 mm for the Waveshare
 * units) and a shoulder of the same height above and below it, whatever its terminals are.
 */
export function zonesOf(def: Probe, profile: Profile, h: number, d: number): { top: number; bottom: number } {
  const nominal = Math.max(0, (h - stepOf(def, profile, d).height) / 2);
  return { top: nominal, bottom: nominal };
}

export interface FaceBounds {
  /** Where the faceplate content starts and ends in the front drawing (mm from its top): the terminal rows are above and below. */
  a0: number;
  a1: number;
}

const num = (e: Element, a: string) => Number(e.getAttribute(a) ?? 0) || 0;
function boxOf(e: Element): { x0: number; x1: number; y0: number; y1: number } | null {
  switch (e.localName) {
    case 'rect':
      return { x0: num(e, 'x'), x1: num(e, 'x') + num(e, 'width'), y0: num(e, 'y'), y1: num(e, 'y') + num(e, 'height') };
    case 'circle':
      return { x0: num(e, 'cx') - num(e, 'r'), x1: num(e, 'cx') + num(e, 'r'), y0: num(e, 'cy') - num(e, 'r'), y1: num(e, 'cy') + num(e, 'r') };
    case 'ellipse':
      return { x0: num(e, 'cx') - num(e, 'rx'), x1: num(e, 'cx') + num(e, 'rx'), y0: num(e, 'cy') - num(e, 'ry'), y1: num(e, 'cy') + num(e, 'ry') };
    case 'text': {
      const fs = parseFloat(e.getAttribute('font-size') ?? '3') || 3;
      return { x0: num(e, 'x'), x1: num(e, 'x'), y0: num(e, 'y') - fs * 0.8, y1: num(e, 'y') + fs * 0.2 };
    }
    case 'line':
      return { x0: num(e, 'x1'), x1: num(e, 'x2'), y0: Math.min(num(e, 'y1'), num(e, 'y2')), y1: Math.max(num(e, 'y1'), num(e, 'y2')) };
    default:
      return null;
  }
}

/**
 * Where the faceplate part of a front drawing lies: between the terminal rows at the top and bottom, as far as the drawn
 * elements (a face plate, a display, a receptacle, buttons ...) reach. `rows` are the y of the terminals. The content of the
 * drawing between these bounds is what has to fit the slot of the cover; the terminals are on the shoulders.
 */
export function faceBounds(svgText: string, h: number, rows: number[] = []): FaceBounds {
  const topTerm = rows.filter((y) => y < h / 2);
  const botTerm = rows.filter((y) => y >= h / 2);
  const topZone = topTerm.length ? Math.max(...topTerm) + 9 : 0;
  const botZone = botTerm.length ? h - (Math.min(...botTerm) - 9) : 0;
  let fTop = Infinity;
  let fBot = -Infinity;
  if (typeof DOMParser !== 'undefined') {
    const doc = new DOMParser().parseFromString(svgText, 'image/svg+xml');
    const root = doc.documentElement;
    const vb = (root.getAttribute('viewBox') ?? '').split(/[\s,]+/).map(Number);
    const width = vb[2] || 18;
    for (const e of Array.from(root.getElementsByTagName('*'))) {
      const b = boxOf(e);
      if (!b || e.hasAttribute('data-terminal')) continue;
      if (b.x1 - b.x0 >= width * 0.9 && b.y1 - b.y0 >= h * 0.8) continue; // the background of the whole device
      if (b.y1 - b.y0 < 0.01 && b.x1 - b.x0 < 0.01) continue;
      if (b.y1 <= topZone + 1 && topZone > 0) continue; // a terminal block, screw or label
      if (b.y0 >= h - botZone - 1 && botZone > 0) continue;
      fTop = Math.min(fTop, b.y0);
      fBot = Math.max(fBot, b.y1);
    }
  }
  const minTop = topTerm.length ? Math.max(...topTerm) + 4 : 0;
  const maxBot = botTerm.length ? Math.min(...botTerm) - 4 : h;
  let a0 = Number.isFinite(fTop) ? Math.max(fTop, minTop) : Math.max(topZone, h * 0.25);
  let a1 = Number.isFinite(fBot) ? Math.min(fBot, maxBot) : Math.min(h - botZone, h * 0.75);
  if (a1 - a0 < 10) [a0, a1] = [Math.max(topZone, h * 0.25), Math.min(h - botZone, h * 0.75)];
  return { a0: Math.max(0, Math.min(a0, h / 2 - 5)), a1: Math.min(h, Math.max(a1, h / 2 + 5)) };
}

/**
 * The vertical map from the geometry of a stepped device (shoulder, faceplate, shoulder) to its front drawing: the faceplate
 * shows the content between the bounds, the shoulders the terminal rows above and below. Piecewise linear, continuous.
 */
export function frontMapper(h: number, zones: { top: number; bottom: number }, bounds: FaceBounds): (v: number) => number {
  const s0 = zones.top;
  const s1 = h - zones.bottom;
  return (v) => {
    if (v <= s0) return s0 > 0 ? (bounds.a0 * v) / s0 : v;
    if (v >= s1) return zones.bottom > 0 ? bounds.a1 + ((v - s1) * (h - bounds.a1)) / (h - s1) : v;
    return bounds.a0 + ((v - s0) * (bounds.a1 - bounds.a0)) / (s1 - s0);
  };
}

const roundRect = (u: number, v: number, W: number, H: number, r: number): boolean => {
  if (u < 0 || v < 0 || u > W || v > H) return false;
  const cx = u < r ? r : u > W - r ? W - r : u;
  const cy = v < r ? r : v > H - r ? H - r : v;
  return Math.hypot(u - cx, v - cy) <= r;
};

/** The outlines to carve with, per view; only the ones that cut something. */
/** `tile` is the width of one pole (the family is decided by it, so a 3P+N meter is like a 1P one); `w` is the whole width. */
export function defaultViews(def: EquipmentDef, w: number, h: number, terms?: number[], tile = w): Partial<Record<ViewName, Silhouette>> {
  const d = deviceDepth(def);
  const profile = profileOf(def, tile, h, d);
  switch (profile) {
    case 'modular':
    case 'cased': {
      const { recess } = stepOf(def, profile, d);
      const stepAt = Math.max(30, d - recess);
      const zones = zonesOf(def, profile, h, d);
      const side: Silhouette = (u, v) => {
        if (u < RAIL_GROOVE && Math.abs(v - h / 2) <= RAIL_WIDTH / 2) return false;
        return u <= stepAt || (v >= zones.top && v <= h - zones.bottom);
      };
      return { left: side, right: (u, v) => side(d - u, v) };
    }
    case 'railbox': {
      // a body with the terminal strip standing out along the bottom edge; ears (flat flanges at the back) at both ends of a long one
      const body = Math.max(10, d - 10);
      // the terminal blocks stand out along every edge that has terminals
      const edge = terms ? { top: terms.filter((y) => y < h / 2), bottom: terms.filter((y) => y >= h / 2) } : { top: [], bottom: [h - 14] };
      const stripTop = edge.top.length ? Math.max(...edge.top) + 7 : 0;
      const stripBottom = edge.bottom.length ? h - Math.min(...edge.bottom) + 7 : 0;
      const side: Silhouette = (u, v) => u <= body || v <= stripTop || v >= h - stripBottom;
      const views: Partial<Record<ViewName, Silhouette>> = { left: side, right: (u, v) => side(d - u, v) };
      if (w >= 140) {
        const top: Silhouette = (u, v) => (u >= 10 && u <= w - 10) || v >= d - 10;
        views.top = top;
        views.bottom = (u, v) => top(u, d - v);
      }
      return views;
    }
    case 'slab': {
      const r = Math.min(10, h * 0.35, d * 0.25);
      const rt = Math.min(12, w * 0.2, d * 0.25);
      const rb = Math.min(8, w * 0.15, h * 0.3);
      return {
        left: (u, v) => roundRect(u, v, d, h, r),
        right: (u, v) => roundRect(u, v, d, h, r),
        top: (u, v) => roundRect(u, v, w, d, rt),
        bottom: (u, v) => roundRect(u, v, w, d, rt),
        back: (u, v) => roundRect(u, v, w, h, rb),
      };
    }
    case 'bar': {
      const r = Math.min(4, h * 0.2, d * 0.3);
      return { left: (u, v) => roundRect(u, v, d, h, r), right: (u, v) => roundRect(u, v, d, h, r), top: (u, v) => roundRect(u, v, w, d, r), bottom: (u, v) => roundRect(u, v, w, d, r) };
    }
    default:
      return {};
  }
}

// ---------------------------------------------------------------- textures

/** A colour made lighter (k > 1) or darker (k < 1). */
export function shade(hex: string, k: number): string {
  const m = /^#?([0-9a-f]{3}|[0-9a-f]{6})$/i.exec(hex.trim());
  if (!m) return hex;
  const full = m[1].length === 3 ? m[1].replace(/./g, (c) => c + c) : m[1];
  const ch = [0, 2, 4].map((i) => Math.max(0, Math.min(255, Math.round(parseInt(full.slice(i, i + 2), 16) * k + (k > 1 ? (255 - 255 / k) * 0 : 0)))));
  return `#${ch.map((c) => c.toString(16).padStart(2, '0')).join('')}`;
}

const DEFAULT_CASE: Record<Profile, string> = { modular: '#e5e7eb', cased: '#e8eaee', railbox: '#262a30', slab: '#f1f3f5', bar: '#d9d5ca', box: '#dfe3e8' };

/**
 * The biggest solid rectangle of a drawing (the case in the front view): its fill, or null when there is none. Greys and
 * white count; `none` does not. Used for the colour of the sides.
 */
export function caseColorOf(svg: string): string | null {
  if (typeof DOMParser === 'undefined') return null;
  const doc = new DOMParser().parseFromString(svg, 'image/svg+xml');
  let best: { area: number; fill: string } | null = null;
  for (const r of Array.from(doc.getElementsByTagName('rect'))) {
    const fill = (r.getAttribute('fill') ?? '').trim();
    if (!/^#[0-9a-f]{3}([0-9a-f]{3})?$/i.test(fill)) continue;
    const area = (parseFloat(r.getAttribute('width') ?? '0') || 0) * (parseFloat(r.getAttribute('height') ?? '0') || 0);
    if (area > (best?.area ?? 0)) best = { area, fill };
  }
  return best?.fill ?? null;
}

export interface SideArtInput {
  profile: Profile;
  w: number;
  h: number;
  d: number;
  /** Width of one pole tile (back, top and bottom drawings are one tile wide and repeat). */
  tile: number;
  color: string;
  vendor?: string;
  /** Network switches: where the ports are (mm along the width) and whether they are on the back; they are drawn on the face they are on. */
  ports?: { x: number; back?: boolean; sfp?: boolean }[];
}

const svg = (wmm: number, hmm: number, body: string) => `<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 ${wmm} ${hmm}" width="${wmm}" height="${hmm}">${body}</svg>`;
const n = (v: number) => (Math.round(v * 100) / 100).toString();

/** Texture drawings for the sides of a device, with the details its family has (terminal screws, rail channel and clip, ribs, feet ...). */
export function sideArt(i: SideArtInput): Partial<Record<DeviceSideView, string>> {
  const { profile, h, d, tile, vendor } = i;
  const w = i.w;
  void w;
  const c = i.color || DEFAULT_CASE[profile];
  const dark = shade(c, 0.78);
  const darker = shade(c, 0.45);
  const light = shade(c, 1.12);
  const base = (W: number, H: number, extra = '') => `<rect width="${n(W)}" height="${n(H)}" fill="${c}"/>${extra}`;
  const line = (x1: number, y1: number, x2: number, y2: number, col: string, wd = 0.35) => `<line x1="${n(x1)}" y1="${n(y1)}" x2="${n(x2)}" y2="${n(y2)}" stroke="${col}" stroke-width="${wd}"/>`;
  const out: Partial<Record<DeviceSideView, string>> = {};
  if (profile === 'box') return out;

  if (profile === 'modular' || profile === 'cased') {
    const waveshare = /waveshare/i.test(vendor ?? '');
    const { height, recess } = stepOf({ id: '', vendor, mount: 'din', role: 'protection' } as Probe, profile, d);
    const stepAt = Math.max(30, d - recess);
    const zTop = (h - height) / 2;
    const zBottom = zTop;
    // back: the channel for the rail and the spring clip below it
    out.back = svg(tile, h, base(tile, h, `<rect y="${n(h / 2 - RAIL_WIDTH / 2)}" width="${n(tile)}" height="${RAIL_WIDTH}" fill="${dark}"/>` + `<rect x="${n(tile * 0.18)}" y="${n(h - 13)}" width="${n(tile * 0.64)}" height="8" rx="1" fill="${waveshare ? '#c0392b' : '#9ca3af'}"/>` + line(0, h / 2 - RAIL_WIDTH / 2, tile, h / 2 - RAIL_WIDTH / 2, darker) + line(0, h / 2 + RAIL_WIDTH / 2, tile, h / 2 + RAIL_WIDTH / 2, darker)));
    // sides: the seam of the front panel; cased units have vent slits near the top
    const vents = profile === 'cased' ? [0, 1, 2, 3].map((k) => line(8 + k * 3.2, Math.max(2, zTop - 14), 8 + k * 3.2, Math.max(4, zTop - 4), dark, 0.8)).join('') : '';
    const side = svg(d, h, base(d, h, line(stepAt, zTop, stepAt, h - zBottom, dark) + (zTop ? line(stepAt, zTop, d, zTop, dark) : '') + (zBottom ? line(stepAt, h - zBottom, d, h - zBottom, dark) : '') + vents));
    out.left = side;
    out.right = side;
    // top and bottom (front edge at the bottom of the top view, at the top of the bottom view): a screw opening of the terminals
    const screw = (zFromFront: boolean) => {
      const z = stepAt * 0.55;
      const v = zFromFront ? d - z : z;
      const r = Math.min(tile * 0.22, 2.7);
      return `<circle cx="${n(tile / 2)}" cy="${n(v)}" r="${n(r)}" fill="${darker}"/>` + line(tile / 2 - r * 0.7, v, tile / 2 + r * 0.7, v, light, 0.5);
    };
    out.top = svg(tile, d, base(tile, d, screw(true) + line(0, d - recess, tile, d - recess, dark)));
    out.bottom = svg(tile, d, base(tile, d, screw(false) + line(0, recess, tile, recess, dark)));
    return out;
  }

  if (profile === 'railbox') {
    const rib = (W: number, H: number, k0: number) => Array.from({ length: Math.floor((H - 8) / 4) }, (_, k) => line(3, 4 + k * 4 + k0, W - 3, 4 + k * 4 + k0, shade(c, 1.35), 0.5)).join('');
    out.left = svg(d, h, base(d, h, rib(d, h * 0.55, 6)));
    out.right = out.left;
    out.back = svg(tile, h, base(tile, h, `<rect x="${n(tile * 0.35)}" y="${n(h / 2 - 12)}" width="${n(tile * 0.3)}" height="24" rx="2" fill="#9ca3af"/>`));
    // the label strip along the top and the terminal blocks of the bottom edge
    out.top = svg(tile, d, base(tile, d, `<rect x="2" y="${n(d * 0.12)}" width="${n(Math.max(4, tile - 4))}" height="${n(d * 0.5)}" fill="#3fa34d"/>`));
    out.bottom = svg(tile, d, base(tile, d, `<rect x="0" y="${n(d * 0.35)}" width="${n(tile)}" height="${n(d * 0.65)}" fill="#3fa34d"/>` + `<circle cx="${n(tile / 2)}" cy="${n(d * 0.62)}" r="2.2" fill="#14532d"/>`));
    return out;
  }

  if (profile === 'slab') {
    const foot = (W: number, H: number) => [[8, 8], [W - 8, 8], [8, H - 8], [W - 8, H - 8]].map(([x, y]) => `<circle cx="${n(x)}" cy="${n(y)}" r="3" fill="${dark}"/>`).join('');
    const grille = (W: number, H: number) => Array.from({ length: 8 }, (_, k) => line(W * 0.25, H * 0.3 + k * (H * 0.05), W * 0.75, H * 0.3 + k * (H * 0.05), dark, 0.9)).join('');
    out.left = svg(d, h, base(d, h));
    out.right = out.left;
    out.back = svg(tile, h, base(tile, h, foot(tile, h)));
    // the ports of a switch that lies flat are on its edges: the front edge of the plan view is the bottom face, the far edge the top face
    const portsOn = (back: boolean) => (i.ports ?? []).filter((q) => !!q.back === back).map((q) => {
      const pw = q.sfp ? 13.4 : 12;
      return `<rect x="${n(q.x - pw / 2)}" y="${n(d * 0.22)}" width="${n(pw)}" height="${n(Math.min(d * 0.56, 14))}" rx="1" fill="#2b2f36"/><rect x="${n(q.x - pw / 2 + 1.5)}" y="${n(d * 0.22 + 1.5)}" width="${n(pw - 3)}" height="2" fill="#c9a227"/>`;
    }).join('');
    const hasBack = (i.ports ?? []).some((q) => q.back);
    out.top = svg(tile, d, base(tile, d, hasBack ? portsOn(true) : grille(tile, d)));
    out.bottom = svg(tile, d, base(tile, d, (i.ports ?? []).some((q) => !q.back) ? portsOn(false) + foot(tile, d) : foot(tile, d)));
    return out;
  }

  // bar: a power supply or controller in a long plastic case, with its label on top
  const labelW = Math.min(tile * 0.7, tile - 10);
  const label = `<rect x="${n((tile - labelW) / 2)}" y="${n(d * 0.2)}" width="${n(labelW)}" height="${n(d * 0.6)}" fill="#ffffff"/>` + [0, 1, 2, 3].map((k) => line((tile - labelW) / 2 + 3, d * 0.3 + k * d * 0.12, (tile - labelW) / 2 + labelW * (k % 2 ? 0.5 : 0.75), d * 0.3 + k * d * 0.12, '#374151', 0.8)).join('');
  out.left = svg(d, h, base(d, h));
  out.right = out.left;
  out.top = svg(tile, d, base(tile, d, label));
  out.bottom = svg(tile, d, base(tile, d));
  return out;
}
