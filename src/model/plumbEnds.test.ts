import { describe, expect, it } from 'vitest';
import { endFlow as flowOf } from './plumbEnds';
describe('direction of the ends by appliance', () => {
  it('a water heater takes cold in and gives hot out; a basin takes both in', () => {
    expect(flowOf({ appliance: 'water-heater' }, 'cold')).toBe('in');
    expect(flowOf({ appliance: 'water-heater' }, 'hot')).toBe('out');
    expect(flowOf({ appliance: 'basin' }, 'hot')).toBe('in');
  });
});
