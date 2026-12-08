// The old house: two storeys of brick, a gable roof, a gas furnace in the utility room with its chimney going up through both floors and the
// roof, a two-pipe radiator system on every floor, a large kitchen, four bedrooms and two bathrooms (a bath and a shower). Built by running
// the stages of the workflow on the drawn plans.
import { placeFloorPanel } from '../floor';
import { addNode, addPlumbMarker } from '../plumbing';
import { buildPanelDevices } from '../plumbExamples';
import { createPlumbPanel } from '../plumbDevices';
import { createItem, createPanel, createProject } from '../project';
import { buildingRect, makeRoof } from '../roof';
import { solveRoof } from '../roofSolve';
import { addStair } from '../stairs';
import { STAGE } from '../stageNo';
import { wireBoard, wireMedia } from './boards';
import { against, door, free, name, newPlan, opening, px, row, walls, window } from './kit';
import { acceptDevices, connectAndRoute, syncAll } from './pipeline';
import type { FloorPlan, Project } from '../types';

const EXT = 300;
const INT = 150;

function ground(project: Project): FloorPlan {
  const plan = newPlan(project, 'Ground floor', { w: 11.4, h: 9.4, ceilingMm: 2600 });
  walls(plan, [[0.2, 0.2], [11.2, 0.2], [11.2, 9.2], [0.2, 9.2]], EXT, true);
  walls(plan, [[0.2, 5.0], [11.2, 5.0]], INT);
  walls(plan, [[5.6, 0.2], [5.6, 5.0]], INT);
  walls(plan, [[4.6, 5.0], [4.6, 9.2]], INT);
  walls(plan, [[7.4, 5.0], [7.4, 9.2]], INT);
  walls(plan, [[9.4, 5.0], [9.4, 9.2]], INT);
  walls(plan, [[9.4, 7.0], [11.2, 7.0]], INT);
  name(plan, 'Living room', [2.9, 2.6]);
  name(plan, 'Kitchen', [8.4, 2.6]);
  name(plan, 'Dining room', [2.4, 7.1]);
  name(plan, 'Hall', [6.0, 7.1]);
  name(plan, 'Utility room', [8.4, 7.1]);
  name(plan, 'WC', [10.3, 6.0]);
  name(plan, 'Pantry', [10.3, 8.1]);
  door(plan, [6.0, 9.2], 1000);
  door(plan, [5.1, 5.0], 900, 'left');
  door(plan, [6.1, 5.0], 800);
  door(plan, [4.6, 6.2], 900);
  door(plan, [8.7, 5.0], 800);
  door(plan, [10.3, 5.0], 700, 'left');
  door(plan, [9.4, 8.2], 700);
  door(plan, [2.0, 5.0], 1000, 'none');
  window(plan, [2.9, 0.2], 2000);
  window(plan, [0.2, 2.6], 1200);
  window(plan, [9.0, 0.2], 2000);
  window(plan, [11.2, 2.6], 1400);
  window(plan, [0.2, 7.1], 1400);
  window(plan, [2.4, 9.2], 1600);
  window(plan, [7.9, 9.2], 600, 1300, 600);
  window(plan, [11.2, 6.0], 600, 1300, 600);
  window(plan, [11.2, 8.1], 600, 1300, 600);
  const stair = addStair(plan, 'straight', { x: px(6.9), y: px(7.1) });
  Object.assign(stair, { widthMm: 800, lengthMm: 3000, angle: 270 });

  // living room: the sofa faces the TV on the east wall, two armchairs, a coffee table, a bookshelf, a radiator on the south wall
  against(plan, 'sofa', [0.85, 2.3]);
  row(plan, 'e', 5.6, 1.5, ['tv-unit']);
  free(plan, 'coffee-table', [2.9, 2.3], 90);
  row(plan, 'n', 0.2, 1.9, ['armchair', 'armchair']);
  row(plan, 'n', 0.2, 4.0, ['bookshelf']);
  row(plan, 's', 5.0, 2.8, [['hvac-radiator', { width: 1600, type: 33 }]]);
  // kitchen: a long counter, the island with stools, a radiator under the east window
  row(plan, 'n', 0.2, 5.8, ['tall-cabinet', 'fridge', 'base-cabinet', 'hob', 'base-cabinet', 'kitchen-sink', 'dishwasher']);
  free(plan, 'kitchen-island', [8.4, 2.8]);
  for (const x of [7.7, 8.4, 9.1]) free(plan, 'chair', [x, 3.75], 180);
  row(plan, 'e', 11.2, 1.8, [['hvac-radiator', { width: 1600, type: 33 }]]);
  // dining room: a table for six, a dresser, a radiator under the south window
  free(plan, 'dining-table', [2.4, 7.1], 0, { width: 2000, depth: 1000 });
  for (const x of [1.7, 2.4, 3.1]) free(plan, 'chair', [x, 6.3], 0);
  for (const x of [1.7, 2.4, 3.1]) free(plan, 'chair', [x, 7.9], 180);
  row(plan, 'w', 0.2, 7.9, ['dresser']);
  row(plan, 's', 9.2, 1.7, [['hvac-radiator', { width: 1200, type: 33 }]]);
  // hall: a coat wardrobe, a radiator by the front door
  row(plan, 'w', 4.6, 7.4, [['wardrobe', { width: 1000 }]]);
  row(plan, 's', 9.2, 4.75, [['hvac-radiator', { width: 700, type: 33 }]]);
  // utility room: the furnace with its chimney, the hot water tank, the washing machine and a dryer, a softener
  row(plan, 's', 9.2, 7.9, ['hvac-furnace-gas']);
  row(plan, 'w', 7.4, 8.2, [['water-heater', { litres: 150 }]]);
  free(plan, 'hvac-chimney', [8.85, 8.8]);
  row(plan, 'w', 7.4, 5.3, ['washer', 'washer', 'softener']);
  // WC and pantry
  row(plan, 's', 7.0, 9.55, ['basin']);
  row(plan, 's', 7.0, 10.3, ['wc']);
  row(plan, 'e', 11.2, 5.2, [['hvac-radiator', { width: 600 }]]);
  row(plan, 'n', 7.0, 9.6, [['bookshelf', { width: 700 }], ['bookshelf', { width: 700 }]]);
  return plan;
}

function first(project: Project): FloorPlan {
  const plan = newPlan(project, 'First floor', { w: 11.4, h: 9.4, elevationMm: 2850, ceilingMm: 2500 });
  walls(plan, [[0.2, 0.2], [11.2, 0.2], [11.2, 9.2], [0.2, 9.2]], EXT, true);
  walls(plan, [[0.2, 4.4], [11.2, 4.4]], INT);
  walls(plan, [[0.2, 5.6], [11.2, 5.6]], INT);
  walls(plan, [[4.8, 0.2], [4.8, 4.4]], INT);
  walls(plan, [[8.0, 0.2], [8.0, 4.4]], INT);
  walls(plan, [[3.6, 5.6], [3.6, 9.2]], INT);
  walls(plan, [[6.0, 5.6], [6.0, 9.2]], INT);
  walls(plan, [[7.4, 5.6], [7.4, 9.2]], INT);
  name(plan, 'Bedroom 1', [2.5, 2.3]);
  name(plan, 'Bedroom 2', [6.4, 2.3]);
  name(plan, 'Bedroom 3', [9.6, 2.3]);
  name(plan, 'Landing', [5.7, 5.0]);
  name(plan, 'Bedroom 4', [1.9, 7.4]);
  name(plan, 'Bathroom', [4.8, 7.4]);
  name(plan, 'Stairs', [6.7, 7.4]);
  name(plan, 'Shower room', [9.3, 7.4]);
  door(plan, [2.5, 4.4], 800);
  door(plan, [6.4, 4.4], 800);
  door(plan, [9.6, 4.4], 800);
  door(plan, [1.9, 5.6], 800);
  door(plan, [4.8, 5.6], 700);
  door(plan, [9.3, 5.6], 700);
  opening(plan, [6.7, 5.6], 1000);
  window(plan, [2.5, 0.2], 1800);
  window(plan, [0.2, 2.3], 1200);
  window(plan, [6.4, 0.2], 1400);
  window(plan, [9.6, 0.2], 1400);
  window(plan, [11.2, 2.3], 1200);
  window(plan, [0.2, 7.4], 1200);
  window(plan, [1.9, 9.2], 1400);
  window(plan, [4.8, 9.2], 600, 1300, 600);
  window(plan, [10.3, 9.2], 800, 1100, 800);
  window(plan, [11.2, 7.4], 800, 1100, 800);
  window(plan, [0.2, 5.0], 800);
  window(plan, [11.2, 5.0], 800);
  // bedroom 1: the double bed with night stands, a wardrobe, a radiator
  row(plan, 'n', 0.2, 1.3, ['nightstand', 'bed', 'nightstand']);
  row(plan, 'e', 4.8, 1.3, ['wardrobe']);
  row(plan, 'w', 0.2, 1.6, [['hvac-radiator', { width: 1200, type: 33 }]]);
  // bedroom 2 and 3
  row(plan, 'n', 0.2, 5.2, ['nightstand', 'bed', 'nightstand']);
  row(plan, 'w', 4.8, 2.3, ['wardrobe']);
  row(plan, 'e', 8.0, 1.0, [['hvac-radiator', { width: 1000, type: 33 }]]);
  row(plan, 'n', 0.2, 8.4, ['nightstand', 'bed', 'nightstand']);
  row(plan, 'w', 8.0, 2.4, ['wardrobe']);
  row(plan, 'e', 11.2, 1.7, [['hvac-radiator', { width: 1000, type: 33 }]]);
  // bedroom 4: a bed against the west wall, a wardrobe, a radiator under the window
  against(plan, 'bed', [1.35, 8.0]);
  row(plan, 'e', 3.6, 7.0, ['wardrobe']);
  row(plan, 's', 9.2, 1.3, [['hvac-radiator', { width: 800, type: 33 }]]);
  // the bathroom with the bath
  row(plan, 'w', 3.6, 6.7, ['bath']);
  row(plan, 'e', 6.0, 7.0, ['wc']);
  row(plan, 'e', 6.0, 7.5, ['basin']);
  row(plan, 's', 9.2, 4.0, [['hvac-radiator-towel', { width: 500, height: 1200 }]]);
  // the shower room: shower, WC, two basins, a towel radiator, the chimney goes by
  row(plan, 'e', 11.2, 5.8, ['shower']);
  row(plan, 'e', 11.2, 7.2, ['wc']);
  row(plan, 's', 9.2, 9.5, ['basin', 'basin']);
  free(plan, 'hvac-chimney', [8.85, 8.8]);
  row(plan, 'w', 7.4, 6.3, [['hvac-radiator-towel', { width: 500, height: 1800 }]]);
  // the landing
  row(plan, 'w', 0.2, 4.7, [['hvac-radiator', { width: 800, type: 33 }]]);
  return plan;
}

export function drawOldHouse(project: Project): { ground: FloorPlan; first: FloorPlan } {
  const g = ground(project);
  const f = first(project);
  return { ground: g, first: f };
}

export function buildOldHouse(): Project {
  const project = createProject('Old house');
  project.author = 'HomeCraft examples';
  project.settings.insulation = 'old';
  const { ground: g, first: f } = drawOldHouse(project);
  // the roof: a gable roof over both floors, the ridge along the long side; the chimney comes out of it
  const rect = buildingRect(project)!;
  project.roof = makeRoof('gable', rect, { pitchDeg: 38, overhangMm: 500, ridge: 'x' });
  solveRoof(project.roof);
  // the panels
  const board = project.panels[0];
  Object.assign(board, { name: 'House board', code: 'DB1', floor: g.name, room: 'Utility room' });
  const media = createPanel('Media cabinet', { floor: g.name, room: 'Hall', code: 'MC1', rails: [{ id: 'm1', modules: 12 }] });
  media.items.push(createItem('keystone', { description: 'Patch panel', params: { rows: 2, cols: 12 }, bar: { section: 'main', edge: 'bottom' } } as never));
  project.panels.push(media);
  placeFloorPanel(g, board.id, 748, 680);
  placeFloorPanel(f, board.id, 732, 680);
  placeFloorPanel(g, media.id, 468, 880);
  placeFloorPanel(f, media.id, 468, 880);
  const water = createPlumbPanel('Water and heating panel', { code: 'WP1', room: 'Utility room', floor: g.name });
  project.plumbingPanels = [water];
  addPlumbMarker(g, water.id, 748, 760);
  addPlumbMarker(f, water.id, 732, 760);
  const down = addNode(g, 'exit', 'waste', px(8.0), px(9.15));
  down.label = 'Sewer exit';
  const up = addNode(f, 'exit', 'waste', px(8.0), px(9.15));
  up.label = 'Stack to the ground floor';
  up.stack = { plan: g.id, node: down.id };
  acceptDevices(project);
  const route = connectAndRoute(project);
  buildPanelDevices(project, water, { name: water.name, code: 'WP1', room: 'Utility room', litres: 150 });
  syncAll(project);
  wireBoard(project, board, { phases: 3, mainA: 40, group: 7 });
  wireMedia(project, media);
  syncAll(project);
  project.stage = STAGE.review;
  (project as Project & { _report?: unknown })._report = route;
  return project;
}
