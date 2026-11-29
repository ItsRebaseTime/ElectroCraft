import { describe, expect, it } from 'vitest';
import { CABLE_W, END_PITCH } from './cables';
import { layoutPanel, stubOf, termKey } from './geometry';
import { connect, createItem, createPanel } from './project';
import { computeRoutes } from './routing';
import { placeLinked, routeKind, unrouteAll } from './wiring';
import type { Panel } from './types';

/** A supply, a breaker and `n` floor plan loads. */
function rig(n = 3): { panel: Panel; loads: string[] } {
  const panel = createPanel('T', { rails: [{ id: 'r1', modules: 12 }] });
  const sup = createItem('supply', { x: 0, y: -240 });
  const q = createItem('mcb', { railId: 'r1', slot: 1, poleConfig: '1P' });
  panel.items.push(sup, q);
  const loads: string[] = [];
  for (let i = 0; i < n; i++) {
    const l = createItem('load', { x: 40 + i * 90, y: 500, params: { kind: 'lamp', phases: 1, P: 100, cosphi: 1 }, link: { circuit: `c${i}` } });
    panel.items.push(l);
    loads.push(l.id);
  }
  return { panel, loads };
}

describe('wiring tools', () => {
  it('unroute all removes every wire', () => {
    const { panel, loads } = rig();
    const sup = panel.items[0];
    for (const id of loads) connect(panel, [sup, 'L1'], [panel.items.find((i) => i.id === id)!, 'L1']);
    expect(unrouteAll(panel)).toBe(3);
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

  it('floor plan devices are placed in a grid as wide as the enclosure, above or below it', () => {
    const { panel, loads } = rig(14);
    expect(placeLinked(panel, 'bottom')).toBe(14);
    let l = layoutPanel(panel);
    const e = l.encl;
    const rows = new Set<number>();
    for (const id of loads) {
      const p = l.placed.get(id)!;
      expect(p.y).toBeGreaterThan(e.y + e.h);
      expect(p.x).toBeGreaterThanOrEqual(e.x - 1);
      expect(p.x + p.w).toBeLessThanOrEqual(e.x + e.w + 1);
      rows.add(p.y);
    }
    expect(rows.size).toBeGreaterThan(1); // they wrapped
    expect(placeLinked(panel, 'top')).toBe(14);
    l = layoutPanel(panel);
    for (const id of loads) expect(l.placed.get(id)!.y + l.placed.get(id)!.h).toBeLessThan(l.encl.y);
    // without an edge they stay where they are
    expect(placeLinked(panel)).toBe(14);
    l = layoutPanel(panel);
    expect(l.placed.get(loads[0])!.y).toBeLessThan(l.encl.y);
  });

  it('each floor plan device has one cable to the edge of the panel and its wire ends inside', () => {
    for (const edge of ['bottom', 'top'] as const) {
      const { panel, loads } = rig(6);
      placeLinked(panel, edge);
      const layout = layoutPanel(panel);
      expect(layout.cables.length).toBe(7); // the six devices and the supply
      const e = layout.encl;
      const edgeY = edge === 'bottom' ? e.y + e.h : e.y;
      for (const id of loads) {
        const c = layout.cables.find((k) => k.item === id)!;
        const p = layout.placed.get(id)!;
        expect(p.cabled).toBe(true);
        // the cable ends at the edge of the enclosure
        expect(c.path[c.path.length - 1].y).toBe(edgeY);
        // the wire ends are inside the enclosure, one pitch apart, and are the terminals of the device
        const ends = [...p.terminals].sort((a, b) => a.x - b.x);
        expect(ends.length).toBeGreaterThanOrEqual(3);
        for (const t of ends) {
          expect(edge === 'bottom' ? t.y < edgeY : t.y > edgeY).toBe(true);
          expect(layout.terminals.get(termKey(id, t.id))).toBe(t);
        }
        for (let i = 1; i < ends.length; i++) expect(ends[i].x - ends[i - 1].x).toBeCloseTo(END_PITCH, 5);
      }
    }
  });

  it('wires to a floor plan device start at its wire end inside the panel', () => {
    const { panel, loads } = rig(2);
    placeLinked(panel, 'bottom');
    const sup = panel.items[0];
    const load = panel.items.find((i) => i.id === loads[0])!;
    const w = connect(panel, [sup, 'L1'], [load, 'L1']);
    if (typeof w === 'string') throw new Error(w);
    const layout = layoutPanel(panel);
    const pts = computeRoutes(panel, layout).get(w.id)!.pts;
    const t = layout.terminals.get(termKey(load.id, 'L1'))!;
    expect(pts[pts.length - 1]).toEqual({ x: t.x, y: t.y });
    expect(t.y).toBeLessThan(layout.encl.y + layout.encl.h);
    expect(CABLE_W).toBeGreaterThan(0);
  });

  it('N and PE wires are routed in lanes inside the chosen side of the enclosure', () => {
    const { panel } = rig();
    const sup = panel.items[0];
    const q = panel.items[1];
    const l = createItem('load', { x: 40, y: 500, params: { kind: 'lamp', phases: 1, P: 100, cosphi: 1 } });
    const l2 = createItem('load', { x: 140, y: 500, params: { kind: 'lamp', phases: 1, P: 100, cosphi: 1 } });
    panel.items.push(l, l2);
    connect(panel, [sup, 'N'], [l, 'N']);
    connect(panel, [sup, 'N'], [l2, 'N']);
    connect(panel, [sup, 'L1'], [q, 'T0']);
    expect(routeKind(panel, 'N', 'right').routed).toBe(2);
    const enc = layoutPanel(panel).encl;
    const lanes = panel.wires.filter((w) => w.nodes).map((w) => w.nodes![0].x);
    expect(lanes.length).toBe(2);
    for (const x of lanes) {
      expect(x).toBeLessThan(enc.x + enc.w); // inside the enclosure, on the right
      expect(x).toBeGreaterThan(enc.x + enc.w - 40);
    }
    expect(new Set(lanes).size).toBe(2);
    expect(panel.wires.find((w) => w.from.terminal === 'L1')!.nodes).toBeNull();
    expect(routeKind(panel, 'PE', 'left').routed).toBe(0);
  });

  it('the N and PE ends of floor plan devices are connected to free spots on the bus bars', () => {
    const { panel, loads } = rig(3);
    const nBar = createItem('bus', { x: 0, y: 0, params: { role: 'N' }, poleConfig: '1P' });
    const peBar = createItem('bus', { x: 0, y: 0, params: { role: 'PE' }, poleConfig: '1P' });
    nBar.bar = { section: 'main', edge: 'bottom' };
    peBar.bar = { section: 'main', edge: 'top' };
    panel.items.push(nBar, peBar);
    placeLinked(panel, 'bottom');
    const r = routeKind(panel, 'N', 'left');
    expect(r.connected).toBe(3);
    expect(r.missing).toBe(0);
    const wires = panel.wires.filter((w) => w.to.item === nBar.id);
    expect(wires.length).toBe(3);
    // each took a spot of its own on the bar, and the loads' N ends are the other ends
    expect(new Set(wires.map((w) => w.to.terminal)).size).toBe(3);
    for (const w of wires) expect(loads).toContain(w.from.item);
    expect(routeKind(panel, 'N', 'left').connected).toBe(0); // nothing left to connect
    expect(routeKind(panel, 'PE', 'left').connected).toBe(3);
    expect(panel.wires.filter((w) => w.to.item === peBar.id).length).toBe(3);
  });
});

describe('wire conductor', () => {
  it('a wire not connected to a source takes its conductor from its ends, so the visibility of N and PE applies to it', async () => {
    const { wirePotential } = await import('./wirePotential');
    const { simulate } = await import('./sim');
    const { panel, loads } = rig(1);
    const nBar = createItem('bus', { x: 0, y: 0, params: { role: 'N' }, poleConfig: '1P' });
    const peBar = createItem('bus', { x: 0, y: 0, params: { role: 'PE' }, poleConfig: '1P' });
    panel.items.push(nBar, peBar);
    const load = panel.items.find((i) => i.id === loads[0])!;
    const wn = connect(panel, [load, 'N'], [nBar, 'T0']);
    const wp = connect(panel, [load, 'PE'], [peBar, 'T0']);
    const sim = simulate(panel, layoutPanel(panel), { live: false, autoTrip: false, tripped: [] });
    expect(wirePotential(panel, wn, sim.wires[wn.id])).toBe('N');
    expect(wirePotential(panel, wp, sim.wires[wp.id])).toBe('PE');
  });
});

describe('automatic routes', () => {
  it('stay inside the enclosure (plus what their ends outside it need)', () => {
    const { panel, loads } = rig(6);
    placeLinked(panel, 'bottom');
    const q = panel.items[1];
    const sup = panel.items[0];
    connect(panel, [sup, 'L1'], [q, 'T0']);
    for (const id of loads) {
      const load = panel.items.find((i) => i.id === id)!;
      connect(panel, [q, 'B0'], [load, 'L1']);
      connect(panel, [sup, 'N'], [load, 'N']);
    }
    const layout = layoutPanel(panel);
    const e = layout.encl;
    for (const [id, r] of computeRoutes(panel, layout)) {
      const w = panel.wires.find((x) => x.id === id)!;
      const ends = [w.from, w.to].map((ref) => layout.terminals.get(termKey(ref.item, ref.terminal))!);
      const y0 = Math.min(e.y, ...ends.flatMap((t) => [t.y, stubOf(t).y])) - 1.5;
      const y1 = Math.max(e.y + e.h, ...ends.flatMap((t) => [t.y, stubOf(t).y])) + 1.5;
      for (const p of r.pts) {
        expect(p.x).toBeGreaterThanOrEqual(e.x - 1.5);
        expect(p.x).toBeLessThanOrEqual(e.x + e.w + 1.5);
        expect(p.y).toBeGreaterThanOrEqual(y0);
        expect(p.y).toBeLessThanOrEqual(y1);
      }
    }
  });
});

describe('the supply', () => {
  it('has a cable into the panel like the floor plan devices', () => {
    const { panel } = rig(2);
    const layout = layoutPanel(panel);
    const sup = panel.items[0];
    const c = layout.cables.find((k) => k.item === sup.id)!;
    expect(c).toBeTruthy();
    expect(c.side).toBe('top');
    expect(layout.placed.get(sup.id)!.cabled).toBe(true);
    // its wire ends (L1 L2 L3 N PE) are inside the panel, at the top
    const ends = layout.placed.get(sup.id)!.terminals;
    expect(ends.length).toBeGreaterThanOrEqual(3);
    for (const t of ends) expect(t.y).toBeGreaterThan(layout.encl.y);
  });
});

describe('a lone cable', () => {
  it('enters at the far left, the middle or the far right of the edge, nearest to its device', () => {
    const { panel } = rig(0);
    const sup = panel.items[0];
    const enc = layoutPanel(panel).encl;
    const at = (x: number) => {
      sup.x = x;
      const l = layoutPanel(panel);
      const c = l.cables.find((k) => k.item === sup.id)!;
      return c.path[c.path.length - 1].x - enc.x;
    };
    const left = at(-200);
    const mid = at(enc.w / 2 - 60);
    const right = at(enc.w + 200);
    expect(left).toBeLessThan(40);
    expect(Math.abs(mid - enc.w / 2)).toBeLessThan(15);
    expect(enc.w - right).toBeLessThan(40);
  });
});

describe('bunching', () => {
  it('the automatic router runs N wires along the left and PE wires along the right, each in its own lane', () => {
    const { panel, loads } = rig(3);
    const sup = panel.items[0];
    for (const id of loads) {
      const l = panel.items.find((i) => i.id === id)!;
      connect(panel, [sup, 'N'], [l, 'N']);
      connect(panel, [sup, 'PE'], [l, 'PE']);
      connect(panel, [sup, 'L1'], [l, 'L1']);
    }
    placeLinked(panel, 'bottom');
    const layout = layoutPanel(panel);
    const e = layout.encl;
    const routes = computeRoutes(panel, layout);
    const laneX = (terminal: string) => panel.wires.filter((w) => w.to.terminal === terminal).map((w) => routes.get(w.id)!.pts.map((p) => p.x)).map((xs) => (terminal === 'N' ? Math.min(...xs) : Math.max(...xs)));
    const n = laneX('N');
    const pe = laneX('PE');
    for (const x of n) expect(x - e.x).toBeLessThan(25);
    for (const x of pe) expect(e.x + e.w - x).toBeLessThan(25);
    expect(new Set(n).size).toBe(3);
    // switched off, they are routed freely again
    panel.bunch = { N: 'off', PE: 'off' };
    const free = computeRoutes(panel, layoutPanel(panel));
    const nw = panel.wires.find((w) => w.to.terminal === 'N')!;
    expect(free.get(nw.id)!.pts).not.toEqual(routes.get(nw.id)!.pts);
  });
});
