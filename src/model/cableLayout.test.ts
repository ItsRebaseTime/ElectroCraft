import { describe, expect, it } from 'vitest';
import { hopPaths, layoutCables, simplify } from './cableLayout';

const line = (group: string, ...p: [number, number][]) => ({ group, pts: p.map(([x, y]) => ({ x, y })) });

describe('cable layout', () => {
  it('removes points in the middle of straight stretches', () => {
    expect(simplify(line('a', [0, 0], [5, 0], [10, 0], [10, 10]).pts)).toEqual([{ x: 0, y: 0 }, { x: 10, y: 0 }, { x: 10, y: 10 }]);
  });

  it('cables of different chains on the same line take lanes side by side', () => {
    const out = layoutCables([line('a', [0, 100], [100, 100]), line('b', [20, 100], [80, 100])]);
    expect(Math.abs(out[0].pts[1].y - out[1].pts[1].y)).toBeGreaterThanOrEqual(7);
  });

  it('cables of the same chain do not overlap either', () => {
    const out = layoutCables([line('a', [0, 100], [100, 100]), line('a', [20, 100], [80, 100])]);
    expect(Math.abs(out[0].pts[1].y - out[1].pts[1].y)).toBeGreaterThanOrEqual(7);
  });

  it('a cable that doubles back along itself is kept apart from itself', () => {
    const out = layoutCables([line('a', [0, 100], [100, 100], [100, 120], [20, 120], [20, 100.5], [60, 100.5])]);
    expect(out[0].pts.length).toBeGreaterThan(6);
  });

  it('the end of a cable stays at its outlet, with a small jog to its lane', () => {
    const out = layoutCables([line('a', [0, 100], [100, 100]), line('b', [0, 100], [100, 100])]);
    for (const o of out) {
      expect(o.pts[0]).toEqual({ x: 0, y: 100 });
      expect(o.pts[o.pts.length - 1]).toEqual({ x: 100, y: 100 });
    }
    expect(out[0].pts.length).toBe(4);
    expect(out[0].pts[1].y).not.toBe(out[1].pts[1].y);
  });

  it('where two cables cross, the horizontal one hops over the other', () => {
    const out = layoutCables([line('a', [0, 50], [100, 50]), line('b', [50, 0], [50, 100])]);
    expect(out[0].hops).toHaveLength(1);
    expect(out[0].hops[0]).toMatchObject({ x: 50, y: 50, dir: 1 });
    expect(out[1].hops).toHaveLength(0);
    const p = hopPaths(out[0]);
    expect(p.arches).toHaveLength(1);
    expect(p.base).toContain('M55');
  });

  it('cables of one chain hop too; no hop for a T or for a cable that only touches', () => {
    expect(layoutCables([line('a', [0, 50], [100, 50]), line('a', [50, 0], [50, 100])])[0].hops).toHaveLength(1);
    expect(layoutCables([line('a', [0, 50], [100, 50]), line('b', [50, 50], [50, 100])])[0].hops).toHaveLength(0);
  });

  it('three cables in a bundle get three different lanes', () => {
    const out = layoutCables([line('a', [0, 100], [100, 100]), line('b', [0, 100], [100, 100]), line('c', [0, 100], [100, 100])]);
    const mids = out.map((o) => o.pts[1].y);
    expect(new Set(mids).size).toBe(3);
  });

  it('cables along a slanted wall take lanes side by side too', () => {
    const out = layoutCables([line('a', [0, 0], [100, 100]), line('b', [20, 20], [80, 80])]);
    const dist = (pts: { x: number; y: number }[], q: { x: number; y: number }) => Math.abs((pts[1].x - pts[0].x) * (q.y - pts[0].y) - (pts[1].y - pts[0].y) * (q.x - pts[0].x)) / Math.hypot(pts[1].x - pts[0].x, pts[1].y - pts[0].y);
    const a = out[0].pts;
    const b = out[1].pts;
    expect(Math.min(...b.map((q) => dist(a.length > 1 ? a : a, q)))).toBeGreaterThanOrEqual(7);
  });

  it('a cable that runs along a pipe in the same wall moves aside, the pipe stays', () => {
    const pipe = [{ x: 0, y: 100 }, { x: 100, y: 100 }];
    const out = layoutCables([line('a', [10, 100], [90, 100])], undefined, undefined, [pipe]);
    const ys = out[0].pts.map((q) => q.y);
    expect(Math.max(...ys.map((y) => Math.abs(y - 100)))).toBeGreaterThanOrEqual(7);
  });

  it('a cable along a slanted pipe moves aside too', () => {
    const pipe = [{ x: 0, y: 0 }, { x: 100, y: 100 }];
    const out = layoutCables([line('a', [20, 20], [80, 80])], undefined, undefined, [pipe]);
    const q = out[0].pts[Math.floor(out[0].pts.length / 2)];
    expect(Math.abs(q.x - q.y) / Math.SQRT2).toBeGreaterThanOrEqual(6);
  });
});
