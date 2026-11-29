import { describe, expect, it } from 'vitest';
import { createFloorPlan, sanitizeFloorPlans } from './floor';
import { addOpening, addWall, clampOpening, detectRooms, mmToPx, moveOpening, moveWallEnd, nearestWall, openingEnds, openingSpan, removeWalls, roomAt, snapPoint, wallLengthMm, wallsFromShapes } from './walls';
import { addFloorShape } from './floor';
import type { FloorPlan } from './types';

/** A plan at 100 px per metre with a 4 x 3 m room. */
function room(): FloorPlan {
  const p = createFloorPlan('t');
  p.pxPerM = 100;
  addWall(p, 0, 0, 400, 0);
  addWall(p, 400, 0, 400, 300);
  addWall(p, 400, 300, 0, 300);
  addWall(p, 0, 300, 0, 0);
  return p;
}

describe('walls', () => {
  it('new walls take the plan defaults and the ceiling height', () => {
    const p = createFloorPlan('t');
    p.ceilingHeightMm = 2700;
    const w = addWall(p, 0, 0, 100, 0);
    expect(w.heightMm).toBe(2700);
    expect(w.thicknessMm).toBe(150);
    p.wallDefaults = { thicknessMm: 300, heightMm: 3000 };
    expect(addWall(p, 0, 0, 0, 100).heightMm).toBe(3000);
  });

  it('measures lengths with the scale of the plan', () => {
    const p = room();
    expect(wallLengthMm(p, p.walls![0])).toBeCloseTo(4000, 3);
    expect(mmToPx(p, 1000)).toBeCloseTo(100, 6);
  });

  it('a moved corner takes the walls that end there along', () => {
    const p = room();
    moveWallEnd(p, p.walls![0].id, 2, 420, 10);
    expect(p.walls![1]).toMatchObject({ x1: 420, y1: 10 });
    expect(p.walls![0]).toMatchObject({ x2: 420, y2: 10, x1: 0, y1: 0 });
    expect(p.walls![3]).toMatchObject({ x2: 0, y2: 0 });
  });

  it('snaps to wall ends, then to the line of the previous point, then to the grid', () => {
    const p = room();
    expect(snapPoint(p, { x: 398, y: 4 }, { tolerance: 8 })).toEqual({ x: 400, y: 0 });
    expect(snapPoint(p, { x: 200, y: 106 }, { tolerance: 8, from: { x: 50, y: 100 } })).toEqual({ x: 200, y: 100 });
    expect(snapPoint(p, { x: 203, y: 157 }, { tolerance: 2, grid: 10 })).toEqual({ x: 200, y: 160 });
  });

  it('removing a wall removes its doors and windows', () => {
    const p = room();
    const o = addOpening(p, 'door', { x: 200, y: 2 }, 10)!;
    expect(o.wallId).toBe(p.walls![0].id);
    removeWalls(p, [p.walls![0].id]);
    expect(p.openings).toEqual([]);
  });
});

describe('doors and windows', () => {
  it('goes on the nearest wall at the clicked place with the preset size', () => {
    const p = room();
    const o = addOpening(p, 'window', { x: 100, y: 298 }, 10)!;
    expect(o).toMatchObject({ wallId: p.walls![2].id, kind: 'window', widthMm: 1200, heightMm: 1200, sillMm: 900 });
    // the third wall runs from x = 400 to x = 0: x = 100 is at t = 0.75
    expect(o.t).toBeCloseTo(0.75, 6);
  });

  it('is refused away from walls and where another one already is', () => {
    const p = room();
    expect(addOpening(p, 'door', { x: 200, y: 150 }, 10)).toBeNull();
    expect(addOpening(p, 'door', { x: 200, y: 0 }, 10)).not.toBeNull();
    expect(addOpening(p, 'door', { x: 210, y: 0 }, 10)).toBeNull();
    expect(addOpening(p, 'door', { x: 300, y: 0 }, 10)).not.toBeNull();
  });

  it('stays inside its wall when the wall gets shorter or it is dragged to the end', () => {
    const p = room();
    const o = addOpening(p, 'door', { x: 200, y: 0 }, 10)!;
    o.t = 1;
    clampOpening(p, o);
    const span = openingSpan(p, p.walls![0], o);
    expect(span.to).toBeLessThanOrEqual(4000 + 1e-6);
    moveWallEnd(p, p.walls![0].id, 2, 80, 0, false);
    expect(o.widthMm).toBeLessThanOrEqual(wallLengthMm(p, p.walls![0]) - 100 + 1);
    expect(o.t).toBeGreaterThan(0);
    expect(o.t).toBeLessThan(1);
  });

  it('is never taller than the wall above its sill', () => {
    const p = room();
    const o = addOpening(p, 'window', { x: 200, y: 0 }, 10, { sillMm: 2000, heightMm: 5000 })!;
    expect(o.sillMm + o.heightMm).toBeLessThanOrEqual(2500);
  });

  it('can be moved to another wall', () => {
    const p = room();
    const o = addOpening(p, 'door', { x: 200, y: 0 }, 10)!;
    expect(moveOpening(p, o.id, { x: 398, y: 150 }, 10)).toBe(true);
    expect(o.wallId).toBe(p.walls![1].id);
    const [a, b] = openingEnds(p, p.walls![1], o);
    expect(Math.hypot(b.x - a.x, b.y - a.y)).toBeCloseTo(90, 3);
    expect(nearestWall(p, { x: 0, y: 0 }, 1)).not.toBeNull();
  });
});

describe('rooms', () => {
  it('finds one room of 12 square metres in four walls', () => {
    const rooms = detectRooms(room());
    expect(rooms).toHaveLength(1);
    expect(rooms[0].areaM2).toBeCloseTo(12, 6);
    expect(rooms[0].polygon).toHaveLength(4);
    expect(rooms[0].wallIds).toHaveLength(4);
  });

  it('a wall across (ending on the others) makes two rooms, found although it only touches', () => {
    const p = room();
    addWall(p, 150, 0, 150, 300);
    const rooms = detectRooms(p);
    expect(rooms.map((r) => Math.round(r.areaM2 * 100) / 100).sort()).toEqual([4.5, 7.5]);
  });

  it('crossing walls are split at the crossing', () => {
    const p = room();
    addWall(p, 200, -50, 200, 350);
    addWall(p, -50, 100, 450, 100);
    expect(detectRooms(p).length).toBe(4);
  });

  it('open wall layouts and a lone wall have no rooms', () => {
    const p = createFloorPlan('t');
    p.pxPerM = 100;
    addWall(p, 0, 0, 400, 0);
    addWall(p, 400, 0, 400, 300);
    expect(detectRooms(p)).toEqual([]);
    expect(detectRooms(createFloorPlan('x'))).toEqual([]);
  });

  it('names come from the labels inside, the others are numbered', () => {
    const p = room();
    addWall(p, 150, 0, 150, 300);
    p.rooms = [{ id: 'a', x: 300, y: 150, name: 'Kitchen' }];
    const rooms = detectRooms(p);
    expect(rooms.map((r) => r.name).sort()).toEqual(['Kitchen', 'Room 1']);
    expect(roomAt(rooms, { x: 300, y: 150 })?.name).toBe('Kitchen');
  });

  it('a concave L-shaped room has the right area and a label point inside it', () => {
    const p = createFloorPlan('t');
    p.pxPerM = 100;
    for (const [a, b, c, d] of [[0, 0, 400, 0], [400, 0, 400, 100], [400, 100, 200, 100], [200, 100, 200, 300], [200, 300, 0, 300], [0, 300, 0, 0]]) addWall(p, a, b, c, d);
    const [r] = detectRooms(p);
    expect(r.areaM2).toBeCloseTo(4 * 1 + 2 * 2, 6);
    expect(roomAt([r], r.centre)).toBe(r);
  });
});

describe('from shapes and files', () => {
  it('a rectangle gives four walls and a line one', () => {
    const p = createFloorPlan('t');
    const rect = addFloorShape(p, 'rect', 10, 10, 100, 80);
    const line = addFloorShape(p, 'line', 0, 0, 50, 0);
    expect(wallsFromShapes(p, [rect, line])).toHaveLength(5);
    p.pxPerM = 100;
    expect(detectRooms(p)).toHaveLength(1);
  });

  it('survive saving and loading, and bad data is repaired', () => {
    const p = room();
    const o = addOpening(p, 'window', { x: 200, y: 0 }, 10)!;
    p.rooms = [{ id: 'q', x: 10, y: 10, name: 'Hall' }];
    p.ceilingHeightMm = 2600;
    p.elevationMm = 3000;
    p.layers[0].elevationMm = 100;
    const [back] = sanitizeFloorPlans(JSON.parse(JSON.stringify([p])));
    expect(back.walls).toEqual(p.walls);
    expect(back.openings).toEqual([o]);
    expect(back.rooms).toEqual(p.rooms);
    expect(back.ceilingHeightMm).toBe(2600);
    expect(back.elevationMm).toBe(3000);
    expect(back.layers[0].elevationMm).toBe(100);
    const bad = JSON.parse(JSON.stringify([p]));
    bad[0].walls[0].heightMm = -5;
    bad[0].walls[1].thicknessMm = 1e9;
    bad[0].openings.push({ id: 'x', wallId: 'nope', kind: 'door', t: 0.5, widthMm: 900, heightMm: 2100, sillMm: 0 });
    const [fixed] = sanitizeFloorPlans(bad);
    expect(fixed.walls![0].heightMm).toBe(100);
    expect(fixed.walls![1].thicknessMm).toBe(2000);
    expect(fixed.openings).toHaveLength(1);
  });

  it('plans without walls load as before', () => {
    const [plan] = sanitizeFloorPlans([createFloorPlan('old')]);
    expect(plan.walls).toBeUndefined();
    expect(plan.openings).toBeUndefined();
  });
});

describe('building offset', () => {
  it('is kept through saving and loading, and absent when zero', () => {
    const p = createFloorPlan('t');
    p.offsetMm = { x: 1500, z: -200 };
    expect(sanitizeFloorPlans(JSON.parse(JSON.stringify([p])))[0].offsetMm).toEqual({ x: 1500, z: -200 });
    p.offsetMm = { x: 0, z: 0 };
    expect(sanitizeFloorPlans(JSON.parse(JSON.stringify([p])))[0].offsetMm).toBeUndefined();
  });
});
