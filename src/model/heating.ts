// Heating of a building: what the radiators, the floor heating zones and the furnaces give, what the rooms need, and the checks
// that follow (a room without heating, an emitter too small for its room, a furnace without a chimney, a chimney that stops under a floor).
import { furnitureDef, objectsOf, paramValues } from './furniture';
import './furnitureLibrary';
import { toWorld } from './floor3d';
import { detectRooms, pointInPolygon } from './walls';
import { planAbove } from './stairs';
import { HEAT_SOURCES } from './plumbing';
import { zoneAreaM2, zoneKind, zonesOf } from './zones';
import type { FloorObject, FloorPlan, Project, Vec } from './types';

export type Insulation = NonNullable<Project['settings']['insulation']>;
/** Heat load per m2 of floor, W (a rough value for the room; a calculation by the heating designer replaces it). */
export const INSULATION: Record<Insulation, { label: string; wPerM2: number }> = {
  old: { label: 'Old building, little insulation', wPerM2: 110 },
  standard: { label: 'Standard', wPerM2: 70 },
  good: { label: 'Well insulated', wPerM2: 45 },
  passive: { label: 'Passive house', wPerM2: 25 },
};
export const insulationOf = (project: Pick<Project, 'settings'>): Insulation => project.settings.insulation ?? 'standard';

/** Output of a panel radiator at 75/65/20 C: type 22, 600 mm high gives about 1.1 kW per metre; the other types and heights follow. */
const PANEL_FACTOR: Record<number, number> = { 11: 0.6, 21: 0.82, 22: 1, 33: 1.4 };
export function radiatorWatts(p: { width: number; height: number; type?: number; sections?: number }, column = false): number {
  if (column) return (p.sections ?? p.width / 46) * 14 * (p.height / 600) ** 0.9 * 10; // about 140 W a section at 600 mm
  return (p.width / 1000) * 1100 * (PANEL_FACTOR[p.type ?? 22] ?? 1) * (p.height / 600);
}

/** Heat an object gives to the room (W): a radiator its output; a furnace is a source, not an emitter. */
export function emitterWatts(project: Pick<Project, 'furnitureDefs'>, o: FloorObject): number {
  const d = furnitureDef(project, o.def);
  if (!d || d.appliance !== 'radiator') return 0;
  const v = paramValues(d, o.params);
  return Math.round(radiatorWatts({ width: v.width ?? 800, height: v.height ?? 600, type: v.type, sections: v.sections }, d.id === 'hvac-radiator-column'));
}
/** Output of a furnace or heat pump object in W (0 for other things). */
export function sourceWatts(project: Pick<Project, 'furnitureDefs'>, o: FloorObject): number {
  const d = furnitureDef(project, o.def);
  if (!d || !HEAT_SOURCES.includes(d.appliance ?? '')) return 0;
  const v = paramValues(d, o.params);
  return (v.kw ?? 0) * 1000;
}
const isFurnace = (project: Pick<Project, 'furnitureDefs'>, o: FloorObject) => furnitureDef(project, o.def)?.appliance === 'furnace';
export const isChimney = (o: FloorObject) => o.def === 'hvac-chimney';

/** Rooms that are not heated as a habitable room: garages, technical rooms, stores, stairs, porches. */
const UNHEATED = /garage|boiler|utility|technical|server|store|storage|pantry|porch|attic|stair|plant|furnace|carport/i;
const WET = /bath|shower|wc|toilet/i;

export interface RoomHeat {
  name: string;
  areaM2: number;
  loadW: number;
  /** Heat from radiators and floor heating zones in the room. */
  givenW: number;
  emitters: number;
  habitable: boolean;
  center: Vec;
}

/** The heat each room needs and what is in it to give it. */
export function roomHeat(project: Project, plan: FloorPlan): RoomHeat[] {
  const wm2 = INSULATION[insulationOf(project)].wPerM2;
  const radiators = objectsOf(plan).filter((o) => emitterWatts(project, o) > 0);
  return detectRooms(plan).map((r) => {
    const habitable = !UNHEATED.test(r.name);
    let givenW = 0;
    let emitters = 0;
    for (const o of radiators) if (pointInPolygon(r.polygon, { x: o.x, y: o.y })) (givenW += emitterWatts(project, o)), emitters++;
    for (const z of zonesOf(plan)) {
      const info = zoneKind(z.kind);
      if (!info.heated || !z.nodes.length) continue;
      const c = { x: z.nodes.reduce((s, q) => s + q.x, 0) / z.nodes.length, y: z.nodes.reduce((s, q) => s + q.y, 0) / z.nodes.length };
      if (!pointInPolygon(r.polygon, c)) continue;
      givenW += zoneAreaM2(plan, z) * (z.wattsPerM2 ?? (info.water ? 80 : info.watts ?? 100));
      emitters++;
    }
    return { name: r.name, areaM2: r.areaM2, loadW: Math.round(r.areaM2 * wm2 * (WET.test(r.name) ? 1.3 : 1)), givenW: Math.round(givenW), emitters, habitable, center: r.centre };
  });
}

export interface HeatingIssue {
  text: string;
  object?: string;
}

/** What is wrong with the heating of one plan. */
export function heatingIssues(project: Project, plan: FloorPlan): HeatingIssue[] {
  const out: HeatingIssue[] = [];
  const rooms = roomHeat(project, plan);
  const anyHeat = project.floorPlans.some((p) => roomHeat(project, p).some((r) => r.emitters > 0));
  for (const r of rooms) {
    if (!r.habitable) continue;
    if (anyHeat && !r.emitters) out.push({ text: `${r.name} has no heating (no radiator or floor heating zone) while other rooms have.` });
    else if (r.emitters && r.givenW < r.loadW * 0.8) out.push({ text: `${r.name}: the heating gives ${r.givenW} W, the room needs about ${r.loadW} W (${INSULATION[insulationOf(project)].label.toLowerCase()}): add a radiator or make it larger.` });
  }
  const chimneys = objectsOf(plan).filter(isChimney);
  const up = planAbove(project.floorPlans, plan);
  const at = (p: FloorPlan, o: FloorObject) => toWorld(p, o);
  for (const f of objectsOf(plan).filter((o) => isFurnace(project, o))) {
    const w = at(plan, f);
    const near = chimneys.some((c) => Math.hypot(at(plan, c).x - w.x, at(plan, c).z - w.z) <= 3000);
    if (!near) out.push({ text: `${furnitureDef(project, f.def)?.name ?? 'Furnace'} ${f.label ?? ''}: no chimney within 3 m on this floor plan: place a chimney (HVAC stage).`.replace('  ', ' '), object: f.id });
  }
  if (up) {
    const upChimneys = objectsOf(up).filter(isChimney).map((c) => at(up, c));
    for (const c of chimneys) {
      const w = at(plan, c);
      if (!upChimneys.some((u) => Math.hypot(u.x - w.x, u.z - w.z) <= 300)) out.push({ text: `A chimney on ${plan.name} stops under ${up.name}: place the chimney on ${up.name} too, where it goes on.`, object: c.id });
    }
  }
  // the furnaces of the project against the load of the whole building (checked once, on the plan the first furnace is on)
  const furnaces = project.floorPlans.flatMap((p) => objectsOf(p).filter((o) => isFurnace(project, o)).map((o) => ({ p, o })));
  if (furnaces.length && furnaces[0].p.id === plan.id) {
    const given = furnaces.reduce((s, x) => s + sourceWatts(project, x.o), 0);
    const load = project.floorPlans.reduce((s, p) => s + roomHeat(project, p).filter((r) => r.habitable).reduce((a, r) => a + r.loadW, 0), 0);
    if (given < load * 0.8) out.push({ text: `The furnace gives ${(given / 1000).toFixed(0)} kW, the building needs about ${(load / 1000).toFixed(0)} kW.` });
  }
  return out;
}

/** The water a radiator or a furnace moves, L/min, at a 20 K difference between flow and return (the pipes are sized by it). */
export function heatFlowLpm(project: Pick<Project, 'furnitureDefs'>, o: FloorObject): number {
  const w = emitterWatts(project, o) || sourceWatts(project, o);
  return Math.round((w / 1395) * 10) / 10;
}
