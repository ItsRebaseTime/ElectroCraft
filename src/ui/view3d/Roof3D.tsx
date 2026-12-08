import { useCallback, useState } from 'react';
import { buildFloorScene } from '../../render3d/floorScene';
import { buildRoofScene } from '../../render3d/roofScene';
import { edgeLength, roofNode, roofUid } from '../../model/roof';
import { useStore } from '../../store/store';
import { NumberField } from '../fields';
import { editRoof, useRoofUI } from '../roof/roofState';
import { Viewport3D, type ViewPreset } from './Viewport3D';
import { View3DBar } from './View3DBar';
import { useView3D } from './view3dState';
import * as THREE from 'three';

/** The roof in 3D over the building. Click two corners to measure the distance between them (a line that is not seen from above). */
export default function Roof3D() {
  const project = useStore((s) => s.project);
  const ui = useRoofUI();
  const v = useView3D();
  const [preset, setPreset] = useState<ViewPreset>('iso');
  const [building, setBuilding] = useState(true);
  const picked = ui.pickedNode;
  const sel = ui.selection;
  const second = sel.kind === 'node' && picked && sel.id && sel.id !== picked ? sel.id : null;

  const build = useCallback(
    (redraw: () => void) => {
      const root = new THREE.Group();
      if (building && project.floorPlans.length)
        root.add(
          buildFloorScene({
            project,
            plans: [...project.floorPlans],
            ceilings: false,
            floors: true,
            image: false,
            imageOpacity: 0,
            roomLabels: false,
            spread: 0,
            cutAt: null,
            outlets: false,
            cables: false,
            panelDetail: false,
            pointVis: () => 'hide',
            circuitVis: () => 'hide',
            layerVis: () => 'show',
            objVis: (_p, k) => (k === 'walls' || k === 'objects' ? 'show' : 'hide'),
            selected: { walls: [], openings: [], markers: [], points: [], circuits: [] },
            onChange: redraw,
          }),
        );
      root.add(buildRoofScene({ project, selectedFace: sel.kind === 'face' ? sel.id : null, selectedNode: sel.kind === 'node' ? sel.id : null, pickedNode: picked, nodes: true }));
      return root;
    },
    // eslint-disable-next-line react-hooks/exhaustive-deps
    [project, building, sel.kind, sel.id, picked],
  );
  const onPick = useCallback((data: Record<string, unknown> | null) => {
    const u = useRoofUI.getState();
    if (data?.roofNodeId) {
      const id = String(data.roofNodeId);
      if (!u.pickedNode || u.pickedNode === id) {
        u.setPicked(u.pickedNode === id ? null : id);
        u.select({ kind: 'node', id });
      } else u.select({ kind: 'node', id }); // the second corner: the form shows
    } else if (data?.roofFaceId) {
      u.select({ kind: 'face', id: String(data.roofFaceId) });
      u.setPicked(null);
    } else {
      u.select({ kind: null, id: null });
      u.setPicked(null);
    }
  }, []);

  const a = picked ? roofNode(project.roof ?? { nodes: [] }, picked) : undefined;
  const b = second ? roofNode(project.roof ?? { nodes: [] }, second) : undefined;
  const now = a && b ? edgeLength(project.roof!, a.id, b.id).trueMm : 0;
  return (
    <div className="view3d-wrap">
      <Viewport3D build={build} preset={preset} onPick={onPick} pickKeys={['roofNodeId', 'roofFaceId']} measure={v.measure} onMeasured={(mm) => useView3D.getState().set({ measured: mm })} shotName="roof 3d" />
      <View3DBar preset={preset} onPreset={setPreset}>
        <label className="check">
          <input type="checkbox" checked={building} onChange={(e) => setBuilding(e.target.checked)} /> Building
        </label>
        <span className="meta">{picked ? (second ? 'Enter the distance between the two corners.' : 'Click a second corner.') : 'Click a corner, then another, to measure a line between them.'}</span>
      </View3DBar>
      {a && b && (
        <div className="floor-hint" style={{ pointerEvents: 'auto', display: 'flex', gap: 8, alignItems: 'center' }} data-testid="roof-line-form">
          <span>Distance between the corners (now {(now / 1000).toFixed(3)} m):</span>
          <NumberField
            value={Math.round(now)}
            min={100}
            max={200000}
            step={10}
            onCommit={(mm) => {
              editRoof((r) => {
                const have = r.lengths.find((l) => (l.a === a.id && l.b === b.id) || (l.a === b.id && l.b === a.id));
                if (have) have.mm = mm;
                else r.lengths.push({ id: roofUid('l'), a: a.id, b: b.id, mm, hidden: true });
              });
              useRoofUI.getState().setPicked(null);
              useRoofUI.getState().select({ kind: null, id: null });
            }}
          />
          <span className="meta">mm (type, then Enter)</span>
          <button className="small" onClick={() => (useRoofUI.getState().setPicked(null), useRoofUI.getState().select({ kind: null, id: null }))}>
            Cancel
          </button>
        </div>
      )}
    </div>
  );
}
