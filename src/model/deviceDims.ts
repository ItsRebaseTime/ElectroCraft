// Depth (front to back, in mm) of a device for the 3D view. Real values come from the module's own `dims` (phase 1 of the 3D
// work); until a module has them, a depth typical for its kind is used.
import type { EquipmentDef } from './types';

/** Distance of the DIN rail front from the back plate of an enclosure (rail on a 15 mm standoff, 7.5 mm rail height). */
export const RAIL_STANDOFF = 15;
/** Typical depth of modular DIN devices (the standard 45 mm cutout depth is 60-70 mm behind the front plate). */
export const DIN_DEPTH = 65;

export function defaultDepth(def: Pick<EquipmentDef, 'role' | 'mount' | 'category' | 'network'>): number {
  // a switch lies flat on its plate: its footprint (width x depth) is what the front view draws, so its thickness is the height of the case
  if (def.network?.heightMm) return def.network.heightMm;
  switch (def.role) {
    case 'terminal':
      return 40;
    case 'bus':
    case 'patch':
      return 30;
    case 'meter':
      return 65;
    case 'indicator':
      return 55;
    case 'us_breaker':
    case 'us_main':
      return 60;
    default:
      return def.mount === 'free' ? 50 : DIN_DEPTH;
  }
}

/** The depth of a device: its own `dims`, else the usual one for its kind. */
export const deviceDepth = (def: Pick<EquipmentDef, 'role' | 'mount' | 'category' | 'network' | 'dims'>): number => def.dims?.depthMm ?? defaultDepth(def);
