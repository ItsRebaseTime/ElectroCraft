// One panel for a whole building: the markers of the panel on the upper floors are risers, their cables run on to the panel.
import { readFileSync } from 'node:fs';
import { describe, expect, it } from 'vitest';
import { mainMarkerOf } from './floor';
import { parseProject } from './project';
import { riserMetres, circuitRoutes3D } from './route3d';

const house = () => parseProject(readFileSync('src/assets/examples/house-floorplan.ec', 'utf8')).project;

describe('risers', () => {
  it('the marker on the lowest floor is the panel, the others are risers', () => {
    const p = house();
    const [ground, first] = [...p.floorPlans].sort((a, b) => (a.elevationMm ?? 0) - (b.elevationMm ?? 0));
    const shared = first.panels.find((m) => ground.panels.some((g) => g.panelId === m.panelId))!;
    expect(shared).toBeTruthy();
    expect(mainMarkerOf(p.floorPlans, first, shared)?.plan.id).toBe(ground.id);
    expect(mainMarkerOf(p.floorPlans, ground, ground.panels.find((g) => g.panelId === shared.panelId)!)).toBeNull();
  });

  it('cables of the upper floor run down to the panel: at least the height between the floors', () => {
    const p = house();
    const first = p.floorPlans.find((f) => (f.elevationMm ?? 0) > 0)!;
    const c = first.circuits.find((k) => first.panels.some((m) => m.id === k.panel))!;
    const metres = riserMetres(first, p, c);
    expect(metres).toBeGreaterThan(1.5);
    const lows = circuitRoutes3D(first, p, c, true).map((r) => Math.min(...r.pts.map((q) => q.y)));
    expect(Math.min(...lows)).toBeLessThan(0); // below the floor of this plan: it goes down to the floor below
  });
});
