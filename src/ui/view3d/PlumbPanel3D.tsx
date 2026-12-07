import * as THREE from 'three';
import { useCallback, useRef, useState } from 'react';
import { buildPlumbPanelScene } from '../../render3d/plumbPanelScene';
import { freeSpot, joinTouching, moveGroup, clusterOf, rotateCluster, unjoin } from '../../model/plumbAssembly';
import { createDevice, plumbDef } from '../../model/plumbDevices';
import type { PlumbPanel, Vec } from '../../model/types';
import { useStore } from '../../store/store';
import { NO_SEL, usePlumbUI } from '../plumbing/plumbState';
import { Viewport3D, type ViewPreset } from './Viewport3D';
import { View3DBar } from './View3DBar';
import { useView3D } from './view3dState';

/** The plumbing panel in 3D: the same board as the flat editor, with the parts as solids. Parts are dragged on the board and screw together. */
export default function PlumbPanel3D() {
  const project = useStore((s) => s.project);
  const ui = usePlumbUI();
  const measure = useView3D((s) => s.measure);
  const panel = project.plumbingPanels?.find((p) => p.id === ui.panelId) ?? project.plumbingPanels?.[0];
  const [preset, setPreset] = useState<ViewPreset>('front');
  const grab = useRef<{ id: string; at: Vec; group: Map<string, Vec>; started: boolean } | null>(null);
  const [snapped, setSnapped] = useState(false);
  const sel = ui.selection;

  const edit = (fn: (p: PlumbPanel) => void, record = true) => {
    const id = panel?.id;
    useStore.getState().mutate((d) => {
      const p = d.plumbingPanels?.find((x) => x.id === id);
      if (p) fn(p);
    }, record);
  };

  const build = useCallback(() => (panel ? buildPlumbPanelScene(panel, { selected: { device: sel.kind === 'device' ? sel.id : null, pipe: sel.kind === 'ppipe' ? sel.id : null } }).root : new THREE.Group()), [panel, sel.kind, sel.id]);

  const onPick = useCallback((data: Record<string, unknown> | null) => {
    const u = usePlumbUI.getState();
    if (data?.plumbDevice) u.select({ kind: 'device', id: String(data.plumbDevice) });
    else if (data?.plumbPipe) u.select({ kind: 'ppipe', id: String(data.plumbPipe) });
    else u.select(NO_SEL);
  }, []);

  const onDrag = useCallback(
    (handle: Record<string, unknown>, x: number, y: number, phase: 'start' | 'move' | 'end') => {
      const id = String(handle.device ?? '');
      if (phase === 'start') {
        const p = useStore.getState().project.plumbingPanels?.find((q) => q.id === panel?.id);
        const lead = p?.devices.find((d) => d.id === id);
        if (!p || !lead) return;
        usePlumbUI.getState().select({ kind: 'device', id });
        grab.current = { id, at: { x, y }, group: new Map(p.devices.filter((d) => clusterOf(p, id).has(d.id)).map((d) => [d.id, { x: d.x, y: d.y }])), started: false };
        return;
      }
      const g = grab.current;
      if (!g) return;
      if (phase === 'end') {
        if (g.started) edit((p) => void joinTouching(p, new Set(g.group.keys())), false);
        grab.current = null;
        setSnapped(false);
        return;
      }
      const dx = x - g.at.x;
      const dy = -(y - g.at.y);
      if (!g.started) {
        if (Math.hypot(dx, dy) < 6) return;
        useStore.getState().checkpoint();
        g.started = true;
      }
      edit((p) => setSnapped(moveGroup(p, g.group, g.id, dx, dy)), false);
    },
    [panel?.id], // eslint-disable-line react-hooks/exhaustive-deps
  );

  if (!panel) return <div className="floor-empty"><p>Add a plumbing panel to assemble it here.</p></div>;
  const selDev = sel.kind === 'device' ? panel.devices.find((d) => d.id === sel.id) : undefined;
  return (
    <div className="view3d-wrap">
      <Viewport3D build={build} preset={preset} onPick={onPick} onHandleDrag={onDrag} pickKeys={['plumbDevice', 'plumbPipe', 'plumbBoard']} measure={measure} onMeasured={(mm) => useView3D.getState().set({ measured: mm })} shotName={`${panel.name} 3D`} />
      <View3DBar preset={preset} onPreset={setPreset}>
        <button
          className="small"
          title={`Put a ${plumbDef(ui.deviceKind)?.name ?? 'part'} on a free place of the board, then drag it to where it screws on`}
          onClick={() => {
            let id = '';
            edit((p) => {
              const at = freeSpot(p, ui.deviceKind);
              const d = createDevice(ui.deviceKind, at.x, at.y);
              p.devices.push(d);
              id = d.id;
            });
            usePlumbUI.getState().select({ kind: 'device', id });
          }}
        >
          Add {plumbDef(ui.deviceKind)?.name ?? 'part'}
        </button>
        {selDev && (
          <>
            <button className="small" title="Turn the part and what is screwed to it" onClick={() => edit((p) => rotateCluster(p, selDev.id))}>
              Turn
            </button>
            {clusterOf(panel, selDev.id).size > 1 && (
              <button className="small" onClick={() => edit((p) => void unjoin(p, selDev.id))}>
                Detach
              </button>
            )}
          </>
        )}
        <span className="meta">{snapped ? 'release to screw together' : 'drag a part on the board; pipes are drawn in 2D'}</span>
      </View3DBar>
    </div>
  );
}
