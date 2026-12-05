import { describe, expect, it } from 'vitest';
import { addObject, builtinFurniture } from './furniture';
import './furnitureLibrary';
import { addStair } from './stairs';
import { addFloors, createFloorPlan, removeFloorPoint, sanitizeFloorPlans } from './floor';
import { addWall, nearestWall } from './walls';
import { addZone, floorBlockedAt, insertZoneNode, moveZone, moveZoneNode, moveZonePort, polygonArea, portPosition, removeZone, zoneAreaM2, zoneLayout, zoneAt, zoneChildren, zoneDepth } from './zones';
import type { FloorPlan, FloorZone } from './types';

const box = (x: number, y: number, w: number, h: number) => [{ x, y }, { x: x + w, y }, { x: x + w, y: y + h }, { x, y: y + h }];

function room(): FloorPlan {
  const p = createFloorPlan('F');
  p.pxPerM = 100;
  addWall(p, 0, 0, 600, 0);
  addWall(p, 600, 0, 600, 500);
  addWall(p, 600, 500, 0, 500);
  addWall(p, 0, 500, 0, 0);
  return p;
}
const ok = (z: FloorZone | string): FloorZone => {
  if (typeof z === 'string') throw new Error(z);
  return z;
};

describe('zones', () => {
  it('can lie inside each other: a no-go area and a film patch in a heated floor take their area out of it', () => {
    const p = room();
    const wire = ok(addZone(p, 'heat-wire', box(50, 50, 500, 400)));
    const hole = ok(addZone(p, 'nogo', box(100, 100, 100, 100)));
    const film = ok(addZone(p, 'heat-film', box(300, 100, 100, 100)));
    expect(hole.parent).toBe(wire.id);
    expect(film.parent).toBe(wire.id);
    expect(zoneChildren(p, wire.id).map((z) => z.id).sort()).toEqual([film.id, hole.id].sort());
    expect(zoneAreaM2(p, wire)).toBeCloseTo((500 * 400 - 2 * 100 * 100) / 10000);
    expect(zoneDepth(p, hole)).toBe(1);
    // a zone drawn around existing ones adopts them
    const big = ok(addZone(p, 'heat-water', box(20, 20, 560, 460)));
    expect(wire.parent).toBe(big.id);
    expect(hole.parent).toBe(wire.id);
    // the zone at a place is the deepest one
    expect(zoneAt(p, { x: 150, y: 150 })?.id).toBe(hole.id);
    expect(zoneAt(p, { x: 80, y: 80 })?.id).toBe(wire.id);
    expect(zoneAt(p, { x: 5, y: 5 })).toBeUndefined();
  });

  it('refuse a polygon that crosses another zone or itself', () => {
    const p = room();
    ok(addZone(p, 'heat-wire', box(50, 50, 300, 300)));
    expect(addZone(p, 'nogo', box(300, 300, 200, 200))).toMatch(/crosses/);
    expect(addZone(p, 'nogo', [{ x: 0, y: 0 }, { x: 10, y: 10 }])).toMatch(/three corners/);
    expect(addZone(p, 'nogo', [{ x: 400, y: 50 }, { x: 500, y: 150 }, { x: 500, y: 50 }, { x: 400, y: 150 }])).toMatch(/cross/);
    const z = ok(addZone(p, 'nogo', box(400, 50, 100, 100)));
    expect(moveZoneNode(p, z.id, 0, { x: 200, y: 200 })).toBe(false); // would cross the other zone
    expect(moveZoneNode(p, z.id, 0, { x: 420, y: 60 })).toBe(true);
    expect(moveZone(p, z.id, 10, 0)).toBe(true);
    expect(moveZone(p, z.id, -400, 0)).toBe(false);
  });

  it('give electric zones a thermostat on a wall near them that can be moved but not deleted, and take it away with the zone', () => {
    const p = room();
    const z = ok(addZone(p, 'heat-film', box(100, 100, 200, 200)));
    const th = p.points.find((q) => q.id === z.thermostat)!;
    expect(th).toBeTruthy();
    expect(th.zone).toBe(z.id);
    expect(th.heightMm).toBe(1500);
    // it stands on the face of a wall
    expect(nearestWall(p, { x: th.x, y: th.y }, 9)).not.toBeNull();
    removeFloorPoint(p, th.id);
    expect(p.points.some((q) => q.id === th.id)).toBe(true);
    removeZone(p, z.id);
    expect(p.points.some((q) => q.id === th.id)).toBe(false);
    expect(p.zones).toBeUndefined();
    // water and no-go zones need none
    expect(ok(addZone(p, 'heat-water', box(100, 100, 200, 200))).thermostat).toBeUndefined();
    expect(ok(addZone(p, 'nogo', box(400, 100, 50, 50))).thermostat).toBeUndefined();
  });

  it('water zones have a supply and a return that can be dragged along the edge', () => {
    const p = room();
    const z = ok(addZone(p, 'heat-water', box(100, 100, 300, 200)));
    expect(z.ports).toBeTruthy();
    const a = portPosition(z, z.ports!.in);
    expect([a.x, a.y].some((v) => v === 100 || v === 400 || v === 300 || v === 200)).toBe(true);
    moveZonePort(z, 'out', { x: 250, y: 330 }); // below the zone: lands on its bottom edge
    expect(portPosition(z, z.ports!.out).y).toBeCloseTo(300);
    expect(portPosition(z, z.ports!.out).x).toBeCloseTo(250);
    insertZoneNode(p, z.id, 0, { x: 250, y: 100 });
    expect(z.nodes.length).toBe(5);
    expect(portPosition(z, z.ports!.out).y).toBeCloseTo(300);
  });

  it('are blocked for routes except film, and a no-go hole in a heated floor blocks again', () => {
    const p = room();
    ok(addZone(p, 'heat-film', box(50, 50, 300, 300)));
    expect(floorBlockedAt(p, { x: 100, y: 100 })).toBe(false); // wires and pipes may run under film
    ok(addZone(p, 'nogo', box(100, 100, 50, 50)));
    expect(floorBlockedAt(p, { x: 120, y: 120 })).toBe(true);
    ok(addZone(p, 'heat-wire', box(400, 50, 100, 100)));
    expect(floorBlockedAt(p, { x: 450, y: 100 })).toBe(true);
    expect(floorBlockedAt(p, { x: 550, y: 400 })).toBe(false);
  });

  it('survive saving, keep their nesting and thermostat, and drop broken ones', () => {
    const p = room();
    const wire = ok(addZone(p, 'heat-wire', box(50, 50, 500, 400)));
    const hole = ok(addZone(p, 'nogo', box(100, 100, 100, 100)));
    const raw = JSON.parse(JSON.stringify([p]));
    raw[0].zones.push({ id: 'bad', kind: 'nogo', name: 'x', nodes: box(300, 300, 400, 400) }); // crosses the wire zone
    raw[0].zones.push({ id: 'bad2', kind: 'nope', name: 'x', nodes: box(0, 0, 1, 1) });
    const [back] = sanitizeFloorPlans(raw);
    expect(back.zones!.map((z) => z.id)).toEqual([wire.id, hole.id]);
    expect(back.zones!.find((z) => z.id === hole.id)!.parent).toBe(wire.id);
    expect(back.zones!.find((z) => z.id === wire.id)!.thermostat).toBe(wire.thermostat);
    expect(back.points.find((q) => q.id === wire.thermostat)!.zone).toBe(wire.id);
    expect(polygonArea(back.zones![0].nodes)).toBe(500 * 400);
  });
});

describe('floors of a building', () => {
  it('are made from the ground up and stack one above the other', () => {
    const project = { floorPlans: [] as FloorPlan[] };
    const made = addFloors(project, 3, 2600, 300);
    expect(made.map((p) => p.name)).toEqual(['Ground floor', 'First floor', 'Second floor']);
    expect(made.map((p) => p.elevationMm ?? 0)).toEqual([0, 2900, 5800]);
    // more floors go on top of the ones there are
    expect(addFloors(project, 1, 2600, 300)[0].elevationMm).toBe(8700);
    expect(project.floorPlans).toHaveLength(4);
  });

  const segCross = (a: FloorZone['nodes'][number], b: FloorZone['nodes'][number], c: FloorZone['nodes'][number], d: FloorZone['nodes'][number]) => {
    const o = (p: typeof a, q: typeof a, r: typeof a) => (q.x - p.x) * (r.y - p.y) - (q.y - p.y) * (r.x - p.x);
    return o(a, b, c) * o(a, b, d) < -1e-9 && o(c, d, a) * o(c, d, b) < -1e-9;
  };

  it('lays a pipe loop that does not cross itself and keeps out of the no-go areas', () => {
    const p = createFloorPlan('F');
    p.pxPerM = 100;
    const water = addZone(p, 'heat-water', box(0, 0, 400, 300)) as FloorZone;
    water.pitchMm = 200;
    const full = zoneLayout(p, water);
    expect(full.kind).toBe('loop');
    expect(full.path.length).toBeGreaterThan(4);
    const hole = addZone(p, 'nogo', box(100, 100, 200, 100)) as FloorZone;
    expect(hole.parent).toBe(water.id);
    const l = zoneLayout(p, water);
    expect(l.lengthM).toBeLessThan(full.lengthM);
    for (const q of l.path) expect(q.x > 100 && q.x < 300 && q.y > 100 && q.y < 200).toBe(false);
    // no two runs of the loop cross
    for (let i = 1; i < l.path.length; i++) for (let j = i + 2; j < l.path.length; j++) expect(segCross(l.path[i - 1], l.path[i], l.path[j - 1], l.path[j])).toBe(false);
    // the loop starts and ends next to each other (one pitch apart)
    const a = l.path[0];
    const b = l.path[l.path.length - 1];
    expect(Math.hypot(a.x - b.x, a.y - b.y)).toBeLessThanOrEqual(20.01);
  });

  it('lays film in strips unrolled from the connection side, cut to multiples of the cut length, clear of what is inside', () => {
    const p = createFloorPlan('F');
    p.pxPerM = 100;
    const film = addZone(p, 'heat-film', box(0, 0, 410, 320)) as FloorZone;
    film.filmWidthMm = 500;
    film.filmCutMm = 300;
    film.filmEdge = 0; // the top edge: the strips run down from it
    const l = zoneLayout(p, film);
    expect(l.kind).toBe('rolls');
    expect(l.rolls.length).toBe(Math.floor(4100 / 500));
    for (const r of l.rolls) {
      expect(r.lengthMm % 300).toBe(0);
      expect(r.lengthMm).toBeLessThanOrEqual(3200);
      expect(r.corners[0].y).toBeCloseTo(0, 0); // starts at the connection side
    }
    expect(l.rolls[0].lengthMm).toBe(3000); // 3.2 m of room, cut every 0.3 m
    const hole = addZone(p, 'nogo', box(100, 100, 100, 100)) as FloorZone;
    expect(hole.parent).toBe(film.id);
    for (const r of zoneLayout(p, film).rolls) {
      const xs = r.corners.map((c) => c.x);
      const ys = r.corners.map((c) => c.y);
      const overlap = Math.min(Math.max(...xs), 200) > Math.max(Math.min(...xs), 100) && Math.min(Math.max(...ys), 200) > Math.max(Math.min(...ys), 100);
      expect(overlap).toBe(false);
    }
  });

  it('lays the loop in long straight runs: about two bends per run, whichever way the room is long', () => {
    for (const [w, h] of [[600, 400], [400, 600]]) {
      const p = createFloorPlan('F');
      p.pxPerM = 100;
      const z = addZone(p, 'heat-water', box(0, 0, w, h)) as FloorZone;
      z.pitchMm = 150;
      const l = zoneLayout(p, z);
      const runs = Math.round(Math.min(w, h) / 15);
      expect(l.path.length - 2).toBeLessThanOrEqual(2 * runs + 4);
      // the runs go the long way
      const long = l.path.slice(1).reduce((a, q, i) => a + (w > h ? Math.abs(q.x - l.path[i].x) : Math.abs(q.y - l.path[i].y)), 0);
      const short = l.path.slice(1).reduce((a, q, i) => a + (w > h ? Math.abs(q.y - l.path[i].y) : Math.abs(q.x - l.path[i].x)), 0);
      expect(long).toBeGreaterThan(short * 3);
    }
  });

  it('lays nothing under stairs and built-in furniture (kitchen units, a bath), but does under a sofa', () => {
    const p = createFloorPlan('F');
    p.pxPerM = 100;
    const water = addZone(p, 'heat-water', box(0, 0, 600, 400)) as FloorZone;
    water.pitchMm = 150;
    // does the loop pass through the box? (the runs are sampled along their length)
    const inside = (l: ReturnType<typeof zoneLayout>, x0: number, y0: number, x1: number, y1: number) =>
      l.path.some((q, i) => {
        if (!i) return false;
        const a = l.path[i - 1];
        const n = Math.max(1, Math.ceil(Math.hypot(q.x - a.x, q.y - a.y) / 2));
        for (let k = 0; k <= n; k++) {
          const x = a.x + ((q.x - a.x) * k) / n;
          const y = a.y + ((q.y - a.y) * k) / n;
          if (x > x0 && x < x1 && y > y0 && y < y1) return true;
        }
        return false;
      });
    const base = zoneLayout(p, water);
    expect(inside(base, 100, 100, 200, 160)).toBe(true);
    const def = (id: string) => builtinFurniture().find((d) => d.id === id)!;
    addObject(p, def('base-cabinet'), 150, 130); // 600 x 600 mm: from 120,100 to 180,160 px
    const bath = addObject(p, def('bath'), 450, 250);
    const withKitchen = zoneLayout(p, water);
    expect(inside(withKitchen, 125, 105, 175, 155)).toBe(false);
    expect(inside(withKitchen, 400, 215, 500, 285)).toBe(false);
    // a piece that is not built in does not matter, and a built-in one can be set free
    addObject(p, def('sofa'), 300, 330);
    bath.fixed = false;
    expect(inside(zoneLayout(p, water), 400, 215, 500, 285)).toBe(true);
    addStair(p, 'straight', { x: 300, y: 100 });
    const st = p.stairs![0];
    st.widthMm = 1000;
    st.lengthMm = 2400;
    st.angle = 90;
    expect(inside(zoneLayout(p, water), 280, 0, 320, 150)).toBe(false);
  });
});
