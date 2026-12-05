import { describe, expect, it } from 'vitest';
import { snapPanelToWall, addDimension, applyDimensions, distanceToFaceMm, dimensionLine, removeDimension, snapToWalls } from './dimensions';
import { addFloorPoint, createFloorPlan, removeFloorPoint, sanitizeFloorPlans } from './floor';
import { addWall, moveWallEnd, removeWalls } from './walls';
import { nearestOnWall } from './wallGeom';

/** A plan at 50 px per metre with a horizontal wall (150 mm thick) from (0, 100) to (400, 100). */
function plan() {
  const p = createFloorPlan('T');
  p.pxPerM = 50;
  const w = addWall(p, 0, 100, 400, 100);
  return { p, w };
}

describe('dimensions to walls', () => {
  it('a point dragged close to a wall lands flush on its face, on the side it came from', () => {
    const { p } = plan();
    const half = (150 / 1000) * 50 / 2; // 3.75 px
    const below = snapToWalls(p, { x: 120, y: 106 }, 12)!;
    expect(below.x).toBeCloseTo(120);
    expect(below.y).toBeCloseTo(100 + half);
    const above = snapToWalls(p, { x: 120, y: 95 }, 12)!;
    expect(above.y).toBeCloseTo(100 - half);
    expect(snapToWalls(p, { x: 120, y: 160 }, 12)).toBeNull();
  });

  it('a dimension keeps the distance when the wall moves, and the device slides along the wall', () => {
    const { p, w } = plan();
    const pt = addFloorPoint(p, 'socket', 120, 125, 1);
    const d = addDimension(p, pt.id, w.id)!;
    // 125 - 100 = 25 px from the middle line, minus 3.75 px of half wall = 21.25 px = 425 mm
    expect(d.mm).toBe(425);
    expect(distanceToFaceMm(p, w, pt)).toBeCloseTo(425, 0);
    moveWallEnd(p, w.id, 1, 0, 160, false);
    moveWallEnd(p, w.id, 2, 400, 160, false);
    applyDimensions(p);
    expect(pt.y).toBeCloseTo(160 + 25, 1);
    expect(pt.x).toBeCloseTo(120, 1);
    // a new distance moves the device
    d.mm = 1000;
    applyDimensions(p);
    expect(pt.y).toBeCloseTo(160 + 3.75 + 50, 1);
    const l = dimensionLine(p, d)!;
    expect(l.b.y).toBeCloseTo(160 + 3.75, 1);
  });

  it('is dropped with its device or its wall, and survives a file', () => {
    const { p, w } = plan();
    const a = addFloorPoint(p, 'socket', 50, 120, 1);
    const b = addFloorPoint(p, 'socket', 80, 120, 1);
    addDimension(p, a.id, w.id);
    addDimension(p, b.id, w.id);
    expect(p.dimensions!.length).toBe(2);
    const back = sanitizeFloorPlans(JSON.parse(JSON.stringify([p])))[0];
    expect(back.dimensions!.map((d) => d.mm)).toEqual(p.dimensions!.map((d) => d.mm));
    removeFloorPoint(p, a.id);
    expect(p.dimensions!.length).toBe(1);
    removeWalls(p, [w.id]);
    expect(p.dimensions).toBeUndefined();
    removeDimension(p, 'x');
  });

  it('a panel hangs on the wall with its front turned into the room', () => {
    const { p } = plan();
    const below = snapPanelToWall(p, { x: 120, y: 112 }, 14)!;
    expect(below.rot).toBe(0);
    expect(below.y).toBeGreaterThan(100 + 3.75);
    const above = snapPanelToWall(p, { x: 120, y: 90 }, 14)!;
    expect(above.rot).toBe(180);
    expect(above.y).toBeLessThan(100 - 3.75);
    expect(snapPanelToWall(p, { x: 120, y: 200 }, 14)).toBeNull();
  });

  it('keeps the distance of a device to a curved wall when the wall bends more', () => {
    const plan = createFloorPlan('F');
    plan.pxPerM = 100;
    const w = addWall(plan, 0, 0, 400, 0);
    w.bulge = 0.2;
    const p = addFloorPoint(plan, 'socket', 200, -60); // on the outside of the bulge (it bulges to -y or +y), found by trying both
    const m = nearestOnWall(w, p);
    const d = addDimension(plan, p.id, w.id)!;
    expect(d.mm).toBeGreaterThan(0);
    const before = Math.hypot(p.x - nearestOnWall(w, p).point.x, p.y - nearestOnWall(w, p).point.y);
    w.bulge = 0.35;
    applyDimensions(plan);
    const after = Math.hypot(p.x - nearestOnWall(w, p).point.x, p.y - nearestOnWall(w, p).point.y);
    expect(after).toBeCloseTo(before, 0);
    expect(m.dist).toBeGreaterThan(0);
  });
});
