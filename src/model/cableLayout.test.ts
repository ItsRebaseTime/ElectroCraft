import { describe, expect, it } from 'vitest';
import { hopPaths, simplify } from './cableLayout';

describe('cable layout', () => {
  it('removes points in the middle of straight stretches', () => {
    const pts = [[0, 0], [5, 0], [10, 0], [10, 10]].map(([x, y]) => ({ x, y }));
    expect(simplify(pts)).toEqual([{ x: 0, y: 0 }, { x: 10, y: 0 }, { x: 10, y: 10 }]);
  });
  it('a route without hops is one path, with no arches', () => {
    const d = hopPaths({ pts: [{ x: 0, y: 0 }, { x: 10, y: 0 }], hops: [] });
    expect(d.base).toBe('M0,0 L10,0');
    expect(d.arches).toEqual([]);
  });
  it('a hop leaves a gap in the path and an arch', () => {
    const d = hopPaths({ pts: [{ x: 0, y: 0 }, { x: 100, y: 0 }], hops: [{ seg: 0, x: 50, y: 0, dir: 1 }] });
    expect(d.arches).toHaveLength(1);
    expect(d.base).toContain('M55,0');
  });
});
