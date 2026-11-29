// Panel wiring operations: remove all wires, route the neutral or earth wires side by side outside one side of the enclosure, and
// put the devices that come from the floor plan in a row above or below the enclosure.
import { CABLE_PITCH, planBundles } from './bundles';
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
  const bundled = planBundles(panel, layout).byWire;
  const list = panel.wires
    .filter((w) => !bundled.has(w.id) && sim.wires[w.id]?.potential === kind)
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
    const off = 12 + (n - 1 - rank) * CABLE_PITCH; // the widest wire is the outermost
    const x = side === 'left' ? e.x - off : e.x + e.w + off;
    w.nodes = [{ x, y: a.y }, { x, y: b.y }];
  });
  return n;
}

/**
 * Put the devices that come from the floor plan (their circuits) in a row above or below the enclosure, with room between them and
 * the enclosure for their cables; a long row wraps into more rows farther out.
 */
export function placeLinked(panel: Panel, edge: 'top' | 'bottom'): number {
  const layout = layoutPanel(panel);
  const items = panel.items.filter((i) => i.link && layout.placed.get(i.id) && !i.railId && !i.bar);
  if (!items.length) return 0;
  const wires = (id: string) => panel.wires.filter((w) => w.from.item === id || w.to.item === id).length;
  const e = layout.encl;
  const total = items.reduce((n, i) => n + wires(i.id), 0);
  const maxN = Math.max(1, ...items.map((i) => wires(i.id)));
  // between the devices and the enclosure: the levels of the wires; between the devices: the lanes round them
  const gapV = 22 + CABLE_PITCH * (total / 2 + 2);
  const gapH = 12 + CABLE_PITCH * maxN;
  const rowH = Math.max(...items.map((i) => layout.placed.get(i.id)!.h));
  const rowW = items.reduce((n, i) => n + layout.placed.get(i.id)!.w, 0) + gapH * (items.length - 1);
  let x = e.x + (e.w - rowW) / 2;
  const top = edge === 'bottom' ? e.y + e.h + gapV : e.y - gapV - rowH;
  for (const it of items) {
    const p = layout.placed.get(it.id)!;
    it.x = Math.round(x);
    it.y = Math.round(edge === 'bottom' ? top : top + rowH - p.h);
    x += p.w + gapH;
  }
  return items.length;
}
