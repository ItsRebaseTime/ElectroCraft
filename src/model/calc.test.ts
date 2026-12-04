import { describe, expect, it } from 'vitest';
import { calc, CalcError } from './calc';

describe('calc', () => {
  it('does arithmetic with the usual precedence, names and functions', () => {
    expect(calc('2 + 3 * 4', {})).toBe(14);
    expect(calc('(2 + 3) * 4', {})).toBe(20);
    expect(calc('-width / 2 + 10', { width: 100 })).toBe(-40);
    expect(calc('ceil(width / 900)', { width: 3500 })).toBe(4);
    expect(calc('ceil(width / 900)', { width: 2000 })).toBe(3);
    expect(calc('max(a, min(b, 5))', { a: 1, b: 9 })).toBe(5);
    expect(calc('if(width > 1000, 2, 1)', { width: 1500 })).toBe(2);
    expect(calc('base.x2 + 10', { 'base.x2': 600 })).toBe(610);
    expect(calc('10 % 4', {})).toBe(2);
  });
  it('refuses what it does not understand instead of running it', () => {
    for (const bad of ['foo + 1', '1 / 0', '2 +', 'process.exit()', '1 ? 2 : 3', 'sqrt(-1)', '"a"', 'x'.repeat(400)]) expect(() => calc(bad, {}), bad).toThrow(CalcError);
  });
});
