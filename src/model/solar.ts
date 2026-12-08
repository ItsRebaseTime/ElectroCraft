// Solar panels on the roof: where they are in space (a plane, four corners), how a roof surface is filled with them, and the sizes of
// the wiring (strings of panels, microinverters).
import { facePlane, faceNodes, roofUid } from './roof';
import { panelModel } from './solarLibrary';
import type { Roof, RoofFace, SolarPanel, SolarSite, SolarSystem, Vec } from './types';

export const DEFAULT_SITE: SolarSite = { lat: 50.0, lon: 10.0, northDeg: 0, albedo: 0.2 };
export const createSolar = (): SolarSystem => ({ site: { ...DEFAULT_SITE }, panels: [], strings: [], micros: [] });

export interface V3 {
  x: number;
  y: number;
  /** Height above the eaves. */
  h: number;
}

/** The plane a panel lies in: its middle, the unit vectors along its width (u) and up its slope (v), the normal and the tilt and facing. */
export interface PanelPlane {
  centre: V3;
  u: V3;
  v: V3;
  n: V3;
  /** Degrees from the horizontal. */
  tiltDeg: number;
  /** The direction the panel faces, degrees clockwise from the top of the plan. */
  facingDeg: number;
}

const norm3 = (a: V3): V3 => {
  const l = Math.hypot(a.x, a.y, a.h) || 1;
  return { x: a.x / l, y: a.y / l, h: a.h / l };
};
const RACK_MM = 150;

export function panelPlane(roof: Roof, face: RoofFace | undefined, p: Pick<SolarPanel, 'x' | 'y' | 'tiltDeg' | 'facing'>): PanelPlane {
  const { a, b, c } = face ? facePlane(roof, face) : { a: 0, b: 0, c: 0 };
  const z = a * (p.x / 1000) + b * (p.y / 1000) + c;
  const g = Math.hypot(a, b) / 1000; // rise per run
  const flat = g < 1e-3 || !!face?.flat;
  if (flat) {
    const tilt = ((p.tiltDeg ?? 12) * Math.PI) / 180;
    const facing = ((p.facing ?? 180) * Math.PI) / 180;
    const f = { x: Math.sin(facing), y: -Math.cos(facing) };
    const v = { x: -f.x * Math.cos(tilt), y: -f.y * Math.cos(tilt), h: Math.sin(tilt) };
    const u = { x: Math.cos(facing), y: Math.sin(facing), h: 0 };
    const n = { x: f.x * Math.sin(tilt), y: f.y * Math.sin(tilt), h: Math.cos(tilt) };
    return { centre: { x: p.x, y: p.y, h: z + RACK_MM }, u, v, n, tiltDeg: (tilt * 180) / Math.PI, facingDeg: ((p.facing ?? 180) + 360) % 360 };
  }
  // the up-slope direction on the plan is the gradient
  const gx = a / (g * 1000);
  const gy = b / (g * 1000);
  const v = norm3({ x: gx, y: gy, h: g });
  const u = { x: -gy, y: gx, h: 0 };
  const n = norm3({ x: -gx * g, y: -gy * g, h: 1 });
  return { centre: { x: p.x, y: p.y, h: z }, u, v, n, tiltDeg: (Math.atan(g) * 180) / Math.PI, facingDeg: ((Math.atan2(-gx, gy) * 180) / Math.PI + 360) % 360 };
}

/** The four corners of a panel in 3D (mm), counter-clockwise seen from above the plan. */
export function panelCorners(roof: Roof, p: SolarPanel): V3[] {
  const face = roof.faces.find((f) => f.id === p.face);
  const pl = panelPlane(roof, face, p);
  const m = panelModel(p.model);
  const w = p.landscape ? m.longMm : m.shortMm;
  const h = p.landscape ? m.shortMm : m.longMm;
  const at = (su: number, sv: number): V3 => ({ x: pl.centre.x + pl.u.x * su * (w / 2) + pl.v.x * sv * (h / 2), y: pl.centre.y + pl.u.y * su * (w / 2) + pl.v.y * sv * (h / 2), h: pl.centre.h + pl.u.h * su * (w / 2) + pl.v.h * sv * (h / 2) });
  return [at(-1, -1), at(1, -1), at(1, 1), at(-1, 1)];
}
export const panelOutline = (roof: Roof, p: SolarPanel): Vec[] => panelCorners(roof, p).map((c) => ({ x: c.x, y: c.y }));

const inside = (poly: Vec[], p: Vec): boolean => {
  let r = false;
  for (let i = 0, j = poly.length - 1; i < poly.length; j = i++) {
    if (poly[i].y > p.y !== poly[j].y > p.y && p.x < ((poly[j].x - poly[i].x) * (p.y - poly[i].y)) / (poly[j].y - poly[i].y) + poly[i].x) r = !r;
  }
  return r;
};
const distToEdges = (poly: Vec[], p: Vec): number => {
  let best = Infinity;
  for (let i = 0; i < poly.length; i++) {
    const a = poly[i];
    const b = poly[(i + 1) % poly.length];
    const dx = b.x - a.x;
    const dy = b.y - a.y;
    const t = Math.max(0, Math.min(1, ((p.x - a.x) * dx + (p.y - a.y) * dy) / (dx * dx + dy * dy || 1)));
    best = Math.min(best, Math.hypot(p.x - (a.x + t * dx), p.y - (a.y + t * dy)));
  }
  return best;
};

export interface FillOptions {
  model: string;
  landscape?: boolean;
  /** Free edge round the surface, mm. */
  setbackMm?: number;
  gapMm?: number;
  /** Flat roof: tilt of the racks and the direction they face. */
  tiltDeg?: number;
  facing?: number;
}

/** Panels that fill a roof surface in rows, inside a free edge. Returns panels not yet in the system (call `addPanels`). */
export function fillFace(roof: Roof, face: RoofFace, o: FillOptions): SolarPanel[] {
  const poly = faceNodes(roof, face).map((n) => ({ x: n.x, y: n.y }));
  if (poly.length < 3) return [];
  const m = panelModel(o.model);
  const w = o.landscape ? m.longMm : m.shortMm;
  const h = o.landscape ? m.shortMm : m.longMm;
  const gap = o.gapMm ?? 20;
  const { a, b } = facePlane(roof, face);
  const g = Math.hypot(a, b) / 1000;
  const flat = g < 1e-3 || !!face.flat;
  const setback = o.setbackMm ?? (flat ? 500 : 300);
  const out: SolarPanel[] = [];
  // a frame on the plan: u along the width, d towards the top of the slope (for a flat roof: away from where the racks face)
  let ux: number, uy: number, dx: number, dy: number, footW: number, footD: number, stepD: number;
  const tilt = ((o.tiltDeg ?? 12) * Math.PI) / 180;
  if (flat) {
    const facing = ((o.facing ?? 180) * Math.PI) / 180;
    ux = Math.cos(facing);
    uy = Math.sin(facing);
    dx = -Math.sin(facing);
    dy = Math.cos(facing);
    footW = w;
    footD = h * Math.cos(tilt);
    // rows far enough apart that a row does not shade the next one when the sun is 20 degrees high
    stepD = footD + (h * Math.sin(tilt)) / Math.tan((20 * Math.PI) / 180) + gap;
  } else {
    dx = a / (g * 1000);
    dy = b / (g * 1000);
    ux = -dy;
    uy = dx;
    footW = w;
    footD = h / Math.sqrt(1 + g * g); // the plan length of a panel up the slope
    stepD = footD + gap / Math.sqrt(1 + g * g);
  }
  const toU = (p: Vec) => p.x * ux + p.y * uy;
  const toD = (p: Vec) => p.x * dx + p.y * dy;
  const us = poly.map(toU);
  const ds = poly.map(toD);
  const u0 = Math.min(...us), u1 = Math.max(...us), d0 = Math.min(...ds), d1 = Math.max(...ds);
  const ok = (cu: number, cd: number): boolean => {
    for (const [su, sd] of [[-1, -1], [1, -1], [1, 1], [-1, 1]] as const) {
      const p = { x: (cu + (su * footW) / 2) * ux + (cd + (sd * footD) / 2) * dx, y: (cu + (su * footW) / 2) * uy + (cd + (sd * footD) / 2) * dy };
      if (!inside(poly, p) || distToEdges(poly, p) < setback) return false;
    }
    return true;
  };
  for (let cd = d0 + setback + footD / 2; cd <= d1; cd += stepD) {
    for (let cu = u0 + setback + footW / 2; cu <= u1; cu += footW + gap) {
      if (!ok(cu, cd)) continue;
      out.push({ id: roofUid('sp'), face: face.id, x: Math.round(cu * ux + cd * dx), y: Math.round(cu * uy + cd * dy), model: o.model, ...(o.landscape ? { landscape: true as const } : {}), ...(flat ? { tiltDeg: o.tiltDeg ?? 12, facing: o.facing ?? 180 } : {}) });
    }
  }
  return out;
}

/** The nominal power of the panels on the roof, W. */
export const peakWatts = (solar: Pick<SolarSystem, 'panels'>): number => solar.panels.reduce((s, p) => s + panelModel(p.model).wp, 0);
