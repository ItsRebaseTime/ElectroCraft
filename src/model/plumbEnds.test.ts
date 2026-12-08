import { describe, expect, it } from 'vitest';
import { endFlow as flowOf } from './plumbEnds';
describe('direction of the ends by appliance', () => {
  it('a water heater takes cold in and gives hot out; a basin takes both in', () => {
    expect(flowOf({ appliance: 'water-heater' }, 'cold')).toBe('in');
    expect(flowOf({ appliance: 'water-heater' }, 'hot')).toBe('out');
    expect(flowOf({ appliance: 'basin' }, 'hot')).toBe('in');
  });
});
import { fixtureEnds } from './plumbEnds';
describe('heat pump ends', () => {
  const hp = (need: string) => ({ id: 'a', kind: 'valve', appliance: 'heat-pump', service: 'heat', x: 0, y: 0, label: 'HP', source: { object: 'o', need } }) as never;
  it('flow goes out on the left and return comes in on the right, 150 mm apart', () => {
    const f = fixtureEnds(hp('hp-flow'))[0];
    const r = fixtureEnds(hp('hp-return'))[0];
    expect([f.flow, r.flow]).toEqual(['out', 'in']);
    expect(r.dxMm - f.dxMm).toBe(150);
  });
});
import { addNode, addPipe, plumbingOf, pruneJunctions, removePipe, splitPipe, addFixture } from './plumbing';
import { createFloorPlan } from './floor';
describe('the junction rule', () => {
  it('a junction never keeps fewer than two pipes', () => {
    const plan = createFloorPlan('t');
    const exit = addNode(plan, 'exit', 'waste', 500, 0);
    const f = addFixture(plan, 'siphon', 0, 0, 'basin');
    const p = addPipe(plan, 'waste', { fixture: f.id, service: 'waste' }, { node: exit.id }, [], { dn: 50 }, true)!;
    const j = splitPipe(plan, (p as { id: string }).id, { x: 250, y: 0 })!;
    expect(pruneJunctions(plumbingOf(plan))).toBe(false);
    const tail = plumbingOf(plan).pipes.find((q) => 'node' in q.b && q.b.node === exit.id)!;
    removePipe(plan, tail.id);
    // one pipe is left at the junction: the junction and that pipe go
    expect(plumbingOf(plan).nodes.some((n) => n.id === j.id)).toBe(false);
    expect(plumbingOf(plan).pipes).toEqual([]);
  });
});
