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

import { caseColorOf, profileOf, shade, sideArt, stepOf } from './deviceViews';
import { deviceDepth as depthOf } from './deviceDims';

describe('families of devices', () => {
  const profile = (id: string, w: number, h = 90) => {
    const def = getDef(id)!;
    return profileOf(def, w, h, depthOf(def));
  };
  it('sorts the shipped devices by what they are', () => {
    expect(profile('mcb', 18)).toBe('modular');
    expect(profile('schneider-easy9-mcb', 18)).toBe('modular');
    expect(profile('schneider-ict-a9c20732', 18)).toBe('modular');
    expect(profile('schneider-iem2105', 36, 81)).toBe('cased');
    expect(profile('shelly-pro-4pm-v1', 53)).toBe('cased');
    expect(profile('waveshare-esp32-s3-relay-1ch', 23.3)).toBe('cased');
    expect(profile('waveshare-esp32-s3-eth-8di-8ro', 175)).toBe('railbox');
    expect(profile('waveshare-esp32-s3-relay-6ch', 122, 88)).toBe('railbox');
    expect(profile('ubiquiti-usw-flex-mini', 100, 30)).toBe('slab');
    expect(profile('meanwell-lpv-100', 36)).toBe('bar');
    expect(profile('supply', 100)).toBe('box');
    expect(profile('bus', 18)).toBe('box');
  });

  it('every shipped device is in some family and the Waveshare front panel is 47.3 mm', () => {
    for (const def of allDefs()) expect(['modular', 'cased', 'railbox', 'slab', 'bar', 'box']).toContain(profileOf(def, 36, 90, deviceDepth(def)));
    const def = getDef('waveshare-esp32-s3-relay-1ch')!;
    expect(stepOf(def, 'cased', 58.7).height).toBe(47.3);
    expect(stepOf(getDef('mcb')!, 'modular', 65).height).toBe(45);
  });

  it('a rail-mount box has ears only at the back and the terminal strip along the bottom edge', () => {
    const def = getDef('waveshare-esp32-s3-eth-8di-8ro')!;
    const views = defaultViews(def, 175, 90);
    expect(views.left!(35, 20)).toBe(false); // above the strip, in front of the body (depth 40, body 30)
    expect(views.left!(35, 80)).toBe(true); // the strip reaches the front
    expect(views.top!(5, 5)).toBe(false); // an ear is only flat at the back (v = d - z: far from the front edge)
    expect(views.top!(5, 38)).toBe(true);
    const m = carve({ w: 175, h: 90, d: 40, views });
    expect(m.indices.length).toBeGreaterThan(36);
  });

  it('a switch is a rounded slab: its corners are cut', () => {
    const def = getDef('ubiquiti-usw-flex-mini')!;
    const v = defaultViews(def, 100, 30);
    expect(v.top!(0.5, 0.5)).toBe(false);
    expect(v.top!(50, 20)).toBe(true);
  });

  it('draws texture art per family with the viewBox of the side, and nothing for plain boxes', () => {
    const art = sideArt({ profile: 'modular', w: 36, h: 90, d: 66, tile: 18, color: '#e5e7eb' });
    expect(Object.keys(art).sort()).toEqual(['back', 'bottom', 'left', 'right', 'top']);
    expect(art.back).toContain('viewBox="0 0 18 90"');
    expect(art.left).toContain('viewBox="0 0 66 90"');
    expect(art.top).toContain('viewBox="0 0 18 66"');
    expect(art.top).toContain('<circle');
    expect(sideArt({ profile: 'box', w: 100, h: 90, d: 50, tile: 100, color: '#fff' })).toEqual({});
    expect(sideArt({ profile: 'railbox', w: 175, h: 90, d: 40, tile: 175, color: '#222' }).bottom).toContain('#3fa34d');
    for (const p of ['cased', 'slab', 'bar'] as const) {
      const a = sideArt({ profile: p, w: 100, h: 30, d: 60, tile: 50, color: '#cccccc', vendor: 'Waveshare' });
      for (const s of Object.values(a)) expect(sanitizeSvgOk(s!)).toBe(true);
    }
  });

  it('reads the case colour from the biggest rectangle of the front and darkens colours', () => {
    expect(caseColorOf('<svg xmlns="http://www.w3.org/2000/svg"><rect width="4" height="4" fill="#ff0000"/><rect width="18" height="90" fill="#e8ebef"/><rect width="50" height="50" fill="none"/></svg>')).toBe('#e8ebef');
    expect(caseColorOf('<svg xmlns="http://www.w3.org/2000/svg"><circle r="2"/></svg>')).toBeNull();
    expect(shade('#808080', 0.5)).toBe('#404040');
    expect(shade('#fff', 0.5)).toBe('#808080');
  });
});

const sanitizeSvgOk = (s: string) => /^<svg [^>]*viewBox="0 0 [\d.]+ [\d.]+"/.test(s) && !/NaN|undefined/.test(s);

describe('network switches', () => {
  it('are as thick as their case is high, not as deep as they are long', () => {
    const def = allDefs().find((d) => d.network && d.id.includes('lite-16'))!;
    expect(def.network!.heightMm).toBeLessThan(def.network!.depthMm);
    expect(depthOf(def)).toBe(def.network!.heightMm);
  });
});

import { layoutPanel } from './geometry';
import { createItem, createPanel } from './project';
import { defaultParams } from './defs';
import { COVER_FRONT, COVER_T, faceBounds, frontMapper, zonesOf } from './deviceViews';
import { frontSvg } from '../render3d/deviceModel';
const frontSvgOf = (p: Parameters<typeof frontSvg>[0]) => frontSvg(p, '').svg;

/** The size, depth and terminal rows (from the top edge) of a library device as the panel lays it out. */
function placedOf(id: string, poleConfig?: string) {
  const def = getDef(id)!;
  const panel = createPanel('t', { rails: [{ id: 'r', modules: 40 }] });
  const item = createItem(id, { railId: 'r', slot: 0, poleConfig: poleConfig ?? def.poleConfigs?.[0] ?? '1P', params: defaultParams(def), on: true, x: 0, y: 0 });
  panel.items.push(item);
  const p = layoutPanel(panel).placed.get(item.id)!;
  const h = p.h0 ?? p.h;
  const rows = Array.from(new Set(p.terminals.map((t) => Math.round((t.y - p.y) * 2) / 2))).sort((a, b) => a - b);
  const w = p.w0 ?? p.w;
  return { def, w, h, d: depthOf(def), rows, tile: p.poleW > 0 ? Math.min(p.poleW, w) : w };
}

describe('the faceplate fits the slot of the cover', () => {
  const stepped = () => allDefs().filter((d) => {
    if (d.mount !== 'din' || d.network || d.mounting === 'plate') return false;
    const { tile, h, d: dep } = placedOf(d.id);
    const pr = profileOf(d, tile, h, dep);
    return pr === 'modular' || pr === 'cased';
  });

  it('every stepped device has a faceplate of exactly 45 mm (47.3 mm for Waveshare), centred on the rail, with equal shoulders', () => {
    for (const def of stepped()) {
      const { w, h, d, rows, tile } = placedOf(def.id);
      const pr = profileOf(def, tile, h, d);
      const z = zonesOf(def, pr, h, d);
      const plate = h - z.top - z.bottom;
      expect(plate, def.id).toBeCloseTo(/waveshare/i.test(def.vendor ?? '') ? 47.3 : 45, 1);
      expect(z.top, def.id).toBeCloseTo(z.bottom, 5);
      // the carved side agrees: the front of the faceplate reaches the front, the shoulders are set back
      const side = defaultViews(def, w, h, rows, tile).left!;
      expect(side(d - 1, h / 2), def.id).toBe(true);
      expect(side(d - 1, z.top / 2), def.id).toBe(false);
      expect(side(d - 1, h - z.bottom / 2), def.id).toBe(false);
    }
  });

  it('a device is the same family in every pole configuration: a 3P+N meter or a 4P contactor is as stepped as a 1P one', () => {
    for (const def of allDefs()) {
      const configs = def.poleConfigs ?? [];
      if (def.mount !== 'din' || def.network || def.mounting === 'plate' || configs.length < 2) continue;
      const first = placedOf(def.id, configs[0]);
      const family = profileOf(def, first.tile, first.h, first.d);
      for (const cfg of configs) {
        const q = placedOf(def.id, cfg);
        expect(profileOf(def, q.tile, q.h, q.d), `${def.id} ${cfg}`).toBe(family);
        if (family === 'modular' || family === 'cased') {
          // the faceplate of the widest configuration is still the 45 mm of the slot, and the shoulders are behind the cover
          const side = defaultViews(def, q.w, q.h, q.rows, q.tile).left!;
          const z = zonesOf(def, family, q.h, q.d);
          expect(side(q.d - 1, q.h / 2), `${def.id} ${cfg}`).toBe(true);
          expect(side(q.d - 1, z.top / 2), `${def.id} ${cfg}`).toBe(false);
        }
      }
    }
    // the meter in particular (3P+N is 144 mm wide)
    const m = placedOf('meter', '3P+N');
    expect(m.w).toBeGreaterThan(100);
    expect(profileOf(m.def, m.tile, m.h, m.d)).toBe('cased');
  });

  it('behind the cover: everything outside the slot of every stepped device ends before the back of the cover, only the faceplate passes through', () => {
    for (const def of stepped()) {
      const { w, h, d, rows, tile } = placedOf(def.id);
      const pr = profileOf(def, tile, h, d);
      const z = zonesOf(def, pr, h, d);
      const m = carve({ w, h, d, views: defaultViews(def, w, h, rows, tile) });
      let maxOutside = 0;
      let maxInside = 0;
      for (let i = 0; i < m.positions.length; i += 3) {
        const y = m.positions[i + 1];
        const fromTop = h - y;
        const zz = m.positions[i + 2];
        if (fromTop < z.top - 0.6 || fromTop > h - z.bottom + 0.6) maxOutside = Math.max(maxOutside, zz);
        else maxInside = Math.max(maxInside, zz);
      }
      expect(maxOutside, `${def.id}: shoulders`).toBeLessThanOrEqual(COVER_FRONT + 0.6);
      expect(maxInside, `${def.id}: faceplate`).toBeCloseTo(d, 1);
      expect(d, def.id).toBeGreaterThan(COVER_FRONT + COVER_T); // it stands out of the slot
    }
  }, 60000);

  it('the DIN socket is a 45 mm faceplate like the others: shoulders at both edges, nothing of it below the slot', () => {
    const { def, w, h, d, rows } = placedOf('socket');
    const z = zonesOf(def, 'modular', h, d);
    expect(z.top).toBeCloseTo(22.5, 5);
    expect(z.bottom).toBeCloseTo(22.5, 5);
    const side = defaultViews(def, w, h, rows).left!;
    expect(side(d - 3, h - 4)).toBe(false); // the bottom shoulder is set back
    expect(side(d - 3, h / 2)).toBe(true);
  });

  it('every device content (receptacle, display, buttons, labels) lies in its drawing between the terminals, and maps into the slot', () => {
    for (const def of stepped()) {
      const { h, d, rows, tile } = placedOf(def.id);
      const pr = profileOf(def, tile, h, d);
      const z = zonesOf(def, pr, h, d);
      const panel = createPanel('t', { rails: [{ id: 'r', modules: 40 }] });
      const item = createItem(def.id, { railId: 'r', slot: 0, poleConfig: def.poleConfigs?.[0] ?? '1P', params: defaultParams(def), on: true, x: 0, y: 0 });
      panel.items.push(item);
      const placed = layoutPanel(panel).placed.get(item.id)!;
      const svg = frontSvgOf(placed);
      const b = faceBounds(svg, h, rows);
      const top = rows.filter((y) => y < h / 2);
      const bottom = rows.filter((y) => y >= h / 2);
      if (top.length) expect(b.a0, def.id).toBeGreaterThanOrEqual(Math.max(...top) + 4 - 1e-6); // the terminals are above the faceplate content
      if (bottom.length) expect(b.a1, def.id).toBeLessThanOrEqual(Math.min(...bottom) - 4 + 1e-6);
      expect(b.a1 - b.a0, def.id).toBeGreaterThan(10);
      const f = frontMapper(h, z, b);
      expect(f(0)).toBeCloseTo(0, 6);
      expect(f(h)).toBeCloseTo(h, 6);
      expect(f(z.top), def.id).toBeCloseTo(b.a0, 5); // the faceplate shows exactly the content ...
      expect(f(h - z.bottom), def.id).toBeCloseTo(b.a1, 5);
      let last = -1;
      for (let v = 0; v <= h; v += 1) {
        const m = f(v);
        expect(m, `${def.id} at ${v}`).toBeGreaterThanOrEqual(last - 1e-9); // ... and the map never runs backwards
        last = m;
      }
    }
  });

  it('the socket artwork now fits the slot itself: receptacle, LED and label are inside 45 mm, the terminals above', () => {
    const { h, rows } = placedOf('socket');
    const panel = createPanel('t', { rails: [{ id: 'r', modules: 40 }] });
    const item = createItem('socket', { railId: 'r', slot: 0, poleConfig: '1P', params: defaultParams(getDef('socket')!), on: true, x: 0, y: 0 });
    panel.items.push(item);
    const b = faceBounds(frontSvgOf(layoutPanel(panel).placed.get(item.id)!), h, rows);
    expect(b.a0).toBeGreaterThanOrEqual(22.5 - 1.5);
    expect(b.a1).toBeLessThanOrEqual(67.5 + 1.5);
    expect(Math.max(...rows)).toBeLessThan(b.a0);
  });

  it('a rail-mount box raises a terminal strip along every edge that has terminals', () => {
    const { def, w, h, d, rows } = placedOf('waveshare-esp32-s3-eth-8di-8ro');
    const side = defaultViews(def, w, h, rows).left!;
    expect(side(d - 3, 4)).toBe(true); // top strip
    expect(side(d - 3, h - 4)).toBe(true); // bottom strip
    expect(side(d - 3, h / 2)).toBe(false); // the body is lower than the strips
    expect(side(5, h / 2)).toBe(true);
  });
});

describe('ports of a switch', () => {
  it('are drawn on the face they are on: front edge of the plan = the bottom face', () => {
    const def = allDefs().find((d) => d.id === 'ubiquiti-usw-lite-8-poe')!;
    const ports = def.network!.ports.map((q) => ({ x: q.x, back: q.side === 'back' }));
    const art = sideArt({ profile: 'slab', w: 100, h: 164, d: 31.7, tile: 100, color: '#f1f3f5', ports });
    expect((art.bottom!.match(/fill="#2b2f36"/g) ?? []).length).toBe(ports.filter((q) => !q.back).length);
    expect(ports.length).toBeGreaterThanOrEqual(8);
    expect(art.top).not.toContain('#2b2f36');
    // ports on the back go on the top face
    const withBack = sideArt({ profile: 'slab', w: 100, h: 60, d: 30, tile: 100, color: '#fff', ports: [{ x: 20 }, { x: 60, back: true }] });
    expect((withBack.top!.match(/fill="#2b2f36"/g) ?? []).length).toBe(1);
    expect((withBack.bottom!.match(/fill="#2b2f36"/g) ?? []).length).toBe(1);
  });
});
