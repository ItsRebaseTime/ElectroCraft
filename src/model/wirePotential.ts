import { getDef } from './defs';
import type { Panel, Potential, Wire } from './types';
import type { WireSim } from './sim';

/** The conductor a wire is meant for, from its ends: an L1/L2/L3/N/PE terminal or a bus bar of that kind. */
export function inferPotential(panel: Panel, w: Wire): Potential | null {
  const kinds: Potential[] = ['L1', 'L2', 'L3', 'N', 'PE'];
  for (const ref of [w.from, w.to]) {
    const it = panel.items.find((i) => i.id === ref.item);
    if (!it) continue;
    const role = getDef(it.defId)?.role === 'bus' ? String(it.params.role ?? '') : '';
    const k = kinds.find((p) => p === role) ?? kinds.find((p) => p === ref.terminal);
    if (k) return k;
  }
  return null;
}

/** The conductor of a wire for its colour and its visibility class: from the simulation, else from what its ends say. */
export function wirePotential(panel: Panel, w: Wire, ws: WireSim | undefined): Potential | 'mixed' | null {
  return ws?.potential ?? inferPotential(panel, w);
}
