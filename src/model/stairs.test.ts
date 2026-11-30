import { describe, expect, it } from 'vitest';
import { createFloorPlan, sanitizeFloorPlans } from './floor';
import { addStair, openingOutline, planAbove, slabOpenings, stairSteps, stepsOf } from './stairs';
import { detour } from './route3d';
import { addOpening, addWall } from './walls';
import { inPolygon } from './stairs';

/** 100 px per metre; the upper plan is 2.75 m above the ground floor. */
function twoFloors() {
  const ground = createFloorPlan('ground');
  ground.pxPerM = 100;
  const up = createFloorPlan('up');
  up.pxPerM = 100;
  up.elevationMm = 2750;
  return { ground, up };
}

describe('stairs', () => {
  it('a straight stair opens a rectangle in the floor above, a spiral a circle', () => {
    const { ground, up } = twoFloors();
    const s = addStair(ground, 'straight', { x: 300, y: 300 });
    const o = openingOutline(ground, s);
    expect(o).toHaveLength(4);
    expect(inPolygon(o, { x: 3000, z: 3000 })).toBe(true);
    expect(inPolygon(o, { x: 3000, z: 5000 })).toBe(false);
    const sp = addStair(ground, 'spiral', { x: 600, y: 300 });
    expect(openingOutline(ground, sp).length).toBeGreaterThan(12);
    const open = slabOpenings([ground, up], up);
    expect(open).toHaveLength(2);
    expect(open.every((x) => x.through === 'floor')).toBe(true);
    expect(slabOpenings([ground, up], ground).every((x) => x.through === 'ceiling')).toBe(true);
    expect(planAbove([ground, up], ground)?.id).toBe(up.id);
    expect(planAbove([ground, up], up)).toBeNull();
  });

  it('steps climb to the floor above', () => {
    const { ground, up } = twoFloors();
    const s = addStair(ground, 'straight', { x: 300, y: 300 });
    const n = stepsOf(s, 2750);
    expect(n).toBe(16);
    const steps = stairSteps(ground, s, 2750);
    expect(steps).toHaveLength(n);
    expect(steps[n - 1].top).toBeCloseTo(2750);
    const sp = stairSteps(ground, addStair(ground, 'spiral', { x: 600, y: 300 }), 2750);
    expect(sp[sp.length - 1].top).toBeCloseTo(2750);
    expect(up.stairs).toBeUndefined();
  });

  it('survives a save and load, with clamped values', () => {
    const { ground } = twoFloors();
    addStair(ground, 'spiral', { x: 1, y: 2 });
    ground.stairs![0].radiusMm = 99999;
    const back = sanitizeFloorPlans(JSON.parse(JSON.stringify([ground])))[0];
    expect(back.stairs).toHaveLength(1);
    expect(back.stairs![0].kind).toBe('spiral');
    expect(back.stairs![0].radiusMm).toBeLessThanOrEqual(3000);
  });
});

describe('cables keep out of openings', () => {
  it('a cable across the floor does not go through a wall inside a door', () => {
    const { ground } = twoFloors();
    addWall(ground, 0, 300, 600, 300);
    addOpening(ground, 'door', { x: 300, y: 300 }, 20);
    const a = { x: 3000, z: 1000 };
    const b = { x: 3000, z: 5000 };
    const d = detour(ground, [ground], a, b, false);
    expect(d.pts.length).toBeGreaterThan(1);
    expect(d.crossings).toBe(1);
    // the point where it goes through the wall is outside the door
    const through = d.pts.find((p) => Math.abs(p.z - 3000) < 1)!;
    expect(Math.abs(through.x - 3000)).toBeGreaterThan(450);
  });

  it('a cable across the floor of the upper plan goes round the stair opening', () => {
    const { ground, up } = twoFloors();
    addStair(ground, 'straight', { x: 300, y: 300 });
    const plans = [ground, up];
    const a = { x: 0, z: 3000 };
    const b = { x: 6000, z: 3000 };
    const d = detour(up, plans, a, b, false);
    expect(d.pts.length).toBeGreaterThan(1);
    const poly = slabOpenings(plans, up)[0].outline;
    let prev = a;
    for (const p of d.pts) {
      for (let t = 0; t <= 1; t += 0.01) expect(inPolygon(poly, { x: prev.x + (p.x - prev.x) * t, z: prev.z + (p.z - prev.z) * t })).toBe(false);
      prev = p;
    }
    // a run on the ceiling of the ground floor does not go through the stair either
    expect(detour(ground, plans, a, b, true).pts.length).toBeGreaterThan(1);
  });
});
