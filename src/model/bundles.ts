// Cables of floor plan devices: a device that stands for a circuit of the floor plan sits above or below the enclosure and its
// wires come into the panel as one cable (parallel, a few millimetres apart, in one sheath) and only split up inside the panel.
import { stubOf, termKey, type Layout, type Terminal } from './geometry';
import type { Panel, Vec, Wire } from './types';

/** Distance between the wires of a cable (mm). */
export const CABLE_PITCH = 2.5;

export interface BundleWire {
  wire: Wire;
  /** Which end of the wire is at the floor plan device. */
  end: 'from' | 'to';
  /** The route from the terminal of the device to the point where the cable enters the enclosure (included). */
  prefix: Vec[];
  entry: Vec;
  /** The direction into the panel at the entry. */
  inward: Vec;
}

export interface Bundle {
  item: string;
  side: 'top' | 'bottom';
  wires: string[];
  /** The sheath round the wires where they run together: a rectangle that reaches a little into the panel. */
  jacket: { x: number; y: number; w: number; h: number };
}

interface Candidate {
  item: string;
  box: { x: number; y: number; w: number; h: number };
  wires: { wire: Wire; end: 'from' | 'to'; t: Terminal }[];
}

/** The floor plan devices on one side of the enclosure with their auto-routed wires (every wire must leave its terminal upwards). */
function candidates(panel: Panel, layout: Layout, side: 'top' | 'bottom'): Candidate[] {
  const e = layout.encl;
  const out: Candidate[] = [];
  for (const item of panel.items) {
    if (!item.link) continue;
    const p = layout.placed.get(item.id);
    if (!p) continue;
    const here = p.y + p.h <= e.y + 1 ? 'top' : p.y >= e.y + e.h - 1 ? 'bottom' : null;
    if (here !== side) continue;
    const wires: Candidate['wires'] = [];
    let ok = true;
    for (const wire of panel.wires) {
      if (wire.nodes) continue;
      const end = wire.from.item === item.id ? 'from' : wire.to.item === item.id ? 'to' : null;
      if (!end) continue;
      const ref = end === 'from' ? wire.from : wire.to;
      const t = layout.terminals.get(termKey(ref.item, ref.terminal));
      if (!t) continue;
      if (t.dir.y >= 0 || t.dir.x !== 0) ok = false;
      wires.push({ wire, end, t });
    }
    if (ok && wires.length) {
      wires.sort((a, b) => a.t.x - b.t.x);
      out.push({ item: item.id, box: { x: p.x, y: p.y, w: p.w, h: p.h }, wires });
    }
  }
  return out.sort((a, b) => a.box.x + a.box.w / 2 - (b.box.x + b.box.w / 2));
}

/** How many wires the cables on one side of the enclosure have in all (to leave room for them between the devices and the enclosure). */
export function cableWires(panel: Panel, layout: Layout, side: 'top' | 'bottom'): number {
  return candidates(panel, layout, side).reduce((n, c) => n + c.wires.length, 0);
}

/**
 * Where the cables of the linked devices go: those above or below the enclosure get a bundled entry. Every cable has a slot on the
 * edge of the enclosure (in the order of the devices, spread over its width); its wires leave their terminals, run to the slot at a
 * level of their own and come in side by side. The levels are chosen so that no wire crosses another.
 */
export function planBundles(panel: Panel, layout: Layout): { byWire: Map<string, BundleWire>; bundles: Bundle[] } {
  const byWire = new Map<string, BundleWire>();
  const bundles: Bundle[] = [];
  const e = layout.encl;
  for (const side of ['top', 'bottom'] as const) {
    const list = candidates(panel, layout, side);
    if (!list.length) continue;
    const yEdge = side === 'bottom' ? e.y + e.h : e.y;
    const inward: Vec = side === 'bottom' ? { x: 0, y: -1 } : { x: 0, y: 1 };
    // slots along the edge, in the order of the devices
    const widths = list.map((c) => c.wires.length * CABLE_PITCH);
    const total = widths.reduce((a, b) => a + b, 0);
    const free = e.w - 12 - total;
    const gap = list.length > 1 ? Math.max(4, free / (list.length - 1)) : 0;
    let cursor = list.length > 1 ? e.x + 6 : e.x + (e.w - total) / 2;
    interface W {
      c: Candidate;
      k: number;
      xs: number;
      xe: number;
      pts: Vec[];
      level: number;
    }
    const all: W[] = [];
    list.forEach((c, i) => {
      const n = c.wires.length;
      const xc = cursor + widths[i] / 2;
      cursor += widths[i] + gap;
      // below the enclosure the wires keep their order; above it they go round the right side of the device, the leftmost outermost,
      // so their entries are in the order of those lanes
      c.wires.forEach((cw, k) => {
        const s = stubOf(cw.t);
        const entryIndex = side === 'bottom' ? k : n - 1 - k;
        const xe = xc + (entryIndex - (n - 1) / 2) * CABLE_PITCH;
        const rank = n - 1 - k;
        const pts: Vec[] = [{ x: cw.t.x, y: cw.t.y }, s];
        let xs = s.x;
        if (side === 'top') {
          xs = c.box.x + c.box.w + 6 + rank * CABLE_PITCH;
          pts.push({ x: s.x, y: s.y - 4 - rank * CABLE_PITCH }, { x: xs, y: s.y - 4 - rank * CABLE_PITCH });
        }
        all.push({ c, k, xs, xe, pts, level: 0 });
      });
    });
    // levels: the wires that move right use them from the right to the left, those that move left from the left to the right
    for (const w of all) {
      if (w.xe > w.xs + 1e-6) w.level = all.filter((o) => o.xe > o.xs + 1e-6 && o.xs > w.xs).length;
      else if (w.xe < w.xs - 1e-6) w.level = all.filter((o) => o.xe < o.xs - 1e-6 && o.xs < w.xs).length;
    }
    const nearY = side === 'bottom' ? Math.min(...list.flatMap((c) => c.wires.map((w) => stubOf(w.t).y))) - 5 : Math.max(...list.map((c) => c.box.y + c.box.h)) + 5;
    for (const w of all) {
      const y = side === 'bottom' ? Math.max(yEdge + 3, nearY - w.level * CABLE_PITCH) : Math.min(yEdge - 3, nearY + w.level * CABLE_PITCH);
      const entry: Vec = { x: w.xe, y: yEdge };
      w.pts.push({ x: w.xs, y }, { x: w.xe, y }, entry);
      w.level = y;
      const cw = w.c.wires[w.k];
      byWire.set(cw.wire.id, { wire: cw.wire, end: cw.end, prefix: w.pts, entry, inward });
    }
    for (const c of list) {
      const mine = all.filter((w) => w.c === c);
      const x0 = Math.min(...mine.map((w) => w.xe)) - 2.2;
      const x1 = Math.max(...mine.map((w) => w.xe)) + 2.2;
      const jacket =
        side === 'bottom'
          ? { x: x0, y: yEdge - 3, w: x1 - x0, h: Math.min(...mine.map((w) => w.level)) - (yEdge - 3) }
          : { x: x0, y: Math.max(...mine.map((w) => w.level)), w: x1 - x0, h: yEdge + 3 - Math.max(...mine.map((w) => w.level)) };
      bundles.push({ item: c.item, side, wires: mine.map((w) => w.c.wires[w.k].wire.id), jacket });
    }
  }
  return { byWire, bundles };
}
