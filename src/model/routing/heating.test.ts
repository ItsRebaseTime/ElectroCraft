import { describe, expect, it } from 'vitest';
import { createFloorPlan } from '../floor';
import { createProject } from '../project';
import { addPlumbMarker } from '../plumbing';
import { addWall } from '../walls';
import { addZone, syncZonePorts } from '../zones';
import { arrangeConnections } from '../connections';
import { autoRoute, routeSummary } from './autoroute';
import { syncPlumbingLinks } from '../plumbSync';
import { createPlumbPanel } from '../plumbDevices';

describe('floor heating pipes', () => {
  const make = () => {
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
    return { project, plan };
  };

  it('gives a water zone a supply and a return that follow the zone, piped to the panel and routed under the floor', () => {
    const { project, plan } = make();
    const zone = addZone(plan, 'heat-water', [{ x: 300, y: 200 }, { x: 600, y: 200 }, { x: 600, y: 450 }, { x: 300, y: 450 }]);
    expect(typeof zone).not.toBe('string');
    const panel = createPlumbPanel('Heating');
    project.plumbingPanels = [panel];
    addPlumbMarker(plan, panel.id, 150, 150);
    expect(syncZonePorts(plan)).toBe(true);
    expect(plan.plumbing!.nodes.filter((n) => n.kind === 'port')).toHaveLength(2);
    expect(syncZonePorts(plan)).toBe(false);
    const r = arrangeConnections(project, plan);
    expect(r.pipes).toBe(2);
    expect(plan.plumbing!.pipes.every((p) => p.service === 'heat' && p.routed === false)).toBe(true);
    const rep = autoRoute(project, plan);
    expect(rep.failed).toEqual([]);
    expect(rep.routed).toBe(2);
    expect(routeSummary(plan).find((t) => t.type === 'heat')).toMatchObject({ total: 2, routed: 2 });
    // removing the zone removes its connections and pipes
    plan.zones = [];
    syncPlumbingLinks(project);
    expect(plan.plumbing!.nodes.filter((n) => n.kind === 'port')).toHaveLength(0);
    expect(plan.plumbing!.pipes).toHaveLength(0);
  });
});
