import { describe, expect, it } from 'vitest';
import { addFloorPoint, addPointToCircuit, createFloorPlan, startFloorCircuit } from './floor';
import { lightsOfSwitch, lightWatts } from './lights';
import { addWall } from './walls';
import { addObject, builtinFurniture, resolveFurniture } from './furniture';
import './furnitureLibrary';
import { allLightIds, lampObjects } from './lights';
import { createProject } from './project';

describe('light switches', () => {
  const rooms = () => {
    const plan = createFloorPlan('F');
    plan.pxPerM = 100;
    // two rooms side by side
    for (const [a, b, c, d] of [[0, 0, 400, 0], [400, 0, 800, 0], [800, 0, 800, 400], [800, 400, 400, 400], [400, 400, 0, 400], [0, 400, 0, 0], [400, 0, 400, 400]]) addWall(plan, a, b, c, d);
    return plan;
  };

  it('a switch controls the lights of its room', () => {
    const plan = rooms();
    const l1 = addFloorPoint(plan, 'light', 100, 200);
    const l2 = addFloorPoint(plan, 'light', 300, 200);
    const other = addFloorPoint(plan, 'light', 600, 200);
    const sw = addFloorPoint(plan, 'switch', 392, 100); // on the face of the middle wall, the left room's side
    expect(lightsOfSwitch(plan, sw).map((p) => p.id).sort()).toEqual([l1.id, l2.id].sort());
    expect(lightsOfSwitch(plan, sw).some((p) => p.id === other.id)).toBe(false);
  });

  it('and the lights of the lighting circuit it is wired to', () => {
    const plan = rooms();
    const a = addFloorPoint(plan, 'light', 100, 200);
    const b = addFloorPoint(plan, 'light', 600, 200); // in the other room
    const sw = addFloorPoint(plan, 'switch', 392, 100);
    const c = startFloorCircuit(plan, a.id, true);
    if (typeof c === 'string') throw new Error(c);
    addPointToCircuit(plan, c.id, b.id);
    addPointToCircuit(plan, c.id, sw.id);
    expect(lightsOfSwitch(plan, sw).map((p) => p.id).sort()).toEqual([a.id, b.id].sort());
  });

  it('a light has a brightness from its watts and lamps', () => {
    expect(lightWatts({})).toBe(60);
    expect(lightWatts({ watts: 10, count: 6 })).toBe(40);
  });

  it('lamps give light from inside the piece; a ceiling light that has its light as a device does not light twice', () => {
    const def = (id: string) => builtinFurniture().find((d) => d.id === id)!;
    const r = resolveFurniture(def('lamp-floor'));
    expect(r.light?.watts).toBe(40);
    expect(r.light?.y).toBe(1400); // 1600 mm tall, the light in the shade at the top
    const project = createProject('t');
    const plan = rooms();
    project.floorPlans.push(plan);
    const floor = addObject(plan, def('lamp-floor'), 100, 100);
    const ceiling = addObject(plan, def('ceiling-light'), 300, 200);
    expect(lampObjects(project, plan).map((o) => o.id).sort()).toEqual([floor.id, ceiling.id].sort());
    const p = addFloorPoint(plan, 'light', 300, 200);
    p.source = { object: ceiling.id, need: 'ceiling-point' };
    expect(lampObjects(project, plan).map((o) => o.id)).toEqual([floor.id]);
    expect(allLightIds(project, plan).sort()).toEqual([floor.id, p.id].sort());
  });
});
