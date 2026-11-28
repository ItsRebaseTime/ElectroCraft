import { describe, expect, it } from 'vitest';
import { addFloorPoint, addPointToCircuit, createFloorPlan, startFloorCircuit } from './floor';
import { createProject } from './project';
import { roomElevations, roomWalls } from './wallLayout';
import { addOpening, addWall, detectRooms } from './walls';

/** A 5 x 4 m room at 100 px per metre, a door in the top wall and a window in the right one, two sockets on the top wall. */
function house() {
  const p = createFloorPlan('t');
  p.pxPerM = 100;
  addWall(p, 0, 0, 500, 0);
  addWall(p, 500, 0, 500, 400);
  addWall(p, 500, 400, 0, 400);
  addWall(p, 0, 400, 0, 0);
  addOpening(p, 'door', { x: 100, y: 0 }, 10); // top wall, 1000 mm from its start
  addOpening(p, 'window', { x: 500, y: 200 }, 10); // right wall, in the middle
  return p;
}

describe('wall elevations of a room', () => {
  it('lists the four walls in order, each facing the room', () => {
    const p = house();
    const [room] = detectRooms(p);
    const faces = roomWalls(p, room);
    expect(faces).toHaveLength(4);
    expect(new Set(faces.map((f) => f.wallId)).size).toBe(4);
    const els = roomElevations(p, createProject(), room);
    expect(els.map((e) => e.label)).toEqual(['A', 'B', 'C', 'D']);
    expect(els.map((e) => Math.round(e.lengthMm)).sort()).toEqual([4000, 4000, 5000, 5000]);
  });

  it('has the openings of each wall with their real sizes', () => {
    const p = house();
    const els = roomElevations(p, createProject(), detectRooms(p)[0]);
    const withDoor = els.find((e) => e.openings.some((o) => o.kind === 'door'))!;
    const door = withDoor.openings[0];
    expect(door).toMatchObject({ widthMm: 900, heightMm: 2100, sillMm: 0 });
    expect(door.s1 - door.s0).toBe(900);
    const win = els.find((e) => e.openings.some((o) => o.kind === 'window'))!.openings[0];
    expect(win).toMatchObject({ y0: 900, y1: 2100 });
    expect(els.reduce((n, e) => n + e.openings.length, 0)).toBe(2);
  });

  it('seen from inside the room the door of the top wall is where it is in the plan: 1 m from the left corner', () => {
    const p = house();
    const els = roomElevations(p, createProject(), detectRooms(p)[0]);
    const top = els.find((e) => e.openings.some((o) => o.kind === 'door'))!;
    // standing in the room looking at the top wall, the left is the west corner (x = 0): the door's middle is 1000 mm from it
    const mid = (top.openings[0].s0 + top.openings[0].s1) / 2;
    expect(mid).toBeCloseTo(1000, 3);
  });

  it('puts outlets and the cable between them on the wall with their heights', () => {
    const p = house();
    const a = addFloorPoint(p, 'socket', 300, 5);
    const b = addFloorPoint(p, 'socket', 400, 5);
    const c = startFloorCircuit(p, a.id);
    if (typeof c === 'string') throw new Error(c);
    addPointToCircuit(p, c.id, b.id);
    const els = roomElevations(p, createProject(), detectRooms(p)[0]);
    const top = els.find((e) => e.outlets.length === 2)!;
    expect(top.outlets.map((o) => o.y)).toEqual([300, 300]);
    expect(top.outlets.map((o) => Math.round(o.s))).toEqual([3000, 4000]);
    expect(top.cables).toHaveLength(1);
    expect(top.cables[0].lines[0].every((q) => q.y === 300)).toBe(true);
    // the other walls have neither
    expect(els.filter((e) => e.outlets.length).length).toBe(1);
  });

  it('an outlet in the middle of the room is not on any wall', () => {
    const p = house();
    addFloorPoint(p, 'socket', 250, 200);
    const els = roomElevations(p, createProject(), detectRooms(p)[0]);
    expect(els.every((e) => e.outlets.length === 0)).toBe(true);
  });
});
