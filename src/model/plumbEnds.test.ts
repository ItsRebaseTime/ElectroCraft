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
