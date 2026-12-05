// Builds the "modern house" example by running the stages of the workflow on code-made walls and furniture (used by exampleModern.test.ts).
import { createFloorPlan, placeFloorPanel } from './floor';
import { addObject, builtinFurniture, snapObjectToWall } from './furniture';
import './furnitureLibrary';
import { arrangeConnections } from './connections';
import { syncFloorLinks } from './floorSync';
import { createPlumbPanel } from './plumbDevices';
import { addNode, addPlumbMarker } from './plumbing';
import { syncPlumbingLinks } from './plumbSync';
import { acceptAllSuggestions, placeDevices } from './placement';
import { createPanel, createProject } from './project';
import { autoRoute } from './routing/autoroute';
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
  const s = snapObjectToWall(plan, depth, at, 60);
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

  // stage 2: furniture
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
  project.stage = 6;
  return { project, report: { badZones: bad, accepted, arranged, routed } };
}

