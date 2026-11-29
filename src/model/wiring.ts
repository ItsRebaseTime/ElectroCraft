// Panel wiring operations: remove all wires, route the neutral or earth wires side by side outside one side of the enclosure, and
// put the devices that come from the floor plan in a row above or below the enclosure.
import { CABLE_W } from './cables';
import { layoutPanel, stubOf, termKey } from './geometry';
import { simulate } from './sim';
import type { Panel } from './types';

/** Remove every wire of the panel; returns how many there were. */
export function unrouteAll(panel: Panel): number {
  const n = panel.wires.length;
  panel.wires = [];
  return n;
}

/**
 * Route all wires of one kind (neutral or earth, by the conductor they carry) next to each other along the left or right side of the
 * enclosure: each leaves its terminal, runs sideways to its own lane outside the enclosure, along it, and back to its other terminal.
 * Wires that span more of the panel get the lanes farther out, so the lanes do not cross. The cables of floor plan devices keep
 * their bundled entry. Returns the number of wires routed.
 */
export function routeKind(panel: Panel, kind: 'N' | 'PE', side: 'left' | 'right'): number {
  const layout = layoutPanel(panel);
  const sim = simulate(panel, layout, { live: false, autoTrip: false, tripped: [] });
  const list = panel.wires
    .filter((w) => sim.wires[w.id]?.potential === kind)
    .map((w) => {
      const ta = layout.terminals.get(termKey(w.from.item, w.from.terminal));
      const tb = layout.terminals.get(termKey(w.to.item, w.to.terminal));
      return ta && tb ? { w, a: stubOf(ta), b: stubOf(tb) } : null;
    })
    .filter((x): x is NonNullable<typeof x> => !!x);
  list.sort((p, q) => Math.abs(q.a.y - q.b.y) - Math.abs(p.a.y - p.b.y));
  const n = list.length;
  const e = layout.encl;
  list.forEach(({ w, a, b }, rank) => {
    const off = 12 + (n - 1 - rank) * 3; // the widest wire is the outermost
    const x = side === 'left' ? e.x - off : e.x + e.w + off;
    w.nodes = [{ x, y: a.y }, { x, y: b.y }];
  });
  return n;
}

/**
 * Put the devices that come from the floor plan (their circuits) in a grid above or below the enclosure that is as wide as the
 * enclosure: the first row is the nearest, a row that does not fit wraps into the next one. The gaps between the columns are the
 * lanes of the cables of the farther rows, the space between the first row and the enclosure holds the levels of all the cables.
 * With no edge given the devices stay on the side they are on (below if none is yet).
 */
export function placeLinked(panel: Panel, edge?: 'top' | 'bottom'): number {
  const layout = layoutPanel(panel);
  const items = panel.items.filter((i) => i.link && layout.placed.get(i.id)?.def.mount === 'free' && !i.railId && !i.bar);
  if (!items.length) return 0;
  const e = layout.encl;
  const above = items.filter((i) => layout.placed.get(i.id)!.y + layout.placed.get(i.id)!.h <= e.y + 1).length;
  const side = edge ?? (above > items.length / 2 ? 'top' : 'bottom');
  const cellW = Math.max(...items.map((i) => layout.placed.get(i.id)!.w));
  const cellH = Math.max(...items.map((i) => layout.placed.get(i.id)!.h));
  const width = Math.max(e.w, cellW);
  // as many columns as fit: the gap between them holds one lane for each row beyond the first
  let cols = 1;
  let rows = items.length;
  for (let c = items.length; c >= 1; c--) {
    const r = Math.ceil(items.length / c);
    const gap = 8 + (r - 1) * CABLE_W;
    if (c * cellW + (c - 1) * gap <= width + 1e-6) {
      cols = c;
      rows = r;
      break;
    }
  }
  const gapX = 8 + (rows - 1) * CABLE_W;
  const gapY = 14;
  const levels = Math.ceil(items.length / 2) + 2;
  const first = 14 + CABLE_W * levels; // between the enclosure and the first row: the levels of the cables
  const gridW = cols * cellW + (cols - 1) * gapX;
  const x0 = e.x + (e.w - gridW) / 2;
  items.forEach((it, i) => {
    const row = Math.floor(i / cols);
    const col = i % cols;
    const p = layout.placed.get(it.id)!;
    const top = side === 'bottom' ? e.y + e.h + first + row * (cellH + gapY) : e.y - first - row * (cellH + gapY) - cellH;
    it.x = Math.round(x0 + col * (cellW + gapX) + (cellW - p.w) / 2);
    it.y = Math.round(side === 'bottom' ? top : top + cellH - p.h);
  });
  return items.length;
}
