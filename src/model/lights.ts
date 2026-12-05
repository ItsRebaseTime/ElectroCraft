// Lights that can be switched on in 3D: which lights a switch controls, and how bright a light is.
import { circuitOf, circuitPoints } from './floor';
import { detectRooms, pointInPolygon } from './walls';
import { furnitureDef, objectsOf } from './furniture';
import type { FloorObject, FloorPlan, FloorPoint, Project } from './types';

export const isLight = (p: Pick<FloorPoint, 'kind'>): boolean => p.kind === 'light';
export const isSwitch = (p: Pick<FloorPoint, 'kind'>): boolean => p.kind === 'switch';

/**
 * The lights a switch turns on and off: those of the room it is in (it sits on the face of a wall of that room), and those of the
 * lighting circuit it is wired to.
 */
export function lightsOfSwitch(plan: FloorPlan, sw: FloorPoint): FloorPoint[] {
  const out = new Map<string, FloorPoint>();
  const room = detectRooms(plan).find((r) => pointInPolygon(r.polygon, sw));
  if (room) for (const p of plan.points) if (isLight(p) && pointInPolygon(room.polygon, p)) out.set(p.id, p);
  const c = circuitOf(plan, sw.id, 'lighting');
  if (c) for (const p of circuitPoints(plan, c)) if (isLight(p)) out.set(p.id, p);
  return [...out.values()];
}

/** The most lights that are lit at once: every one costs a shadow map. */
export const MAX_LIT = 10;

/** How bright a light is, in watts (a ceiling light of 60 W by default; a light with several lamps counts them, up to 4). */
export const lightWatts = (p: Pick<FloorPoint, 'watts' | 'count'>): number => (p.watts ?? 60) * Math.min(4, Math.max(1, p.count ?? 1));

/**
 * A piece of furniture that gives light (a lamp) and is not already represented by a light of the devices (a ceiling light that was
 * suggested from the piece has its light as an outlet, which lights instead).
 */
export function lampObjects(project: Pick<Project, 'furnitureDefs'>, plan: FloorPlan): FloorObject[] {
  return objectsOf(plan).filter((o) => !!furnitureDef(project, o.def)?.light && !plan.points.some((p) => isLight(p) && p.source?.object === o.id));
}

/** Lamps that hang from the ceiling are switched by the switches of their room; the others (a floor lamp, a table lamp) have their own switch. */
export const isCeilingLamp = (project: Pick<Project, 'furnitureDefs'>, o: FloorObject): boolean => furnitureDef(project, o.def)?.mount === 'ceiling';

/** Everything on a plan that gives light, as ids: outlets of kind light and lamps. */
export const allLightIds = (project: Pick<Project, 'furnitureDefs'>, plan: FloorPlan): string[] => [...plan.points.filter(isLight).map((p) => p.id), ...lampObjects(project, plan).map((o) => o.id)];

/** What a switch turns on and off: its lights (see lightsOfSwitch) and the ceiling lamps of its room. */
export function lightIdsOfSwitch(project: Pick<Project, 'furnitureDefs'>, plan: FloorPlan, sw: FloorPoint): string[] {
  const ids = lightsOfSwitch(plan, sw).map((p) => p.id);
  const room = detectRooms(plan).find((r) => pointInPolygon(r.polygon, sw));
  if (room) for (const o of lampObjects(project, plan)) if (isCeilingLamp(project, o) && pointInPolygon(room.polygon, o)) ids.push(o.id);
  return ids;
}
