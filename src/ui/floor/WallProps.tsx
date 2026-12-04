import type { FloorPlan, Project } from '../../model/types';
import { ceilingHeight, clampOpening, detectRooms, newWallDefaults, OPENING_PRESETS, openingsOf, pointInPolygon, removeOpenings, removeWalls, setRoomName, wallLengthMm, wallsOf } from '../../model/walls';
import { useStore } from '../../store/store';
import { Field, NumberField, TextField } from '../fields';
import { Icon } from '../Icon';
import { NONE, useFloorUI } from './floorState';

const edit = (planId: string, fn: (p: FloorPlan, d: Project) => void) =>
  useStore.getState().mutate((d) => {
    const p = d.floorPlans.find((x) => x.id === planId);
    if (p) fn(p, d);
  });

const m = (mm: number) => `${(mm / 1000).toFixed(2)} m`;

/** One or several selected walls: thickness, height and where they stand. */
export function WallProps({ plan, ids }: { plan: FloorPlan; ids: string[] }) {
  const walls = wallsOf(plan).filter((w) => ids.includes(w.id));
  if (!walls.length) return null;
  const one = walls.length === 1 ? walls[0] : null;
  const common = <K extends 'thicknessMm' | 'heightMm' | 'baseMm'>(k: K): number => (walls.every((w) => (w[k] ?? 0) === (walls[0][k] ?? 0)) ? (walls[0][k] ?? 0) : 0);
  const set = (patch: { thicknessMm?: number; heightMm?: number; baseMm?: number; color?: string }) =>
    edit(plan.id, (p) => {
      for (const w of wallsOf(p).filter((q) => ids.includes(q.id))) {
        Object.assign(w, patch);
        if (!w.baseMm) delete w.baseMm;
      }
      for (const o of openingsOf(p)) clampOpening(p, o);
    });
  return (
    <div className="props">
      <h3>
        <Icon name="wall" /> {one ? 'Wall' : `${walls.length} walls`}
      </h3>
      {one && <p className="meta">Length {m(wallLengthMm(plan, one))}{plan.pxPerM > 0 ? '' : ' (set the scale of the plan for real lengths)'}</p>}
      {one && (
        <Field label="Curve" hint="how far the middle of the wall bulges sideways, mm (0 = straight); you can also drag the yellow diamond in the middle of the wall">
          <div className="row gap">
            <NumberField
              value={Math.round(Math.abs(one.bulge ?? 0) * Math.hypot(one.x2 - one.x1, one.y2 - one.y1) * (plan.pxPerM > 0 ? 1000 / plan.pxPerM : 20))}
              min={0}
              max={20000}
              step={50}
              unit="mm"
              onCommit={(v) =>
                edit(plan.id, (p) => {
                  const w = p.walls?.find((q) => q.id === one.id);
                  if (!w) return;
                  const chordMm = Math.hypot(w.x2 - w.x1, w.y2 - w.y1) * (p.pxPerM > 0 ? 1000 / p.pxPerM : 20);
                  const b = Math.min(0.9, v / Math.max(chordMm, 1)) * (Math.sign(w.bulge ?? 1) || 1);
                  if (Math.abs(b) < 0.01) delete w.bulge;
                  else w.bulge = Math.round(b * 1000) / 1000;
                  for (const o of p.openings ?? []) clampOpening(p, o);
                })
              }
            />
            <button disabled={!one.bulge} title="Bulge to the other side" onClick={() => edit(plan.id, (p) => void (p.walls!.find((q) => q.id === one.id)!.bulge = -(one.bulge ?? 0)))}>
              Flip
            </button>
          </div>
        </Field>
      )}
      <Field label="Thickness" hint="mm">
        <NumberField value={common('thicknessMm')} min={20} max={2000} step={10} onCommit={(v) => set({ thicknessMm: v })} />
      </Field>
      <Field label="Height" hint="mm, from its bottom to its top">
        <NumberField value={common('heightMm')} min={100} max={20000} step={50} onCommit={(v) => set({ heightMm: v })} />
      </Field>
      <Field label="Bottom above floor" hint="mm">
        <NumberField value={common('baseMm')} min={-5000} max={20000} step={50} onCommit={(v) => set({ baseMm: v })} />
      </Field>
      <Field label="Colour">
        <input type="color" aria-label="Wall colour" value={one?.color ?? '#4b5563'} onChange={(e) => set({ color: e.target.value })} />
      </Field>
      <p className="meta">Drag the round handles to move an end (the walls that meet there follow; hold Alt to move only this one).</p>
      <button
        className="danger"
        onClick={() => {
          edit(plan.id, (p) => removeWalls(p, ids));
          useFloorUI.getState().select(NONE);
        }}
      >
        <Icon name="trash" size={16} /> Delete {one ? 'wall' : 'walls'}
      </button>
    </div>
  );
}

/** A door, window or opening. */
export function OpeningProps({ plan, id }: { plan: FloorPlan; id: string }) {
  const o = openingsOf(plan).find((x) => x.id === id);
  const wall = o && wallsOf(plan).find((w) => w.id === o.wallId);
  if (!o || !wall) return null;
  const len = wallLengthMm(plan, wall);
  const set = (patch: Partial<typeof o>) =>
    edit(plan.id, (p) => {
      const q = openingsOf(p).find((x) => x.id === id);
      if (!q) return;
      Object.assign(q, patch);
      if (q.kind !== 'door') delete q.swing;
      clampOpening(p, q);
    });
  const title = o.kind === 'door' ? 'Door' : o.kind === 'window' ? 'Window' : 'Opening';
  return (
    <div className="props">
      <h3>
        <Icon name={o.kind === 'window' ? 'window' : 'door'} /> {title}
      </h3>
      <Field label="Kind">
        <select value={o.kind} aria-label="Kind" onChange={(e) => set({ kind: e.target.value as typeof o.kind, ...(e.target.value === 'door' ? { swing: o.swing ?? 'right', sillMm: 0 } : {}) })}>
          <option value="door">Door</option>
          <option value="window">Window</option>
          <option value="opening">Opening</option>
        </select>
      </Field>
      <Field label="Preset">
        <select
          value=""
          aria-label="Preset size"
          onChange={(e) => {
            const pr = OPENING_PRESETS.find((x) => x.id === e.target.value);
            if (pr) set({ kind: pr.kind, widthMm: pr.widthMm, heightMm: pr.heightMm, sillMm: pr.sillMm, ...(pr.swing ? { swing: pr.swing } : {}) });
          }}
        >
          <option value="">Choose a size...</option>
          {OPENING_PRESETS.map((p) => (
            <option key={p.id} value={p.id}>
              {p.label}
            </option>
          ))}
        </select>
      </Field>
      <Field label="Width" hint="mm">
        <NumberField value={o.widthMm} min={100} max={20000} step={50} onCommit={(v) => set({ widthMm: v })} />
      </Field>
      <Field label="Height" hint="mm">
        <NumberField value={o.heightMm} min={100} max={20000} step={50} onCommit={(v) => set({ heightMm: v })} />
      </Field>
      <Field label={o.kind === 'window' ? 'Height from floor' : 'Bottom above floor'} hint="mm, to the bottom edge">
        <NumberField value={o.sillMm} min={0} max={20000} step={50} onCommit={(v) => set({ sillMm: v })} />
      </Field>
      <Field label="Position" hint={`mm from the start of the wall to the middle (wall ${m(len)})`}>
        <NumberField value={Math.round(o.t * len)} min={0} max={Math.round(len)} step={50} onCommit={(v) => set({ t: len > 0 ? v / len : 0.5 })} />
      </Field>
      {o.kind === 'door' && (
        <Field label="Opens">
          <select value={o.swing ?? 'right'} aria-label="Swing" onChange={(e) => set({ swing: e.target.value as 'left' | 'right' | 'none' })}>
            <option value="right">Hinged at the end of the wall</option>
            <option value="left">Hinged at the start of the wall</option>
            <option value="none">Sliding</option>
          </select>
        </Field>
      )}
      <p className="meta">Drag it along the wall, or onto another wall.</p>
      <button
        className="danger"
        onClick={() => {
          edit(plan.id, (p) => removeOpenings(p, [id]));
          useFloorUI.getState().select(NONE);
        }}
      >
        <Icon name="trash" size={16} /> Delete {title.toLowerCase()}
      </button>
    </div>
  );
}

/** Settings of the plan for 3D and the rooms the walls enclose, with their names. */
export function WallPlanSettings({ plan }: { plan: FloorPlan }) {
  const defaults = newWallDefaults(plan);
  const rooms = detectRooms(plan);
  const nameRoom = (id: string, name: string) =>
    edit(plan.id, (p) => {
      const room = detectRooms(p).find((r) => r.id === id);
      if (room) setRoomName(p, room, name);
    });
  return (
    <>
      <h4>Walls and 3D</h4>
      <Field label="Ceiling height" hint="mm">
        <NumberField value={ceilingHeight(plan)} min={500} max={20000} step={50} onCommit={(v) => edit(plan.id, (p) => void (p.ceilingHeightMm = v))} />
      </Field>
      <Field label="New walls: thickness" hint="mm">
        <NumberField value={defaults.thicknessMm} min={20} max={2000} step={10} onCommit={(v) => edit(plan.id, (p) => void (p.wallDefaults = { ...newWallDefaults(p), thicknessMm: v }))} />
      </Field>
      <Field label="New walls: height" hint="mm">
        <NumberField value={defaults.heightMm} min={100} max={20000} step={50} onCommit={(v) => edit(plan.id, (p) => void (p.wallDefaults = { ...newWallDefaults(p), heightMm: v }))} />
      </Field>
      <Field label="Floor above ground" hint="mm; stacks the plans of a building in 3D">
        <NumberField value={plan.elevationMm ?? 0} min={-20000} max={500000} step={100} onCommit={(v) => edit(plan.id, (p) => void (v ? (p.elevationMm = v) : delete p.elevationMm))} />
      </Field>
      <Field label="Offset east" hint="mm from the building's origin to this plan's left edge (3D building)">
        <NumberField value={plan.offsetMm?.x ?? 0} min={-1000000} max={1000000} step={100} onCommit={(v) => edit(plan.id, (p) => void (p.offsetMm = { x: v, z: p.offsetMm?.z ?? 0 }))} />
      </Field>
      <Field label="Offset south" hint="mm from the origin to this plan's top edge">
        <NumberField value={plan.offsetMm?.z ?? 0} min={-1000000} max={1000000} step={100} onCommit={(v) => edit(plan.id, (p) => void (p.offsetMm = { x: p.offsetMm?.x ?? 0, z: v }))} />
      </Field>
      {rooms.length > 0 && (
        <>
          <h4>Rooms</h4>
          {rooms.map((r) => (
            <Field key={r.id} label={`${r.areaM2.toFixed(1)} m²`}>
              <TextField value={plan.rooms?.some((l) => pointInPolygon(r.polygon, l)) ? r.name : ''} placeholder={r.name} onCommit={(v) => nameRoom(r.id, v)} />
            </Field>
          ))}
        </>
      )}
    </>
  );
}
