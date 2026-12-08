// The apartment example: one bedroom, one bathroom, a small kitchen, a living room and a hall in about 52 m2, heated by radiators from the
// district heating unit by the door, with a small electrical board and a media cabinet. Built by running the stages of the workflow.
import { createItem, createPanel, createProject } from '../project';
import { addPlumbMarker, addNode } from '../plumbing';
import { buildPanelDevices } from '../plumbExamples';
import { createPlumbPanel } from '../plumbDevices';
import { placeFloorPanel } from '../floor';
import { syncAll, acceptDevices, connectAndRoute } from './pipeline';
import { wireBoard, wireMedia } from './boards';
import { STAGE } from '../stageNo';
import { door, free, name, newPlan, row, walls, window, against } from './kit';
import type { Project } from '../types';

/** The walls, doors, windows and furniture (stage 1 and 4 of the workflow). */
export function drawApartment(project: Project) {
  const plan = newPlan(project, '3rd floor', { w: 8.4, h: 7, ceilingMm: 2500 });
  // the outer walls and the inner ones
  walls(plan, [[0.2, 0.2], [8.2, 0.2], [8.2, 6.8], [0.2, 6.8]], 150, true);
  walls(plan, [[0.2, 3.6], [8.2, 3.6]], 100);
  walls(plan, [[5.0, 0.2], [5.0, 3.6]], 100);
  walls(plan, [[4.0, 3.6], [4.0, 6.8]], 100);
  walls(plan, [[5.8, 3.6], [5.8, 6.8]], 100);
  name(plan, 'Living room', [2.4, 1.9]);
  name(plan, 'Kitchen', [6.6, 1.9]);
  name(plan, 'Bedroom', [2.1, 5.2]);
  name(plan, 'Hall', [4.9, 5.2]);
  name(plan, 'Bathroom', [7.0, 5.2]);
  // the way in, and the doors of the rooms
  door(plan, [4.9, 6.8], 900);
  door(plan, [4.0, 5.7], 800, 'left');
  door(plan, [5.8, 5.7], 700, 'right');
  door(plan, [4.5, 3.6], 800);
  door(plan, [5.4, 3.6], 800, 'left');
  // windows
  window(plan, [1.6, 0.2], 1800, 900, 1400);
  window(plan, [0.2, 2.2], 1200);
  window(plan, [6.8, 0.2], 1200);
  window(plan, [8.2, 1.9], 1000);
  window(plan, [0.2, 5.4], 1400);
  window(plan, [2.0, 6.8], 1200);
  window(plan, [7.0, 6.8], 600, 1300, 600);
  // living room: the sofa faces the TV, a bookshelf, a radiator under the west window
  against(plan, 'sofa', [3.2, 0.5]);
  row(plan, 's', 3.6, 0.7, ['tv-unit']);
  free(plan, 'coffee-table', [3.2, 2.0]);
  row(plan, 'e', 5.0, 0.5, ['bookshelf']);
  row(plan, 'w', 0.2, 1.7, [['hvac-radiator', { width: 1000 }]]);
  against(plan, 'lamp-floor', [0.5, 3.3]);
  // kitchen: a counter along the north wall, a table with two chairs, a radiator under the east window
  row(plan, 'n', 0.2, 5.1, ['fridge', 'kitchen-sink', 'dishwasher', 'hob']);
  free(plan, 'dining-table', [7.0, 2.4], 0, { width: 1000, depth: 700 });
  free(plan, 'chair', [6.75, 1.75], 0);
  free(plan, 'chair', [7.25, 1.75], 0);
  row(plan, 'e', 8.2, 1.5, [['hvac-radiator', { width: 800 }]]);
  free(plan, 'pendant', [7.0, 2.4]);
  // bedroom: the bed with a night stand on each side, a wardrobe, a radiator under the west window
  row(plan, 'n', 3.6, 0.3, ['nightstand', 'bed', 'nightstand']);
  row(plan, 'e', 4.0, 3.75, [['wardrobe', { width: 1000 }]]);
  row(plan, 'w', 0.2, 5.0, [['hvac-radiator', { width: 1000 }]]);
  // bathroom: bath, washing machine, basin, WC and a towel radiator
  row(plan, 'n', 3.6, 5.9, ['bath']);
  row(plan, 'e', 8.2, 4.6, ['washer']);
  row(plan, 's', 6.8, 6.2, ['basin']);
  row(plan, 's', 6.8, 7.0, ['wc']);
  row(plan, 'e', 8.2, 5.4, [['hvac-radiator-towel', { width: 500, height: 1000 }]]);
  // hall: a radiator and the district heating unit
  row(plan, 'w', 4.0, 4.5, [['hvac-radiator', { width: 600 }]]);
  row(plan, 'e', 5.8, 4.5, ['hvac-district-unit']);
  // hot water: an electric tank in the bathroom
  row(plan, 'w', 5.8, 4.45, ['water-heater']);
  return plan;
}

export function buildApartment(): Project {
  const project = createProject('Apartment');
  project.author = 'HomeCraft examples';
  project.settings.insulation = 'standard';
  const plan = drawApartment(project);
  // the panels: an electrical board and a media cabinet in the hall, the water panel beside the heating unit
  const board = project.panels[0];
  Object.assign(board, { name: 'Apartment board', code: 'DB1', floor: plan.name, room: 'Hall' });
  const media = createPanel('Media cabinet', { floor: plan.name, room: 'Hall', code: 'MC1', rails: [{ id: 'm1', modules: 12 }] });
  media.items.push(createItem('keystone', { description: 'Patch panel', params: { rows: 2, cols: 12 }, bar: { section: 'main', edge: 'bottom' } } as never));
  project.panels.push(media);
  placeFloorPanel(plan, board.id, 408, 630);
  placeFloorPanel(plan, media.id, 408, 430);
  const water = createPlumbPanel('Water panel', { code: 'WP1', room: 'Hall', floor: plan.name });
  project.plumbingPanels = [water];
  addPlumbMarker(plan, water.id, 572, 410);
  addNode(plan, 'exit', 'waste', 760, 675);
  acceptDevices(project);
  const route = connectAndRoute(project);
  buildPanelDevices(project, water, { name: water.name, code: 'WP1', room: 'Hall', litres: 80 });
  syncAll(project);
  wireBoard(project, board, { phases: 3, mainA: 40 });
  wireMedia(project, media);
  syncAll(project);
  project.stage = STAGE.review;
  (project as Project & { _report?: unknown })._report = route;
  return project;
}
