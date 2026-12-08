import { STAGE } from './stageNo';
import { describe, expect, it } from 'vitest';
import { createFloorPlan, addFloorPoint } from './floor';
import { createProject } from './project';
import { partsCsv, partsList, reviewPlan } from './review';

describe('review', () => {
  it('lists what is open and the parts', () => {
    const project = createProject('t');
    const plan = createFloorPlan('Ground floor');
    project.floorPlans = [plan];
    expect(reviewPlan(project, plan).some((c) => c.stage === STAGE.floor)).toBe(true);
    addFloorPoint(plan, 'socket', 10, 10);
    const checks = reviewPlan(project, plan);
    expect(checks.some((c) => c.stage === STAGE.connections && c.select?.kind === 'point')).toBe(true);
    const rows = partsList(project);
    expect(rows.find((r) => r.section === 'Outlets')?.qty).toBe(1);
    expect(partsCsv(rows).split('\n')[0]).toBe('Section,Item,Quantity,Unit,Floor');
  });
});
