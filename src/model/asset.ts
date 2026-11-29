// The drawing facts of a device that layout and wiring need: the size of one pole tile, its terminals, and the art itself.
import { terminalsOf } from './deviceArt';
import type { DeviceArt } from './types';

export type Scope = 'pole' | 'device';

export interface AssetTerminal {
  name: string;
  x: number;
  y: number;
  dir: 'up' | 'down' | 'left' | 'right';
  scope: Scope;
  show?: string;
  /** Marking printed for this connection; falls back to the terminal name. */
  label?: string;
}

export interface ParsedAsset {
  /** Size of one pole tile (the whole device when it has a fixed layout). */
  width: number;
  height: number;
  terminals: AssetTerminal[];
  art: DeviceArt;
}

export function assetOf(art: DeviceArt): ParsedAsset {
  return { width: art.tile.w, height: art.tile.h, terminals: terminalsOf(art).map(({ net: _net, ...t }) => t), art };
}
