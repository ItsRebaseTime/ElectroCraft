import { describe, expect, it } from 'vitest';
import { createFloorPlan } from './floor';
import { createProject } from './project';
import { addObject, builtinFurniture } from './furniture';
import './furnitureLibrary';
import { acceptAllSuggestions, KINDS_OF, placeDevices } from './placement';
import { arrangeConnections } from './connections';
import { addPlumbMarker } from './plumbing';
import { createPlumbPanel } from './plumbDevices';
import { autoRoute } from './routing/autoroute';
import { addWall } from './walls';
import { STAGE, STAGES } from './workflow';
import { suggestionStage } from './stageGhost';
import type { FloorPlan, Project } from './types';

const def = (id: string) => builtinFurniture().find((d) => d.id === id)!;

function house(): { project: Project; plan: FloorPlan } {
  const project = createProject('t');
  const plan = createFloorPlan('F');
  plan.pxPerM = 100;
  project.floorPlans.push(plan);
  addWall(plan, 0, 0, 800, 0);
  addWall(plan, 800, 0, 800, 400);
  addWall(plan, 800, 400, 0, 400);
  addWall(plan, 0, 400, 0, 0);
  return { project, plan };
}

describe('the HVAC stage', () => {
  it('comes right after the floor plan, and the heating zones are made in it', () => {
    expect(STAGES[1].name).toBe('HVAC');
    expect(STAGE.hvac).toBe(2);
    expect(suggestionStage({ kind: 'air-supply' })).toBe(2);
    expect(suggestionStage({ kind: 'heat' })).toBe(2);
    expect(suggestionStage({ kind: 'cold' })).toBe(4);
    expect(suggestionStage({ kind: 'power' })).toBe(6);
  });

  it('a ventilation unit with its diffusers: ducts are suggested, accepted, arranged as trees from the unit ports and routed in the ceiling', () => {
    const { project, plan } = house();
    addObject(plan, def('hvac-hrv-floor'), 100, 300);
    addObject(plan, def('hvac-diffuser-supply'), 200, 100);
    addObject(plan, def('hvac-diffuser-supply'), 600, 100);
    addObject(plan, def('hvac-diffuser-extract'), 500, 300);
    addObject(plan, def('hvac-intake'), 400, 4);
    addObject(plan, def('hvac-exhaust-hood'), 500, 4);
    const made = placeDevices(project, plan, { rooms: false, domain: 'hvac' });
    expect(made.added).toBeGreaterThan(0);
    const kinds = new Set((plan.suggestions ?? []).map((s) => s.kind));
    for (const k of ['air-fresh', 'air-supply', 'air-extract', 'air-exhaust']) expect(kinds.has(k as never), k).toBe(true);
    // only the HVAC kinds, nothing electrical or plumbing
    expect([...kinds].every((k) => KINDS_OF.hvac.includes(k))).toBe(true);
    acceptAllSuggestions(project, plan, KINDS_OF.hvac);
    const r = arrangeConnections(project, plan);
    expect(r.warnings.filter((w) => /ventilation unit/.test(w))).toEqual([]);
    const supply = plan.plumbing!.pipes.filter((p) => p.service === 'air-supply');
    expect(supply.length).toBeGreaterThanOrEqual(2); // the unit port to each of the two supply diffusers (a branch makes a tee)
    expect(plan.plumbing!.pipes.filter((p) => p.service === 'air-extract').length).toBe(1);
    expect(plan.plumbing!.pipes.filter((p) => p.service === 'air-fresh').length).toBe(1);
    expect(plan.plumbing!.pipes.filter((p) => p.service === 'air-exhaust').length).toBe(1);
    for (const p of plan.plumbing!.pipes) expect(p.dn).toBeGreaterThanOrEqual(100);
    const rep = autoRoute(project, plan, ['air-supply', 'air-extract', 'air-fresh', 'air-exhaust']);
    expect(rep.failed).toEqual([]);
    expect(plan.plumbing!.pipes.every((p) => p.routed !== false)).toBe(true);
  });

  it('a heat pump brings its heating flow and return to the plumbing panel, and its Ethernet option adds a network outlet', () => {
    const { project, plan } = house();
    const o = addObject(plan, def('hvac-heat-pump-indoor'), 700, 300);
    const pp = createPlumbPanel('Water panel');
    project.plumbingPanels = [pp];
    addPlumbMarker(plan, pp.id, 600, 380);
    placeDevices(project, plan, { rooms: false });
    expect((plan.suggestions ?? []).filter((s) => s.kind === 'network').length).toBe(1);
    o.params = { ...o.params, network: 0 };
    placeDevices(project, plan, { rooms: false });
    expect((plan.suggestions ?? []).filter((s) => s.kind === 'network' && s.status === 'suggested').length).toBe(0);
    acceptAllSuggestions(project, plan, KINDS_OF.hvac);
    arrangeConnections(project, plan);
    const heat = plan.plumbing!.pipes.filter((p) => p.service === 'heat');
    expect(heat.length).toBeGreaterThanOrEqual(2); // flow and return (the second leaves the first at a tee)
    expect(heat.some((p) => [p.a, p.b].some((e) => 'marker' in e))).toBe(true);
  });
});
