import { useCallback, useState } from 'react';
import { buildPanelScene } from '../../render3d/panelScene';
import { selectActivePanel, useStore } from '../../store/store';
import { Viewport3D, type ViewPreset } from './Viewport3D';
import { View3DBar } from './View3DBar';
import { useView3D } from './view3dState';

/** The active panel in 3D. */
export default function Panel3D() {
  const panel = useStore(selectActivePanel);
  const project = useStore((s) => s.project);
  const options = useStore((s) => s.options);
  const selection = useStore((s) => s.selection);
  const door = useView3D((s) => s.door);
  const wires = useView3D((s) => s.wires);
  const cover = useView3D((s) => s.cover);
  const measure = useView3D((s) => s.measure);
  const [preset, setPreset] = useState<ViewPreset>('front');
  const build = useCallback(
    (redraw: () => void) =>
      buildPanelScene(panel, {
        door,
        cover,
        wires,
        project,
        options,
        selected: { items: selection.kind === 'item' ? selection.ids : [], wires: selection.kind === 'wire' ? selection.ids : [] },
        onChange: redraw,
      }).root,
    [panel, project, options, door, cover, wires, selection],
  );
  const onPick = useCallback((data: Record<string, unknown> | null) => {
    const { select } = useStore.getState();
    if (data?.itemId) select({ kind: 'item', ids: [String(data.itemId)] });
    else if (data?.wireId) select({ kind: 'wire', ids: [String(data.wireId)] });
    else select({ kind: null, ids: [] });
  }, []);
  return (
    <div className="view3d-wrap">
      <Viewport3D build={build} preset={preset} onPick={onPick} measure={measure} onMeasured={(mm) => useView3D.getState().set({ measured: mm })} shotName={`${panel.name} 3D`} />
      <View3DBar preset={preset} onPreset={setPreset}>
        <label className="check">
          <input type="checkbox" checked={wires} onChange={(e) => useView3D.getState().setWires(e.target.checked)} /> Wires
        </label>
        <label className="check" title="The plastic front cover with a 45 mm slot for the faceplates of every rail">
          <input type="checkbox" checked={cover} onChange={(e) => useView3D.getState().set({ cover: e.target.checked })} /> Cover
        </label>
        <label className="check">
          <input type="checkbox" checked={door} onChange={(e) => useView3D.getState().setDoor(e.target.checked)} /> Door
        </label>
      </View3DBar>
    </div>
  );
}
