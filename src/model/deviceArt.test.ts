import { describe, expect, it } from 'vitest';
import { arcOf, boxArt, configFor, drawShapes, facesOf, faceBackground, insidePolygon, mirrorOutline, newShape, outlinePathData, outlinePolygon, primsToSvg, rectOutline, sanitizeArt, silhouetteOf, terminalsOf, widenConfig } from './deviceArt';
import type { DeviceArt, Outline } from './types';
import type { EvalContext } from './expr';

const area = (poly: { x: number; y: number }[]) => Math.abs(poly.reduce((s, a, i) => s + (a.x * poly[(i + 1) % poly.length].y - poly[(i + 1) % poly.length].x * a.y), 0) / 2);
const ctx = (flags: Record<string, boolean> = {}): EvalContext => ({ flags, params: {}, vars: {}, paramDefs: [] });

describe('outlines', () => {
  it('a quarter circle has the radius of its chord over root two and bulges the way its sign says', () => {
    const a = arcOf({ x: 8, y: 0, arc: -1 }, { x: 10, y: 2 })!;
    expect(a.r).toBeCloseTo(2, 6);
    // arc -1: the centre is on the right of the travel (south-west of the chord's middle), the arc bulges to the north-east
    expect(a.cx).toBeCloseTo(8, 6);
    expect(a.cy).toBeCloseTo(2, 6);
    expect(Math.abs(a.delta)).toBeCloseTo(Math.PI / 2, 6);
    const b = arcOf({ x: 8, y: 0, arc: 1 }, { x: 10, y: 2 })!;
    expect(b.cx).toBeCloseTo(10, 6); // the other side: a concave corner
    expect(b.cy).toBeCloseTo(0, 6);
    expect(arcOf({ x: 0, y: 0 }, { x: 1, y: 1 })).toBeNull();
  });

  it('a rectangle with rounded corners has the area of the rectangle less four corner pieces', () => {
    const r = 4;
    const poly = outlinePolygon(rectOutline(20, 10, r), 64);
    const expected = 20 * 10 - (4 - Math.PI) * r * r;
    expect(area(poly)).toBeCloseTo(expected, 1);
    // bounds stay inside the box and the corner is cut
    const s = silhouetteOf(rectOutline(20, 10, r));
    expect(s(10, 5)).toBe(true);
    expect(s(0.3, 0.3)).toBe(false);
    expect(s(19.7, 9.7)).toBe(false);
    expect(s(0.3, 5)).toBe(true);
  });

  it('a concave arc cuts a notch into the outline', () => {
    const o: Outline = { points: [{ x: 0, y: 0 }, { x: 10, y: 0 }, { x: 10, y: 10 }, { x: 4, y: 10 }, { x: 0, y: 6, arc: 1 }] };
    // the last edge (0,6) -> (0,0)... plus an arc from (4,10) to (0,6): it bulges into the shape (centre at the outside corner)
    const poly = outlinePolygon(o, 32);
    expect(poly.length).toBeGreaterThan(5);
    const s = silhouetteOf(o);
    expect(s(5, 5)).toBe(true);
    expect(s(0.2, 9.8)).toBe(false);
  });

  it('mirroring a rounded outline gives the mirror image with the same area, and mirroring twice is the identity', () => {
    const o = rectOutline(20, 10, 3);
    const m = mirrorOutline(o, 'u', 20);
    expect(area(outlinePolygon(m, 32))).toBeCloseTo(area(outlinePolygon(o, 32)), 6);
    expect(mirrorOutline(m, 'u', 20)).toEqual(o);
    const asym: Outline = { points: [{ x: 0, y: 0 }, { x: 10, y: 0 }, { x: 10, y: 4 }, { x: 4, y: 10 }, { x: 0, y: 10 }] };
    const sm = silhouetteOf(mirrorOutline(asym, 'u', 10));
    const so = silhouetteOf(asym);
    for (const [u, v] of [[1, 1], [9, 1], [9, 9], [1, 9], [8, 5.5], [2, 5.5], [5, 5]]) expect(sm(10 - u, v)).toBe(so(u, v));
  });

  it('path data draws the arcs with the right sweep', () => {
    const d = outlinePathData(rectOutline(20, 10, 3));
    expect(d.startsWith('M3 0L17 0A')).toBe(true);
    expect(d.endsWith('Z')).toBe(true);
    expect((d.match(/A/g) ?? []).length).toBe(4);
    // clockwise rounded corners all sweep the same way
    expect(new Set(d.match(/A[\d. ]+ 0 0 (\d)/g)?.map((x) => x.slice(-1))).size).toBe(1);
  });

  it('insidePolygon is a plain even-odd test', () => {
    const sq = [{ x: 0, y: 0 }, { x: 4, y: 0 }, { x: 4, y: 4 }, { x: 0, y: 4 }];
    expect(insidePolygon(sq, 2, 2)).toBe(true);
    expect(insidePolygon(sq, 5, 2)).toBe(false);
  });
});

describe('configurations and faces', () => {
  const art: DeviceArt = boxArt(18, 90, 66);
  it('the six faces: left/top/front drawn, right/bottom/back mirrored, with the sizes of their drawings', () => {
    const c = art.configs.default;
    c.left = { points: [{ x: 0, y: 0 }, { x: 40, y: 0 }, { x: 66, y: 30 }, { x: 66, y: 60 }, { x: 40, y: 90 }, { x: 0, y: 90 }] };
    const f = facesOf(c);
    expect([f.left.w, f.left.h, f.top.w, f.top.h, f.front.w, f.front.h]).toEqual([66, 90, 18, 66, 18, 90]);
    expect(f.right.outline.points[1]).toEqual({ x: 26, y: 0 });
    expect(f.right.outline.points[2]).toEqual({ x: 0, y: 30 });
    expect(f.bottom.outline.points[0]).toEqual({ x: 0, y: 66 });
  });

  it('a configuration that is not drawn takes default and is widened keeping the ends', () => {
    const base = { ...boxArt(18, 90, 66).configs.default };
    base.front = rectOutline(18, 90, 4);
    const art2: DeviceArt = { ...boxArt(18, 90, 66), configs: { default: base } };
    expect(configFor(art2, '1P')).toBe(base);
    const w = configFor(art2, '3P', 54);
    expect(w.w).toBe(54);
    // the right corners moved 36 mm, the left ones stayed
    expect(Math.max(...w.front.points.map((p) => p.x))).toBe(54);
    expect(Math.min(...w.front.points.map((p) => p.x))).toBe(0);
    expect(w.front.points.length).toBe(base.front.points.length);
    expect(widenConfig(base, 18).front).toEqual(base.front);
  });
});

describe('drawing shapes', () => {
  it('pole shapes repeat at the pitch of a tile, stretch shapes scale over the device, once shapes stay', () => {
    const pole = newShape('rect', { x: 2, y: 2, w: 4, h: 4, repeat: 'pole' });
    const wide = newShape('rect', { x: 1, y: 40, w: 16, h: 2, repeat: 'stretch' });
    const once = newShape('circle', { x: 9, y: 60, r: 2 });
    const prims = drawShapes([pole, wide, once], { ctx: ctx(), tiles: 3, axis: 'x', tile: { w: 18, h: 90 } });
    const rects = prims.filter((p) => p.tag === 'rect') as Extract<(typeof prims)[number], { tag: 'rect' }>[];
    expect(rects.map((r) => r.x)).toEqual([2, 20, 38, 3]);
    expect(rects[3].w).toBe(48);
    expect(prims.filter((p) => p.tag === 'circle')).toHaveLength(1);
    const us = drawShapes([pole], { ctx: ctx(), tiles: 2, axis: 'y', tile: { w: 70, h: 20 } }) as Extract<(typeof prims)[number], { tag: 'rect' }>[];
    expect(us.map((r) => r.y)).toEqual([2, 22]);
  });

  it('show conditions and active fills follow the state; text tokens are resolved', () => {
    const lever = newShape('rect', { show: 'on', fill: '#111' });
    const lamp = newShape('circle', { fill: '#333', activeWhen: 'lit', activeFill: '#0f0' });
    const label = newShape('text', { text: '{{In}} A' });
    const c = (on: boolean, lit: boolean): EvalContext => ({ flags: { on, lit }, params: { In: 16 }, vars: {}, paramDefs: [] });
    const off = drawShapes([lever, lamp, label], { ctx: c(false, false), tiles: 1, axis: 'x', tile: { w: 18, h: 90 } });
    expect(off.filter((p) => p.tag === 'rect')).toHaveLength(0);
    expect((off.find((p) => p.tag === 'circle') as { fill: string }).fill).toBe('#333');
    const on = drawShapes([lever, lamp, label], { ctx: c(true, true), tiles: 1, axis: 'x', tile: { w: 18, h: 90 } });
    expect(on.filter((p) => p.tag === 'rect')).toHaveLength(1);
    expect((on.find((p) => p.tag === 'circle') as { fill: string }).fill).toBe('#0f0');
    expect((on.find((p) => p.tag === 'text') as { text: string }).text).toContain('16');
  });

  it('terminals draw a circle with a slot and their label, and become terminals of the device', () => {
    const t = newShape('terminal', { x: 9, y: 8, repeat: 'pole', terminal: { name: 'top', dir: 'up', label: 'L1', net: '' } });
    const prims = drawShapes([t], { ctx: ctx(), tiles: 1, axis: 'x', tile: { w: 18, h: 90 } });
    expect(prims.map((p) => p.tag)).toEqual(['circle', 'line', 'text']);
    const art = boxArt(18, 90, 60);
    art.faces.front.shapes.push(t, newShape('terminal', { x: 9, y: 82, terminal: { name: 'PE', dir: 'down', label: '', net: 'n1' } }));
    expect(terminalsOf(art)).toEqual([
      { name: 'top', x: 9, y: 8, dir: 'up', scope: 'pole', label: 'L1' },
      { name: 'PE', x: 9, y: 82, dir: 'down', scope: 'device', net: 'n1' },
    ]);
  });

  it('turns into SVG text and escapes what it must', () => {
    const art = boxArt(18, 90, 60);
    const svg = primsToSvg([faceBackground(art.faces.front, art.configs.default.front), ...drawShapes([newShape('text', { text: 'A<B&"C"' })], { ctx: ctx(), tiles: 1, axis: 'x', tile: { w: 18, h: 90 } })]);
    expect(svg).toContain('<path d="M0 0L18 0');
    expect(svg).toContain('A&lt;B&amp;&quot;C&quot;');
  });
});

describe('validation', () => {
  it('repairs numbers and colours, drops what is not usable, and keeps what is', () => {
    const art = boxArt(18, 90, 66);
    art.faces.front.shapes.push(newShape('rect', { x: 1, y: 2, w: 3, h: 4 }), newShape('terminal', { x: 9, y: 8, repeat: 'pole' }));
    const back = sanitizeArt(JSON.parse(JSON.stringify(art)))!;
    expect(back.faces.front.shapes).toHaveLength(2);
    expect(back.configs.default.front.points).toHaveLength(4);
    const dirty = JSON.parse(JSON.stringify(art));
    dirty.faces.front.shapes[0].fill = 'javascript:alert(1)';
    dirty.faces.front.shapes[0].w = 1e9;
    dirty.faces.front.shapes.push({ kind: 'nonsense' }, null, 5);
    dirty.configs.default.left.points = [{ x: 0, y: 0 }];
    expect(sanitizeArt(dirty)).toBeNull(); // an outline needs three points: no usable configuration is left
    dirty.configs.default.left = art.configs.default.left;
    const fixed = sanitizeArt(dirty)!;
    expect(fixed.faces.front.shapes[0].fill).toBe('#d3d9e0');
    expect(fixed.faces.front.shapes[0].w).toBe(2000);
    expect(fixed.faces.front.shapes).toHaveLength(2);
  });

  it('gives duplicate shape ids new ones and refuses odd configuration names', () => {
    const art = boxArt(18, 90, 66);
    const a = newShape('rect', { id: 'x' });
    art.faces.front.shapes.push(a, { ...a });
    const raw = JSON.parse(JSON.stringify(art));
    raw.configs['bad key!'] = raw.configs.default;
    raw.configs['3P+N'] = { ...raw.configs.default, w: 72 };
    const out = sanitizeArt(raw)!;
    expect(new Set(out.faces.front.shapes.map((s) => s.id)).size).toBe(2);
    expect(Object.keys(out.configs).sort()).toEqual(['3P+N', 'default']);
  });
});
