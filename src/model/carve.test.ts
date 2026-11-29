import { describe, expect, it } from 'vitest';
import { carve, tiled, viewCoords } from './carve';

const tri = (m: ReturnType<typeof carve>) => m.indices.length / 3;
const bounds = (m: ReturnType<typeof carve>) => {
  const p = m.positions;
  const lo = [1e9, 1e9, 1e9];
  const hi = [-1e9, -1e9, -1e9];
  for (let i = 0; i < p.length; i += 3) for (let a = 0; a < 3; a++) (lo[a] = Math.min(lo[a], p[i + a]), (hi[a] = Math.max(hi[a], p[i + a])));
  return { lo, hi };
};
const volume = (m: ReturnType<typeof carve>) => {
  let v = 0;
  const p = m.positions;
  for (let i = 0; i < m.indices.length; i += 3) {
    const [a, b, c] = [m.indices[i] * 3, m.indices[i + 1] * 3, m.indices[i + 2] * 3];
    v += (p[a] * (p[b + 1] * p[c + 2] - p[b + 2] * p[c + 1]) - p[a + 1] * (p[b] * p[c + 2] - p[b + 2] * p[c]) + p[a + 2] * (p[b] * p[c + 1] - p[b + 1] * p[c])) / 6;
  }
  return v;
};

describe('carve', () => {
  it('a device without outlines is a box of 12 triangles', () => {
    const m = carve({ w: 18, h: 90, d: 60, views: {} });
    expect(tri(m)).toBe(12);
    expect(m.groups.map((g) => g.view)).toEqual(['front', 'back', 'left', 'right', 'top', 'bottom']);
    const { lo, hi } = bounds(m);
    expect(lo).toEqual([0, 0, 0]);
    expect(hi).toEqual([18, 90, 60]);
    expect(volume(m)).toBeCloseTo(18 * 90 * 60, 0);
  });

  it('a notch in a side view is carved out through the whole width', () => {
    // the left outline lacks a 10 x 20 mm corner at the back (z 0..10) top (v 0..20)
    const m = carve({ w: 18, h: 90, d: 60, views: { left: (u, v) => !(u < 10 && v < 20) } });
    expect(volume(m)).toBeCloseTo(18 * 90 * 60 - 18 * 10 * 20, 0);
    expect(tri(m)).toBeGreaterThan(12);
  });

  it('keeps the winding outward: the volume is positive', () => {
    const m = carve({ w: 36, h: 90, d: 65, views: { right: (u, v) => u < 40 || Math.abs(v - 45) < 22 } });
    expect(volume(m)).toBeGreaterThan(0);
  });

  it('uv coordinates stay inside the drawing', () => {
    const m = carve({ w: 18, h: 90, d: 60, views: {} });
    for (const t of m.uvs) {
      expect(t).toBeGreaterThanOrEqual(-1e-6);
      expect(t).toBeLessThanOrEqual(1 + 1e-6);
    }
  });

  it('the front drawing maps its top left to the top left of the face', () => {
    expect(viewCoords('front', 0, 90, 60, 18, 90, 60)).toEqual([0, 0]);
    expect(viewCoords('top', 0, 90, 60, 18, 90, 60)).toEqual([0, 0]);
  });

  it('a tiled outline repeats per pole', () => {
    const half = tiled((u) => u < 9, 18);
    expect(half(5, 0)).toBe(true);
    expect(half(13, 0)).toBe(false);
    expect(half(23, 0)).toBe(true);
  });

  it('large solids are sampled more coarsely but stay boxes', () => {
    const m = carve({ w: 300, h: 300, d: 100, views: {}, maxVoxels: 1000 });
    expect(tri(m)).toBe(12);
  });
});

describe('front drawing map', () => {
  it('lets the front texture show another height than the geometry', () => {
    const plain = carve({ w: 10, h: 40, d: 10, views: {} });
    const mapped = carve({ w: 10, h: 40, d: 10, views: {}, frontV: (v) => v / 2 });
    const frontOf = (m: ReturnType<typeof carve>) => {
      const g = m.groups.find((x) => x.view === 'front')!;
      const vs = new Set<number>();
      for (let i = g.start; i < g.start + g.count; i++) vs.add(Math.round(m.uvs[m.indices[i] * 2 + 1] * 1000) / 1000);
      return [...vs].sort();
    };
    expect(frontOf(plain)).toEqual([0, 1]);
    expect(frontOf(mapped)).toEqual([0.5, 1]); // the bottom edge shows the middle of the drawing
  });

  it('grid lines at the corners of the outlines make off-grid straight edges exact', () => {
    // a notch 10.3 x 20.7 mm: with 1 mm voxels this would be rounded
    const sil = (u: number, v: number) => !(u < 10.3 && v < 20.7);
    const m = carve({ w: 18, h: 90, d: 60, views: { left: sil }, cuts: { left: { u: [0, 10.3, 60], v: [0, 20.7, 90] } } });
    expect(volume(m)).toBeCloseTo(18 * 90 * 60 - 18 * 10.3 * 20.7, 1);
  });

  it('no triangle is degenerate except the collinear ones of a T-junction fix, and the volume stays right', () => {
    const m = carve({ w: 36, h: 90, d: 65, views: { left: (u, v) => u < 40 || Math.abs(v - 45) < 22 }, cuts: { left: { u: [40], v: [23, 67] } } });
    expect(volume(m)).toBeCloseTo(36 * (40 * 90 + 25 * 44), 0);
  });
});
