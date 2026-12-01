import { describe, expect, it } from 'vitest';
import { addFloorPoint, addPointToCircuit, attachPanel, createFloorPlan, markerPort, placeFloorPanel, startFloorCircuit } from './floor';
import { createPanel, createProject } from './project';
import { CLEARANCE, circuitMetres3D, circuitRoutes3D, faceFrame, faceObstacles, nearestFace, pointHeightMm, routeCable3D, routeInFace, trunkHeight, type Vec3 } from './route3d';
import type { FloorPlan, Project } from './types';
import { addOpening, addWall } from './walls';

/** 100 px per metre; a 6 m wall along the top (y = 0), 2.5 m high, 150 mm thick. */
function wallPlan(): FloorPlan {
  const p = createFloorPlan('t');
  p.pxPerM = 100;
  addWall(p, 0, 0, 600, 0);
  return p;
}
const empty: Pick<Project, 'panels'> = { panels: [] };

/** Does a polyline of a face (s, y) enter a rectangle? */
const enters = (pts: { s: number; y: number }[], r: { s0: number; s1: number; y0: number; y1: number }) => {
  for (let i = 1; i < pts.length; i++) {
    const [a, b] = [pts[i - 1], pts[i]];
    for (let t = 0; t <= 1; t += 0.01) {
      const s = a.s + (b.s - a.s) * t;
      const y = a.y + (b.y - a.y) * t;
      if (s > r.s0 + 0.5 && s < r.s1 - 0.5 && y > r.y0 + 0.5 && y < r.y1 - 0.5) return true;
    }
  }
  return false;
};

describe('routeInFace', () => {
  it('goes straight when nothing is in the way, with no bends', () => {
    const r = routeInFace(6000, 0, 2500, [], { s: 500, y: 300 }, { s: 5000, y: 300 })!;
    expect(r).toEqual([{ s: 500, y: 300 }, { s: 5000, y: 300 }]);
  });

  it('goes over a door: up, across above the lintel, down - and never through it', () => {
    const door = { s0: 2500, s1: 3500, y0: -1e6, y1: 2180 };
    const r = routeInFace(6000, 0, 2500, [door], { s: 1000, y: 300 }, { s: 5000, y: 300 })!;
    expect(enters(r, door)).toBe(false);
    expect(Math.max(...r.map((p) => p.y))).toBeGreaterThanOrEqual(2180);
    // the fewest bends: up at the start, across above the lintel, down at the end (two corners, not four)
    expect(r).toEqual([{ s: 1000, y: 300 }, { s: 1000, y: 2180 }, { s: 5000, y: 2180 }, { s: 5000, y: 300 }]);
  });

  it('goes under a window when it can, and takes the shorter way', () => {
    const win = { s0: 2000, s1: 3200, y0: 820, y1: 2180 };
    const low = routeInFace(6000, 0, 2500, [win], { s: 500, y: 300 }, { s: 5000, y: 300 })!;
    expect(low).toEqual([{ s: 500, y: 300 }, { s: 5000, y: 300 }]); // below the sill: straight
    const high = routeInFace(6000, 0, 2500, [win], { s: 500, y: 1500 }, { s: 5000, y: 1500 })!;
    expect(enters(high, win)).toBe(false);
    // from 1500 the way down under the sill is shorter than over the top: it runs along the keep-out edge below the sill
    expect(Math.min(...high.map((p) => p.y))).toBeLessThanOrEqual(820);
    expect(Math.max(...high.map((p) => p.y))).toBeLessThan(2180);
  });

  it('refuses a start inside a keep-out area and a wall with no way round', () => {
    const wall = { s0: 2000, s1: 2200, y0: -1e6, y1: 1e6 };
    expect(routeInFace(6000, 0, 2500, [wall], { s: 500, y: 300 }, { s: 5000, y: 300 })).toBeNull();
    expect(routeInFace(6000, 0, 2500, [{ s0: 400, s1: 600, y0: 200, y1: 400 }], { s: 500, y: 300 }, { s: 5000, y: 300 })).toBeNull();
  });
});

describe('faces', () => {
  it('puts a point on the face of the wall it is nearest to, and says which side', () => {
    const p = wallPlan();
    const above = nearestFace(p, { x: 1000, z: -100 }, 250)!;
    const below = nearestFace(p, { x: 1000, z: 100 }, 250)!;
    expect(above.face.side).not.toBe(below.face.side);
    expect(above.s).toBeCloseTo(1000, 6);
    expect(nearestFace(p, { x: 1000, z: 900 }, 250)).toBeNull();
    const f = faceFrame(p, p.walls![0], below.face.side);
    expect(Math.abs(faceFrame(p, p.walls![0], 1).n.z)).toBe(1);
    expect(f.off).toBe(75 + CLEARANCE);
  });

  it('door and window keep-out areas have a margin, and a door reaches the floor', () => {
    const p = wallPlan();
    addOpening(p, 'door', { x: 300, y: 0 }, 10);
    const [r] = faceObstacles(p, p.walls![0]);
    expect(r.s0).toBe(3000 - 450 - 80);
    expect(r.y0).toBeLessThan(0);
    expect(r.y1).toBe(2100 + 80);
  });
});

describe('a cable in 3D', () => {
  it('climbs the wall from an outlet at its height to the run and back down', () => {
    const p = wallPlan();
    const a = addFloorPoint(p, 'socket', 100, 5); // 300 mm
    const b = addFloorPoint(p, 'light', 500, 5); // ceiling
    expect(pointHeightMm(p, a)).toBe(300);
    expect(pointHeightMm(p, b)).toBe(2500);
    const r = routeCable3D(p, empty, [{ x: 100, y: 5 }, { x: 500, y: 5 }], { trunkY: 2400 });
    expect(r.pts[0].y).toBe(300);
    expect(r.pts.at(-1)!.y).toBe(2500);
    expect(Math.max(...r.pts.map((q) => q.y))).toBe(2500);
    expect(r.pts.some((q) => q.y === 2400)).toBe(true);
    // 4 m along, ~2.1 m up, ~0.1 m more for the end
    expect(r.length).toBeGreaterThan(4000 + 2100 - 1);
    expect(r.crossings).toBe(0);
    // everything lies on the face of the wall
    const off = new Set(r.pts.map((q) => Math.round(Math.abs(q.z))));
    expect(off.size).toBe(1);
  });

  it('goes around a door on the way between two sockets on the same wall', () => {
    const p = wallPlan();
    addFloorPoint(p, 'socket', 100, 5);
    addFloorPoint(p, 'socket', 500, 5);
    addOpening(p, 'door', { x: 300, y: 0 }, 10);
    const r = routeCable3D(p, empty, [{ x: 100, y: 5 }, { x: 500, y: 5 }], { trunkY: 300 });
    // between the sides of the door opening (2550 to 3450 mm) the cable is above the lintel (2100 mm)
    let samples = 0;
    for (let i = 1; i < r.pts.length; i++) {
      for (let t = 0; t <= 1; t += 0.01) {
        const x = r.pts[i - 1].x + (r.pts[i].x - r.pts[i - 1].x) * t;
        const y = r.pts[i - 1].y + (r.pts[i].y - r.pts[i - 1].y) * t;
        if (x > 2600 && x < 3400) {
          samples++;
          expect(y).toBeGreaterThanOrEqual(2100);
        }
      }
    }
    expect(samples).toBeGreaterThan(10);
    expect(r.length).toBeGreaterThan(4000 + 2 * 1800 - 1);
  });

  it('a cable from a wall to a panel in another room crosses the wall between, and it is counted', () => {
    const p = wallPlan();
    addWall(p, 300, -300, 300, 300);
    const project = createProject();
    const panel = createPanel('DB');
    project.panels.push(panel);
    const m = placeFloorPanel(p, panel.id, 450, 100);
    addFloorPoint(p, 'socket', 100, 100);
    const r = routeCable3D(p, project, [{ x: 100, y: 100 }, markerPort(p, m, 'top')], { trunkY: 300 });
    expect(r.crossings).toBe(1);
    // the cable ends at the top of the enclosure of the panel (its top connection point)
    expect(r.pts.at(-1)!.y).toBeGreaterThan(1000);
  });

  it('the cables of a whole circuit: run at the outlets height, longer than the flat run, deterministic', () => {
    const p = wallPlan();
    const project = createProject();
    const panel = createPanel('DB');
    project.panels.push(panel);
    const m = placeFloorPanel(p, panel.id, 550, 5);
    const a = addFloorPoint(p, 'socket', 100, 5);
    const b = addFloorPoint(p, 'socket', 300, 5);
    const c = startFloorCircuit(p, a.id);
    if (typeof c === 'string') throw new Error(c);
    expect(addPointToCircuit(p, c.id, b.id)).toBeNull();
    attachPanel(p, c.id, m.id);
    expect(trunkHeight(p, c)).toBe(300);
    const routes = circuitRoutes3D(p, project, c);
    expect(routes.length).toBeGreaterThan(0);
    const again = circuitRoutes3D(p, project, c);
    expect(again).toEqual(routes);
    expect(circuitMetres3D(p, project, c)).toBeGreaterThan(4.5);
  });

  it('a layer with a height sets the run of the cable', () => {
    const p = wallPlan();
    const a = addFloorPoint(p, 'socket', 100, 5);
    const c = startFloorCircuit(p, a.id);
    if (typeof c === 'string') throw new Error(c);
    c.layer = 'ceiling';
    expect(trunkHeight(p, c)).toBe(2400); // the ceiling layer at 2500, one hundred below
    p.layers.find((l) => l.id === 'ceiling')!.elevationMm = 2000;
    expect(trunkHeight(p, c)).toBe(2000);
  });

  it('outlets that are not near a wall get a free drop', () => {
    const p = wallPlan();
    addFloorPoint(p, 'socket', 300, 400);
    const r = routeCable3D(p, empty, [{ x: 300, y: 400 }, { x: 400, y: 400 }], { trunkY: 2000 });
    const xs = new Set<number>(r.pts.map((q: Vec3) => Math.round(q.x)));
    expect(xs.has(3000)).toBe(true);
    expect(r.pts[0]).toMatchObject({ x: 3000, y: 300, z: 4000 });
  });
});

describe('cables do not float', () => {
  it('a run across a room lies on the floor or the ceiling, not in the air', () => {
    const plan = createFloorPlan('P');
    plan.pxPerM = 50;
    addWall(plan, 0, 0, 200, 0);
    addWall(plan, 200, 0, 200, 150);
    addWall(plan, 200, 150, 0, 150);
    addWall(plan, 0, 150, 0, 0);
    // an island of two outlets in the middle of the room, 2 m apart, far from every wall
    const a = addFloorPoint(plan, 'socket', 70, 75, 1);
    const b = addFloorPoint(plan, 'socket', 130, 75, 1);
    const r = routeCable3D(plan, { panels: [] }, [{ x: a.x, y: a.y }, { x: b.x, y: b.y }], { trunkY: 300 });
    // every segment that moves horizontally is at the floor (or the ceiling)
    for (let i = 1; i < r.pts.length; i++) {
      const p = r.pts[i - 1];
      const q = r.pts[i];
      if (Math.hypot(q.x - p.x, q.z - p.z) > 1) expect(Math.min(p.y, q.y) <= CLEARANCE + 0.5 || Math.max(p.y, q.y) >= 2500 - CLEARANCE - 0.5).toBe(true);
    }
  });
});
