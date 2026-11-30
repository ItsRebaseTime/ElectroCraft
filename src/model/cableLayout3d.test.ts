import { describe, expect, it } from 'vitest';
import { createFloorPlan } from './floor';
import { layoutCables3D } from './cableLayout3d';
import { addWall } from './walls';

const plan = () => {
  const p = createFloorPlan('t');
  p.pxPerM = 100;
  addWall(p, 0, 0, 600, 0);
  return p;
};
const line = (group: string, ...pts: [number, number, number][]) => ({ group, pts: pts.map(([x, y, z]) => ({ x, y, z })) });

describe('cables in 3D', () => {
  it('cables on top of each other get separate lanes, those of one chain too', () => {
    const p = plan();
    // along the floor
    const out = layoutCables3D(p, [line('a', [1000, 12, 2000], [3000, 12, 2000]), line('b', [1500, 12, 2000], [2500, 12, 2000])]);
    expect(Math.abs(out[0][1].z - out[1][1].z)).toBeGreaterThanOrEqual(19);
    const same = layoutCables3D(p, [line('a', [1000, 12, 2000], [3000, 12, 2000]), line('a', [1500, 12, 2000], [2500, 12, 2000])]);
    expect(Math.abs(same[0][1].z - same[1][1].z)).toBeGreaterThanOrEqual(19); // the cables of one chain too
  });

  it('where one crosses another it arches over it', () => {
    const p = plan();
    const out = layoutCables3D(p, [line('a', [1000, 12, 2000], [3000, 12, 2000]), line('b', [2000, 12, 1000], [2000, 12, 3000])]);
    expect(Math.max(...out[0].map((q) => q.y))).toBeGreaterThan(12 + 10);
    expect(Math.max(...out[1].map((q) => q.y))).toBe(12);
  });
});
