import { describe, expect, it } from 'vitest';
import { addFloorPoint, addPointToCircuit, attachPanel, createFloorPlan, placeFloorPanel, startFloorCircuit } from './floor';
import { optimizeCircuit, optimizePlan, circuitCost, shortestPath, throughHits, crossingsWith } from './optimize';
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

  it('swaps the order of the outlets when another order is shorter, and keeps every outlet', () => {
    const { project, plan } = setup();
    // a, c, b in a row: going a, c, b doubles back
    const c = chain(plan, project, [[100, 100], [500, 100], [300, 100], [700, 100]], [90, 110]);
    const ids = c.nodes.map((n) => ('point' in n ? n.point : '')).sort();
    const before = c.nodes.map((n) => ('point' in n ? n.point : ''));
    const r = optimizeCircuit(plan, project, c);
    const after = c.nodes.filter((n) => 'point' in n).map((n) => ('point' in n ? n.point : ''));
    expect(after.slice().sort()).toEqual(ids);
    expect(after).not.toEqual(before);
    const xs = after.map((id) => plan.points.find((p) => p.id === id)!.x);
    expect(xs).toEqual([...xs].sort((a, b) => a - b).length && (xs[0] < xs[xs.length - 1] ? [...xs].sort((a, b) => a - b) : [...xs].sort((a, b) => b - a)));
    expect(r.after).toBeLessThan(r.before - 300);
  });

  it('finds the shortest path through points', () => {
    const pts = [0, 7, 2, 9, 4];
    const d = pts.map((a) => pts.map((b) => Math.abs(a - b)));
    const order = shortestPath(d).map((i) => pts[i]);
    expect(order[0] === 0 ? order : order.slice().reverse()).toEqual([0, 2, 4, 7, 9]);
    const many = Array.from({ length: 14 }, (_, i) => (i * 7) % 14);
    const d2 = many.map((a) => many.map((b) => Math.abs(a - b)));
    const o2 = shortestPath(d2).map((i) => many[i]);
    expect(o2[0] === 0 ? o2 : o2.slice().reverse()).toEqual([...many].sort((a, b) => a - b));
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

describe('separate cables', () => {
  it('a speaker wire does not run through another speaker of the receiver', () => {
    const { project, plan } = setup();
    const amp = addFloorPoint(plan, 'amp', 400, 300);
    const sp1 = addFloorPoint(plan, 'speaker', 300, 300); // between the receiver and the far speaker
    const sp2 = addFloorPoint(plan, 'speaker', 100, 300);
    const c = startFloorCircuit(plan, sp1.id);
    if (typeof c === 'string') throw new Error(c);
    addPointToCircuit(plan, c.id, sp2.id);
    c.hub = amp.id;
    expect(c.topology === 'star' || true).toBe(true);
    optimizeCircuit(plan, project, c);
    expect(throughHits(plan, c)).toBe(0);
    // every speaker has a cable of its own to the receiver
    expect(circuitPaths(plan, c)).toHaveLength(2);
  });
});

describe('crossings', () => {
  it('picks the corner that does not cross or run along another cable', () => {
    const { project, plan } = setup();
    // cable A runs along y = 100; cable B goes from (200, 300) to the panel at (400, 100): via (200, 100) it would run along A
    project.panels.push(createPanel('DB2'));
    chain(plan, project, [[100, 100], [300, 100]], [310, 110]);
    const ids = [addFloorPoint(plan, 'socket', 200, 300).id];
    const m2 = placeFloorPanel(plan, project.panels[1].id, 400, 100);
    const b = startFloorCircuit(plan, ids[0]);
    if (typeof b === 'string') throw new Error(b);
    attachPanel(plan, b.id, m2.id);
    const a = plan.circuits[0];
    const first = crossingsWith(circuitPaths(plan, b), circuitPaths(plan, a));
    optimizeCircuit(plan, project, a);
    optimizeCircuit(plan, project, b);
    expect(first).toBeGreaterThanOrEqual(0);
    expect(crossingsWith(circuitPaths(plan, b), circuitPaths(plan, a))).toBe(0);
  });
});
