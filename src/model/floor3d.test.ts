import { describe, expect, it } from 'vitest';
import { createFloorPlan } from './floor';
import { wallEndCuts, cutPieces, layerElevation, planBounds, toWorld, wallPieces } from './floor3d';
import { addOpening, addWall } from './walls';

/** A plan of 100 px per metre with one wall, 4 m long, 2.5 m high, 150 mm thick. */
function plan() {
  const p = createFloorPlan('t');
  p.pxPerM = 100;
  const w = addWall(p, 0, 0, 400, 0);
  return { p, w };
}
const area = (ps: { s0: number; s1: number; y0: number; y1: number }[]) => ps.reduce((a, q) => a + (q.s1 - q.s0) * (q.y1 - q.y0), 0);

describe('layer heights', () => {
  it('floor and walls at 0, the ceiling layer at the ceiling height, own heights win', () => {
    const p = createFloorPlan('t');
    p.ceilingHeightMm = 2700;
    const [floor, walls, ceiling] = p.layers;
    expect(layerElevation(p, floor)).toBe(0);
    expect(layerElevation(p, walls)).toBe(0);
    expect(layerElevation(p, ceiling)).toBe(2700);
    ceiling.elevationMm = 2400;
    walls.elevationMm = 900;
    expect(layerElevation(p, ceiling)).toBe(2400);
    expect(layerElevation(p, walls)).toBe(900);
    expect(layerElevation(p, undefined)).toBe(0);
  });
});

describe('wall pieces', () => {
  it('a plain wall is one box', () => {
    const { p, w } = plan();
    expect(wallPieces(p, w)).toEqual([{ kind: 'wall', s0: 0, s1: 4000, y0: 0, y1: 2500 }]);
  });

  it('a door leaves a gap to the floor and a lintel above it, and a leaf in the gap', () => {
    const { p, w } = plan();
    addOpening(p, 'door', { x: 200, y: 0 }, 10); // 900 x 2100 in the middle
    const pieces = wallPieces(p, w);
    const solid = pieces.filter((q) => q.kind === 'wall');
    expect(solid).toHaveLength(3); // left, right, lintel
    expect(solid.find((q) => q.y0 > 0)).toMatchObject({ s0: 1550, s1: 2450, y0: 2100, y1: 2500 });
    expect(pieces.filter((q) => q.kind === 'door')).toHaveLength(1);
    // wall area less the door area
    expect(area(solid)).toBeCloseTo(4000 * 2500 - 900 * 2100, 3);
  });

  it('a window leaves the wall below its sill and above its top', () => {
    const { p, w } = plan();
    addOpening(p, 'window', { x: 200, y: 0 }, 10); // 1200 x 1200, sill 900
    const solid = wallPieces(p, w).filter((q) => q.kind === 'wall');
    expect(solid).toHaveLength(4);
    expect(area(solid)).toBeCloseTo(4000 * 2500 - 1200 * 1200, 3);
    const glass = wallPieces(p, w).filter((q) => q.kind === 'glass');
    expect(glass).toEqual([expect.objectContaining({ y0: 900, y1: 2100, s0: 1400, s1: 2600 })]);
  });

  it('several openings in order, and a wall raised off the floor', () => {
    const { p, w } = plan();
    w.baseMm = 300;
    addOpening(p, 'window', { x: 300, y: 0 }, 10);
    addOpening(p, 'door', { x: 100, y: 0 }, 10);
    const solid = wallPieces(p, w).filter((q) => q.kind === 'wall');
    expect(Math.min(...solid.map((q) => q.y0))).toBe(300);
    expect(Math.max(...solid.map((q) => q.y1))).toBe(2800);
    for (let i = 1; i < solid.length; i++) expect(solid[i].s1).toBeGreaterThan(solid[i].s0);
  });

  it('fills the corner where another wall meets, and only there', () => {
    const { p, w } = plan();
    addWall(p, 400, 0, 400, 300);
    const [first] = wallPieces(p, w);
    expect(first.s0).toBe(0);
    expect(wallPieces(p, w).at(-1)!.s1).toBe(4000 + 75);
  });

  it('a window at the end of the wall does not leave an empty piece', () => {
    const { p, w } = plan();
    addOpening(p, 'door', { x: 20, y: 0 }, 10);
    expect(wallPieces(p, w).every((q) => q.s1 > q.s0)).toBe(true);
  });
});

describe('mitred corners', () => {
  it('cut the ends of walls that meet at a right angle, at 45 degrees, in a T and in a corner of three', () => {
    const { p, w } = plan(); // a wall from (0,0) to (400,0), 150 mm thick, 100 px per metre
    const b = addWall(p, 400, 0, 400, 300);
    const px = (mm: number) => (mm / 1000) * 100;
    const [m, pl] = wallEndCuts(p, w, 2);
    expect(m).toBeCloseTo(px(75)); // the outer edge (the -z side, away from the other wall) runs on by half the other wall's thickness
    expect(pl).toBeCloseTo(-px(75)); // the inner edge stops short by the same
    expect(wallEndCuts(p, w, 1)).toEqual([0, 0]); // a free end is square
    // the other wall seen from the corner: the same, the other way round
    const [bm, bp] = wallEndCuts(p, b, 1);
    expect(Math.abs(bm)).toBeCloseTo(px(75));
    expect(Math.abs(bp)).toBeCloseTo(px(75));
    expect(Math.sign(bm)).toBe(-Math.sign(bp));
    // 45 degrees: the cuts are h * tan(22.5 degrees)
    const q = plan();
    addWall(q.p, 400, 0, 400 + 300, 300);
    const [m45] = wallEndCuts(q.p, q.w, 2);
    expect(Math.abs(m45)).toBeCloseTo(px(75) * Math.tan(Math.PI / 8), 2);
    // ends in the side of another wall: both edges reach its middle line (square at 90 degrees)
    const t = plan();
    addWall(t.p, 200, -100, 200, 0);
    expect(wallEndCuts(t.p, t.w, 2)).toEqual([0, 0]);
    const tw = addWall(t.p, 200, 0, 200, 100);
    void tw;
    // three walls at the end: half a thickness past it
    const c = plan();
    addWall(c.p, 400, 0, 400, 300);
    addWall(c.p, 400, 0, 400, -300);
    expect(wallEndCuts(c.p, c.w, 2)).toEqual([px(75), px(75)]);
  });

  it('give the first and last piece of the wall their slanted ends', () => {
    const { p, w } = plan();
    addWall(p, 400, 0, 400, 300);
    const solid = wallPieces(p, w).filter((q) => q.kind === 'wall');
    expect(solid.at(-1)!.cut1).toEqual([4075, 3925]);
    expect(solid.at(-1)!.cut0).toBeUndefined();
  });
});

describe('sections and bounds', () => {
  it('cuts pieces at a height', () => {
    const cut = cutPieces([{ kind: 'wall', s0: 0, s1: 10, y0: 0, y1: 2500 }, { kind: 'wall', s0: 0, s1: 10, y0: 2000, y1: 2500 }], 1200);
    expect(cut).toEqual([{ kind: 'wall', s0: 0, s1: 10, y0: 0, y1: 1200 }]);
    expect(cutPieces([{ kind: 'wall', s0: 0, s1: 10, y0: 0, y1: 5 }], null)).toHaveLength(1);
  });

  it('maps the plan to world millimetres and bounds the walls', () => {
    const { p } = plan();
    expect(toWorld(p, { x: 100, y: 50 })).toEqual({ x: 1000, z: 500 });
    expect(planBounds(p)).toEqual({ x0: 0, z0: 0, x1: 4000, z1: 0 });
  });
});
