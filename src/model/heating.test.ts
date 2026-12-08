import { describe, expect, it } from 'vitest';
import { createFloorPlan } from './floor';
import { createProject } from './project';
import { addObject, builtinFurniture } from './furniture';
import './furnitureLibrary';
import { acceptAllSuggestions, KINDS_OF, placeDevices } from './placement';
import { arrangeConnections } from './connections';
import { addPlumbMarker } from './plumbing';
import { createPlumbPanel } from './plumbDevices';
import { autoRoute } from './routing/autoroute';
import { addWall } from './walls';
import { emitterWatts, heatingIssues, radiatorWatts, roomHeat } from './heating';
import { reviewProject } from './review';
import { STAGE } from './stageNo';
import type { FloorPlan, Project } from './types';

const def = (id: string) => builtinFurniture().find((d) => d.id === id)!;

/** Two rooms of 4 x 4 m side by side (100 px per metre), the right one is the boiler room. */
function house(): { project: Project; plan: FloorPlan } {
  const project = createProject('t');
  const plan = createFloorPlan('F');
  plan.pxPerM = 100;
  plan.w = 1000;
  plan.h = 600;
  project.floorPlans.push(plan);
  addWall(plan, 100, 100, 500, 100);
  addWall(plan, 500, 100, 900, 100);
  addWall(plan, 900, 100, 900, 500);
  addWall(plan, 900, 500, 500, 500);
  addWall(plan, 500, 500, 100, 500);
  addWall(plan, 100, 500, 100, 100);
  addWall(plan, 500, 100, 500, 500);
  plan.rooms = [{ id: 'r1', x: 300, y: 300, name: 'Living room' }, { id: 'r2', x: 700, y: 300, name: 'Boiler room' }];
  return { project, plan };
}

describe('radiators and furnaces', () => {
  it('a radiator gives more with more panels, more width and more height', () => {
    expect(radiatorWatts({ width: 1000, height: 600, type: 22 })).toBeCloseTo(1100, 0);
    expect(radiatorWatts({ width: 1000, height: 600, type: 33 })).toBeGreaterThan(radiatorWatts({ width: 1000, height: 600, type: 22 }));
    expect(radiatorWatts({ width: 1000, height: 600, type: 11 })).toBeLessThan(radiatorWatts({ width: 1000, height: 600, type: 22 }));
    expect(radiatorWatts({ width: 800, height: 900, type: 22 })).toBeGreaterThan(radiatorWatts({ width: 800, height: 600, type: 22 }));
  });

  it('radiators on a plan without floor heating are one two-pipe tree, sized by the heat they carry', () => {
    const { project, plan } = house();
    const pp = createPlumbPanel('Heating');
    project.plumbingPanels = [pp];
    addPlumbMarker(plan, pp.id, 880, 480);
    for (const x of [150, 250, 350, 450]) addObject(plan, def('hvac-radiator'), x, 104);
    addObject(plan, def('hvac-furnace-gas'), 800, 400);
    placeDevices(project, plan, { rooms: false, domain: 'hvac' });
    acceptAllSuggestions(project, plan, KINDS_OF.hvac);
    arrangeConnections(project, plan);
    const heat = plan.plumbing!.pipes.filter((p) => p.service === 'heat');
    // 4 radiators + the furnace, flow and return each: ten ends, joined by tees
    expect(heat.length).toBeGreaterThanOrEqual(10);
    expect(heat.filter((p) => p.label === 'Supply').length).toBeGreaterThanOrEqual(5);
    expect(heat.filter((p) => p.label === 'Return').length).toBeGreaterThanOrEqual(5);
    // a trunk takes the heat of everything beyond it: the pipe at the panel is wider than the pipe to one radiator
    const dn = heat.map((p) => p.dn);
    expect(Math.max(...dn)).toBeGreaterThan(Math.min(...dn));
    // flow and return stay apart: no pipe joins a flow to a return
    const nodesOf = (label: string) => new Set(heat.filter((p) => p.label === label).flatMap((p) => [p.a, p.b]).filter((e) => 'node' in e).map((e) => (e as { node: string }).node));
    const [s, r] = [nodesOf('Supply'), nodesOf('Return')];
    expect([...s].filter((n) => r.has(n))).toEqual([]);
    const rep = autoRoute(project, plan, ['heat']);
    expect(rep.failed).toEqual([]);
  });

  it('a room without heating is flagged when the others are heated, and a small radiator is flagged', () => {
    const { project, plan } = house();
    plan.rooms!.push({ id: 'r3', x: 300, y: 300, name: 'Bedroom' });
    addObject(plan, def('hvac-radiator'), 300, 104); // in the left room only
    const issues = heatingIssues(project, plan).map((i) => i.text);
    expect(issues.some((t) => /Boiler room/.test(t))).toBe(false); // not a habitable room
    const rooms = roomHeat(project, plan);
    expect(rooms.find((r) => r.name === 'Boiler room')!.habitable).toBe(false);
    // a single 800 mm radiator for 16 m2 of a standard building is too small
    expect(issues.some((t) => /needs about/.test(t))).toBe(true);
    // a second, bigger one is enough
    addObject(plan, def('hvac-radiator'), 200, 104, { width: 1800, height: 600 });
    expect(heatingIssues(project, plan).some((i) => /needs about/.test(i.text))).toBe(false);
    expect(emitterWatts(project, plan.objects![0])).toBeGreaterThan(800);
  });

  it('a furnace needs a chimney near it, and a chimney must go on up through the floors', () => {
    const { project, plan } = house();
    const f = addObject(plan, def('hvac-furnace-oil'), 800, 400);
    expect(heatingIssues(project, plan).some((i) => /no chimney/.test(i.text))).toBe(true);
    addObject(plan, def('hvac-chimney'), 850, 450);
    expect(heatingIssues(project, plan).some((i) => /no chimney/.test(i.text))).toBe(false);
    void f;
    // with a floor above, the chimney has to go on there
    const up = createFloorPlan('Up');
    up.pxPerM = 100;
    up.elevationMm = 2700;
    project.floorPlans.push(up);
    expect(heatingIssues(project, plan).some((i) => /stops under/.test(i.text))).toBe(true);
    expect(reviewProject(project).some((c) => c.stage === STAGE.hvac && /stops under/.test(c.text))).toBe(true);
    addObject(up, def('hvac-chimney'), 850, 450);
    expect(heatingIssues(project, plan).some((i) => /stops under/.test(i.text))).toBe(false);
  });

  it('a furnace that is too small for the building is flagged', () => {
    const { project, plan } = house();
    addObject(plan, def('hvac-boiler-wall'), 880, 300, { kw: 1 });
    addObject(plan, def('hvac-chimney'), 850, 450);
    project.settings.insulation = 'old';
    expect(heatingIssues(project, plan).some((i) => /the building needs/.test(i.text))).toBe(true);
    project.settings.insulation = 'passive';
    expect(heatingIssues(project, plan).some((i) => /the building needs/.test(i.text))).toBe(false);
  });
});
