import { describe, expect, it } from 'vitest';
import { DEFAULT_WALL_LAYOUT_OPTIONS, roomSheet, dimsHeight } from '../render/WallLayout';
import { addFloorPoint, createFloorPlan } from './floor';
import { createProject } from './project';
import { roomElevations } from './wallLayout';
import { addOpening, addWall, detectRooms } from './walls';

/** A 4 x 3 m room (50 px per metre), a door and a window, a socket, a switch and a light. */
function room() {
  const project = createProject('T');
  const plan = createFloorPlan('Plan');
  plan.pxPerM = 50;
  addWall(plan, 0, 0, 200, 0);
  addWall(plan, 200, 0, 200, 150);
  addWall(plan, 200, 150, 0, 150);
  addWall(plan, 0, 150, 0, 0);
  addOpening(plan, 'door', { x: 40, y: 0 }, 5, { widthMm: 900, heightMm: 2100, sillMm: 0 });
  addOpening(plan, 'window', { x: 200, y: 70 }, 5, { widthMm: 1200, heightMm: 1200, sillMm: 900 });
  addFloorPoint(plan, 'socket', 100, 2, 1);
  addFloorPoint(plan, 'switch', 60, 148, 1);
  addFloorPoint(plan, 'light', 100, 75, 1);
  project.floorPlans.push(plan);
  const r = detectRooms(plan)[0];
  return { project, plan, r };
}

describe('wall layout dimensions', () => {
  it('every elevation knows where its wall lies in the plan', () => {
    const { project, plan, r } = room();
    const els = roomElevations(plan, project, r);
    expect(els.length).toBe(4);
    for (const e of els) expect(Math.hypot(e.b.x - e.a.x, e.b.z - e.a.z)).toBeCloseTo(e.lengthMm, 0);
  });

  it('marks the heights and distances of devices, doors and windows, and the distance of lights to two walls', () => {
    const { project, plan, r } = room();
    const sheet = roomSheet(project, plan, r, DEFAULT_WALL_LAYOUT_OPTIONS).svg;
    // a window 900 mm from the floor, 1200 high; the door 900 wide
    expect(sheet).toContain('>900<');
    expect(sheet).toContain('>1200<');
    // the light in the middle of a 4 x 3 m room: 2000 from the short walls... and 1500 from the long ones
    expect(sheet).toContain('>2000<');
    expect(sheet).toContain('>1500<');
    const off = roomSheet(project, plan, r, { ...DEFAULT_WALL_LAYOUT_OPTIONS, deviceDims: false, openingDims: false, lightDims: false }).svg;
    expect(off).not.toContain('>2000<');
    expect(sheet.length).toBeGreaterThan(off.length);
  });

  it('needs room under the walls for the dimension rows', () => {
    const { project, plan, r } = room();
    const e = roomElevations(plan, project, r)[0];
    expect(dimsHeight(e, DEFAULT_WALL_LAYOUT_OPTIONS)).toBeGreaterThan(dimsHeight(e, { ...DEFAULT_WALL_LAYOUT_OPTIONS, deviceDims: false, openingDims: false }) - 1);
  });

  it('fans the walls out in a row with the floor and the ceiling on one wall', () => {
    const { project, plan, r } = room();
    const sheet = roomSheet(project, plan, r, DEFAULT_WALL_LAYOUT_OPTIONS);
    // four walls side by side, left to right: 5.06 m scale is not needed: the sheet is at least the four wall lengths wide
    expect(sheet.width).toBeGreaterThan(2 * (4000 + 3000));
    for (const label of ['Wall A', 'Wall B', 'Wall C', 'Wall D']) expect(sheet.svg).toContain(label);
    expect(sheet.svg).toContain('>Ceiling<');
    expect(sheet.svg).toContain('Floor,');
    const bare = roomSheet(project, plan, r, { ...DEFAULT_WALL_LAYOUT_OPTIONS, planView: false });
    expect(bare.svg).not.toContain('>Ceiling<');
    expect(bare.height).toBeLessThan(sheet.height);
  });
});
