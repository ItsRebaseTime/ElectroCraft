import { describe, expect, it } from 'vitest';
import { goesOver, hopOver, type Solid } from './crossings3d';

const line = (id: string, a: [number, number, number], b: [number, number, number], r: number, waste = false): Solid => ({ id, r, waste, pts: [{ x: a[0], y: a[1], z: a[2] }, { x: b[0], y: b[1], z: b[2] }] });
const mid = { x: 0, y: 0, z: 0 };

describe('crossings in 3D', () => {
  it('a drain never goes over; the thinner pipe, and a cable, goes over it', () => {
    const waste = line('w', [-1000, 55, 0], [1000, 55, 0], 55, true);
    const cold = line('c', [0, 10, -1000], [0, 10, 1000], 8);
    const cable = line('k', [0, 8, -1000], [0, 8, 1000], 3.5);
    expect(goesOver(waste, cold)).toBe(false);
    expect(goesOver(cold, waste)).toBe(true);
    expect(goesOver(cable, cold)).toBe(true);
    expect(hopOver(waste, [waste, cold], 2500, mid)).toEqual(waste.pts);
    const hopped = hopOver(cold, [waste, cold], 2500, mid);
    expect(hopped.length).toBeGreaterThan(2);
    // the arch rises above the drain (centre 55 + radius 55 and its own radius 8 on top)
    expect(Math.max(...hopped.map((p) => p.y))).toBeGreaterThan(55 + 55);
    // ... and comes down again on the other side
    expect(hopped[hopped.length - 1]).toEqual(cold.pts[1]);
    expect(hopOver(cable, [waste, cold, cable], 2500, mid).length).toBeGreaterThan(2);
  });

  it('leaves pipes that only meet at an end, or run apart, alone', () => {
    const a = line('a', [0, 10, 0], [1000, 10, 0], 8);
    const meet = line('b', [1000, 10, 0], [1000, 10, 800], 8, true);
    const apart = line('c', [0, 400, -500], [0, 400, 500], 8, true);
    expect(hopOver(a, [a, meet, apart], 2500, mid)).toEqual(a.pts);
  });
});

describe('crossings in 2D', () => {
  it('a cable hops over a pipe, a cold pipe over a drain, and a drain over nothing', async () => {
    const { layoutCables } = await import('./cableLayout');
    const { layoutPipes } = await import('./plumbHops');
    const { createFloorPlan } = await import('./floor');
    const { addPipe, addNode, addFixture, plumbingOf } = await import('./plumbing');
    const cable = layoutCables([{ group: 'k', pts: [{ x: 0, y: 50 }, { x: 200, y: 50 }] }], undefined, undefined, [[{ x: 100, y: 0 }, { x: 100, y: 100 }]]);
    expect(cable[0].hops.length).toBe(1);
    // a vertical cable stretch hops over a horizontal pipe too
    const vcable = layoutCables([{ group: 'k', pts: [{ x: 50, y: 0 }, { x: 50, y: 200 }] }], undefined, undefined, [[{ x: 0, y: 100 }, { x: 100, y: 100 }]]);
    expect(vcable[0].hops[0].vertical).toBe(true);
    const plan = createFloorPlan('G');
    plan.pxPerM = 100;
    const w = addNode(plan, 'junction', 'waste', 0, 100);
    const w2 = addNode(plan, 'junction', 'waste', 300, 100);
    const c = addNode(plan, 'junction', 'cold', 150, 0);
    const c2 = addNode(plan, 'junction', 'cold', 150, 200);
    const waste = addPipe(plan, 'waste', { node: w.id }, { node: w2.id }, [], { dn: 50 })!;
    const cold = addPipe(plan, 'cold', { node: c.id }, { node: c2.id }, [], { dn: 16 })!;
    void addFixture;
    void plumbingOf;
    const laid = layoutPipes(plan);
    expect(laid.get((waste as { id: string }).id)!.hops).toEqual([]);
    expect(laid.get((cold as { id: string }).id)!.hops.length).toBe(1);
  });
});
