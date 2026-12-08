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

import { addFixture, addAppliance } from './plumbing';
import { DEFAULT_WALL_LAYOUT_OPTIONS, roomSheet } from '../render/WallLayout';
import { fixtureEnds, threadForDn } from './plumbEnds';

describe('the pipe ends at the devices on a wall', () => {
  it('a mixer has its hot end on the left and its cold end on the right as you face the wall, 150 mm apart, on every wall', () => {
    const p = house();
    // a basin on the top wall (the room is below it) and one on the bottom wall (the room is above it)
    const top = addFixture(p, 'faucet', 250, 14, 'basin', 'WB1');
    const bottom = addFixture(p, 'faucet', 250, 386, 'basin', 'WB2');
    const els = roomElevations(p, createProject(), detectRooms(p)[0]);
    for (const fx of [top, bottom]) {
      const e = els.find((x) => x.pipeEnds.some((q) => q.fixture === fx.id))!;
      const hot = e.pipeEnds.find((q) => q.fixture === fx.id && q.service === 'hot')!;
      const cold = e.pipeEnds.find((q) => q.fixture === fx.id && q.service === 'cold')!;
      expect(cold.s - hot.s, fx.label).toBeCloseTo(150, 5);
      expect((hot.s + cold.s) / 2, fx.label).toBeCloseTo(2500, 0); // centred on the device
      expect(hot).toMatchObject({ thread: 'G 1/2"', dn: 16 });
      expect(hot.fitting).toMatch(/Wall elbow/);
    }
  });

  it('fittings: a washing machine G 3/4", a sink trap 50 mm, a WC socket 110 mm, a radiator valve G 1/2"', () => {
    const p = house();
    const wm = addFixture(p, 'valve', 100, 14, 'washer')!;
    expect(fixtureEnds(wm)).toEqual([expect.objectContaining({ service: 'cold', thread: 'G 3/4"' })]);
    const siphon = addFixture(p, 'siphon', 150, 14, 'kitchen-sink');
    expect(fixtureEnds(siphon)[0]).toMatchObject({ service: 'waste', dn: 50, label: 'Waste' });
    expect(fixtureEnds(siphon)[0].fitting).toMatch(/socket/i);
    const wc = addAppliance(p, 'wc', 300, 14).find((f) => f.kind === 'siphon')!;
    expect(fixtureEnds(wc)[0]).toMatchObject({ dn: 110 });
    expect(threadForDn(16)).toBe('G 1/2"');
    expect(threadForDn(20)).toBe('G 3/4"');
    expect(threadForDn(32)).toBe('G 1 1/4"');
  });

  it('the sheet shows them with their type, thread and diameter when asked, and leaves them out when not', () => {
    const p = house();
    addFixture(p, 'faucet', 250, 14, 'basin', 'WB1');
    const project = createProject();
    project.floorPlans.push(p);
    const room = detectRooms(p)[0];
    const on = roomSheet(project, p, room, { ...DEFAULT_WALL_LAYOUT_OPTIONS });
    expect(on.svg).toContain('Hot G 1/2&quot; F');
    expect(on.svg).toContain('Cold G 1/2&quot; F');
    const off = roomSheet(project, p, room, { ...DEFAULT_WALL_LAYOUT_OPTIONS, pipeEnds: false });
    expect(off.svg).not.toContain('Hot G 1/2');
    const hotOnly = roomSheet(project, p, room, { ...DEFAULT_WALL_LAYOUT_OPTIONS, pipeGroups: { cold: false, hot: true, heat: false, waste: false, air: false } });
    expect(hotOnly.svg).toContain('Hot G 1/2');
    expect(hotOnly.svg).not.toContain('Cold G 1/2');
  });
});

import { autoRoute } from './routing/autoroute';
import { addNode, addPipe, addPlumbMarker } from './plumbing';
import { createPlumbPanel } from './plumbDevices';
import { pipeRoute3D } from './plumbRoute3d';
import { nearestFace } from './route3d';
import type { PlumbPipe } from './types';

describe('the routes reach the ends where the fittings are', () => {
  it.each([[14, 'the top wall'], [386, 'the bottom wall']])('the hot pipe of a mixer on %s arrives left of its cold pipe, within the grid of the router', (y) => {
    const p = house();
    const project = createProject();
    project.floorPlans.push(p);
    const panel = createPlumbPanel('W');
    project.plumbingPanels = [panel];
    const marker = addPlumbMarker(p, panel.id, 440, 200);
    const fx = addFixture(p, 'faucet', 250, y, 'basin', 'WB1');
    addNode(p, 'exit', 'waste', 300, 200);
    const hot = addPipe(p, 'hot', { fixture: fx.id, service: 'hot' }, { marker: marker.id }, [], { dn: 16 }, true) as PlumbPipe;
    const cold = addPipe(p, 'cold', { fixture: fx.id, service: 'cold' }, { marker: marker.id }, [], { dn: 16 }, true) as PlumbPipe;
    expect(autoRoute(project, p, ['hot', 'cold']).failed).toEqual([]);
    const [room] = detectRooms(p);
    const el = roomElevations(p, project, room).find((e) => e.pipeEnds.some((q) => q.fixture === fx.id))!;
    const elevS = (pipe: PlumbPipe) => {
      const pt = pipeRoute3D(p, project, pipe)![0];
      // the lane across the thickness of the wall may put a point on either side of its middle: the side that faces the room decides the direction
      const near = nearestFace(p, { x: pt.x, z: pt.z }, 400)!;
      const side = roomWalls(p, room).find((w) => w.wallId === near.face.wall.id)!.side;
      return side === 1 ? near.s : el.lengthMm - near.s;
    };
    const hotS = elevS(hot);
    const coldS = elevS(cold);
    expect(hotS).toBeLessThan(coldS);
    const ends = el.pipeEnds.filter((q) => q.fixture === fx.id);
    expect(Math.abs(hotS - ends.find((q) => q.service === 'hot')!.s)).toBeLessThanOrEqual(100);
    expect(Math.abs(coldS - ends.find((q) => q.service === 'cold')!.s)).toBeLessThanOrEqual(100);
  });
});

describe('dimension lines for the pipe ends', () => {
  it('a mixer gets its distance from the wall end, its height and the 150 mm between hot and cold; they can be switched off', () => {
    const p = house();
    addFixture(p, 'faucet', 250, 14, 'basin', 'WB1');
    const project = createProject();
    project.floorPlans.push(p);
    const room = detectRooms(p)[0];
    const base = { ...DEFAULT_WALL_LAYOUT_OPTIONS, planView: false, openingDims: false, deviceDims: false, dimensions: false };
    const on = roomSheet(project, p, room, base).svg;
    expect(on).toContain('>150<'); // between hot and cold
    expect(on).toContain('>550<'); // height of the ends from the floor
    expect(on).toContain('>2425<'); // from the left end of the wall to the hot end
    const off = roomSheet(project, p, room, { ...base, pipeDims: false }).svg;
    expect(off).not.toContain('>150<');
    expect(off).not.toContain('>2425<');
  });
});
