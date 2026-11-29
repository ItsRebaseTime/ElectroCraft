// Cables of floor plan devices and of the supply: a device that stands for a circuit of the floor plan (or the supply) sits above or below the enclosure (in a grid)
// and one cable runs from it to the edge of the enclosure. The wires inside the cable are not drawn; inside the panel the cable
// ends in its wire ends (one per terminal of the device), which are what the user connects wires to.
import type { Placed, Terminal } from './geometry';
import type { Panel, Vec } from './types';

/** Width of a cable and its lane (mm). */
export const CABLE_W = 4;
/** Distance between the wire ends of a cable inside the panel (mm), and how far inside the enclosure they are. */
export const END_PITCH = 6;
export const END_DEPTH = 9;

export interface Cable {
  item: string;
  side: 'top' | 'bottom';
  /** From the device to the edge of the enclosure. */
  path: Vec[];
  /** The stripped end of the cable inside the enclosure, where the wire ends are. */
  cap: { x: number; y: number; w: number; h: number };
  /** The terminals of the device, now at the wire ends. */
  terminals: Terminal[];
}

interface Entry {
  item: string;
  placed: Placed;
  row: number;
  xs: number;
  xe: number;
  xc: number;
  level: number;
}

/** The cables of the linked devices that stand above or below the enclosure. */
export function planCables(panel: Panel, placed: Map<string, Placed>, encl: { x: number; y: number; w: number; h: number }): Cable[] {
  const cables: Cable[] = [];
  for (const side of ['bottom', 'top'] as const) {
    const toward = side === 'bottom' ? -1 : 1; // the direction from the device to the enclosure
    const yEdge = side === 'bottom' ? encl.y + encl.h : encl.y;
    const list: Placed[] = [];
    for (const item of panel.items) {
      const p = placed.get(item.id);
      // the devices of the floor plan and the supply: what comes into the panel from outside
      if (!p || !p.terminals.length || (!item.link && p.def.role !== 'source')) continue;
      const here = p.y + p.h <= encl.y + 1 ? 'top' : p.y >= encl.y + encl.h - 1 ? 'bottom' : null;
      if (here === side) list.push(p);
    }
    if (!list.length) continue;
    // the rows of the grid, the nearest to the enclosure first
    const edgeOf = (p: Placed) => (side === 'bottom' ? p.y : p.y + p.h);
    const edges = [...new Set(list.map((p) => Math.round(edgeOf(p) / 3)))].sort((a, b) => (side === 'bottom' ? a - b : b - a));
    const rowOf = (p: Placed) => edges.indexOf(Math.round(edgeOf(p) / 3));
    const entries: Entry[] = list.map((p) => {
      const row = rowOf(p);
      const cx = p.x + p.w / 2;
      // the first row goes straight up; the others run up the lane in the gap right of their column
      const xs = row === 0 ? cx : p.x + p.w + CABLE_W / 2 + 2 + (row - 1) * CABLE_W;
      return { item: p.item.id, placed: p, row, xs, xe: 0, xc: 0, level: 0 };
    });
    // slots along the edge of the enclosure in the order of the cables, spread over its width
    entries.sort((a, b) => a.xs - b.xs);
    const widths = entries.map((e) => e.placed.terminals.length * END_PITCH);
    const total = widths.reduce((a, b) => a + b, 0);
    const free = encl.w - 12 - total;
    const gap = entries.length > 1 ? Math.max(4, free / (entries.length - 1)) : 0;
    let cursor = encl.x + 6;
    entries.forEach((e, i) => {
      e.xc = cursor + widths[i] / 2;
      cursor += widths[i] + gap;
    });
    // a lone cable goes to the far left, the middle or the far right of the edge, whichever is nearest to its device
    if (entries.length === 1) {
      const e = entries[0];
      const half = widths[0] / 2;
      const choices = [encl.x + 6 + half, encl.x + encl.w / 2, encl.x + encl.w - 6 - half];
      e.xc = choices.reduce((best, x) => (Math.abs(x - e.xs) < Math.abs(best - e.xs) ? x : best), choices[1]);
    }
    // levels: the cables that move right use them from the right to the left, those that move left from the left to the right,
    // so no cable crosses another
    for (const e of entries) e.xe = e.xc;
    for (const e of entries) {
      if (e.xe > e.xs + 1e-6) e.level = entries.filter((o) => o.xe > o.xs + 1e-6 && o.xs > e.xs).length;
      else if (e.xe < e.xs - 1e-6) e.level = entries.filter((o) => o.xe < o.xs - 1e-6 && o.xs < e.xs).length;
    }
    const first = entries.filter((e) => e.row === 0).map((e) => edgeOf(e.placed));
    const nearY = (side === 'bottom' ? Math.min(...first) : Math.max(...first)) + toward * 6;
    for (const e of entries) {
      const p = e.placed;
      const cx = p.x + p.w / 2;
      const attach: Vec = { x: cx, y: edgeOf(p) };
      const ys = attach.y + toward * 4;
      const yl = side === 'bottom' ? Math.max(yEdge + 3, nearY - e.level * CABLE_W) : Math.min(yEdge - 3, nearY + e.level * CABLE_W);
      const path: Vec[] = [attach, { x: cx, y: ys }];
      if (e.row > 0) path.push({ x: e.xs, y: ys });
      path.push({ x: e.xs, y: yl }, { x: e.xe, y: yl }, { x: e.xe, y: yEdge });
      const n = p.terminals.length;
      const yEnd = yEdge + toward * END_DEPTH;
      const ordered = [...p.terminals].sort((a, b) => a.x - b.x);
      const terminals: Terminal[] = ordered.map((t, k) => {
        const x = e.xe + (k - (n - 1) / 2) * END_PITCH;
        return { id: t.id, item: t.item, x, y: yEnd, dir: { x: 0, y: toward }, label: t.label, stub: { x, y: yEnd + toward * 5 } };
      });
      const w = n * END_PITCH + 2;
      cables.push({ item: e.item, side, path: dedupe(path), cap: { x: e.xe - w / 2, y: Math.min(yEdge, yEnd), w, h: END_DEPTH }, terminals });
    }
  }
  return cables;
}

function dedupe(pts: Vec[]): Vec[] {
  return pts.filter((p, i) => i === 0 || Math.abs(p.x - pts[i - 1].x) > 1e-6 || Math.abs(p.y - pts[i - 1].y) > 1e-6);
}
