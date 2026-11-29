import { describe, expect, it } from 'vitest';
import { CABLE_PITCH, planBundles } from './bundles';
import { layoutPanel, stubOf, termKey } from './geometry';
import { connect, createItem, createPanel } from './project';
import { computeRoutes } from './routing';
import { placeLinked, routeKind, unrouteAll } from './wiring';
import type { Panel } from './types';

/** A supply, a breaker and three floor plan loads, wired L1 / N / PE. */
function rig(): { panel: Panel; loads: string[] } {
  const panel = createPanel('T', { rails: [{ id: 'r1', modules: 12 }] });
  const sup = createItem('supply', { x: 0, y: -240 });
  const q = createItem('mcb', { railId: 'r1', slot: 1, poleConfig: '1P' });
  panel.items.push(sup, q);
  const loads: string[] = [];
  for (let i = 0; i < 3; i++) {
    const l = createItem('load', { x: 40 + i * 90, y: 500, params: { kind: 'lamp', phases: 1, P: 100, cosphi: 1 }, link: { circuit: `c${i}` } });
    panel.items.push(l);
    loads.push(l.id);
    connect(panel, [sup, 'L1'], [l, 'L1']);
    connect(panel, [sup, 'N'], [l, 'N']);
    connect(panel, [sup, 'PE'], [l, 'PE']);
  }
  return { panel, loads };
}

describe('wiring tools', () => {
  it('unroute all removes every wire', () => {
    const { panel } = rig();
    expect(panel.wires.length).toBe(9);
    expect(unrouteAll(panel)).toBe(9);
    expect(panel.wires).toEqual([]);
  });

  it('a wire leaves its terminal straight out to beyond the edge of the device', () => {
    const { panel } = rig();
    const l = layoutPanel(panel);
    const q = panel.items[1];
    const t = l.terminals.get(termKey(q.id, 'T0'))!;
    const p = l.placed.get(q.id)!;
    expect(stubOf(t).y).toBeLessThanOrEqual(p.y - 4);
    expect(stubOf(t).x).toBe(t.x);
  });

  it('floor plan devices are placed in a row above or below the enclosure', () => {
    const { panel, loads } = rig();
    expect(placeLinked(panel, 'bottom')).toBe(3);
    let l = layoutPanel(panel);
    for (const id of loads) expect(l.placed.get(id)!.y).toBeGreaterThan(l.encl.y + l.encl.h);
    expect(placeLinked(panel, 'top')).toBe(3);
    l = layoutPanel(panel);
    for (const id of loads) expect(l.placed.get(id)!.y + l.placed.get(id)!.h).toBeLessThan(l.encl.y);
  });

  it('the wires of a floor plan device come in as one cable and split up inside the panel', () => {
    for (const edge of ['bottom', 'top'] as const) {
      const { panel, loads } = rig();
      placeLinked(panel, edge);
      const layout = layoutPanel(panel);
      const plan = planBundles(panel, layout);
      expect(plan.bundles.length).toBe(3);
      const routes = computeRoutes(panel, layout);
      for (const id of loads) {
        const mine = panel.wires.filter((w) => w.to.item === id || w.from.item === id);
        const entries = mine.map((w) => plan.byWire.get(w.id)!.entry).sort((a, b) => a.x - b.x);
        // all on the edge of the enclosure, one pitch apart
        const edgeY = edge === 'bottom' ? layout.encl.y + layout.encl.h : layout.encl.y;
        for (const e of entries) expect(e.y).toBe(edgeY);
        for (let i = 1; i < entries.length; i++) expect(entries[i].x - entries[i - 1].x).toBeCloseTo(CABLE_PITCH, 5);
        // every route passes through its entry, from the device (the load is the end of the wire)
        for (const w of mine) {
          const pts = routes.get(w.id)!.pts;
          const e = plan.byWire.get(w.id)!.entry;
          expect(pts.some((p) => Math.abs(p.x - e.x) < 1e-6 && Math.abs(p.y - e.y) < 1e-6)).toBe(true);
          const loadEnd = w.to.item === id ? pts[pts.length - 1] : pts[0];
          const t = layout.terminals.get(termKey(id, w.to.item === id ? w.to.terminal : w.from.terminal))!;
          expect(loadEnd).toEqual({ x: t.x, y: t.y });
        }
      }
    }
  });

  it('N and PE wires are routed in lanes outside the chosen side', () => {
    const { panel } = rig();
    unrouteAll(panel);
    const sup = panel.items[0];
    const q = panel.items[1];
    const l = createItem('load', { x: 40, y: 500, params: { kind: 'lamp', phases: 1, P: 100, cosphi: 1 } });
    const l2 = createItem('load', { x: 140, y: 500, params: { kind: 'lamp', phases: 1, P: 100, cosphi: 1 } });
    panel.items.push(l, l2);
    connect(panel, [sup, 'N'], [l, 'N']);
    connect(panel, [sup, 'N'], [l2, 'N']);
    connect(panel, [sup, 'L1'], [q, 'T0']);
    expect(routeKind(panel, 'N', 'right')).toBe(2);
    const enc = layoutPanel(panel).encl;
    const lanes = panel.wires.filter((w) => w.nodes).map((w) => w.nodes![0].x);
    expect(lanes.length).toBe(2);
    for (const x of lanes) expect(x).toBeGreaterThan(enc.x + enc.w);
    expect(new Set(lanes).size).toBe(2);
    expect(panel.wires.find((w) => w.from.terminal === 'L1')!.nodes).toBeNull();
    expect(routeKind(panel, 'PE', 'left')).toBe(0);
  });
});
