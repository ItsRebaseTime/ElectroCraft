// The modern house: one storey, a flat roof with solar panels, a hybrid inverter and batteries, an air-to-water heat pump heating every room
// through its own floor heating zone, ventilation with heat recovery, a server room, a media panel and one large electrical panel, a garage with
// an EV charger, a home cinema, three bedrooms, an office, a large bathroom and a large kitchen with an island.
import { placeFloorPanel } from '../floor';
import { objectsOf } from '../furniture';
import { addNode, addPlumbMarker } from '../plumbing';
import { buildPanelDevices } from '../plumbExamples';
import { createPlumbPanel } from '../plumbDevices';
import { createItem, createPanel, createProject } from '../project';
import { buildingRect, makeRoof } from '../roof';
import { solveRoof } from '../roofSolve';
import { createSolar, fillFace } from '../solar';
import { STAGE } from '../stageNo';
import { addZone } from '../zones';
import { wireBoard, wireMedia } from './boards';
import { against, door, free, name, newPlan, opening, px, row, walls, window } from './kit';
import { acceptDevices, connectAndRoute, syncAll } from './pipeline';
import type { FloorPlan, Project } from '../types';

const EXT = 350;
const INT = 100;

/** A floor heating zone over a rectangle of a room (m), kept off the walls. */
function zone(plan: FloorPlan, label: string, x1: number, y1: number, x2: number, y2: number) {
  const z = addZone(plan, 'heat-water', [{ x: px(x1), y: px(y1) }, { x: px(x2), y: px(y1) }, { x: px(x2), y: px(y2) }, { x: px(x1), y: px(y2) }], label);
  if (typeof z === 'string') throw new Error(`${label}: ${z}`);
  return z;
}

export function drawModernHouse(project: Project): FloorPlan {
  const plan = newPlan(project, 'Ground floor', { w: 24.8, h: 13.6, ceilingMm: 2700 });
  walls(plan, [[0.2, 0.2], [22.2, 0.2], [22.2, 13.2], [0.2, 13.2]], EXT, true);
  // the north band: the open plan living room, the cinema, the garage and the plant room; the hall; the south band of the bedrooms
  walls(plan, [[0.2, 6.2], [22.2, 6.2]], INT);
  walls(plan, [[0.2, 7.4], [22.2, 7.4]], INT);
  walls(plan, [[9.0, 0.2], [9.0, 6.2]], INT);
  walls(plan, [[13.4, 0.2], [13.4, 6.2]], INT);
  walls(plan, [[19.6, 0.2], [19.6, 6.2]], INT);
  for (const x of [5.2, 8.8, 12.4, 15.4, 17.8]) walls(plan, [[x, 7.4], [x, 13.2]], INT);
  walls(plan, [[17.8, 11.4], [22.2, 11.4]], INT);
  name(plan, 'Living room', [2.4, 3.0]);
  name(plan, 'Cinema', [11.2, 3.2]);
  name(plan, 'Garage', [16.5, 3.4]);
  name(plan, 'Plant room', [20.9, 3.2]);
  name(plan, 'Hall', [11.0, 6.8]);
  name(plan, 'Master bedroom', [2.7, 10.3]);
  name(plan, 'Bedroom 2', [7.0, 10.3]);
  name(plan, 'Bedroom 3', [10.6, 10.3]);
  name(plan, 'Home office', [13.9, 10.3]);
  name(plan, 'Server room', [16.6, 10.3]);
  name(plan, 'Large bathroom', [20.0, 9.4]);
  name(plan, 'Laundry', [20.0, 12.3]);
  // doors and openings
  opening(plan, [5.0, 6.2], 2400);
  door(plan, [11.2, 6.2], 900);
  door(plan, [19.0, 6.2], 900);
  door(plan, [20.9, 6.2], 900);
  door(plan, [22.2, 6.8], 1000, 'left');
  door(plan, [2.7, 7.4], 900);
  door(plan, [7.0, 7.4], 800);
  door(plan, [10.6, 7.4], 800);
  door(plan, [13.9, 7.4], 800);
  door(plan, [16.6, 7.4], 800);
  door(plan, [19.0, 7.4], 900);
  door(plan, [19.0, 11.4], 800);
  door(plan, [16.5, 0.2], 2500, 'none');
  // windows: big glazing to the north in the living room, the bedrooms to the south
  window(plan, [3.6, 0.2], 3000, 600, 2000);
  window(plan, [7.5, 0.2], 1600, 1000, 1000);
  window(plan, [0.2, 3.2], 2000, 600, 1800);
  window(plan, [20.9, 0.2], 600, 1400, 600);
  window(plan, [2.7, 13.2], 2400, 700, 1800);
  window(plan, [7.0, 13.2], 1800, 900, 1400);
  window(plan, [10.6, 13.2], 1800, 900, 1400);
  window(plan, [13.9, 13.2], 1800, 900, 1400);
  window(plan, [20.0, 13.2], 1800, 1100, 1000);
  window(plan, [22.2, 9.4], 1200, 1100, 1000);
  window(plan, [22.2, 12.3], 800, 1100, 800);

  // ---- the open plan: the living room, the dining table and the large kitchen with its island
  row(plan, 'n', 0.2, 1.0, ['tv-unit']);
  free(plan, 'sofa', [1.9, 2.9], 180);
  free(plan, 'coffee-table', [1.9, 1.7]);
  row(plan, 'w', 0.2, 1.2, ['armchair']);
  row(plan, 'w', 0.2, 4.4, ['bookshelf', 'bookshelf']);
  free(plan, 'dining-table', [3.7, 4.5], 0, { width: 2200, depth: 1000 });
  for (const x of [3.1, 3.7, 4.3]) free(plan, 'chair', [x, 3.6], 0);
  for (const x of [3.1, 3.7, 4.3]) free(plan, 'chair', [x, 5.4], 180);
  row(plan, 'n', 0.2, 5.3, ['tall-cabinet', 'fridge', 'base-cabinet', 'hob', 'kitchen-sink']);
  free(plan, 'kitchen-island', [7.0, 2.9], 0, { width: 2800 });
  for (const x of [5.9, 6.6, 7.3, 8.0]) free(plan, 'chair', [x, 3.75], 180);
  row(plan, 'e', 9.0, 1.2, ['dishwasher']);
  free(plan, 'pendant', [7.0, 2.9]);
  // ---- the home cinema
  row(plan, 'n', 0.2, 9.7, ['cinema-screen']);
  free(plan, 'sofa', [11.2, 2.9], 180);
  free(plan, 'sofa', [11.2, 4.3], 180);
  free(plan, 'projector', [11.2, 3.6]);
  row(plan, 'e', 13.4, 1.5, ['tv-unit']);
  // ---- the garage with two cars and the charger
  free(plan, 'car', [15.0, 3.1]);
  free(plan, 'car', [17.6, 3.1]);
  row(plan, 'e', 19.6, 4.6, ['ev-charger']);
  // ---- the plant room: batteries, the inverter, the hot water tank, the ventilation unit with its hoods
  row(plan, 'n', 0.2, 19.8, ['hvac-hrv-floor', 'water-heater']);
  row(plan, 'w', 19.6, 1.9, ['solar-battery', 'solar-battery']);
  row(plan, 'e', 22.2, 1.4, ['solar-inverter-hybrid']);
  row(plan, 'e', 22.2, 3.4, ['hvac-intake', 'hvac-exhaust-hood']);
  free(plan, 'hvac-heat-pump-outdoor', [23.6, 3.0], 270);
  // ---- the bedrooms
  against(plan, 'bed', [4.15, 10.2]);
  row(plan, 'e', 5.2, 8.9, ['nightstand']);
  row(plan, 'e', 5.2, 11.1, ['nightstand']);
  row(plan, 'w', 0.2, 8.3, [['wardrobe', { width: 1800 }], ['wardrobe', { width: 1800 }]]);
  against(plan, 'bed', [7.75, 10.5]);
  row(plan, 'w', 5.2, 8.6, ['wardrobe']);
  against(plan, 'bed', [11.35, 10.5]);
  row(plan, 'w', 8.8, 8.6, ['wardrobe']);
  // ---- the home office and the server room
  row(plan, 's', 13.2, 13.0, ['desk']);
  free(plan, 'chair', [13.7, 11.8], 0);
  row(plan, 'w', 12.4, 8.3, ['bookshelf', 'bookshelf']);
  row(plan, 'e', 17.8, 9.6, ['server-rack', 'server-rack']);
  // ---- the large bathroom and the laundry
  free(plan, 'shower', [21.57, 7.92], 0);
  row(plan, 'e', 22.2, 8.6, ['bath']);
  row(plan, 'w', 17.8, 8.6, ['basin', 'basin']);
  row(plan, 's', 11.4, 20.0, ['wc']);
  row(plan, 's', 13.2, 18.3, ['washer', 'washer']);
  // lights over the rooms
  for (const at of [[2.4, 2.4], [2.4, 4.4], [11.2, 3.2], [2.7, 10.3], [7.0, 10.3], [10.6, 10.3], [13.9, 10.3]] as [number, number][]) free(plan, 'ceiling-light', at);
  return plan;
}

/** The ventilation: supply to the rooms to live in, extract from the wet and technical rooms, in equal amounts. */
function ventilation(plan: FloorPlan) {
  for (const at of [[3.4, 3.2], [12.2, 3.6], [3.6, 11.2], [7.0, 11.0], [10.6, 11.0], [14.4, 11.2]] as [number, number][]) free(plan, 'hvac-diffuser-supply', at);
  for (const at of [[7.0, 0.9], [20.0, 9.4], [20.0, 12.3], [16.6, 10.3], [11.0, 6.8], [20.9, 5.0]] as [number, number][]) free(plan, 'hvac-diffuser-extract', at);
}

/** A floor heating zone in every room that is lived in: its own loop, its own valve at the manifold. */
function heating(plan: FloorPlan) {
  zone(plan, 'Living room floor', 0.7, 0.7, 4.7, 5.8);
  zone(plan, 'Kitchen floor', 4.9, 0.7, 8.6, 5.8);
  zone(plan, 'Cinema floor', 9.4, 0.7, 13.0, 5.8);
  zone(plan, 'Hall floor', 0.7, 6.5, 21.7, 7.1);
  zone(plan, 'Master bedroom floor', 0.7, 7.9, 4.8, 12.7);
  zone(plan, 'Bedroom 2 floor', 5.6, 7.9, 8.4, 12.7);
  zone(plan, 'Bedroom 3 floor', 9.2, 7.9, 12.0, 12.7);
  zone(plan, 'Office floor', 12.8, 7.9, 15.0, 12.7);
  zone(plan, 'Bathroom floor', 18.2, 7.9, 21.8, 11.0);
  zone(plan, 'Laundry floor', 18.2, 11.8, 21.8, 12.8);
}

export function buildModernHouse(): Project {
  const project = createProject('Modern house');
  project.author = 'HomeCraft examples';
  project.settings.insulation = 'passive';
  const plan = drawModernHouse(project);
  ventilation(plan);
  heating(plan);
  // the roof: flat, with a parapet, and the solar panels on racks
  const rect = buildingRect(project)!;
  project.roof = makeRoof('flat', rect, { overhangMm: 0, parapetMm: 400 });
  solveRoof(project.roof);
  // the panels: one large electrical panel in the plant room, the media panel by the server room
  const board = project.panels[0];
  Object.assign(board, { name: 'Main panel', code: 'DB1', floor: plan.name, room: 'Plant room' });
  const media = createPanel('Media panel', { floor: plan.name, room: 'Server room', code: 'MC1', rails: [{ id: 'm1', modules: 12 }] });
  media.items.push(createItem('keystone', { description: 'Patch panel', params: { rows: 4, cols: 24 }, bar: { section: 'main', edge: 'bottom' } } as never));
  project.panels.push(media);
  placeFloorPanel(plan, board.id, px(19.7), px(5.0));
  placeFloorPanel(plan, media.id, px(15.5), px(8.4));
  const water = createPlumbPanel('Water and heating panel', { code: 'WP1', room: 'Plant room', floor: plan.name });
  project.plumbingPanels = [water];
  addPlumbMarker(plan, water.id, px(19.7), px(3.6));
  addNode(plan, 'exit', 'waste', px(7.6), px(0.5)).label = 'Sewer exit (kitchen)';
  addNode(plan, 'exit', 'waste', px(20.6), px(13.0)).label = 'Sewer exit (bathrooms)';
  // solar: racks on the flat roof, wired in two strings to the hybrid inverter
  const solar = createSolar();
  solar.site = { lat: 48.2, lon: 16.4, northDeg: 0, albedo: 0.2, sky: 0.6 };
  const face = project.roof.faces[0];
  solar.panels = fillFace(project.roof, face, { model: 'mono-450', setbackMm: 1500, tiltDeg: 12, facing: 180 }).slice(0, 30);
  project.solar = solar;
  // the condensate of the outdoor unit runs into the ground, not into the sewer
  acceptDevices(project, (s) => s.need === 'hp-waste');
  const inverter = objectsOf(plan).find((o) => o.def === 'solar-inverter-hybrid')!;
  solar.strings = [
    { id: 'string1', panels: solar.panels.slice(0, 15).map((p) => p.id), inverter: inverter.id, mppt: 0 },
    { id: 'string2', panels: solar.panels.slice(15, 30).map((p) => p.id), inverter: inverter.id, mppt: 1 },
  ];
  const route = connectAndRoute(project);
  buildPanelDevices(project, water, { name: water.name, code: 'WP1', room: 'Plant room', litres: 300, electricValves: true });
  syncAll(project);
  wireBoard(project, board, { phases: 3, mainA: 63, spd: true, group: 8 });
  wireMedia(project, media);
  syncAll(project);
  project.stage = STAGE.review;
  (project as Project & { _report?: unknown })._report = route;
  return project;
}
