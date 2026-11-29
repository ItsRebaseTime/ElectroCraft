import type { CSSProperties, ReactNode } from 'react';
import { configFor, drawShapes, faceBackground, type Prim } from '../model/deviceArt';
import type { EvalContext } from '../model/expr';
import type { Placed } from '../model/geometry';
import type { ItemSim } from '../model/sim';
import type { EquipmentDef, Item } from '../model/types';

/** The configuration of the art an item is drawn in: its pole configuration; other devices have one (or are widened). */
export const configKeyOf = (item: Pick<Item, 'poleConfig'>, def: Pick<EquipmentDef, 'poleMode'>): string | undefined => (def.poleMode === 'config' ? item.poleConfig : undefined);

export function formatAmps(a: number): string {
  if (a < 0.005) return '0.0 A';
  return `${a < 10 ? a.toFixed(1) : a.toFixed(0)} A`;
}

const FONT = 'Helvetica, Arial, sans-serif';

/** One primitive as an SVG element. */
export function PrimEl({ p, k }: { p: Prim; k: string | number }): ReactNode {
  const anim = 'anim' in p ? p.anim : undefined;
  const extra: { className?: string; style?: CSSProperties } = anim ? { className: anim.kind === 'spin' ? 'anim-spin' : 'anim-pulse', style: { transformOrigin: `${anim.cx}px ${anim.cy}px` } } : {};
  switch (p.tag) {
    case 'path':
      return <path key={k} d={p.d} fill={p.fill} stroke={p.stroke} strokeWidth={p.strokeWidth} />;
    case 'rect':
      return <rect key={k} x={p.x} y={p.y} width={p.w} height={p.h} rx={p.rx || undefined} fill={p.fill} stroke={p.stroke} strokeWidth={p.strokeWidth} opacity={p.opacity < 1 ? p.opacity : undefined} {...extra} />;
    case 'circle':
      return <circle key={k} cx={p.x} cy={p.y} r={p.r} fill={p.fill} stroke={p.stroke} strokeWidth={p.strokeWidth} opacity={p.opacity < 1 ? p.opacity : undefined} {...extra} />;
    case 'polygon':
      return <polygon key={k} points={p.points} fill={p.fill} stroke={p.stroke} strokeWidth={p.strokeWidth} opacity={p.opacity < 1 ? p.opacity : undefined} {...extra} />;
    case 'line':
      return <line key={k} x1={p.x1} y1={p.y1} x2={p.x2} y2={p.y2} stroke={p.stroke} strokeWidth={p.strokeWidth} strokeLinecap="round" opacity={p.opacity < 1 ? p.opacity : undefined} {...extra} />;
    case 'text':
      return (
        <text key={k} x={p.x} y={p.y} fontSize={p.fontSize} textAnchor={p.anchor as 'start' | 'middle' | 'end'} fill={p.fill} fontFamily={FONT} fontWeight={p.bold ? 'bold' : undefined} transform={p.rotate ? `rotate(${p.rotate} ${p.x} ${p.y})` : undefined} opacity={p.opacity < 1 ? p.opacity : undefined} {...extra}>
          {p.text}
        </text>
      );
  }
}

export interface DeviceViewProps {
  placed: Placed;
  sim?: ItemSim;
  marking: string;
  /** Leave out the terminals (a floor plan device whose cable ends in the panel). */
  hideTerminals?: boolean;
}

/** The context shapes are shown and written with: the device's state and parameters; per pole, what that pole is. */
export function deviceContexts({ placed, sim, marking }: DeviceViewProps): { base: EvalContext; forPole: (pole: number) => EvalContext } {
  const { item, def, kinds } = placed;
  const poles = Math.max(1, def.poleMode === 'none' ? 0 : kinds.length);
  const flags: Record<string, boolean> = {
    on: item.on,
    tripped: sim?.tripped ?? false,
    powered: sim?.powered ?? false,
    lit: sim?.lit.some(Boolean) ?? false,
    live: sim?.poleLive.some(Boolean) ?? false,
    'side-left': !placed.mirrored,
    'side-right': placed.mirrored,
  };
  // one pair of flags per module switch: sw-<id> = actuated, swc-<id> = contact conducting
  for (const inp of def.module?.inputs ?? []) flags[`in-${inp.id}`] = Boolean(sim?.inputs?.[inp.id]);
  for (const sw of def.module?.switches ?? []) {
    // the simulation's effective position (inputs, latches) wins over the stored one
    const actuated = Boolean(sim?.switchStates?.[sw.id] ?? item.switchStates?.[sw.id]);
    flags[`sw-${sw.id}`] = actuated;
    // swc-<id>: a contact of this switch is conducting (the NO set while actuated, the NC set while released)
    flags[`swc-${sw.id}`] = !(sim?.tripped ?? false) && (actuated ? sw.no.length > 1 : sw.nc.length > 1);
  }
  const desc = item.description.length > 11 ? `${item.description.slice(0, 10)}.` : item.description;
  const vars = { current: formatAmps(sim?.maxCurrent ?? 0), marking, description: desc };
  const mk = (extra: Record<string, boolean>): EvalContext => ({ flags: { ...flags, ...extra }, params: item.params, vars, paramDefs: def.params });
  return {
    base: mk({}),
    forPole: (pole) =>
      mk({
        'pole-n': kinds[pole] === 'N',
        'pole-live': sim?.poleLive[pole] ?? false,
        'pole-lit': sim?.lit[pole] ?? false,
        'pole-first': pole === 0,
        'pole-last': pole === poles - 1,
      }),
  };
}

/** The primitives of the front of a placed device (unturned, at the origin): outline, colour and shapes. */
export function frontPrims(props: DeviceViewProps): Prim[] {
  const { placed } = props;
  const { def, asset, kinds, w } = placed;
  const art = asset.art;
  const tiles = def.poleMode === 'none' ? 0 : kinds.length;
  const w0 = placed.w0 ?? w;
  const cfg = configFor(art, configKeyOf(placed.item, def), w0);
  const { base, forPole } = deviceContexts(props);
  return [
    faceBackground(art.faces.front, cfg.front, base),
    ...drawShapes(props.hideTerminals ? art.faces.front.shapes.filter((s) => s.kind !== 'terminal') : art.faces.front.shapes, { ctx: base, tiles, axis: def.tileAxis === 'y' ? 'y' : 'x', tile: art.tile, poleCtx: forPole }),
  ];
}

/** One device drawn from its art: the outline and colour of the front and its shapes, repeated per pole and shown by state. */
export function DeviceView(props: DeviceViewProps) {
  const { placed } = props;
  const out = frontPrims(props).map((p, i) => <PrimEl key={i} p={p} k={i} />);
  if (placed.rot) {
    const w0 = placed.w0 ?? placed.w;
    const h0 = placed.h0 ?? placed.h;
    return <g transform={`translate(${placed.x + (placed.w - w0) / 2} ${placed.y + (placed.h - h0) / 2}) rotate(${placed.rot} ${w0 / 2} ${h0 / 2})`}>{out}</g>;
  }
  return <g transform={`translate(${placed.x} ${placed.y})`}>{out}</g>;
}
