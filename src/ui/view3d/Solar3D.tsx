import { useCallback, useMemo, useState } from 'react';
import * as THREE from 'three';
import { buildFloorScene } from '../../render3d/floorScene';
import { buildRoofScene } from '../../render3d/roofScene';
import { instant, simulateAt } from '../../model/solarSim';
import { useStore } from '../../store/store';
import { useSolarUI } from '../solar/solarState';
import { Viewport3D, type ViewPreset } from './Viewport3D';
import { View3DBar } from './View3DBar';
import { useView3D } from './view3dState';

/** The building with its roof, the solar panels coloured by their power and the sun where it is at the chosen moment. */
export default function Solar3D() {
  const project = useStore((s) => s.project);
  const ui = useSolarUI();
  const v = useView3D();
  const [preset, setPreset] = useState<ViewPreset>('iso');
  const [building, setBuilding] = useState(true);
  const sim = useMemo(() => (project.solar ? simulateAt(project, instant(project.solar.site, ui.year, ui.month, ui.day, ui.hours)) : null), [project, ui.year, ui.month, ui.day, ui.hours]);
  const selected = ui.selection.kind === 'panel' ? ui.selection.ids : [];
  const build = useCallback(
    (redraw: () => void) => {
      const root = new THREE.Group();
      if (building && project.floorPlans.length)
        root.add(
          buildFloorScene({
            project, plans: [...project.floorPlans], ceilings: false, floors: true, image: false, imageOpacity: 0, roomLabels: false, spread: 0, cutAt: null, outlets: false, cables: false, panelDetail: false,
            pointVis: () => 'hide', circuitVis: () => 'hide', layerVis: () => 'show', objVis: (_p, k) => (k === 'walls' || k === 'objects' ? 'show' : 'hide'),
            selected: { walls: [], openings: [], markers: [], points: [], circuits: [] }, onChange: redraw,
          }),
        );
      root.add(buildRoofScene({ project, selectedFace: null, selectedNode: null, pickedNode: null, nodes: false, solar: { sim, selected } }));
      return root;
    },
    // eslint-disable-next-line react-hooks/exhaustive-deps
    [project, building, sim, selected.join()],
  );
  const onPick = useCallback((data: Record<string, unknown> | null) => {
    const u = useSolarUI.getState();
    if (data?.solarPanelId) u.select({ kind: 'panel', ids: [String(data.solarPanelId)] });
    else u.select({ kind: null, ids: [] });
  }, []);
  return (
    <div className="view3d-wrap">
      <Viewport3D build={build} preset={preset} onPick={onPick} pickKeys={['solarPanelId']} measure={v.measure} onMeasured={(mm) => useView3D.getState().set({ measured: mm })} shotName="solar 3d" />
      <View3DBar preset={preset} onPreset={setPreset}>
        <label className="check">
          <input type="checkbox" checked={building} onChange={(e) => setBuilding(e.target.checked)} /> Building
        </label>
        <span className="meta">{sim ? `${(sim.acW / 1000).toFixed(2)} kW now` : ''}</span>
      </View3DBar>
    </div>
  );
}
