// Side outlines of a device for the 3D view when the module does not bring its own drawings: what a modular DIN device looks
// like from the side (full height at the back, the 45 mm cutout step at the front, the groove for the rail at the back).
import type { Silhouette, ViewName } from './carve';
import { deviceDepth } from './deviceDims';
import type { EquipmentDef } from './types';

/** Height of the part of a modular device that stands through the 45 mm cutout of a cover. */
export const CUTOUT = 45;
/** Height of a DIN rail and how deep a device is grooved to sit on it. */
export const RAIL_WIDTH = 35;
export const RAIL_GROOVE = 7.5;

/** Does this device have the profile of a modular DIN device (stepped front, rail groove)? */
export function isModular(def: Pick<EquipmentDef, 'mount' | 'role' | 'mounting' | 'network'>, h: number, d: number): boolean {
  if (def.mount !== 'din' || def.network || def.mounting === 'plate') return false;
  if (def.role === 'bus' || def.role === 'patch') return false;
  return h >= 60 && d >= 50;
}

/** The outlines to carve with, per view; only the ones that cut something. */
export function defaultViews(def: EquipmentDef, w: number, h: number): Partial<Record<ViewName, Silhouette>> {
  const d = deviceDepth(def);
  if (!isModular(def, h, d)) return {};
  // front step: the part nearer the front than `stepAt` is only CUTOUT high
  const stepAt = Math.max(40, d - Math.min(28, d * 0.4));
  const side: Silhouette = (u, v) => {
    if (u < RAIL_GROOVE && Math.abs(v - h / 2) <= RAIL_WIDTH / 2) return false;
    return u <= stepAt || Math.abs(v - h / 2) <= CUTOUT / 2;
  };
  void w;
  return { left: side, right: (u, v) => side(d - u, v) };
}
