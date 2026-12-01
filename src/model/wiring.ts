// Panel wiring operations: remove all wires, route the neutral or earth wires side by side outside one side of the enclosure, and
// put the devices that come from the floor plan in a row above or below the enclosure.
import { CABLE_W } from './cables';
import { assignLanes } from './lanes';
import { getDef } from './defs';
import { layoutPanel, stubOf, termKey } from './geometry';
import { connect } from './project';
import { simulate } from './sim';
import type { Item, Panel } from './types';

/** Remove every wire of the panel; returns how many there were. */
export function unrouteAll(panel: Panel): number {
  const n = panel.wires.length;
  panel.wires = [];
  return n;
}

/**
 * Connect the neutral (`N`) or earth (`PE`) wire ends of the floor plan devices that have no wire yet to free spots on the bars of
 * that kind: the bars along the top or bottom edge of the panel first (on the side the cable comes from if it has room), then other
 * bars. Every end takes the nearest free spot. Returns how many were connected and how many found no spot.
 */
export function connectKind(panel: Panel, kind: 'N' | 'PE'): { connected: number; missing: number } {
  const layout = layoutPanel(panel);
  const used = new Set<string>();
  for (const w of panel.wires) {
    used.add(termKey(w.from.item, w.from.terminal));
    used.add(termKey(w.to.item, w.to.terminal));
  }
  const bars = panel.items.filter((i) => getDef(i.defId)?.role === 'bus' && i.params.role === kind && layout.placed.get(i.id));
  // the free spots of each bar
  const spots = bars.map((bar) => ({ bar, edge: bar.bar?.edge ?? null, free: layout.placed.get(bar.id)!.terminals.filter((t) => !used.has(termKey(bar.id, t.id))) }));
  const ends = panel.items
    .filter((i) => i.link)
    .map((i) => ({ item: i, t: layout.terminals.get(termKey(i.id, kind)), cable: layout.cables.find((c) => c.item === i.id) }))
    .filter((e) => e.t && !used.has(termKey(e.item.id, kind)))
    .sort((p, q) => p.t!.x - q.t!.x);
  let connected = 0;
  let missing = 0;
  for (const e of ends) {
    const side = e.cable?.side ?? null;
    // bars on the edge the cable comes from, then the other section bars, then bars on the rails
    const rank = (s: (typeof spots)[number]) => (s.edge && s.edge === side ? 0 : s.edge ? 1 : 2);
    const candidates = spots.filter((s) => s.free.length).sort((p, q) => rank(p) - rank(q));
    const pick = candidates[0];
    if (!pick) {
      missing++;
      continue;
    }
    // the nearest free spot of that bar
    pick.free.sort((p, q) => Math.abs(p.x - e.t!.x) - Math.abs(q.x - e.t!.x));
    const spot = pick.free.shift()!;
    connect(panel, [e.item, kind], [pick.bar, spot.id]);
    connected++;
  }
  return { connected, missing };
}

/**
 * Route all wires of one kind (neutral or earth, by the conductor they carry) next to each other along the left or right side of the
 * panel: each leaves its terminal, runs sideways to its own lane in the free strip between the devices and the edge of the enclosure,
 * along it, and back to its other terminal. Wires that span more of the panel get the lanes nearer the edge, so the lanes do not cross. The wire ends of floor plan devices that
 * have no wire yet are connected to free spots on the bars first. Returns the numbers of wires routed, connected and without a spot.
 */
export function routeKind(panel: Panel, kind: 'N' | 'PE', side: 'left' | 'right'): { routed: number; connected: number; missing: number } {
  const { connected, missing } = connectKind(panel, kind);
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
  const lanes = assignLanes(layout, list.map(({ w, a, b }) => ({ id: w.id, a, b })), side);
  for (const { w, a, b } of list) {
    const x = lanes.get(w.id)!;
    w.nodes = [{ x, y: a.y }, { x, y: b.y }];
  }
  const n = list.length;
  return { routed: n, connected, missing };
}

/**
 * Put the devices that come from the floor plan (their circuits) in a grid above or below the enclosure that is as wide as the
 * enclosure: the first row is the nearest, a row that does not fit wraps into the next one. The gaps between the columns are the
 * lanes of the cables of the farther rows, the space between the first row and the enclosure holds the levels of all the cables.
 * With no edge given the devices stay on the side they are on (below if none is yet).
 */
export function placeLinked(panel: Panel, edge?: 'top' | 'bottom', sideOf?: (item: Item) => 'top' | 'bottom'): number {
  const layout = layoutPanel(panel);
  const items = panel.items.filter((i) => i.link && layout.placed.get(i.id)?.def.mount === 'free' && !i.railId && !i.bar);
  if (!items.length) return 0;
  const e = layout.encl;
  const above = items.filter((i) => layout.placed.get(i.id)!.y + layout.placed.get(i.id)!.h <= e.y + 1).length;
  const stay = above > items.length / 2 ? 'top' : 'bottom';
  const cellW = Math.max(...items.map((i) => layout.placed.get(i.id)!.w));
  const cellH = Math.max(...items.map((i) => layout.placed.get(i.id)!.h));
  const width = Math.max(e.w, cellW);
  for (const side of ['top', 'bottom'] as const) {
    const group = items.filter((i) => (edge ?? sideOf?.(i) ?? stay) === side);
    if (!group.length) continue;
    // as many columns as fit: the gap between them holds one lane for each row beyond the first
    let cols = 1;
    let rows = group.length;
    for (let c = group.length; c >= 1; c--) {
      const r = Math.ceil(group.length / c);
      const gap = 8 + (r - 1) * CABLE_W;
      if (c * cellW + (c - 1) * gap <= width + 1e-6) {
        cols = c;
        rows = r;
        break;
      }
    }
    const gapX = 8 + (rows - 1) * CABLE_W;
    const gapY = 14;
    const levels = Math.ceil(group.length / 2) + 2;
    const first = 14 + CABLE_W * levels; // between the enclosure and the first row: the levels of the cables
    const gridW = cols * cellW + (cols - 1) * gapX;
    const x0 = e.x + (e.w - gridW) / 2;
    // above the enclosure the rows start beyond other free devices (a supply) that already stand there
    const standing = panel.items.filter((i) => !i.link && !i.railId && !i.bar && layout.placed.get(i.id)?.def.mount === 'free' && layout.placed.get(i.id)!.y + layout.placed.get(i.id)!.h <= e.y + 1);
    const edge0 = Math.min(e.y - first, ...standing.map((i) => layout.placed.get(i.id)!.y - 24));
    group.forEach((it, i) => {
      const row = Math.floor(i / cols);
      const col = i % cols;
      const p = layout.placed.get(it.id)!;
      const top = side === 'bottom' ? e.y + e.h + first + row * (cellH + gapY) : edge0 - row * (cellH + gapY) - cellH;
      it.x = Math.round(x0 + col * (cellW + gapX) + (cellW - p.w) / 2);
      it.y = Math.round(side === 'bottom' ? top : top + cellH - p.h);
    });
  }
  return items.length;
}
