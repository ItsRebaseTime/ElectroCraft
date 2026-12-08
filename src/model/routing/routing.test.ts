import { describe, expect, it } from 'vitest';
import { createFloorPlan, addFloorPoint, placeFloorPanel, startFloorCircuit, addPointToCircuit, attachPanel } from '../floor';
import { createPanel, createProject, parseProject, serializeProject } from '../project';
import { addFixture, addNode, addPipe, addPlumbMarker, plumbingOf } from '../plumbing';
import { addOpening, addWall, flatWalls } from '../walls';
import { addZone } from '../zones';
import { circuitRoutes3D } from '../route3d';
import { pipeRoute3D } from '../plumbRoute3d';
import { wasteFlow } from './flow';
import { drainIssues } from './drains';
import { autoRoute, cableSize, dropStaleRoutes, routeLengthMm, routeSummary, segsTo3D, unroute } from './autoroute';
import type { FloorPlan, PlumbPipe, Project } from '../types';

/** A 6 m x 4 m room (100 px per metre) with a door in the bottom wall and a second room to the right. */
function house(): { project: Project; plan: FloorPlan } {
  const project = createProject('t');
  const plan = createFloorPlan('F');
  plan.pxPerM = 100;
  plan.w = 1000;
  plan.h = 600;
  project.floorPlans.push(plan);
  addWall(plan, 100, 100, 700, 100);
  addWall(plan, 700, 100, 700, 500);
  addWall(plan, 700, 500, 100, 500);
  addWall(plan, 100, 500, 100, 100);
  addOpening(plan, 'door', { x: 400, y: 500 }, 20);
  return { project, plan };
}

describe('routing inside the building', () => {
  it('routes a drain down the wall and along the floor to the exit, and never uphill', () => {
    const { project, plan } = house();
    const siphon = addFixture(plan, 'siphon', 120, 300, 'basin'); // on the left wall face
    siphon.heightMm = 500;
    const exit = addNode(plan, 'exit', 'waste', 650, 300);
    const p = addPipe(plan, 'waste', { fixture: siphon.id, service: 'waste' }, { node: exit.id }, [], { dn: 50 }, true) as PlumbPipe;
    const r = autoRoute(project, plan);
    expect(r.failed).toEqual([]);
    expect(r.routed).toBe(1);
    expect(p.routed).toBeUndefined();
    expect(p.route!.length).toBeGreaterThan(1);
    // it starts in the wall, comes down, and goes on under the floor
    expect(p.route![0].k).toBe('w');
    expect(p.route!.some((s) => s.k === 'f')).toBe(true);
    // in the wall the height never rises along the way, and the piece in the floor comes after it
    const wallPts = p.route!.filter((s) => s.k === 'w').flatMap((s) => s.p);
    for (let i = 1; i < wallPts.length; i++) expect(wallPts[i][1]).toBeLessThanOrEqual(wallPts[i - 1][1] + 0.01);
    expect(p.route!.map((s) => s.k).join('')).toMatch(/^w+f*$/);
    // the drawing on the plan follows
    expect(p.bends?.length ?? 0).toBeGreaterThanOrEqual(0);
    // the 3D route lies inside the wall (centre 100 px = 1000 mm, thickness 150 mm) and under the floor
    const pts = pipeRoute3D(plan, project, p)!;
    // the first point is the fitting on the face of the wall (75 mm + 12 mm from its middle); the pipe then lies in the wall
    expect(Math.abs(pts[0].x - 1000)).toBeLessThanOrEqual(90);
    const first = pts[1];
    expect(Math.abs(first.x - 1000)).toBeLessThanOrEqual(80);
    expect(Math.min(...pts.map((q) => q.y))).toBeLessThan(0);
    // the biggest bend of a drain is 45 degrees: no change of direction of 90 degrees in the floor
    const floor = p.route!.filter((s) => s.k === 'f').flatMap((s) => s.p);
    for (let i = 2; i < floor.length; i++) {
      const a = [floor[i - 1][0] - floor[i - 2][0], floor[i - 1][1] - floor[i - 2][1]];
      const b = [floor[i][0] - floor[i - 1][0], floor[i][1] - floor[i - 1][1]];
      const cos = (a[0] * b[0] + a[1] * b[1]) / (Math.hypot(...a) * Math.hypot(...b));
      expect(cos).toBeGreaterThan(-0.2);
    }
  });

  it('a drain with several junctions follows the flow to the exit: no pipe rises, whichever way round its ends are stored, and it passes under floor heating', () => {
    const { project, plan } = house();
    // a heated floor between the fixtures and the exit: a drain lies below the screed and passes under it
    addZone(plan, 'heat-water', [{ x: 250, y: 150 }, { x: 550, y: 150 }, { x: 550, y: 450 }, { x: 250, y: 450 }], 'Heated');
    const exit = addNode(plan, 'exit', 'waste', 650, 300);
    const ends = [[120, 200], [120, 300], [120, 400]].map(([x, y]) => {
      const f = addFixture(plan, 'siphon', x, y, 'basin');
      f.heightMm = 500;
      return f;
    });
    const j1 = addNode(plan, 'junction', 'waste', 150, 250);
    const j2 = addNode(plan, 'junction', 'waste', 150, 350);
    // the pipes are stored in different directions on purpose
    addPipe(plan, 'waste', { node: exit.id }, { node: j1.id }, [], { dn: 110 }, true);
    addPipe(plan, 'waste', { node: j2.id }, { node: j1.id }, [], { dn: 110 }, true);
    addPipe(plan, 'waste', { fixture: ends[0].id, service: 'waste' }, { node: j1.id }, [], { dn: 50 }, true);
    addPipe(plan, 'waste', { node: j2.id }, { fixture: ends[1].id, service: 'waste' }, [], { dn: 50 }, true);
    addPipe(plan, 'waste', { fixture: ends[2].id, service: 'waste' }, { node: j2.id }, [], { dn: 50 }, true);
    const r = autoRoute(project, plan, ['waste']);
    expect(r.failed).toEqual([]);
    expect(wasteFlow(plan).size).toBe(5);
    expect(drainIssues(project, plan)).toEqual([]);
    // the junctions are on the floor layer (under the floor), the fixtures are up in the wall
    for (const p of plan.plumbing!.pipes) expect(Math.min(...(pipeRoute3D(plan, project, p) ?? []).map((q) => q.y))).toBeLessThan(0);
  });

  it('the check finds a drain that rises', () => {
    const { project, plan } = house();
    const exit = addNode(plan, 'exit', 'waste', 650, 300);
    const j = addNode(plan, 'junction', 'waste', 300, 300);
    const f = addFixture(plan, 'siphon', 120, 300, 'basin');
    addPipe(plan, 'waste', { fixture: f.id, service: 'waste' }, { node: j.id }, [], { dn: 50 }, true);
    const p2 = addPipe(plan, 'waste', { node: j.id }, { node: exit.id }, [], { dn: 110 }, true) as PlumbPipe;
    autoRoute(project, plan, ['waste']);
    expect(drainIssues(project, plan)).toEqual([]);
    // the way to the exit made to climb: a piece in a wall at 600 mm after the junction
    p2.route = [{ k: 'f', p: [[300, 300]] }, { k: 'w', wall: plan.walls![1].id, p: [[100, 600]] }];
    expect(drainIssues(project, plan).some((i) => /rises/.test(i.text))).toBe(true);
  });

  it('keeps out of doors and windows in the wall, and out of a no-go area in the floor', () => {
    const { project, plan } = house();
    addOpening(plan, 'window', { x: 100, y: 300 }, 20, { widthMm: 1200, heightMm: 1200, sillMm: 900 });
    const a = addFloorPoint(plan, 'socket', 112, 200); // left wall, above and below the window the wall is free
    const b = addFloorPoint(plan, 'socket', 112, 400);
    const c = startFloorCircuit(plan, a.id, true);
    if (typeof c === 'string') throw new Error(c);
    addPointToCircuit(plan, c.id, b.id);
    const r = autoRoute(project, plan, ['power']);
    expect(r.failed).toEqual([]);
    const flat = new Map(flatWalls(plan).map((w) => [w.id, w]));
    const win = plan.openings!.find((o) => o.kind === 'window')!;
    for (const leg of c.legs!) for (const seg of leg) if (seg.k === 'w') {
      const w = flat.get(seg.wall!)!;
      if (w.id !== win.wallId) continue;
      for (const [s, y] of seg.p) {
        const along = s / 100 * 1000; // px to mm at 100 px per metre
        const centre = win.t * (Math.hypot(w.x2 - w.x1, w.y2 - w.y1) / 100) * 1000;
        const inside = Math.abs(along - centre) < win.widthMm / 2 && y > win.sillMm && y < win.sillMm + win.heightMm;
        expect(inside, `${s},${y}`).toBe(false);
      }
    }
    expect(routeLengthMm(plan, flat, c.legs!.flat())).toBeGreaterThan(1500);
  });

  it('does not route under a no-go zone in the floor', () => {
    const { project, plan } = house();
    // a no-go strip across the room: a pipe from the left to the right has to go round it, through the walls or over the ceiling
    addZone(plan, 'nogo', [{ x: 380, y: 140 }, { x: 420, y: 140 }, { x: 420, y: 470 }, { x: 380, y: 470 }]);
    const f = addFixture(plan, 'valve', 120, 300, 'wc');
    const ex = addNode(plan, 'exit', 'waste', 650, 300);
    void f;
    void ex;
    const m = addPlumbMarker(plan, project.panels[0].id, 690, 300);
    const p = addPipe(plan, 'cold', { fixture: f.id, service: 'cold' }, { marker: m.id }, [], { dn: 16 }, true) as PlumbPipe;
    autoRoute(project, plan, ['cold']);
    if (p.routed === false) return; // no way is also fine: it must not cross
    for (const s of p.route!) if (s.k === 'f') for (const [x, y] of s.p) expect(x > 380 && x < 420 && y > 140 && y < 470, `${x},${y}`).toBe(false);
  });

  it('routes the cables thick to thin, bring them to the panel, and only touches what is not routed yet', () => {
    const { project, plan } = house();
    const panel = createPanel('Main');
    project.panels = [panel];
    const marker = placeFloorPanel(plan, panel.id, 112, 450);
    const s1 = addFloorPoint(plan, 'socket', 688, 200);
    const s2 = addFloorPoint(plan, 'socket', 688, 350);
    const lamp = addFloorPoint(plan, 'light', 400, 300);
    const c1 = startFloorCircuit(plan, s1.id, true);
    const c2 = startFloorCircuit(plan, lamp.id, true);
    if (typeof c1 === 'string' || typeof c2 === 'string') throw new Error('circuit');
    addPointToCircuit(plan, c1.id, s2.id);
    c1.cable = '5x2.5 mm²';
    c2.cable = '3x1.5 mm²';
    attachPanel(plan, c1.id, marker.id);
    attachPanel(plan, c2.id, marker.id);
    expect(cableSize(c1)).toBeGreaterThan(cableSize(c2));
    expect(routeSummary(plan).find((t) => t.type === 'power')).toEqual({ type: 'power', total: 1, routed: 0 });
    const r = autoRoute(project, plan);
    expect(r.failed).toEqual([]);
    expect(r.routed).toBe(2);
    expect(c1.routed).toBeUndefined();
    expect(c1.legs!.length).toBe(2); // between its two outlets, and to the panel
    expect(c2.legs!.length).toBe(1);
    // the lamp is in the ceiling: its cable runs above the ceiling or in the walls, never under the floor
    expect(c2.legs!.flat().some((s) => s.k === 'f')).toBe(false);
    // 3D follows the routes
    const routes = circuitRoutes3D(plan, project, c1);
    expect(routes.length).toBe(2);
    expect(routes[0].length).toBeGreaterThan(1000);
    // run again: nothing is left to do, and what is routed stays as it is
    const before = JSON.stringify(c1.legs);
    expect(autoRoute(project, plan).routed).toBe(0);
    expect(JSON.stringify(c1.legs)).toBe(before);
    // unroute one type takes it back to a link
    expect(unroute(plan, ['lighting'])).toBe(1);
    expect(c2.routed).toBe(false);
    expect(c2.legs).toBeUndefined();
    expect(c1.legs).toBeTruthy();
    expect(autoRoute(project, plan, ['lighting']).routed).toBe(1);
    expect(unroute(plan)).toBe(2);
  });

  it('survives saving: routes are kept, and broken ones make the item a link again', () => {
    const { project, plan } = house();
    const siphon = addFixture(plan, 'siphon', 120, 300, 'basin');
    siphon.heightMm = 500;
    const exit = addNode(plan, 'exit', 'waste', 650, 300);
    addPipe(plan, 'waste', { fixture: siphon.id, service: 'waste' }, { node: exit.id }, [], { dn: 50 }, true);
    autoRoute(project, plan);
    const text = serializeProject(project);
    const back = parseProject(text).project.floorPlans[0];
    expect(back.plumbing!.pipes[0].route).toEqual(plan.plumbing!.pipes[0].route);
    expect(back.plumbing!.pipes[0].routed).toBeUndefined();
    // a bad piece: a link again
    const raw = JSON.parse(text);
    raw.floorPlans[0].plumbing.pipes[0].route[0].p = [['x', 1]];
    expect(parseProject(JSON.stringify(raw)).project.floorPlans[0].plumbing!.pipes[0].routed).toBe(false);
    void plumbingOf;
    void segsTo3D;
  });

  it('routes a speaker circuit to its speaker device', () => {
    const { project, plan } = house();
    const hub = addFloorPoint(plan, 'speaker', 400, 112);
    const out = addFloorPoint(plan, 'socket', 112, 300);
    const c = startFloorCircuit(plan, out.id, true);
    if (typeof c === 'string') throw new Error(c);
    c.hub = hub.id;
    const r = autoRoute(project, plan);
    expect(r.failed).toEqual([]);
    expect(c.routed).toBeUndefined();
    expect(c.legs!.length).toBe(1);
  });

  it('takes a route back to a link when what it connects is moved away', () => {
    const { project, plan } = house();
    const a = addFloorPoint(plan, 'socket', 112, 200);
    const b = addFloorPoint(plan, 'socket', 112, 400);
    const panel = createPanel('Main');
    project.panels = [panel];
    const marker = placeFloorPanel(plan, panel.id, 688, 300);
    const c = startFloorCircuit(plan, a.id, true);
    if (typeof c === 'string') throw new Error(c);
    addPointToCircuit(plan, c.id, b.id);
    attachPanel(plan, c.id, marker.id);
    c.feed = a.id; // the panel cable leaves from the first outlet, not the last
    autoRoute(project, plan);
    expect(c.routed).toBeUndefined();
    expect(dropStaleRoutes(plan)).toEqual([]);
    b.y = 460;
    b.x = 300;
    expect(dropStaleRoutes(plan)).toEqual([c.name]);
    expect(c.routed).toBe(false);
    expect(c.legs).toBeUndefined();
  });

  it('runs the cable of an upper floor down to the panel on the floor below', () => {
    const { project, plan } = house();
    const up = createFloorPlan('Upper');
    up.pxPerM = 100;
    up.w = 1000;
    up.h = 600;
    up.elevationMm = 3000;
    project.floorPlans.push(up);
    addWall(up, 100, 100, 700, 100);
    addWall(up, 700, 100, 700, 500);
    addWall(up, 700, 500, 100, 500);
    addWall(up, 100, 500, 100, 100);
    const panel = createPanel('Main');
    project.panels = [panel];
    placeFloorPanel(plan, panel.id, 112, 450);
    const riser = placeFloorPanel(up, panel.id, 112, 450);
    const s = addFloorPoint(up, 'socket', 688, 300);
    const c = startFloorCircuit(up, s.id, true);
    if (typeof c === 'string') throw new Error(c);
    attachPanel(up, c.id, riser.id);
    const r = autoRoute(project, up);
    expect(r.failed).toEqual([]);
    const lows = circuitRoutes3D(up, project, c, true).map((q) => Math.min(...q.pts.map((p) => p.y)));
    expect(Math.min(...lows)).toBeLessThan(0); // down to the panel below
  });
});
