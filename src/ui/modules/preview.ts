import type { EvalContext } from '../../model/expr';
import { POLE_CONFIGS, defaultParams } from '../../model/defs';
import { configKeysOf } from '../../model/artEdit';
import type { CustomModule, ParamValue } from '../../model/types';

/** What the designer's preview shows: a pole configuration, a count, parameter choices, and the state of the device. */
export interface PreviewState {
  poleConfig: string;
  count: number;
  params: Record<string, ParamValue>;
  on: boolean;
  tripped: boolean;
  powered: boolean;
  sw: Record<string, boolean>;
  inp: Record<string, boolean>;
}

export const initialPreview = (m: CustomModule): PreviewState => ({
  poleConfig: configKeysOf(m.device)[0] ?? '1P',
  count: m.device.count?.default ?? 4,
  params: {},
  on: true,
  tripped: false,
  powered: false,
  sw: {},
  inp: {},
});

/** The configuration key the preview is in. */
export const previewKey = (m: CustomModule, s: PreviewState): string => {
  const keys = configKeysOf(m.device);
  return m.device.poleMode === 'config' ? (keys.includes(s.poleConfig) ? s.poleConfig : keys[0]) : 'default';
};

/** How many pole tiles the preview device has. */
export function previewTiles(m: CustomModule, s: PreviewState): number {
  const d = m.device;
  if (d.poleMode === 'none') return 0;
  if (d.poleMode === 'count') return Math.max(1, Math.round(d.count ? Math.min(d.count.max, Math.max(d.count.min, s.count)) : s.count));
  return (POLE_CONFIGS[previewKey(m, s)] ?? ['L']).length;
}

/** The context shapes are shown and written with in the preview, for a pole (or the whole device). */
export function previewContext(m: CustomModule, s: PreviewState, pole?: number): EvalContext {
  const d = m.device;
  const tiles = previewTiles(m, s);
  const params: Record<string, ParamValue> = { ...Object.fromEntries(d.params.map((p) => [p.key, p.default])), ...s.params };
  void defaultParams;
  const flags: Record<string, boolean> = { on: s.on, tripped: s.tripped, powered: s.powered, lit: s.powered, live: s.powered, 'side-left': true, 'side-right': false };
  for (const sw of d.module?.switches ?? []) {
    const act = Boolean(s.sw[sw.id]);
    flags[`sw-${sw.id}`] = act;
    flags[`swc-${sw.id}`] = !s.tripped && (act ? sw.no.length > 1 : sw.nc.length > 1);
  }
  for (const i of d.module?.inputs ?? []) flags[`in-${i.id}`] = Boolean(s.inp[i.id]);
  if (pole !== undefined) {
    const kinds = d.poleMode === 'config' ? (POLE_CONFIGS[previewKey(m, s)] ?? ['L']) : [];
    flags['pole-first'] = pole === 0;
    flags['pole-last'] = pole === tiles - 1;
    flags['pole-n'] = kinds[pole] === 'N';
    flags['pole-lit'] = s.powered;
    flags['pole-live'] = s.powered;
  }
  return { flags, params, vars: { current: s.powered ? '3.5 A' : '0.0 A', marking: '-X1', description: '' }, paramDefs: d.params };
}
