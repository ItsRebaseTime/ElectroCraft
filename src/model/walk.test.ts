import { describe, expect, it } from 'vitest';
import { createFloorPlan } from './floor';
import { canStand, startPosition, walk } from './walk';
import { addOpening, addWall } from './walls';

/** A 4 x 3 m room (100 px per metre) with a door in the top wall and a window in the bottom one. */
function room() {
  const p = createFloorPlan('t');
  p.pxPerM = 100;
  for (const [a, b, c, d] of [[0, 0, 400, 0], [400, 0, 400, 300], [400, 300, 0, 300], [0, 300, 0, 0]]) addWall(p, a, b, c, d);
  addOpening(p, 'door', { x: 200, y: 0 }, 10);
  addOpening(p, 'window', { x: 200, y: 300 }, 10);
  return p;
}

describe('walking', () => {
  it('can stand in the room but not in a wall or beside it too close', () => {
    const p = room();
    expect(canStand(p, 2000, 1500)).toBe(true);
    expect(canStand(p, 1000, 100)).toBe(false); // in the top wall (reach 75 + 220)
    expect(canStand(p, 1000, 250)).toBe(false); // too close to the wall (75 + 220 from its middle)
    expect(canStand(p, 1000, 400)).toBe(true);
    expect(canStand(p, 1000, 1500)).toBe(true);
  });

  it('is stopped by a wall and slides along it', () => {
    const p = room();
    const r = walk(p, 1000, 2400, 0, 2000); // straight into the bottom wall
    expect(r.x).toBe(1000);
    expect(r.z).toBeLessThan(3000 - 75 - 219);
    const s = walk(p, 1000, 2400, 800, 2000); // diagonal: slides to the right
    expect(s.x).toBeGreaterThan(1500);
  });

  it('goes through a door but not through a window', () => {
    const p = room();
    expect(canStand(p, 2000, 0)).toBe(true); // in the door
    const out = walk(p, 2000, 1500, 0, -2600);
    expect(out.z).toBeLessThan(-300); // through the door and out
    const stuck = walk(p, 2000, 1500, 0, 2600);
    expect(stuck.z).toBeLessThan(3000);
  });

  it('a door is passable only in its clear width', () => {
    const p = room();
    expect(canStand(p, 2400, 0)).toBe(false); // beside the door (door 1550-2450 + body)
  });

  it('starts in the biggest room', () => {
    const p = room();
    const s = startPosition(p);
    expect(s.x).toBeCloseTo(2000, 0);
    expect(s.z).toBeCloseTo(1500, 0);
    expect(canStand(p, s.x, s.z)).toBe(true);
    expect(startPosition(createFloorPlan('empty')).x).toBeGreaterThan(0);
  });
});
