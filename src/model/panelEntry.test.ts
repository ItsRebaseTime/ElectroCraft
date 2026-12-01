import { describe, expect, it } from 'vitest';
import { circuitEnd, circuitEntry, circuitPaths, createFloorPlan, markerPort, placeFloorPanel, sanitizeFloorPlans, addFloorPoint, startFloorCircuit, attachPanel } from './floor';
import { placeFloorItems, syncFloorLinks } from './floorSync';
import { createProject } from './project';
import { layoutPanel } from './geometry';
import { chooseEntry } from './optimize';

function setup() {
  const project = createProject('T');
  const plan = createFloorPlan('Ground');
  plan.pxPerM = 100;
  project.floorPlans.push(plan);
  const m = placeFloorPanel(plan, project.panels[0].id, 500, 500);
  const light = addFloorPoint(plan, 'light', 300, 300);
  const sock = addFloorPoint(plan, 'socket', 700, 300);
  const cl = startFloorCircuit(plan, light.id);
  const cs = startFloorCircuit(plan, sock.id);
  if (typeof cl === 'string' || typeof cs === 'string') throw new Error('circuit');
  attachPanel(plan, cl.id, m.id);
  attachPanel(plan, cs.id, m.id);
  return { project, plan, m, cl, cs };
}

describe('panel connection points', () => {
  it('lighting enters at the top, other circuits at the bottom, unless set', () => {
    const { plan, cl, cs } = setup();
    expect(circuitEntry(plan, cl)).toBe('top');
    expect(circuitEntry(plan, cs)).toBe('bottom');
    cs.entry = 'top';
    expect(circuitEntry(plan, cs)).toBe('top');
  });

  it('the two connection points are apart and the cables end at them', () => {
    const { plan, m, cl, cs } = setup();
    const top = markerPort(plan, m, 'top');
    const bottom = markerPort(plan, m, 'bottom');
    expect(Math.hypot(top.x - bottom.x, top.y - bottom.y)).toBeGreaterThan(10);
    expect(circuitEnd(plan, cl)).toEqual(top);
    expect(circuitEnd(plan, cs)).toEqual(bottom);
    expect(circuitPaths(plan, cl)[0].at(-1)).toEqual(top);
  });

  it('a turned panel has its connection points along its wall', () => {
    const { plan, m } = setup();
    m.rot = 90;
    const top = markerPort(plan, m, 'top');
    expect(top.x).toBeCloseTo(m.x, 1);
    expect(top.y).toBeLessThan(m.y);
  });

  it('the devices stand above or below the enclosure by the entry of their circuits', () => {
    const { project, cl, cs } = setup();
    syncFloorLinks(project);
    const panel = project.panels[0];
    placeFloorItems(project, panel);
    const l = layoutPanel(panel);
    const at = (c: string) => l.placed.get(panel.items.find((i) => i.link?.circuit === c)!.id)!;
    expect(at(cl.id).y + at(cl.id).h).toBeLessThanOrEqual(l.encl.y);
    expect(at(cs.id).y).toBeGreaterThanOrEqual(l.encl.y + l.encl.h);
  });

  it('the entry survives saving', () => {
    const { plan, cs } = setup();
    cs.entry = 'top';
    const back = sanitizeFloorPlans(JSON.parse(JSON.stringify([plan])))[0];
    expect(back.circuits.find((c) => c.id === cs.id)?.entry).toBe('top');
  });

  it('the optimizer picks the nearer connection point, but leaves a choice made by hand', () => {
    const { project, plan, cl, cs } = setup();
    // a switch at hand height next to the panel: the bottom point is nearer than the usual top one for a low circuit
    cs.entry = 'top';
    expect(chooseEntry(plan, project, cs)).toBe(false); // set by hand
    expect(cs.entry).toBe('top');
    cs.entry = undefined;
    chooseEntry(plan, project, cs);
    expect(cs.entryAuto).toBe(true);
    expect(cs.entry).toBe('bottom'); // a socket low on the wall
    chooseEntry(plan, project, cl);
    expect(cl.entry).toBe('top'); // a light on the ceiling
  });
});
