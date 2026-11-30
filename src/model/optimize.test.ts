import { describe, expect, it } from 'vitest';
import { addFloorPoint, addPointToCircuit, attachPanel, createFloorPlan, placeFloorPanel, startFloorCircuit } from './floor';
import { optimizeCircuit, optimizePlan, circuitCost } from './optimize';
import { createPanel, createProject } from './project';
import { circuitPaths } from './floor';
import { addOpening, addWall } from './walls';
import type { FloorPlan, Project } from './types';

function setup() {
  const project: Project = createProject();
  project.panels = [createPanel('DB')];
  const plan = createFloorPlan('t');
  plan.pxPerM = 100;
  project.floorPlans = [plan];
  return { project, plan };
}
function chain(plan: FloorPlan, project: Project, pts: [number, number][], panelAt: [number, number]) {
  const ids = pts.map(([x, y]) => addFloorPoint(plan, 'socket', x, y).id);
  const m = placeFloorPanel(plan, project.panels[0].id, panelAt[0], panelAt[1]);
  const c = startFloorCircuit(plan, ids[0]);
  if (typeof c === 'string') throw new Error(c);
  for (const id of ids.slice(1)) addPointToCircuit(plan, c.id, id);
  attachPanel(plan, c.id, m.id);
  return c;
}

describe('optimize', () => {
  it('joins the panel cable at the outlet that makes the chain shortest, keeping the chain', () => {
    const { project, plan } = setup();
    // the panel is next to the first outlet, but the cable ends at the last one
    const c = chain(plan, project, [[100, 100], [300, 100], [500, 100], [700, 100]], [90, 110]);
    const order = c.nodes.map((n) => ('point' in n ? n.point : ''));
    const r = optimizeCircuit(plan, project, c);
    expect(r.changed).toBe(true);
    expect(r.after).toBeLessThan(r.before - 1000);
    expect(c.nodes.filter((n) => 'point' in n).map((n) => ('point' in n ? n.point : ''))).toEqual(order);
    expect(c.feed).toBe(order[0]);
  });

  it('is never worse, and a second run changes nothing', () => {
    const { project, plan } = setup();
    const c = chain(plan, project, [[100, 100], [300, 250], [500, 100]], [600, 300]);
    const a = optimizeCircuit(plan, project, c);
    expect(a.after).toBeLessThanOrEqual(a.before + 0.5);
    const cost = circuitCost(plan, project, c);
    const b = optimizeCircuit(plan, project, c);
    expect(circuitCost(plan, project, c)).toBeLessThanOrEqual(cost + 0.5);
    expect(b.after).toBeLessThanOrEqual(b.before + 0.5);
  });

  it('puts the bends of a cable round a door in the plan, so it does not cross the wall inside it', () => {
    const { project, plan } = setup();
    addWall(plan, 0, 300, 800, 300);
    addOpening(plan, 'door', { x: 300, y: 300 }, 20);
    const c = chain(plan, project, [[300, 100]], [300, 500]);
    optimizeCircuit(plan, project, c);
    const w = plan.walls![0];
    const L = 800;
    const open = plan.openings![0];
    const lo = open.t * L - open.widthMm / 20 - 5;
    const hi = open.t * L + open.widthMm / 20 + 5;
    for (const path of circuitPaths(plan, c)) {
      for (let i = 1; i < path.length; i++) {
        const [a, b] = [path[i - 1], path[i]];
        if ((a.y - w.y1) * (b.y - w.y1) < 0) {
          const t = (w.y1 - a.y) / (b.y - a.y);
          const x = a.x + (b.x - a.x) * t;
          expect(x < lo || x > hi).toBe(true);
        }
      }
    }
  });

  it('optimizes every circuit of a plan and reports the saving', () => {
    const { project, plan } = setup();
    chain(plan, project, [[100, 100], [300, 100], [500, 100]], [90, 110]);
    const r = optimizePlan(plan, project);
    expect(r.circuits).toBe(1);
    expect(r.savedM).toBeGreaterThan(0.5);
  });
});
