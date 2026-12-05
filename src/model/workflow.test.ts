import { describe, expect, it } from 'vitest';
import { addObject, builtinFurniture, snapObjectToWall } from './furniture';
import './furnitureLibrary';
import { createFloorPlan } from './floor';
import { createProject, parseProject, serializeProject } from './project';
import { placeDevices } from './placement';
import { addWall } from './walls';
import { checklist, reconcile } from './workflow';

const bedDef = () => builtinFurniture().find((d) => d.id === 'bed')!;

describe('workflow', () => {
  const make = () => {
    const project = createProject('t');
    const plan = createFloorPlan('F');
    plan.pxPerM = 100;
    project.floorPlans.push(plan);
    addWall(plan, 0, 0, 500, 0);
    addWall(plan, 500, 0, 500, 400);
    addWall(plan, 500, 400, 0, 400);
    addWall(plan, 0, 400, 0, 0);
    const bed = addObject(plan, bedDef(), 250, 60);
    const sn = snapObjectToWall(plan, 2000 / 10, { x: 250, y: 60 }, 40);
    if (sn) Object.assign(bed, { x: sn.x, y: sn.y, rot: sn.rot, attach: { wall: sn.wall, side: sn.side } });
    placeDevices(project, plan, { rooms: true });
    return { project, plan };
  };

  it('keeps the stage in the file', () => {
    const { project } = make();
    project.stage = 4;
    expect(parseProject(serializeProject(project)).project.stage).toBe(4);
    delete project.stage;
    expect(parseProject(serializeProject(project)).project.stage).toBeUndefined();
  });

  it('works out the checklist from the project', () => {
    const { project } = make();
    expect(checklist(project, 1).find((i) => i.text.includes('walls'))!.done).toBe(true);
    expect(checklist(project, 2)[0].done).toBe(true);
    expect(checklist(project, 5)[0].done).toBe(false);
  });

  it('works the suggestions out again after an edit only while following the workflow', () => {
    const { project, plan } = make();
    const before = structuredClone(project);
    const n = plan.suggestions!.length;
    plan.suggestions = plan.suggestions!.slice(1);
    plan.objects![0].x -= 100;
    expect(reconcile(before, project)).toEqual([]);
    expect(plan.suggestions).toHaveLength(n - 1);
    project.stage = 3;
    expect(reconcile(before, project)).toEqual([plan.id]);
    expect(plan.suggestions).toHaveLength(n);
  });
});
