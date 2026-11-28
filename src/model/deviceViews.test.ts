import { describe, expect, it } from 'vitest';
import { carve } from './carve';
import { deviceDepth } from './deviceDims';
import { defaultViews, isModular } from './deviceViews';
import { allDefs, getDef } from './defs';
import { parseModules, sanitizeModule, serializeModules, MODULE_VERSION } from './customModule';
import { libraryModuleList } from './defs';

const SVG = '<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 18 90"><rect width="18" height="90" fill="#fff"/></svg>';

describe('6-view device format', () => {
  it('reads version 1 files and writes version 2', () => {
    const v1 = JSON.stringify({ format: 'electrocraft-modules', version: 1, modules: [] });
    expect(parseModules(v1).modules).toEqual([]);
    expect(JSON.parse(serializeModules([])).version).toBe(MODULE_VERSION);
    expect(() => parseModules(JSON.stringify({ format: 'electrocraft-modules', version: MODULE_VERSION + 1, modules: [] }))).toThrow(/newer/);
  });

  it('keeps dims and side views of a device module through save and load, and drops bad ones', () => {
    const base = libraryModuleList().find((m) => m.device)!;
    const device = { ...base.device!, dims: { depthMm: 70, source: 'test' }, views: { left: SVG, top: 'not svg' as string } };
    const text = serializeModules([{ ...base, device }]);
    const back = parseModules(text).modules[0].device!;
    expect(back.dims).toEqual({ depthMm: 70, source: 'test' });
    expect(Object.keys(back.views!)).toEqual(['left']);
    expect(back.views!.left).toBe(SVG);
  });

  it('clamps an absurd depth', () => {
    const base = libraryModuleList().find((m) => m.device)!;
    const m = sanitizeModule({ ...base, device: { ...base.device!, dims: { depthMm: 99999 } } });
    expect(m!.device!.dims!.depthMm).toBe(600);
  });

  it('a modular DIN device gets the stepped profile with a rail groove', () => {
    const mcb = getDef('mcb')!;
    expect(isModular(mcb, 90, deviceDepth(mcb))).toBe(true);
    const d = deviceDepth(mcb);
    const m = carve({ w: 18, h: 90, d, views: defaultViews(mcb, 18, 90) });
    const box = 18 * 90 * d;
    // less than the full box (step and groove carved), more than half of it
    const vol = volumeOf(m);
    expect(vol).toBeLessThan(box);
    expect(vol).toBeGreaterThan(box * 0.6);
  });

  it('flat and plate devices stay plain boxes', () => {
    const sw = allDefs().find((d) => d.network);
    if (sw) expect(isModular(sw, 90, 100)).toBe(false);
    expect(defaultViews(getDef('supply')!, 100, 90)).toEqual({});
  });

  it('every shipped depth is sane and says where it comes from', () => {
    for (const def of allDefs()) {
      if (!def.dims) continue;
      expect(def.dims.depthMm).toBeGreaterThanOrEqual(5);
      expect(def.dims.depthMm).toBeLessThanOrEqual(600);
      expect(def.dims.source, def.id).toBeTruthy();
    }
  });
});

function volumeOf(m: ReturnType<typeof carve>) {
  let v = 0;
  const p = m.positions;
  for (let i = 0; i < m.indices.length; i += 3) {
    const [a, b, c] = [m.indices[i] * 3, m.indices[i + 1] * 3, m.indices[i + 2] * 3];
    v += (p[a] * (p[b + 1] * p[c + 2] - p[b + 2] * p[c + 1]) - p[a + 1] * (p[b] * p[c + 2] - p[b + 2] * p[c]) + p[a + 2] * (p[b] * p[c + 1] - p[b + 1] * p[c])) / 6;
  }
  return v;
}
