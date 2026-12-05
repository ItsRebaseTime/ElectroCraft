// Lights that can be switched on in 3D: which lights a switch controls, and how bright a light is.
import { circuitOf, circuitPoints } from './floor';
import { detectRooms, pointInPolygon } from './walls';
import type { FloorPlan, FloorPoint } from './types';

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
