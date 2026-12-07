import { useCallback, useMemo, useRef, useState } from 'react';
import * as THREE from 'three';
import { planBounds } from '../../model/floor3d';
import { buildFloorScene } from '../../render3d/floorScene';
import { ceilingHeight, mmToPx } from '../../model/walls';
import { moveRouteBend } from '../../model/floor';
import { useStore } from '../../store/store';
import { activePlan, circuitVisibility, defaultVis, layerVisibility, NONE, objVisibility, pointVisibility, useFloorUI } from '../floor/floorState';
import { usePlumbUI } from '../plumbing/plumbState';
import { circuitMetres3D } from '../../model/route3d';
import { Viewport3D, type ViewPreset, type WalkMode } from './Viewport3D';
import { EYE, startPosition, walk as walkStep } from '../../model/walk';
import { View3DBar } from './View3DBar';
import { useView3D } from './view3dState';
import { allLightIds, isCeilingLamp, isSwitch, lightIdsOfSwitch, lampObjects, MAX_LIT } from '../../model/lights';
import type { FloorPlan, FloorPoint, Project } from '../../model/types';

/** The active floor plan (or the whole building) in 3D. */
export default function Floor3D() {
  const project = useStore((s) => s.project);
  const ui = useFloorUI();
  const v = useView3D();
  const plan = activePlan(project, ui.planId);
  const [preset, setPreset] = useState<ViewPreset>('iso');
  const [walking, setWalking] = useState(false);
  const sel = ui.selection;
  const plumbSel = usePlumbUI((st) => st.selection);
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
        pipes: v.pipes,
        ghostWalls: v.inWalls && !walking, // walking: the walls are solid
        lit: new Set(v.lit),
        selectedPipe: usePlumbUI.getState().selection.kind === 'pipe' ? usePlumbUI.getState().selection.id : null,
        panelDetail: v.panelDetail,
        // walking: the outlets and switches can be clicked, so they are solid
        pointVis: (p, q) => {
          const x = pointVisibility(ui, p, q);
          return walking && x === 'fade' ? 'show' : x;
        },
        circuitVis: (p, q) => circuitVisibility(ui, p, q),
        layerVis: (p, l) => layerVisibility(ui, p.id, l),
        // walking: the walls and the furniture are solid, unless hidden
        objVis: (p, k) => {
          const x = objVisibility(ui, p.id, k);
          return walking && x === 'fade' && (k === 'walls' || k === 'objects') ? 'show' : x;
        },
        selected: { walls: sel.kind === 'wall' ? ids : [], openings: sel.kind === 'opening' ? ids : [], markers: sel.kind === 'marker' ? ids : [], points: sel.kind === 'point' ? ids : [], circuits: sel.kind === 'circuit' ? ids : [], objects: sel.kind === 'object' ? ids : [], suggestions: sel.kind === 'suggestion' ? ids : [] },
        onChange: redraw,
      }),
    // eslint-disable-next-line react-hooks/exhaustive-deps
    [project, plan?.id, v.building, v.ceilings, v.floors, v.image, v.imageOpacity, v.roomLabels, v.spread, v.cutAt, v.outlets, v.cables, v.pipes, v.inWalls, walking, v.lit, v.panelDetail, plumbSel.id, ui.layerVis, ui.objVis, ui.visStage, sel.kind, sel.id, sel.ids],
  );
  const onHandleDrag = useCallback((h: Record<string, unknown>, x: number, z: number, phase: 'start' | 'move' | 'end') => {
    if (phase === 'start') return void useStore.getState().checkpoint();
    if (phase === 'end') return;
    const st = useStore.getState();
    const pl = st.project.floorPlans.find((f) => f.id === h.plan);
    if (!pl) return;
    // scene millimetres to plan pixels (the plan sits at its offset in the building)
    const px = (mm: number) => mmToPx(pl, mm);
    const nx = Math.round(px(x - (pl.offsetMm?.x ?? 0)));
    const ny = Math.round(px(z - (pl.offsetMm?.z ?? 0)));
    st.mutate((d) => {
      const p = d.floorPlans.find((f) => f.id === h.plan);
      if (p && h.pipe) {
        const pipe = p.plumbing?.pipes.find((q) => q.id === h.pipe);
        if (pipe?.bends?.[Number(h.index)]) (pipe.bends[Number(h.index)] = { x: nx, y: ny }), delete pipe.route;
      } else if (p) moveRouteBend(p, String(h.circuit), { list: h.list as 'nodes' | 'run' | 'bends', key: h.key as string | undefined, index: Number(h.index) }, nx, ny);
    }, false);
  }, []);
  const walkingRef = useRef(false);
  walkingRef.current = walking;
  const onPick = useCallback((data: Record<string, unknown> | null) => {
    const fl = useFloorUI.getState();
    if (walkingRef.current) {
      // walking: a click presses a light switch
      const project = useStore.getState().project;
      const sw = data?.pointId ? project.floorPlans.flatMap((pl) => pl.points.map((p) => ({ pl, p }))).find((x) => x.p.id === data.pointId && isSwitch(x.p)) : undefined;
      if (sw) toggleSwitch(project, sw.pl, sw.p);
      // a floor lamp or a table lamp has its own switch: click it
      const lamp = data?.objectId ? project.floorPlans.flatMap((pl) => lampObjects(project, pl)).find((o) => o.id === data.objectId && !isCeilingLamp(project, o)) : undefined;
      if (lamp) toggleIds([lamp.id]);
      return;
    }
    if (data?.pipeId) usePlumbUI.getState().select({ kind: 'pipe', id: String(data.pipeId) });
    else if (data?.plumbNodeId) usePlumbUI.getState().select({ kind: 'node', id: String(data.plumbNodeId) });
    else if (data?.fixtureId) usePlumbUI.getState().select({ kind: 'fixture', id: String(data.fixtureId) });
    else if (data?.plumbMarkerId) usePlumbUI.getState().select({ kind: 'marker', id: String(data.plumbMarkerId) });
    else if (data?.openingId) fl.select({ kind: 'opening', id: String(data.openingId), ids: [String(data.openingId)] });
    else if (data?.wallId) fl.select({ kind: 'wall', id: String(data.wallId), ids: [String(data.wallId)] });
    else if (data?.suggestionId) fl.select({ kind: 'suggestion', id: String(data.suggestionId), ids: [String(data.suggestionId)] });
    else if (data?.objectId) fl.select({ kind: 'object', id: String(data.objectId), ids: [String(data.objectId)] });
    else if (data?.markerId) fl.select({ kind: 'marker', id: String(data.markerId) });
    else if (data?.pointId) fl.select({ kind: 'point', id: String(data.pointId), ids: [String(data.pointId)] });
    else if (data?.circuitId) fl.select({ kind: 'circuit', id: String(data.circuitId) });
    else fl.select(NONE);
  }, []);

  if (!plan) return <div className="view3d-fail">Add a floor plan first.</div>;
  const walkMode: WalkMode | null = walking ? { start: startPosition(plan), base: plan.elevationMm ?? 0, eye: EYE, move: (x, z, dx, dz) => walkStep(plan, x, z, dx, dz), onExit: () => setWalking(false) } : null;
  const ceil = ceilingHeight(plan);
  const set = useView3D.getState().set;
  const bounds = planBounds(plan);
  const clip: THREE.Plane[] | null =
    v.cutX === null && v.cutZ === null
      ? null
      : [
          ...(v.cutX !== null ? [new THREE.Plane(new THREE.Vector3(-1, 0, 0), v.cutX)] : []), // keeps x <= cutX
          ...(v.cutZ !== null ? [new THREE.Plane(new THREE.Vector3(0, 0, -1), v.cutZ)] : []), // keeps z <= cutZ
        ];
  const range = (lo: number, hi: number, value: number | null, key: 'cutX' | 'cutZ', label: string, title: string) => (
    <label className="slider" title={title}>
      {label}
      <input type="range" min={Math.floor(lo)} max={Math.ceil(hi) + 200} step={50} value={value ?? Math.ceil(hi) + 200} onChange={(e) => set({ [key]: Number(e.target.value) >= Math.ceil(hi) + 200 ? null : Number(e.target.value) })} />
      <span className="meta">{value === null ? 'off' : `${(value / 1000).toFixed(2)} m`}</span>
    </label>
  );
  const cableTitle = `Cables follow the walls and go around doors and windows: ${total.toFixed(1)} m in all`;
  return (
    <div className="view3d-wrap">
      <Viewport3D ambient={walking ? v.walkAmbient : v.ambient} build={build} preset={preset} onPick={onPick} onHandleDrag={onHandleDrag} walk={walkMode} clip={clip} measure={v.measure} onMeasured={(mm) => useView3D.getState().set({ measured: mm })} shotName={`${plan.name} 3D`} pickKeys={['wallId', 'openingId', 'markerId', 'pointId', 'circuitId', 'objectId', 'suggestionId']} />
      {walking && <div className="floor-hint">Walk with W A S D or the arrow keys (Shift runs), look by dragging. Esc to leave.</div>}
      <View3DBar preset={preset} onPreset={setPreset}>
        <button className={`small ${walking ? 'on' : ''}`} aria-pressed={walking} title="Walk through the rooms at eye height" onClick={() => setWalking(!walking)}>
          Walk
        </button>
        {allLightIds(project, plan).length > 0 && (
          <>
            <button className={`small ${v.lit.length ? 'on' : ''}`} aria-pressed={v.lit.length > 0} title="Switch all the lights of this floor on or off (in walk mode click a light switch)" onClick={() => toggleAll(project, plan)}>
              Lights {v.lit.length ? 'on' : 'off'}
            </button>
            <label className="slider" title={walking ? 'The general light while walking: low, so only the lights that are on light the rooms' : 'The general light: turn it down to see what the lights that are on light'}>
              Ambient
              <input type="range" min={0} max={100} step={2} value={Math.round((walking ? v.walkAmbient : v.ambient) * 100)} onChange={(e) => set(walking ? { walkAmbient: Number(e.target.value) / 100 } : { ambient: Number(e.target.value) / 100 })} />
              <span className="meta">{Math.round((walking ? v.walkAmbient : v.ambient) * 100)}%</span>
            </label>
          </>
        )}
        <label className="check" title="Show or hide the walls (Fade is in the View menu)">
          <input type="checkbox" checked={objVisibility(ui, plan.id, 'walls') !== 'hide'} onChange={(e) => ui.setObjVis(plan.id, 'walls', e.target.checked ? defaultVis('walls', ui.visStage) : 'hide')} /> Walls
        </label>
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
        {(plan.plumbing?.pipes.length ?? 0) > 0 && (
          <label className="check" title="Show the plumbing: fixtures, pipes and plumbing panels">
            <input type="checkbox" checked={v.pipes} onChange={(e) => set({ pipes: e.target.checked })} /> Pipes
          </label>
        )}
        {(plan.circuits.some((c) => c.legs) || plan.plumbing?.pipes.some((p) => p.route)) && (
          <label className="check" title="See through the walls: the cables and pipes routed inside them show">
            <input type="checkbox" checked={v.inWalls} onChange={(e) => set({ inWalls: e.target.checked })} /> In the walls
          </label>
        )}
        {plan.panels.length > 0 && (
          <label className="check" title="Show the devices inside the panels">
            <input type="checkbox" checked={v.panelDetail} onChange={(e) => set({ panelDetail: e.target.checked })} /> Panel detail
          </label>
        )}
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
        {range(bounds.x0, bounds.x1, v.cutX, 'cutX', 'Cut x', 'Cut the plan with a vertical plane from the left (seen from the top of the plan)')}
        {range(bounds.z0, bounds.z1, v.cutZ, 'cutZ', 'Cut y', 'Cut the plan with a vertical plane from the top of the plan')}
        <label className="slider" title="Pull the layers apart">
          Spread
          <input type="range" min={0} max={2000} step={100} value={v.spread} onChange={(e) => set({ spread: Number(e.target.value) })} />
        </label>
      </View3DBar>
    </div>
  );
}

// ---------------------------------------------------------------- lights

/** All the lights of a plan on, or off when some are on. At most MAX_LIT can be on at once (each throws shadows). */
function toggleAll(project: Project, plan: FloorPlan) {
  const v = useView3D.getState();
  if (v.lit.length) return v.set({ lit: [] });
  const all = allLightIds(project, plan);
  if (all.length > MAX_LIT) useStore.getState().notify(`${all.length} lights: only ${MAX_LIT} can be on at once (each one throws shadows); use the light switches to choose which.`, 'info');
  v.set({ lit: all.slice(0, MAX_LIT) });
}

/** These lights go on, or off when some of them are on. */
function toggleIds(ids: string[]) {
  const v = useView3D.getState();
  if (ids.some((id) => v.lit.includes(id))) return v.set({ lit: v.lit.filter((id) => !ids.includes(id)) });
  const next = [...v.lit, ...ids.filter((id) => !v.lit.includes(id))];
  if (next.length > MAX_LIT) useStore.getState().notify(`Only ${MAX_LIT} lights can be on at once: switch another room off first.`, 'info');
  v.set({ lit: next.slice(0, MAX_LIT) });
}

/** A light switch pressed (in walk mode): the lights it controls (its room's lights and ceiling lamps, its circuit's lights). */
function toggleSwitch(project: Project, plan: FloorPlan, sw: FloorPoint) {
  const ids = lightIdsOfSwitch(project, plan, sw);
  if (!ids.length) return void useStore.getState().notify(`${sw.label} controls no light: put a light in the same room or wire it to a lighting circuit.`, 'info');
  toggleIds(ids);
}
