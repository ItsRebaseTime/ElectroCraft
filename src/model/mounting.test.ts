import { describe, expect, it } from 'vitest';
import { addFloorPoint, createFloorPlan } from './floor';
import { mountIssues, settlePoints } from './mounting';
import { addOpening, addWall } from './walls';

// a room 6 m x 4 m (100 px per metre): walls on its outline, a window in the south wall
function room() {
  const plan = createFloorPlan('t');
  plan.pxPerM = 100;
  plan.w = 800;
  plan.h = 600;
  addWall(plan, 100, 100, 700, 100);
  addWall(plan, 700, 100, 700, 500);
  addWall(plan, 700, 500, 100, 500);
  addWall(plan, 100, 500, 100, 100);
  addOpening(plan, 'window', { x: 400, y: 500 }, 20);
  return plan;
}

describe('mounting rules', () => {
  it('reports a socket in a corner, one on a window, two on each other, and one in the air', () => {
    const plan = room();
    addFloorPoint(plan, 'socket', 105, 105); // by the west wall, 50 mm from the corner
    addFloorPoint(plan, 'socket', 400, 495); // under the window: sockets at 300 mm are below the sill, fine
    const a = addFloorPoint(plan, 'switch', 400, 495);
    a.heightMm = 1000; // in the window
    addFloorPoint(plan, 'socket', 300, 105);
    addFloorPoint(plan, 'network', 300, 105); // on the socket
    addFloorPoint(plan, 'socket', 400, 300); // in the middle of the room
    const t = mountIssues(plan).map((i) => i.text).join('\n');
    expect(t).toMatch(/edge of its wall/);
    expect(t).toMatch(/window/);
    expect(t).toMatch(/lie on each other/);
    expect(t).toMatch(/hangs in the air/);
  });

  it('settling moves outlets to the nearest place that obeys the rules', () => {
    const plan = room();
    addFloorPoint(plan, 'socket', 105, 105);
    const a = addFloorPoint(plan, 'switch', 400, 495);
    a.heightMm = 1000;
    addFloorPoint(plan, 'socket', 300, 105);
    addFloorPoint(plan, 'network', 300, 105);
    expect(settlePoints(plan)).toBeGreaterThan(0);
    expect(mountIssues(plan)).toEqual([]);
  });

  it('lights keep apart and away from the walls', () => {
    const plan = room();
    addFloorPoint(plan, 'light', 400, 300);
    addFloorPoint(plan, 'light', 410, 300);
    addFloorPoint(plan, 'light', 105, 300);
    expect(mountIssues(plan).length).toBeGreaterThan(0);
    settlePoints(plan);
    expect(mountIssues(plan)).toEqual([]);
  });
});
