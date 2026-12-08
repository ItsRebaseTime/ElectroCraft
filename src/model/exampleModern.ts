// Builds the "modern house" example by running the stages of the workflow on code-made walls and furniture (used by exampleModern.test.ts).
import { STAGE } from './stageNo';
import { createFloorPlan, placeFloorPanel } from './floor';
import { addObject, builtinFurniture, snapObjectToWall } from './furniture';
import './furnitureLibrary';
import { arrangeConnections } from './connections';
import { syncFloorLinks } from './floorSync';
import { createPlumbPanel } from './plumbDevices';
import { addHeatingToPanel } from './plumbExamples';
import { addNode, addPlumbMarker } from './plumbing';
import { syncPlumbingLinks } from './plumbSync';
import { acceptAllSuggestions, placeDevices } from './placement';
import { createPanel, createProject } from './project';
import { autoRoute, unroute } from './routing/autoroute';
import { addOpening, addWall } from './walls';
import { addZone } from './zones';
import type { FloorPlan, Project, Vec } from './types';

const def = (id: string) => {
  const d = builtinFurniture().find((x) => x.id === id);
  if (!d) throw new Error(`no furniture ${id}`);
  return d;
};

/** Furniture against a wall: near the given point, at the wall that is nearest. */
function against(plan: FloorPlan, id: string, at: Vec, params?: Record<string, number>) {
  const d = def(id);
  const o = addObject(plan, d, at.x, at.y, params);
  const depth = params?.depth ?? Number(d.params.find((p) => p.key === 'depth')?.default ?? 600);
  const s = snapObjectToWall(plan, depth, at, 60 + (depth * plan.pxPerM) / 2000);
  if (s) Object.assign(o, { x: s.x, y: s.y, rot: s.rot, attach: { wall: s.wall, side: s.side } });
  return o;
}

export function addFloorPlan0(): { project: Project; report: Record<string, unknown> } {
  const project = createProject('Modern house');
  project.panels = [createPanel('Main panel')];
  const plan = createFloorPlan('Ground floor');
  plan.pxPerM = 100;
  plan.w = 1300;
  plan.h = 1000;
  project.floorPlans.push(plan);

  // stage 1: walls (the east wall of the bedroom is an arc), doors, windows, heating zones
  addWall(plan, 100, 100, 600, 100);
  addWall(plan, 600, 100, 1100, 100);
  const east = addWall(plan, 1100, 100, 1100, 500);
  east.bulge = 0.12;
  addWall(plan, 1100, 500, 1100, 900);
  addWall(plan, 1100, 900, 600, 900);
  addWall(plan, 600, 900, 100, 900);
  addWall(plan, 100, 900, 100, 600);
  addWall(plan, 100, 600, 100, 100);
  addWall(plan, 600, 100, 600, 900);
  addWall(plan, 100, 600, 600, 600);
  addWall(plan, 600, 500, 1100, 500);
  addOpening(plan, 'door', { x: 480, y: 100 }, 20);
  addOpening(plan, 'door', { x: 350, y: 600 }, 20);
  addOpening(plan, 'door', { x: 600, y: 300 }, 20);
  addOpening(plan, 'door', { x: 600, y: 700 }, 20);
  addOpening(plan, 'window', { x: 200, y: 100 }, 20);
  addOpening(plan, 'window', { x: 100, y: 750 }, 20);
  addOpening(plan, 'window', { x: 850, y: 100 }, 20);
  addOpening(plan, 'window', { x: 850, y: 900 }, 20);
  const zones = [
    addZone(plan, 'heat-water', [{ x: 130, y: 130 }, { x: 570, y: 130 }, { x: 570, y: 570 }, { x: 130, y: 570 }], 'Living room floor'),
    addZone(plan, 'nogo', [{ x: 300, y: 300 }, { x: 420, y: 300 }, { x: 420, y: 400 }, { x: 300, y: 400 }], 'Stair void'),
    addZone(plan, 'heat-film', [{ x: 640, y: 540 }, { x: 1060, y: 540 }, { x: 1060, y: 860 }, { x: 640, y: 860 }], 'Bathroom floor'),
  ];
  const bad = zones.filter((z) => typeof z === 'string');

  // stage 2: the heating and ventilation equipment: a ventilation unit with heat recovery, its diffusers and wall hoods, a heat pump (with Ethernet)
  against(plan, 'hvac-hrv-floor', { x: 1090, y: 500 });
  against(plan, 'hvac-intake', { x: 560, y: 110 });
  against(plan, 'hvac-exhaust-hood', { x: 640, y: 110 });
  addObject(plan, def('hvac-diffuser-supply'), 350, 250);
  addObject(plan, def('hvac-diffuser-supply'), 880, 300);
  addObject(plan, def('hvac-diffuser-extract'), 300, 780);
  addObject(plan, def('hvac-diffuser-extract'), 900, 720);
  against(plan, 'hvac-heat-pump-indoor', { x: 1090, y: 640 });
  addObject(plan, def('hvac-heat-pump-outdoor'), 1300, 700);

  // stage 3: furniture
  against(plan, 'sofa', { x: 350, y: 545 });
  against(plan, 'tv-unit', { x: 125, y: 300 });
  against(plan, 'bookshelf', { x: 560, y: 200 });
  against(plan, 'bed', { x: 850, y: 140 });
  against(plan, 'nightstand', { x: 710, y: 130 });
  against(plan, 'nightstand', { x: 990, y: 130 });
  against(plan, 'wardrobe', { x: 700, y: 470 });
  against(plan, 'fridge', { x: 140, y: 630 });
  against(plan, 'base-cabinet', { x: 190, y: 870 });
  against(plan, 'kitchen-sink', { x: 260, y: 870 });
  against(plan, 'hob', { x: 330, y: 870 });
  against(plan, 'dishwasher', { x: 400, y: 870 });
  against(plan, 'washer', { x: 470, y: 870 });
  against(plan, 'bath', { x: 900, y: 880 });
  against(plan, 'wc', { x: 1060, y: 700 });
  against(plan, 'basin', { x: 1060, y: 600 });
  against(plan, 'desk', { x: 560, y: 450 });
  addObject(plan, def('dining-table'), 330, 720);
  addObject(plan, def('coffee-table'), 330, 440);

  // stage 3: the user places the electrical panel, the plumbing panel and the waste exit; the devices are suggested and accepted
  const main = project.panels[0];
  placeFloorPanel(plan, main.id, 112, 520);
  const pp = createPlumbPanel('Water panel');
  project.plumbingPanels = [pp];
  addPlumbMarker(plan, pp.id, 130, 880);
  addNode(plan, 'exit', 'waste', 700, 880);
  syncPlumbingLinks(project);
  placeDevices(project, plan, { rooms: true });
  const accepted = acceptAllSuggestions(project, plan);
  syncFloorLinks(project);
  syncPlumbingLinks(project);

  // stage 4: connections, stage 5: routes
  const arranged = arrangeConnections(project, plan);
  syncFloorLinks(project);
  syncPlumbingLinks(project);
  const routed = autoRoute(project, plan);
  syncFloorLinks(project);
  syncPlumbingLinks(project);
  addHeatingToPanel(project, pp);
  syncPlumbingLinks(project);
  project.stage = STAGE.review;
  return { project, report: { badZones: bad, accepted, arranged, routed } };
}


// ---------------------------------------------------------------- doing the stages on an existing plan

import { resolveFurniture } from './furniture';
import { detectRooms, flatOpenings, flatWalls, mmToPx, pointInPolygon } from './walls';

const SETS: Record<'living' | 'bedroom' | 'bath' | 'kitchen', string[]> = {
  living: ['sofa', 'tv-unit', 'bookshelf', 'armchair'],
  bedroom: ['bed', 'nightstand', 'nightstand', 'wardrobe'],
  bath: ['wc', 'basin', 'bath'],
  kitchen: ['fridge', 'kitchen-sink', 'hob', 'dishwasher', 'base-cabinet'],
};

/**
 * Put furniture into the rooms of a plan, against the walls, by size: the biggest room is the living room, then a kitchen, bedrooms
 * and a bathroom for the smallest. Items that find no free place along the walls are skipped. Returns how many were placed.
 */
export function furnishRooms(plan: FloorPlan): number {
  const rooms = detectRooms(plan).sort((a, b) => b.areaM2 - a.areaM2);
  const kinds: (keyof typeof SETS)[] = rooms.map((_, i) => (i === 0 ? 'living' : i === rooms.length - 1 && rooms.length > 2 ? 'bath' : i === 1 ? 'kitchen' : 'bedroom'));
  const doors = flatOpenings(plan).filter((o) => o.kind !== 'window');
  const flat = new Map(flatWalls(plan).map((w) => [w.id, w]));
  const doorAt = (p: Vec) =>
    doors.some((o) => {
      const w = flat.get(o.wallId);
      return !!w && Math.hypot(w.x1 + (w.x2 - w.x1) * o.t - p.x, w.y1 + (w.y2 - w.y1) * o.t - p.y) < mmToPx(plan, 1000);
    });
  const placed: { x: number; y: number; r: number }[] = [];
  let n = 0;
  rooms.forEach((room, ri) => {
    const poly = room.polygon;
    for (const id of SETS[kinds[ri]]) {
      const d = def(id);
      const r = resolveFurniture(d);
      const radius = mmToPx(plan, Math.max(r.width, r.depth)) / 2;
      let done = false;
      for (let e = 0; e < poly.length && !done; e++) {
        const a = poly[e];
        const b = poly[(e + 1) % poly.length];
        const len = Math.hypot(b.x - a.x, b.y - a.y);
        for (let s = radius + 12; s < len - radius - 12 && !done; s += Math.max(10, radius / 2)) {
          const t = s / len;
          const mid = { x: a.x + (b.x - a.x) * t, y: a.y + (b.y - a.y) * t };
          const inward = { x: room.centre.x - mid.x, y: room.centre.y - mid.y };
          const il = Math.hypot(inward.x, inward.y) || 1;
          const at = { x: mid.x + (inward.x / il) * radius, y: mid.y + (inward.y / il) * radius };
          const snap = snapObjectToWall(plan, r.depth, at, 40 + (r.depth * plan.pxPerM) / 2000);
          if (!snap || doorAt(snap) || placed.some((q) => Math.hypot(q.x - snap.x, q.y - snap.y) < (q.r + radius) * 0.85)) continue;
          const o = addObject(plan, d, snap.x, snap.y);
          Object.assign(o, { x: snap.x, y: snap.y, rot: snap.rot, attach: { wall: snap.wall, side: snap.side } });
          placed.push({ x: snap.x, y: snap.y, r: radius });
          done = true;
          n++;
        }
      }
    }
  });
  return n;
}

/**
 * Bring an example that was made by hand into the new system: furniture in its rooms, floor heating in the biggest room (water) and the
 * smallest (film), and all the cables and pipes it has routed inside the building. What it has (outlets, circuits, the plumbing, the
 * wiring of its panels) stays. Returns what happened per plan.
 */
export function modernize(project: Project): Record<string, unknown> {
  const report: Record<string, unknown> = {};
  for (const plan of project.floorPlans) {
    const furnished = furnishRooms(plan);
    const rooms = detectRooms(plan).sort((a, b) => b.areaM2 - a.areaM2);
    const zoneIn = (room: (typeof rooms)[number], kind: 'heat-water' | 'heat-film', name: string) => {
      const c = room.centre;
      const nodes = room.polygon.map((p) => ({ x: Math.round(c.x + (p.x - c.x) * 0.82), y: Math.round(c.y + (p.y - c.y) * 0.82) }));
      // pipes may not cross a heated floor, so nothing of the plumbing may stand in a water heated zone
      const things = [...(plan.plumbing?.fixtures ?? []), ...(plan.plumbing?.nodes ?? []), ...(plan.plumbing?.markers ?? [])];
      if (kind === 'heat-water' && things.some((t) => pointInPolygon(nodes, t))) return null;
      return addZone(plan, kind, nodes, name);
    };
    const zones: unknown[] = [];
    if (rooms.length > 2) {
      zones.push(plan.plumbing?.markers.length ? zoneIn(rooms[0], 'heat-water', `${rooms[0].name} floor heating`) : null);
      zones.push(zoneIn(rooms[rooms.length - 1], 'heat-film', `${rooms[rooms.length - 1].name} floor heating`));
    }
    report[plan.name] = { furnished, zones: zones.map((z) => (typeof z === 'string' ? z : z ? 'ok' : 'skipped')) };
  }
  syncPlumbingLinks(project);
  for (const plan of project.floorPlans) {
    // what is new (the thermostats of the heating zones, the heating pipes) is connected; the old connections stay
    const r = arrangeConnections(project, plan);
    (report[plan.name] as Record<string, unknown>).arranged = { circuits: r.circuits, pipes: r.pipes };
  }
  syncFloorLinks(project);
  syncPlumbingLinks(project);
  for (const plan of project.floorPlans) {
    unroute(plan);
    const routed = autoRoute(project, plan);
    (report[plan.name] as Record<string, unknown>).routed = routed;
  }
  syncFloorLinks(project);
  syncPlumbingLinks(project);
  for (const panel of project.plumbingPanels ?? []) addHeatingToPanel(project, panel);
  syncPlumbingLinks(project);
  // no stage: these open in free editing, on the panel, like before
  delete project.stage;
  return report;
}
