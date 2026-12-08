import { describe, expect, it } from 'vitest';
import { createFloorPlan } from './floor';
import { createProject } from './project';
import { addObject, builtinFurniture } from './furniture';
import './furnitureLibrary';
import { layoutIssues, polygonsOverlap } from './furnitureLayout';
import { addOpening, addWall } from './walls';
import type { FloorPlan, Project } from './types';

const def = (id: string) => builtinFurniture().find((d) => d.id === id)!;

/** A room of 5 x 4 m (100 px per metre) with a door in the south wall and a window in the north wall. */
function room(): { project: Project; plan: FloorPlan } {
  const project = createProject('t');
  const plan = createFloorPlan('F');
  plan.pxPerM = 100;
  plan.w = 800;
  plan.h = 700;
  project.floorPlans.push(plan);
  addWall(plan, 100, 100, 600, 100);
  addWall(plan, 600, 100, 600, 500);
  addWall(plan, 600, 500, 100, 500);
  addWall(plan, 100, 500, 100, 100);
  addOpening(plan, 'door', { x: 350, y: 500 }, 20);
  addOpening(plan, 'window', { x: 350, y: 100 }, 20);
  return { project, plan };
}
const texts = (p: Project, pl: FloorPlan) => layoutIssues(p, pl).map((i) => i.text);

describe('where furniture can stand', () => {
  it('polygons that only touch do not overlap, polygons that share space do', () => {
    const sq = (x: number, y: number) => [{ x, y }, { x: x + 10, y }, { x: x + 10, y: y + 10 }, { x, y: y + 10 }];
    expect(polygonsOverlap(sq(0, 0), sq(10, 0))).toBe(false);
    expect(polygonsOverlap(sq(0, 0), sq(5, 5))).toBe(true);
    expect(polygonsOverlap(sq(0, 0), sq(30, 30))).toBe(false);
  });
  it('a bed against a wall is fine; two beds on one place, a bed in a wall and a bed outside the room are not', () => {
    const { project, plan } = room();
    addObject(plan, def('bed'), 250, 210);
    expect(texts(project, plan)).toEqual([]);
    addObject(plan, def('bed'), 260, 220);
    expect(texts(project, plan).some((t) => /same place/.test(t))).toBe(true);
    const b = addObject(plan, def('wardrobe'), 100, 300); // half in the west wall
    expect(texts(project, plan).some((t) => /in a wall/.test(t))).toBe(true);
    b.x = 800;
    expect(texts(project, plan).some((t) => /not in a room/.test(t))).toBe(true);
  });
  it('furniture in the swing of the door, or tall furniture in front of a window, is flagged', () => {
    const { project, plan } = room();
    addObject(plan, def('sofa'), 350, 440); // in front of the door inside
    expect(texts(project, plan).some((t) => /blocks the door/.test(t))).toBe(true);
    const { project: p2, plan: pl2 } = room();
    addObject(pl2, def('wardrobe'), 350, 130); // against the window wall, covering the window
    expect(texts(p2, pl2).some((t) => /window/.test(t))).toBe(true);
  });
  it('a wall cabinet above a counter shares its place; a sofa in front of a radiator does not', () => {
    const { project, plan } = room();
    addObject(plan, def('base-cabinet'), 200, 130);
    addObject(plan, def('wall-cabinet'), 200, 118);
    expect(texts(project, plan).filter((t) => /same place/.test(t))).toEqual([]);
    const { project: p2, plan: pl2 } = room();
    addObject(pl2, def('hvac-radiator'), 200, 108);
    addObject(pl2, def('sofa'), 200, 140);
    expect(texts(p2, pl2).some((t) => /same place/.test(t))).toBe(true);
  });
});
