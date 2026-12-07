// The solid of each plumbing device, as a list of parts (boxes, cylinders along an axis, hexagonal prisms, spheres) in the frame of the device:
// x from its left edge, y UP from its bottom edge, z out of the board. Sizes are real (mm). Every connection lies on the line z = AXIS_Z, so parts
// that screw together meet exactly. The 2D editor draws the front of the same parts and the 3D view builds the same solids from them.
import { thread } from './plumbConn';
import { AXIS_Z, plumbDef } from './plumbDevices';
import type { ParamValue, PlumbDevice } from './types';

export type MShape = 'box' | 'cylx' | 'cyly' | 'cylz' | 'hexx' | 'hexy' | 'sphere';
export interface MPart {
  shape: MShape;
  /** The corner with the smallest values, and the size of the box round the part. */
  x: number;
  y: number;
  z: number;
  w: number;
  h: number;
  d: number;
  color: string;
}

const BRASS = '#d4a72c';
const BRASS_D = '#a8821c';
const CHROME = '#c4cbd3';
const STEEL = '#8f9aa6';
const BLUE = '#2563eb';
const RED = '#dc2626';
const BLACK = '#1f2937';
const WHITE = '#f1f5f9';
const GREY = '#9ca3af';
const PVC = '#d1d5db';
const COPPER = '#c8753a';
const PEX = '#e8ecef';

const box = (x: number, y: number, z: number, w: number, h: number, d: number, color: string): MPart => ({ shape: 'box', x, y, z, w, h, d, color });
/** A cylinder along x from x0, its axis at height yc and depth zc. */
const cx = (x0: number, len: number, yc: number, dia: number, color: string, zc = AXIS_Z): MPart => ({ shape: 'cylx', x: x0, y: yc - dia / 2, z: zc - dia / 2, w: len, h: dia, d: dia, color });
/** A cylinder along y (up) from y0. */
const cy = (xc: number, y0: number, len: number, dia: number, color: string, zc = AXIS_Z): MPart => ({ shape: 'cyly', x: xc - dia / 2, y: y0, z: zc - dia / 2, w: dia, h: len, d: dia, color });
/** A cylinder along z (towards the viewer) from z0. */
const cz = (xc: number, yc: number, z0: number, len: number, dia: number, color: string): MPart => ({ shape: 'cylz', x: xc - dia / 2, y: yc - dia / 2, z: z0, w: dia, h: dia, d: len, color });
/** A hexagonal prism along x with `af` across the flats. */
const hx = (x0: number, len: number, yc: number, af: number, color: string, zc = AXIS_Z): MPart => ({ shape: 'hexx', x: x0, y: yc - af / 1.732, z: zc - af / 1.732, w: len, h: af * 1.1547, d: af * 1.1547, color });
const hy = (xc: number, y0: number, len: number, af: number, color: string, zc = AXIS_Z): MPart => ({ shape: 'hexy', x: xc - af / 1.732, y: y0, z: zc - af / 1.732, w: af * 1.1547, h: len, d: af * 1.1547, color });
const ball = (xc: number, yc: number, zc: number, dia: number, color: string): MPart => ({ shape: 'sphere', x: xc - dia / 2, y: yc - dia / 2, z: zc - dia / 2, w: dia, h: dia, d: dia, color });

const num = (p: Record<string, ParamValue>, k: string, d: number) => (typeof p[k] === 'number' ? (p[k] as number) : d);
const str = (p: Record<string, ParamValue>, k: string, d: string) => (typeof p[k] === 'string' ? (p[k] as string) : d);

type Dev = Pick<PlumbDevice, 'kind' | 'params' | 'on'>;
interface Ctx {
  w: number;
  h: number;
  p: Record<string, ParamValue>;
  on: boolean;
  /** The meter of hot water has a red dial and band, cold a blue one. */
  accent: string;
  /** Height (up) of the line the pipe runs on at the left or right side, and the thread of the device. */
  yc: number;
  S: ReturnType<typeof thread>;
  /** Positions of the ports in the frame of the model: x, y up. */
  ports: { id: string; x: number; y: number; side: 'l' | 'r' | 't' | 'b' }[];
}

/** Hexagonal collars at the ends of a body that runs along x. */
function ends(c: Ctx, color = BRASS, len = 0): MPart[] {
  const e = len || Math.min(c.w * 0.24, c.S.engage + 6);
  return [hx(0, e, c.yc, c.S.hex, color), hx(c.w - e, e, c.yc, c.S.hex, color)];
}

/** A rod from the middle of a device out to a port. */
function arm(c: Ctx, q: Ctx['ports'][number], dia: number, color: string): MPart {
  const mx = c.w / 2;
  const my = c.h / 2;
  if (q.side === 'l') return cx(0, mx, q.y, dia, color);
  if (q.side === 'r') return cx(mx, c.w - mx, q.y, dia, color);
  if (q.side === 'b') return cy(q.x, 0, my, dia, color);
  return cy(q.x, my, c.h - my, dia, color);
}

const recipes: Record<string, (c: Ctx) => MPart[]> = {
  ball: (c) => {
    const xc = c.w / 2;
    // a long spindle carries the lever well above the body, so a hand gets round the pipe
    const top = c.yc + c.S.hex * 1.3;
    return [
      cx(0, c.w, c.yc, c.S.hex * 0.98, BRASS),
      ...ends(c),
      cy(xc, c.yc, c.S.hex * 0.5, c.S.hex * 0.5, BRASS_D),
      cy(xc, c.yc + c.S.hex * 0.5, top - c.yc - c.S.hex * 0.5 + 4, 9, CHROME),
      cy(xc, top - 2, 6, 14, CHROME),
      // the lever lies along the pipe while the valve is open and across it (towards you) while it is closed
      c.on ? box(xc - c.w * 0.45, top + 2, AXIS_Z - 6, c.w * 0.9, 6, 12, RED) : box(xc - 6, top + 2, AXIS_Z, 12, 6, c.S.hex * 1.6, RED),
      c.on ? box(xc - c.w * 0.45 - 4, top, AXIS_Z - 7, 10, 10, 14, BLACK) : box(xc - 7, top, AXIS_Z + c.S.hex * 1.6 - 4, 14, 10, 10, BLACK),
    ];
  },
  check: (c) => [cx(0, c.w, c.yc, c.S.hex * 0.98, BRASS), ...ends(c), cy(c.w / 2, c.yc, c.S.hex * 0.62, c.S.hex * 0.8, BRASS_D), cy(c.w / 2, c.yc + c.S.hex * 0.6, 5, c.S.hex * 0.9, BRASS)],
  backflow: (c) => [cx(0, c.w, c.yc, c.S.hex * 1.05, BRASS), ...ends(c), cx(c.w * 0.3, c.w * 0.4, c.yc, c.S.hex * 1.35, BRASS_D), cy(c.w * 0.38, c.yc, c.S.hex * 0.9, 12, CHROME), cy(c.w * 0.62, c.yc, c.S.hex * 0.9, 12, CHROME)],
  prv: (c) => [cx(0, c.w, c.yc, c.S.hex * 0.98, BRASS), ...ends(c), cy(c.w / 2, c.yc, c.S.hex * 1.3, c.S.hex * 1.35, BRASS_D), cy(c.w / 2, c.yc + c.S.hex * 1.2, 12, c.S.hex * 0.6, CHROME), cy(c.w / 2 + c.S.hex * 0.9, c.yc, c.S.hex * 0.8, 14, STEEL)],
  evalve: (c) => [cx(0, c.w, c.yc, c.S.hex * 0.98, BRASS), ...ends(c), cy(c.w / 2, c.yc, c.S.hex * 0.5, 14, CHROME), box(c.w / 2 - c.S.hex * 0.8, c.yc + c.S.hex * 0.5, AXIS_Z - c.S.hex * 0.7, c.S.hex * 1.6, c.h - c.yc - c.S.hex * 0.5, c.S.hex * 1.4, BLACK)],
  mixing: (c) => [box(c.S.hex * 0.5, c.h * 0.1, AXIS_Z - c.S.hex * 0.75, c.w - c.S.hex, c.h * 0.8, c.S.hex * 1.5, BRASS), ...c.ports.map((q) => hx(q.side === 'l' ? 0 : c.w - c.S.hex * 0.7, c.S.hex * 0.7, q.y, c.S.hex, BRASS)), cz(c.w / 2, c.h / 2, AXIS_Z + c.S.hex * 0.75, 18, c.S.hex * 1.9, BLACK), cz(c.w / 2, c.h / 2, AXIS_Z + c.S.hex * 0.75 + 18, 4, c.S.hex * 1.3, RED)],
  diverter: (c) => [box(c.S.hex * 0.5, c.h * 0.1, AXIS_Z - c.S.hex * 0.75, c.w - c.S.hex, c.h * 0.8, c.S.hex * 1.5, BRASS), ...c.ports.map((q) => hx(q.side === 'l' ? 0 : c.w - c.S.hex * 0.7, c.S.hex * 0.7, q.y, c.S.hex, BRASS)), cy(c.w / 2, c.h * 0.9, 18, c.S.hex * 1.3, BLUE)],
  manifold: (c) => {
    const n = Math.round(num(c.p, 'outlets', 4));
    const bar = 40;
    return [
      cy(bar / 2 + 24, 3, c.h - 6, bar, BRASS),
      cx(0, bar / 2 + 24, c.yc, 32, BRASS),
      hx(0, 14, c.yc, c.S.hex, BRASS),
      ...c.ports.filter((q) => q.id !== 'in').flatMap((q) => [
        cx(bar / 2 + 24, c.w - bar / 2 - 24, q.y, 24, BRASS),
        hx(c.w - 20, 20, q.y, thread(str(c.p, 'thread', 'G 3/4"')).hex, BRASS_D),
        ...(c.p.flow === true ? [cy(bar / 2 + 52, q.y - 12, 24, 14, BLUE)] : []),
        ...outletValve(c, q),
      ]),
      ...(n ? [cy(bar / 2 + 24, 0, 3, bar + 6, BRASS_D), cy(bar / 2 + 24, c.h - 3, 3, bar + 6, BRASS_D)] : []),
    ];
  },
  nipple: (c) => [cx(0, c.w, c.yc, c.S.od * 0.95, BRASS), hx(Math.max(0, c.w / 2 - Math.min(8, c.w / 2)), Math.min(16, c.w), c.yc, c.S.hex, BRASS_D)],
  coupling: (c) => [hx(0, c.w, c.yc, c.S.hex, BRASS)],
  union: (c) => [hx(0, c.w * 0.38, c.yc, c.S.hex, BRASS), hx(c.w * 0.62, c.w * 0.38, c.yc, c.S.hex, BRASS), cx(c.w * 0.34, c.w * 0.32, c.yc, c.S.hex * 1.25, BRASS_D)],
  bushing: (c) => [hx(0, c.w, c.yc, c.S.hex, BRASS), cx(c.w * 0.6, c.w * 0.4, c.yc, c.S.hex * 0.9, BRASS_D)],
  reducer: (c) => [hx(0, c.w * 0.55, c.yc, c.S.hex, BRASS), hx(c.w * 0.55, c.w * 0.45, c.yc, c.S.hex * 0.8, BRASS)],
  cap: (c) => [hx(0, c.w, c.yc, c.S.hex, BRASS), cx(c.w - 6, 6, c.yc, c.S.hex * 0.9, BRASS_D)],
  adapter: (c) => {
    const dn = num(c.p, 'dn', 20);
    const fam = str(c.p, 'mat', 'PEX / multilayer');
    const pipe = fam.startsWith('Copper') ? COPPER : fam.startsWith('Stainless') ? STEEL : PEX;
    const male = str(c.p, 'gender', 'male') === 'male';
    return [
      cx(0, 30, c.yc, dn + 3, CHROME),
      cx(18, 8, c.yc, dn + 7, STEEL), // the press ring
      hx(30, 12, c.yc, Math.max(c.S.hex, dn + 6), BRASS),
      male ? cx(42, c.w - 42, c.yc, c.S.od * 0.95, BRASS_D) : hx(42, c.w - 42, c.yc, c.S.hex, BRASS),
      cx(-0.01, 2, c.yc, dn, pipe),
    ];
  },
  bend: (c) => [...c.ports.map((q) => arm(c, q, c.S.hex * 0.85, BRASS)), ball(c.w / 2, c.h / 2, AXIS_Z, c.S.hex * 0.95, BRASS), ...c.ports.map((q) => collar(c, q))],
  tee: (c) => [...c.ports.map((q) => arm(c, q, c.S.hex * 0.85, BRASS)), ball(c.w / 2, c.h / 2, AXIS_Z, c.S.hex * 0.95, BRASS), ...c.ports.map((q) => collar(c, q))],
  cross: (c) => [...c.ports.map((q) => arm(c, q, c.S.hex * 0.85, BRASS)), ball(c.w / 2, c.h / 2, AXIS_Z, c.S.hex * 0.95, BRASS), ...c.ports.map((q) => collar(c, q))],
  filter: (c) => {
    const w = c.w;
    const bowl = Math.min(w - 8, 120);
    const headH = c.S.hex * 1.8;
    const color = c.p.micron !== undefined ? WHITE : BLACK;
    return [
      box(0, c.h - headH, AXIS_Z - c.S.hex * 0.8, w, headH, c.S.hex * 1.6, BLUE),
      ...c.ports.map((q) => hx(q.side === 'l' ? 0 : w - 14, 14, q.y, c.S.hex, BRASS)),
      cy(w / 2, 0, c.h - headH + 2, bowl, color, AXIS_Z),
      cy(w / 2, 0, 14, bowl * 0.8, GREY, AXIS_Z),
    ];
  },
  strainer: (c) => [cx(0, c.w, c.yc, c.S.hex * 1.0, BRASS), ...ends(c), box(c.w / 2 - c.S.hex * 0.5, c.yc - c.S.hex * 1.2, AXIS_Z - c.S.hex * 0.5, c.S.hex, c.S.hex * 1.2, c.S.hex, BRASS_D), cy(c.w / 2, 0, c.yc - c.S.hex * 1.2, c.S.hex * 0.8, BRASS)],
  uv: (c) => [cx(26, c.w - 52, c.yc, 80, STEEL), cx(0, 30, c.yc, c.S.hex, BRASS), cx(c.w - 30, 30, c.yc, c.S.hex, BRASS), cx(18, 12, c.yc, 90, BLACK), cx(c.w - 30, 12, c.yc, 90, BLACK), box(c.w * 0.3, c.yc + 36, AXIS_Z - 26, c.w * 0.4, 18, 52, BLACK)],
  softener: (c) => {
    const tank = 210;
    const yp = c.ports[0]?.y ?? c.h * 0.88;
    return [
      cy(tank / 2 + 4, 40, c.h - 100, tank, BLUE, 8 + tank / 2),
      box(c.w - 250, 0, 8, 250, c.h * 0.4, 280, GREY),
      box(c.w - 235, c.h * 0.4, 14, 220, 14, 268, WHITE),
      cx(0, c.w, yp, 28, BRASS), hx(0, 16, yp, c.S.hex, BRASS), hx(c.w - 16, 16, yp, c.S.hex, BRASS),
      box(tank / 2 - 50, c.h - 60, 8 + tank / 2 - 45, 100, 60, 90, BLACK),
      cy(c.w / 2, 0, 40, 18, PVC),
    ];
  },
  descaler: (c) => [cx(0, c.w, c.yc, 22, CHROME), box(c.w * 0.1, c.yc - 28, AXIS_Z - 28, c.w * 0.8, 56, 56, BLACK), cx(c.w * 0.42, 10, c.yc + 14, 8, '#22c55e', AXIS_Z + 29)],
  dosing: (c) => [box(20, 0, 8, c.w - 20, c.h * 0.78, 130, GREY), cy(c.w * 0.55, c.h * 0.78, c.h * 0.22, 60, BLUE, 70), ...c.ports.map((q) => hx(q.side === 'l' ? 0 : c.w - 14, 14, q.y, c.S.hex, BRASS)), cx(0, c.w, c.ports[0]?.y ?? c.yc, 18, BRASS)],
  meter: (c) => {
    // the dial stands on a neck above the body and in front of it, so all of it shows
    const dial = 64;
    const cyDial = c.h - dial / 2 - 2;
    return [
      cx(0, c.w, c.yc, c.S.od * 0.95, BRASS),
      hx(0, 18, c.yc, c.S.hex, BRASS_D),
      hx(c.w - 18, 18, c.yc, c.S.hex, BRASS_D),
      cx(c.w * 0.18, c.w * 0.64, c.yc, 52, BRASS),
      cx(c.w * 0.18, 6, c.yc, 56, c.accent),
      cy(c.w / 2, c.yc, cyDial - c.yc, 26, BRASS),
      cz(c.w / 2, cyDial, AXIS_Z + 8, 26, dial, c.accent),
      cz(c.w / 2, cyDial, AXIS_Z + 33, 3, dial * 0.8, WHITE),
    ];
  },  sensor: (c) => [cx(0, c.w, c.yc, c.S.od * 0.95, BRASS), ...ends(c), box(c.w / 2 - 22, c.yc + 6, AXIS_Z - 22, 44, c.h - c.yc - 6, 44, BLACK)],
  gauge: (c) => [cy(c.w / 2, 0, 22, 14, BRASS), hy(c.w / 2, 0, 12, 17, BRASS), cz(c.w / 2, c.h - 32, AXIS_Z - 14, 24, 63, CHROME), cz(c.w / 2, c.h - 32, AXIS_Z + 10, 3, 54, WHITE)],
  heater: (c) => {
    const r = c.w / 2;
    return [cy(r, 10, c.h - 20, c.w, WHITE, 8 + r), cy(r, 0, 12, c.w * 0.9, GREY, 8 + r), ...c.ports.map((q) => cx(q.side === 'l' ? 0 : c.w - 40, 40, q.y, 22, BRASS)), box(r - 70, c.h - 12, 8 + r - 60, 140, 12, 120, BLACK)];
  },
  pump: (c) => {
    const yp = c.ports[0]?.y ?? c.yc;
    return [cx(0, c.w, yp, c.S.hex * 1.0, BRASS), hx(0, 18, yp, c.S.hex, BRASS), hx(c.w - 18, 18, yp, c.S.hex, BRASS), cz(c.w / 2, yp, AXIS_Z - 40, 80, Math.min(c.w * 0.8, 100), BLUE), cz(c.w / 2, yp, AXIS_Z + 40, 60, Math.min(c.w * 0.8, 100) * 0.9, BLACK), box(c.w / 2 - 22, yp + 30, AXIS_Z + 60, 44, 36, 36, GREY)];
  },
  vessel: (c) => {
    const r = c.w / 2;
    return [cy(r, r, c.h - 2 * r, c.w, RED, 8 + r), ball(r, r, 8 + r, c.w, RED), ball(r, c.h - r, 8 + r, c.w, RED), cy(r, 0, r * 0.4, 30, BRASS, 8 + r), cy(r, 0, 12, 30, BRASS, AXIS_Z)];
  },
  tank: (c) => {
    const r = c.w / 2;
    return [cy(r, 8, c.h - 16, c.w, STEEL, 8 + r), ...c.ports.map((q) => cx(q.side === 'l' ? 0 : c.w - 40, 40, q.y, 40, BRASS))];
  },
  // ---- drains: grey pipe sockets
  trap: (c) => {
    const dn = num(c.p, 'dn', 50);
    return [cx(0, c.w * 0.3, c.yc, dn, PVC), cy(c.w * 0.3 - dn / 2 + dn / 2, 0, c.yc, dn, PVC), cx(c.w * 0.3, c.w * 0.4, dn / 2, dn, PVC), cy(c.w * 0.7, 0, c.yc, dn, PVC), cx(c.w * 0.7, c.w * 0.3, c.yc, dn, PVC)];
  },
  cleanout: (c) => {
    const dn = num(c.p, 'dn', 110);
    return [cx(0, c.w, c.yc, dn, PVC), cy(c.w / 2, c.yc, c.h - c.yc - 4, dn * 0.7, PVC), cy(c.w / 2, c.h - 8, 8, dn * 0.8, BLACK)];
  },
  backwater: (c) => {
    const dn = num(c.p, 'dn', 110);
    return [cx(0, c.w, c.yc, dn, PVC), box(c.w / 2 - dn * 0.8, c.yc - dn * 0.3, AXIS_Z - dn * 0.8, dn * 1.6, c.h - c.yc + dn * 0.3 - 4, dn * 1.6, GREY), cy(c.w / 2, c.h - 8, 8, dn * 1.2, BLACK)];
  },
  grease: (c) => [box(0, 0, 8, c.w, c.h, 340, GREY), ...c.ports.map((q) => cx(q.side === 'l' ? -0 : c.w - 40, 40, q.y, num(c.p, 'dn', 110), PVC)), box(c.w * 0.1, c.h - 8, 20, c.w * 0.8, 8, 300, BLACK)],
  wye: (c) => {
    const dn = num(c.p, 'dn', 50);
    return [cx(0, c.w, c.h / 2, dn, PVC), cy(c.w * 0.5, 0, c.h / 2, dn, PVC)];
  },
  header: (c) => {
    const dn = Math.max(50, Math.round(num(c.p, 'dn', 50)));
    return [cy(c.w - 40, 4, c.h - 8, dn * 1.1, PVC), ...c.ports.map((q) => cx(q.side === 'l' ? 0 : c.w - 40, q.side === 'l' ? c.w - 40 : 40, q.y, q.side === 'l' ? dn : dn * 1.2, PVC))];
  },
  // ---- the ends of the building
  inlet: (c) => [box(0, 0, 8, c.w * 0.6, c.h, 90, BLUE), cx(c.w * 0.6, c.w * 0.4, c.yc, 32, BLUE), cx(c.w * 0.85, c.w * 0.15, c.yc, 42, BLUE)],
  outlet: (c) => [box(c.w * 0.4, 0, 8, c.w * 0.6, c.h, 100, GREY), cx(0, c.w * 0.4, c.yc, num(c.p, 'dn', 110), PVC)],
  heatsrc: (c) => [box(0, 0, 8, c.w * 0.8, c.h, 280, WHITE), ...c.ports.map((q) => cx(c.w * 0.8, c.w * 0.2, q.y, 28, q.id === 'flow' ? RED : BLUE))],
  pipeend: (c) => [cx(0, c.w, c.yc, 20, GREY)],
};

/** The valve on an outlet of a manifold: a manual valve has a handwheel (red while it is open, black when shut), an electric one a thermal actuator. */
function outletValve(c: Ctx, q: Ctx['ports'][number]): MPart[] {
  const mode = str(c.p, 'valves', 'None');
  if (mode === 'None') return [];
  const n = Number(q.id.slice(1));
  const shut = new Set(str(c.p, 'closed', '').split(/[ ,;]+/).map(Number)).has(n);
  const x = 66;
  if (mode === 'Manual valves') return [cy(x, q.y, 24, 8, CHROME), cy(x, q.y + 20, 8, 30, shut ? BLACK : RED)];
  return [cy(x, q.y, 18, 22, BRASS_D), cy(x, q.y + 14, 30, 26, shut ? GREY : BLACK), cy(x, q.y + 42, 4, 12, '#22c55e')];
}

/** The hexagonal collar of a fitting at one port. */
function collar(c: Ctx, q: Ctx['ports'][number]): MPart {
  const len = Math.min(14, c.S.engage);
  if (q.side === 'l') return hx(0, len, q.y, c.S.hex, BRASS);
  if (q.side === 'r') return hx(c.w - len, len, q.y, c.S.hex, BRASS);
  return q.side === 'b' ? hy(q.x, 0, len, c.S.hex, BRASS) : hy(q.x, c.h - len, len, c.S.hex, BRASS);
}

const GLYPH_RECIPE: Record<string, string> = {
  'filter-sediment': 'filter', 'filter-carbon': 'filter', 'filter-backwash': 'filter', 'meter-cold': 'meter', 'meter-hot': 'meter', 'meter-waste': 'descaler', 'flow-sensor': 'sensor',
  'pump-booster': 'pump', 'pump-circ': 'pump', 'lift-pump': 'pump', 'pipe-end': 'pipeend',
};

/** The parts of a device as it stands: the board is the plane z = 0. */
export function deviceParts(d: Dev): MPart[] {
  const def = plumbDef(d.kind);
  if (!def) return [];
  const { w, h } = def.size(d.params);
  const ports = def.ports(d.params).map((q) => ({
    id: q.id,
    side: q.side,
    x: q.side === 'l' ? 0 : q.side === 'r' ? w : q.at * w,
    y: q.side === 't' ? h : q.side === 'b' ? 0 : h - q.at * h,
  }));
  const first = ports.find((q) => q.side === 'l' || q.side === 'r') ?? ports[0];
  const conn0 = def.ports(d.params)[0]?.conn;
  const S = conn0?.t === 'thread' ? thread(conn0.size) : thread(str(d.params, 'thread', 'G 3/4"'));
  const ctx: Ctx = { w, h, p: d.params, on: d.on !== false, accent: d.kind === 'meter-hot' ? RED : BLUE, yc: first?.y ?? h / 2, S, ports };
  const r = recipes[GLYPH_RECIPE[d.kind] ?? d.kind] ?? (() => [cx(0, w, ctx.yc, Math.min(h, 30), GREY)]);
  return r(ctx);
}

/** How far the device stands out of the board, mm. */
export const deviceDepth = (d: Dev): number => Math.max(0, ...deviceParts(d).map((q) => q.z + q.d));
