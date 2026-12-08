import { describe, expect, it } from 'vitest';
import { addObject, builtinFurniture, snapObjectToWall } from './furniture';
import './furnitureLibrary';
import { createFloorPlan } from './floor';
import { createProject, parseProject, serializeProject } from './project';
import { placeDevices } from './placement';
import { addWall } from './walls';
import { checklist, reconcile, showsExport, showsTree, STAGE, STAGES, toolInStage, workspaceOf } from './workflow';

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
    project.stage = STAGE.plumbing;
    expect(parseProject(serializeProject(project)).project.stage).toBe(STAGE.plumbing);
    delete project.stage;
    expect(parseProject(serializeProject(project)).project.stage).toBeUndefined();
  });

  it('works out the checklist from the project', () => {
    const { project } = make();
    expect(checklist(project, 1).find((i) => i.text.includes('walls'))!.done).toBe(true);
    expect(checklist(project, STAGE.furniture)[0].done).toBe(true);
    expect(checklist(project, STAGE.connections)[0].done).toBe(false); // nothing connected yet
    expect(checklist(project, STAGE.electrical)[0].done).toBe(true); // the bed has electrical suggestions
    expect(checklist(project, STAGE.plumbing).find((i) => i.text.includes('waste exit'))!.done).toBe(false);
    expect(checklist(project, STAGE.electricalPanel)[0].done).toBe(false);
  });

  it('works the suggestions out again after an edit only while following the workflow', () => {
    const { project, plan } = make();
    const before = structuredClone(project);
    const n = plan.suggestions!.length;
    plan.suggestions = plan.suggestions!.slice(1);
    plan.objects![0].x -= 100;
    expect(reconcile(before, project)).toEqual([]);
    expect(plan.suggestions).toHaveLength(n - 1);
    project.stage = STAGE.plumbing;
    expect(reconcile(before, project)).toEqual([plan.id]);
    expect(plan.suggestions).toHaveLength(n);
  });
});

describe('the stages', () => {
  it('put the plumbing before the electrical, each with its panel after it, and one workspace each', () => {
    expect(STAGES.map((s) => s.name)).toEqual(['Floor plan', 'Roof', 'HVAC', 'Furniture', 'Plumbing devices', 'Plumbing panel', 'Electrical devices', 'Electrical panel', 'Solar', 'Connections', 'Routing', 'Review']);
    expect(workspaceOf(STAGE.plumbing)).toEqual({ view: 'plumbing', plumbMode: 'plan' });
    expect(workspaceOf(STAGE.plumbingPanel)).toEqual({ view: 'plumbing', plumbMode: 'panel' });
    expect(workspaceOf(STAGE.electrical)).toEqual({ view: 'floor' });
    expect(workspaceOf(STAGE.electricalPanel)).toEqual({ view: 'panel' });
    expect(workspaceOf(STAGE.hvac)).toEqual({ view: 'floor' });
  });
});

describe('what a stage shows of the window', () => {
  it('the toolbar tools follow the stage, free editing shows all', () => {
    expect(toolInStage(undefined, 'wall')).toBe(true);
    expect(toolInStage(STAGE.floor, 'wall')).toBe(true);
    expect(toolInStage(STAGE.electrical, 'wall')).toBe(false);
    expect(toolInStage(STAGE.electrical, 'point')).toBe(true);
    expect(toolInStage(STAGE.furniture, 'object')).toBe(true);
    expect(toolInStage(STAGE.connections, 'circuit')).toBe(true);
  });
  it('the project tree, modules and export only where they are used', () => {
    expect(showsTree(STAGE.furniture)).toBe(false);
    expect(showsTree(STAGE.electricalPanel)).toBe(true);
    expect(showsTree(undefined)).toBe(true);
    expect(showsExport(STAGE.review)).toBe(true);
    expect(showsExport(STAGE.routing)).toBe(false);
  });
});
