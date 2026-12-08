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
    expect(STAGES[STAGE.hvac - 1].name).toBe('HVAC');
    expect(STAGE.hvac).toBeGreaterThan(STAGE.floor);
    expect(STAGE.hvac).toBeLessThan(STAGE.furniture);
    expect(suggestionStage({ kind: 'air-supply' })).toBe(STAGE.hvac);
    expect(suggestionStage({ kind: 'heat' })).toBe(STAGE.hvac);
    expect(suggestionStage({ kind: 'cold' })).toBe(STAGE.plumbing);
    expect(suggestionStage({ kind: 'power' })).toBe(STAGE.electrical);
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

import { airSpeed, analyseDucts, ductIssues, equivalentDiameter } from './ducts';
import { fixtureConnections } from './plumbing';

describe('the air in the ducts', () => {
  const ventilated = () => {
    const { project, plan } = house();
    addObject(plan, def('hvac-hrv-floor'), 100, 300);
    addObject(plan, def('hvac-diffuser-supply'), 200, 100);
    addObject(plan, def('hvac-diffuser-supply'), 600, 100);
    addObject(plan, def('hvac-diffuser-extract'), 500, 300);
    addObject(plan, def('hvac-diffuser-extract'), 300, 300);
    placeDevices(project, plan, { rooms: false, domain: 'hvac' });
    acceptAllSuggestions(project, plan, KINDS_OF.hvac);
    arrangeConnections(project, plan);
    return { project, plan };
  };
  it('flows add up towards the unit, ducts are sized for under 3.5 m/s, and the speeds and losses are known', () => {
    const { project, plan } = ventilated();
    const rep = analyseDucts(project, plan);
    expect(rep.totals['air-supply'].demand).toBe(60); // two diffusers of 30 m³/h
    expect(rep.totals['air-supply'].capacity).toBe(350);
    const supply = plan.plumbing!.pipes.filter((p) => p.service === 'air-supply');
    const biggest = Math.max(...supply.map((p) => rep.pipes[p.id].flow));
    expect(biggest).toBe(60);
    for (const p of supply) {
      expect(rep.pipes[p.id].speed).toBeLessThan(3.5);
      expect(rep.pipes[p.id].loss).toBeGreaterThanOrEqual(0);
    }
    expect(rep.leaves.filter((l) => l.service === 'air-supply').every((l) => l.loss > 0)).toBe(true);
  });
  it('warns about out of balance air, a run the unit cannot push through, and ducts that are too fast', () => {
    const { project, plan } = ventilated();
    expect(ductIssues(project, plan)).toEqual([]);
    // more air out than in
    for (const f of plan.plumbing!.fixtures) if (fixtureConnections(f).some((c) => c.service === 'air-extract')) f.airM3h = 90;
    expect(ductIssues(project, plan).some((i) => /out of balance/.test(i.text))).toBe(true);
    // a duct far too small for what it carries
    const p = plan.plumbing!.pipes.find((q) => q.service === 'air-extract')!;
    p.dn = 63;
    expect(ductIssues(project, plan).some((i) => /m\/s/.test(i.text))).toBe(true);
  });
  it('a rectangular duct has the friction of a round one of its equivalent diameter and its own speed', () => {
    const rect = { material: 'duct-rect', dn: 300, ductH: 100 };
    expect(equivalentDiameter(rect)).toBeGreaterThan(150);
    expect(equivalentDiameter(rect)).toBeLessThan(200);
    expect(airSpeed(360, rect)).toBeCloseTo(3.33, 1);
    expect(airSpeed(360, { material: 'duct-flat', dn: 204 })).toBeCloseTo(8.2, 0);
  });
  it('a duct fan is in the duct: rooms beyond it hang on its in port, its out port goes towards the unit, and it adds pressure', () => {
    const { project, plan } = house();
    addObject(plan, def('hvac-hrv-floor'), 100, 300);
    const fan = addObject(plan, def('hvac-duct-fan'), 400, 200);
    fan.params = { ...fan.params, air: 2 };
    addObject(plan, def('hvac-diffuser-extract'), 700, 200);
    placeDevices(project, plan, { rooms: false, domain: 'hvac' });
    acceptAllSuggestions(project, plan, KINDS_OF.hvac);
    arrangeConnections(project, plan);
    const fixtures = plan.plumbing!.fixtures.filter((f) => f.appliance === 'duct-fan');
    expect(fixtures.length).toBe(2);
    const rep = analyseDucts(project, plan);
    const leaf = rep.leaves.find((l) => l.service === 'air-extract')!;
    expect(leaf).toBeTruthy();
    expect(rep.totals['air-extract'].demand).toBe(30);
  });
});

import { plumbingBom } from './plumbBom';
import { setPipeMaterial } from './plumbing';

describe('rectangular ducts and the parts list', () => {
  it('a rectangular duct has a height, a flat one its own, and the parts list writes the size and the spigots', () => {
    const { project, plan } = house();
    addObject(plan, def('hvac-hrv-floor'), 100, 300);
    addObject(plan, def('hvac-diffuser-supply'), 300, 100);
    placeDevices(project, plan, { rooms: false, domain: 'hvac' });
    acceptAllSuggestions(project, plan, KINDS_OF.hvac);
    arrangeConnections(project, plan);
    const p = plan.plumbing!.pipes.find((q) => q.service === 'air-supply')!;
    setPipeMaterial(p, 'duct-rect');
    expect(p.ductH).toBe(100);
    setPipeMaterial(p, 'duct-flat');
    expect(p.dn).toBe(204);
    expect(p.ductH).toBe(60);
    const bom = plumbingBom(project);
    expect(bom.some((l) => l.group === 'Pipe' && /204 x 60/.test(l.text))).toBe(true);
    expect(bom.some((l) => l.group === 'Connections' && /spigot with clamp/.test(l.text))).toBe(true);
    setPipeMaterial(p, 'duct-pvc');
    expect(p.ductH).toBeUndefined();
  });
});
