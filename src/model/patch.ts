// Keystone patch panels: a grid of jacks (rows x columns) along the top or bottom edge of a panel section. The artwork is
// generated for the chosen size, every jack is a terminal of its own (jacks are never joined), so the network cables that
// come from the floor plan can be wired to them one by one.
import { assetOf, type ParsedAsset } from './asset';
import { boxArt, newShape, rectOutline } from './deviceArt';
import type { DeviceArt, Item } from './types';

export const PATCH_ID = 'keystone';
export const PATCH_PITCH_X = 14;
export const PATCH_PITCH_Y = 32;
export const PATCH_PAD = 6;
export const PATCH_MAX_ROWS = 4;
export const PATCH_MAX_COLS = 24;

const clampInt = (v: unknown, lo: number, hi: number, fb: number) => {
  const n = Math.round(Number(v));
  return Number.isFinite(n) ? Math.min(hi, Math.max(lo, n)) : fb;
};

/** Rows and columns of a patch panel item. */
export function patchDims(item: Pick<Item, 'params'>) {
  return { rows: clampInt(item.params.rows, 1, PATCH_MAX_ROWS, 2), cols: clampInt(item.params.cols, 1, PATCH_MAX_COLS, 12) };
}

export const patchSize = (rows: number, cols: number) => ({ w: cols * PATCH_PITCH_X + 2 * PATCH_PAD, h: rows * PATCH_PITCH_Y + 2 * PATCH_PAD });
export const patchPortId = (row: number, col: number) => `P${row}_${col}`;
/** The device side of a jack (a switch port, a cable to equipment): `P0_3` is the floor plan side of the same jack, `D0_3` this one. */
export const patchDevicePort = (id: string) => `D${id.slice(1)}`;
/** The other side of a jack: the floor plan side of a device terminal and the other way round. */
export const patchOtherSide = (terminal: string) => (terminal.startsWith('P') ? `D${terminal.slice(1)}` : `P${terminal.slice(1)}`);
/** Jack ids in reading order (left to right, row by row). */
export const patchPorts = (rows: number, cols: number): string[] => Array.from({ length: rows * cols }, (_v, i) => patchPortId(Math.floor(i / cols), i % cols));
/** Number printed on a jack (1 ... rows x columns). */
export const patchNumber = (id: string, cols: number): number => {
  const m = /^P(\d+)_(\d+)$/.exec(id);
  return m ? Number(m[1]) * cols + Number(m[2]) + 1 : 0;
};

/** The art of a patch panel: a grid of jacks, each with two connection points (the floor plan cable below, the switch / device above). */
export function patchArt(rows: number, cols: number, _edge: 'top' | 'bottom' = 'top'): DeviceArt {
  const { w, h } = patchSize(rows, cols);
  const art = boxArt(w, h, 30, '#cfd5dc');
  art.faces.front.stroke = '#6b7480';
  art.configs.default.front = rectOutline(w, h, 1.6);
  const shapes = art.faces.front.shapes;
  let n = 0;
  const id = () => `p${++n}`;
  for (let r = 0; r < rows; r++) {
    for (let c = 0; c < cols; c++) {
      const x = PATCH_PAD + c * PATCH_PITCH_X;
      const y = PATCH_PAD + r * PATCH_PITCH_Y;
      const cx = x + PATCH_PITCH_X / 2;
      const num = r * cols + c + 1;
      shapes.push(
        newShape('rect', { id: id(), x: x + 1.5, y: y + 11, w: PATCH_PITCH_X - 3, h: 7.4, r: 0.9, fill: '#2d343c', stroke: 'none', strokeWidth: 0 }),
        newShape('rect', { id: id(), x: x + 3.2, y: y + 12.6, w: PATCH_PITCH_X - 6.4, h: 4.2, r: 0.5, fill: '#0f1317', stroke: 'none', strokeWidth: 0 }),
        newShape('text', { id: id(), x: cx, y: y + 23.6, text: String(num), fontSize: 2.6, fill: '#2a3138' }),
        // the floor plan cable is always on the bottom side of a jack, the switch / device on the top side
        newShape('terminal', { id: id(), x: cx, y: y + PATCH_PITCH_Y - 1.6, r: 1.5, fill: '#9aa4af', stroke: '#4c5560', strokeWidth: 0.4, terminal: { name: patchPortId(r, c), dir: 'down', label: '', net: '' } }),
        newShape('terminal', { id: id(), x: cx, y: y + 1.6, r: 1.5, fill: '#cfe0f3', stroke: '#4c5560', strokeWidth: 0.4, terminal: { name: patchDevicePort(patchPortId(r, c)), dir: 'up', label: '', net: '' } }),
      );
    }
  }
  return art;
}

const cache = new Map<string, ParsedAsset>();
/** The drawing and terminals of a patch panel item (cached per size and edge). */
export function patchAsset(item: Pick<Item, 'params' | 'bar'>): ParsedAsset {
  const { rows, cols } = patchDims(item);
  const edge = item.bar?.edge ?? 'top';
  const key = `${rows}x${cols}x${edge}`;
  let a = cache.get(key);
  if (!a) {
    a = assetOf(patchArt(rows, cols, edge));
    cache.set(key, a);
  }
  return a;
}

/**
 * An N / PE / phase bar along the top or bottom edge of a section: one flat strip of the bar's colour with a screw per
 * terminal (like the US bars). The terminal ids are those of the tall DIN version: B# on a top bar, T# on a bottom bar.
 */
export function barStripArt(edge: 'top' | 'bottom'): DeviceArt {
  const top = edge === 'top';
  const art = boxArt(9, 14, 20, '{{role#hex}}');
  art.faces.front.stroke = '#4c5560';
  art.configs.default.front = rectOutline(9, 14);
  art.faces.front.shapes.push(
    newShape('line', { id: 'e1', x: 0, y: 0.3, w: 9, h: 0, stroke: '#4c5560', strokeWidth: 0.6, repeat: 'pole' }),
    newShape('line', { id: 'e2', x: 0, y: 13.7, w: 9, h: 0, stroke: '#4c5560', strokeWidth: 0.6, repeat: 'pole' }),
    newShape('terminal', { id: 't', x: 4.5, y: 7, r: 2.7, fill: '#8f99a4', stroke: '#4c5560', strokeWidth: 0.5, repeat: 'pole', terminal: { name: top ? 'bottom' : 'top', dir: top ? 'down' : 'up', label: '', net: '' } }),
  );
  return art;
}

const stripCache = new Map<string, ParsedAsset>();
export function barStripAsset(edge: 'top' | 'bottom'): ParsedAsset {
  let a = stripCache.get(edge);
  if (!a) {
    a = assetOf(barStripArt(edge));
    stripCache.set(edge, a);
  }
  return a;
}
