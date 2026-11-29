import { describe, expect, it } from 'vitest';
import { dragHandle, edgeAxis, insertStep, insertVertex, moveEdge, moveVertexOrtho, isMirrored, moveVertex, nearestEdge, outlineOfFace, removeVertex, resizeConfig, roundVertex, setEdge, shapeAt, shapeAtPoint, syncConfigs, withFaceOutline, faceSize } from './artEdit';
import { boxArt, newShape, outlinePolygon, rectOutline } from './deviceArt';
import type { ConfigOutlines, Outline } from './types';

const cfg = (): ConfigOutlines => ({ w: 18, h: 90, d: 60, left: { points: [{ x: 0, y: 0 }, { x: 40, y: 0 }, { x: 60, y: 20 }, { x: 60, y: 70 }, { x: 40, y: 90 }, { x: 0, y: 90 }] }, top: rectOutline(18, 60), front: rectOutline(18, 90) });
const area = (poly: { x: number; y: number }[]) => Math.abs(poly.reduce((s, a, i) => s + (a.x * poly[(i + 1) % poly.length].y - poly[(i + 1) % poly.length].x * a.y), 0) / 2);

describe('outline editing', () => {
  it('moves a vertex to the grid and keeps it inside the drawing', () => {
    const o = rectOutline(18, 90);
    expect(moveVertex(o, 1, 17.74, -3, { w: 18, h: 90 }).points[1]).toEqual({ x: 17.5, y: 0 });
    expect(moveVertex(o, 2, 40, 120, { w: 18, h: 90 }).points[2]).toEqual({ x: 18, y: 90 });
    expect(o.points[1]).toEqual({ x: 18, y: 0 }); // the original is untouched
  });

  it('inserts a vertex in the middle of an edge, or where it was clicked, and removes one (never below three)', () => {
    const o = rectOutline(20, 10);
    const a = insertVertex(o, 0);
    expect(a.points).toHaveLength(5);
    expect(a.points[1]).toEqual({ x: 10, y: 0 });
    expect(insertVertex(o, 1, { x: 20, y: 3.3 }).points[2]).toEqual({ x: 20, y: 3.5 });
    expect(removeVertex(a, 1).points).toHaveLength(4);
    const tri: Outline = { points: [{ x: 0, y: 0 }, { x: 5, y: 0 }, { x: 0, y: 5 }] };
    expect(removeVertex(tri, 0)).toBe(tri);
    // splitting an arc edge gives two straight ones
    const arc = setEdge(o, 0, -1);
    expect(insertVertex(arc, 0).points[0].arc).toBeUndefined();
  });

  it('turns an edge into a quarter circle either way, or back to a line', () => {
    const o = rectOutline(20, 10);
    expect(setEdge(o, 0, 1).points[0].arc).toBe(1);
    expect(setEdge(setEdge(o, 0, 1), 0, null).points[0].arc).toBeUndefined();
  });

  it('finds the edge nearest to a click', () => {
    const o = rectOutline(20, 10);
    const hit = nearestEdge(o, 8, 0.6, 2)!;
    expect(hit.index).toBe(0);
    expect(hit.t).toBeCloseTo(0.4, 6);
    expect(nearestEdge(o, 10, 5, 2)).toBeNull();
  });

  it('rounds a corner with a quarter circle that removes the corner and keeps the shape convex', () => {
    const o = rectOutline(20, 10);
    const r = roundVertex(o, 1, 3);
    expect(r.points).toHaveLength(5);
    expect(area(outlinePolygon(r, 64))).toBeLessThan(200);
    expect(area(outlinePolygon(r, 64))).toBeCloseTo(200 - (9 - (9 * Math.PI) / 4), 0); // the corner piece of a 3 mm radius
  });
});

describe('mirrored faces', () => {
  it('right, back and bottom are the mirror images of left, front and top, and editing one changes the drawn one', () => {
    const c = cfg();
    expect(isMirrored('right')).toBe(true);
    expect(isMirrored('left')).toBe(false);
    const right = outlineOfFace(c, 'right');
    expect(right.points[1]).toEqual({ x: 20, y: 0 });
    const moved = moveVertex(right, 1, 22, 0, faceSize(c, 'right'));
    const c2 = withFaceOutline(c, 'right', moved);
    expect(c2.left.points[1]).toEqual({ x: 38, y: 0 });
    expect(outlineOfFace(c2, 'right').points[1]).toEqual({ x: 22, y: 0 });
    // the other drawn outlines are not touched
    expect(c2.front).toEqual(c.front);
  });

  it('knows the size of every face', () => {
    expect(faceSize({ w: 18, h: 90, d: 60 }, 'left')).toEqual({ w: 60, h: 90 });
    expect(faceSize({ w: 18, h: 90, d: 60 }, 'bottom')).toEqual({ w: 18, h: 60 });
    expect(faceSize({ w: 18, h: 90, d: 60 }, 'back')).toEqual({ w: 18, h: 90 });
  });
});

describe('configurations', () => {
  it('a resized configuration has its outlines scaled', () => {
    const c = resizeConfig(cfg(), 45, 30);
    expect(c.left.points[1]).toEqual({ x: 20, y: 0 });
    expect(c.left.points[3]).toEqual({ x: 30, y: 35 });
    expect(c.front.points[2]).toEqual({ x: 18, y: 45 });
    expect(c.top.points[2]).toEqual({ x: 18, y: 30 });
  });

  it('makes a configuration for every pole configuration of a device, widened from the nearest, and drops the others', () => {
    const art = boxArt(18, 90, 60);
    art.configs['1P'] = art.configs.default;
    delete art.configs.default;
    const out = syncConfigs(art, { poleMode: 'config', poleConfigs: ['1P', '3P+N', '2P'] });
    expect(Object.keys(out.configs).sort()).toEqual(['1P', '2P', '3P+N']);
    expect(out.configs['3P+N'].w).toBe(72);
    expect(out.configs['2P'].w).toBe(36);
    expect(out.configs['3P+N'].front.points[1].x).toBe(72);
    // a fixed device has one
    expect(Object.keys(syncConfigs(out, { poleMode: 'none' }).configs)).toEqual(['default']);
    // a drawn configuration of the right size is kept as it is
    const drawn = { ...out.configs['2P'], front: rectOutline(36, 90, 3) };
    expect(syncConfigs({ ...out, configs: { ...out.configs, '2P': drawn } }, { poleMode: 'config', poleConfigs: ['1P', '2P'] }).configs['2P']).toBe(drawn);
  });

  it('stacked poles (a US breaker) grow in height', () => {
    const art = boxArt(70, 20, 40);
    const out = syncConfigs(art, { poleMode: 'config', poleConfigs: ['1P', '2P'], tileAxis: 'y' });
    expect(out.configs['2P'].h).toBe(40);
    expect(out.configs['2P'].w).toBe(70);
  });
});

describe('shapes', () => {
  it('picks the topmost shape under a point, resizes with the handle, and names new terminals', () => {
    const back = newShape('rect', { id: 'a', x: 0, y: 0, w: 10, h: 10 });
    const front = newShape('circle', { id: 'b', x: 5, y: 5, r: 2 });
    expect(shapeAt([back, front], 5, 5)?.id).toBe('b');
    expect(shapeAt([back, front], 9, 9)?.id).toBe('a');
    expect(shapeAt([back, front], 30, 30)).toBeNull();
    expect(dragHandle(back, 14.2, 8.1)).toMatchObject({ w: 14.2, h: 8.1 });
    expect(dragHandle(front, 5, 9)).toMatchObject({ r: 4 });
    const t1 = shapeAtPoint('terminal', 9, 8, []);
    const t2 = shapeAtPoint('terminal', 9, 80, [t1]);
    expect(t1.terminal).toMatchObject({ name: 'T1', dir: 'up' });
    expect(t2.terminal).toMatchObject({ name: 'T2', dir: 'down' });
  });
});

describe('right angles', () => {
  const l = { points: [{ x: 0, y: 0 }, { x: 20, y: 0 }, { x: 20, y: 20 }, { x: 0, y: 20 }] };
  it('moving a corner keeps its neighbours on the same lines', () => {
    const o = moveVertexOrtho(l, 1, 24, 4, { w: 40, h: 40 });
    expect(o.points).toEqual([{ x: 0, y: 4 }, { x: 24, y: 4 }, { x: 24, y: 20 }, { x: 0, y: 20 }]);
    for (let i = 0; i < 4; i++) expect(edgeAxis(o, i)).not.toBeNull();
  });
  it('moving an edge moves both its corners sideways', () => {
    const o = moveEdge(l, 0, 0, 6, { w: 40, h: 40 });
    expect(o.points[0].y).toBe(6);
    expect(o.points[1].y).toBe(6);
    expect(o.points[2].y).toBe(20);
  });
  it('a step cuts a notch into an edge and its bottom can be moved sideways', () => {
    const o = insertStep(l, 0, { x: 10, y: 0 });
    expect(o.points.length).toBe(8);
    expect(o.points[2]).toEqual({ x: 8, y: 3 });
    for (let i = 0; i < 8; i++) expect(edgeAxis(o, i)).not.toBeNull();
    const m = moveEdge(o, 2, 0, 5, { w: 40, h: 40 });
    expect(m.points[2].y).toBe(8);
    expect(m.points[3].y).toBe(8);
    for (let i = 0; i < 8; i++) expect(edgeAxis(m, i)).not.toBeNull();
  });
});
