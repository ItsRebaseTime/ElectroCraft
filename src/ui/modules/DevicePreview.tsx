import { lazy, Suspense, useEffect, useMemo } from 'react';
import { buildModuleDef } from '../../model/customModule';
import { defaultParams, registerPreview, unregisterPreview } from '../../model/defs';
import { layoutPanel } from '../../model/geometry';
import { createItem, createPanel } from '../../model/project';
import type { ItemSim } from '../../model/sim';
import type { CustomModule } from '../../model/types';
import { DeviceView } from '../../render/deviceView';
import { previewKey, previewTiles, type PreviewState } from './preview';

const PREVIEW_ID = '__preview';
const DevicePreview3D = lazy(() => import('./DevicePreview3D'));

/** The device as the panel planner draws it (flat), or carved in 3D, in the state chosen in the designer. */
export function DevicePreview({ m, state, view3d }: { m: CustomModule; state: PreviewState; view3d: boolean }) {
  const built = useMemo(() => {
    try {
      const { def, art } = buildModuleDef(m, 'custom');
      registerPreview(PREVIEW_ID, def, art); // under a hidden id so the normal layout code can place it
      const us = def.mount === 'us';
      const panel = createPanel('preview', { rails: [{ id: 'r', modules: 24 }, { id: 'r2', modules: 24 }], ...(us ? { region: 'us' as const } : {}) });
      const params = { ...defaultParams(def), ...state.params, ...(def.poleMode === 'count' ? { count: previewTiles(m, state) } : {}) };
      const item = createItem(PREVIEW_ID, { railId: 'r', slot: 0, poleConfig: def.poleMode === 'config' ? previewKey(m, state) : '1P', params, on: state.on, x: 0, y: 0, switchStates: state.sw });
      panel.items.push(item);
      return { placed: layoutPanel(panel).placed.get(item.id) ?? null, error: null as string | null };
    } catch (e) {
      return { placed: null, error: (e as Error).message };
    }
  }, [m, state]);
  useEffect(() => () => unregisterPreview(PREVIEW_ID), []);
  const p = built.placed;
  if (!p) return <p className="empty">{built.error ?? 'The device cannot be drawn yet.'}</p>;
  if (view3d)
    return (
      <Suspense fallback={<p className="empty">Loading 3D...</p>}>
        <DevicePreview3D placed={p} />
      </Suspense>
    );
  const sim: ItemSim = {
    switchStates: state.sw,
    inputs: state.inp,
    poleCurrent: p.kinds.map(() => 0),
    poleLive: p.kinds.map(() => state.powered),
    lit: p.kinds.map(() => state.powered),
    powered: state.powered,
    loadCurrent: 0,
    tripped: state.tripped,
    overload: false,
    maxCurrent: 0,
  } as unknown as ItemSim;
  const pad = 8;
  return (
    <svg className="mod-canvas dev-preview" viewBox={`${p.x - pad} ${p.y - pad} ${p.w + 2 * pad} ${p.h + 2 * pad}`} role="img" aria-label="Device preview">
      <rect x={p.x - pad} y={p.y - pad} width={p.w + 2 * pad} height={p.h + 2 * pad} fill="var(--canvas)" />
      <DeviceView placed={p} sim={sim} marking="-X1" />
    </svg>
  );
}
