import { useCallback, useMemo, useState } from 'react';
import { buildFloorScene } from '../../render3d/floorScene';
import { ceilingHeight } from '../../model/walls';
import { useStore } from '../../store/store';
import { activePlan, circuitVisibility, layerVisibility, NONE, objVisibility, pointVisibility, useFloorUI } from '../floor/floorState';
import { circuitMetres3D } from '../../model/route3d';
import { Viewport3D, type ViewPreset, type WalkMode } from './Viewport3D';
import { EYE, startPosition, walk as walkStep } from '../../model/walk';
import { View3DBar } from './View3DBar';
import { useView3D } from './view3dState';

/** The active floor plan (or the whole building) in 3D. */
export default function Floor3D() {
  const project = useStore((s) => s.project);
  const ui = useFloorUI();
  const v = useView3D();
  const plan = activePlan(project, ui.planId);
  const [preset, setPreset] = useState<ViewPreset>('iso');
  const [walking, setWalking] = useState(false);
  const sel = ui.selection;
  const total = useMemo(() => (plan ? plan.circuits.reduce((a, c) => a + circuitMetres3D(plan, project, c), 0) : 0), [plan, project]);
  const ids = sel.ids?.length ? sel.ids : sel.id ? [sel.id] : [];
  const plans = v.building ? [...project.floorPlans] : plan ? [plan] : [];

  const build = useCallback(
    (redraw: () => void) =>
      buildFloorScene({
        project,
        plans,
        ceilings: v.ceilings,
        floors: v.floors,
        image: v.image,
        imageOpacity: v.imageOpacity,
        roomLabels: v.roomLabels,
        spread: v.spread,
        cutAt: v.cutAt,
        outlets: v.outlets,
        cables: v.cables,
        pointVis: (p, q) => pointVisibility(ui, p, q),
        circuitVis: (p, q) => circuitVisibility(ui, p, q),
        layerVis: (p, l) => layerVisibility(ui, p.id, l),
        objVis: (p, k) => objVisibility(ui, p.id, k),
        selected: { walls: sel.kind === 'wall' ? ids : [], openings: sel.kind === 'opening' ? ids : [], markers: sel.kind === 'marker' ? ids : [], points: sel.kind === 'point' ? ids : [], circuits: sel.kind === 'circuit' ? ids : [] },
        onChange: redraw,
      }),
    // eslint-disable-next-line react-hooks/exhaustive-deps
    [project, plan?.id, v.building, v.ceilings, v.floors, v.image, v.imageOpacity, v.roomLabels, v.spread, v.cutAt, v.outlets, v.cables, ui.layerVis, ui.objVis, sel.kind, sel.id, sel.ids],
  );
  const onPick = useCallback((data: Record<string, unknown> | null) => {
    const fl = useFloorUI.getState();
    if (data?.openingId) fl.select({ kind: 'opening', id: String(data.openingId), ids: [String(data.openingId)] });
    else if (data?.wallId) fl.select({ kind: 'wall', id: String(data.wallId), ids: [String(data.wallId)] });
    else if (data?.markerId) fl.select({ kind: 'marker', id: String(data.markerId) });
    else if (data?.pointId) fl.select({ kind: 'point', id: String(data.pointId), ids: [String(data.pointId)] });
    else if (data?.circuitId) fl.select({ kind: 'circuit', id: String(data.circuitId) });
    else fl.select(NONE);
  }, []);

  if (!plan) return <div className="view3d-fail">Add a floor plan first.</div>;
  const walkMode: WalkMode | null = walking ? { start: startPosition(plan), base: plan.elevationMm ?? 0, eye: EYE, move: (x, z, dx, dz) => walkStep(plan, x, z, dx, dz), onExit: () => setWalking(false) } : null;
  const ceil = ceilingHeight(plan);
  const set = useView3D.getState().set;
  const cableTitle = `Cables follow the walls and go around doors and windows: ${total.toFixed(1)} m in all`;
  return (
    <div className="view3d-wrap">
      <Viewport3D build={build} preset={preset} onPick={onPick} walk={walkMode} pickKeys={['wallId', 'openingId', 'markerId', 'pointId', 'circuitId']} />
      {walking && <div className="floor-hint">Walk with W A S D or the arrow keys (Shift runs), look by dragging. Esc to leave.</div>}
      <View3DBar preset={preset} onPreset={setPreset}>
        <button className={`small ${walking ? 'on' : ''}`} aria-pressed={walking} title="Walk through the rooms at eye height" onClick={() => setWalking(!walking)}>
          Walk
        </button>
        <label className="check">
          <input type="checkbox" checked={v.floors} onChange={(e) => set({ floors: e.target.checked })} /> Floors
        </label>
        <label className="check">
          <input type="checkbox" checked={v.ceilings} onChange={(e) => set({ ceilings: e.target.checked })} /> Ceilings
        </label>
        <label className="check">
          <input type="checkbox" checked={v.outlets} onChange={(e) => set({ outlets: e.target.checked })} /> Outlets
        </label>
        <label className="check" title={cableTitle}>
          <input type="checkbox" checked={v.cables} onChange={(e) => set({ cables: e.target.checked })} /> Cables
        </label>
        <label className="check">
          <input type="checkbox" checked={v.roomLabels} onChange={(e) => set({ roomLabels: e.target.checked })} /> Rooms
        </label>
        {plan.image && (
          <label className="check" title="The picture of the plan on the floor">
            <input type="checkbox" checked={v.image} onChange={(e) => set({ image: e.target.checked })} /> Picture
          </label>
        )}
        {project.floorPlans.length > 1 && (
          <label className="check" title="Show all floor plans stacked at their heights">
            <input type="checkbox" checked={v.building} onChange={(e) => set({ building: e.target.checked })} /> Building
          </label>
        )}
        <label className="slider" title="Cut the walls at a height">
          Section
          <input type="range" min={0} max={ceil + 300} step={50} value={v.cutAt ?? ceil + 300} onChange={(e) => set({ cutAt: Number(e.target.value) >= ceil + 300 ? null : Number(e.target.value) })} />
          <span className="meta">{v.cutAt === null ? 'off' : `${(v.cutAt / 1000).toFixed(2)} m`}</span>
        </label>
        <label className="slider" title="Pull the layers apart">
          Spread
          <input type="range" min={0} max={2000} step={100} value={v.spread} onChange={(e) => set({ spread: Number(e.target.value) })} />
        </label>
      </View3DBar>
    </div>
  );
}
