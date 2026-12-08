import { useEffect, useMemo, useState } from 'react';
import { buildWallLayoutPdf, DEFAULT_WALL_PDF_OPTIONS, type WallPdfOptions } from '../io/pdf';
import { PDF_FILE, saveFile } from '../io/files';
import { FLOOR_MEDIA } from '../model/floor';
import { detectRooms } from '../model/walls';
import { DEFAULT_WALL_LAYOUT_OPTIONS, PIPE_GROUPS, type WallLayoutOptions } from '../render/WallLayout';
import { serviceInfo } from '../model/plumbing';
import { useStore } from '../store/store';
import { Icon } from './Icon';
import { activePlan, useFloorUI } from './floor/floorState';

type Flag = keyof Omit<WallLayoutOptions, 'media' | 'pipeGroups'>;
const FLAGS: [Flag, string][] = [
  ['planView', 'Floor and ceiling (hinged on the longest wall)'],
  ['dimensions', 'Wall lengths and heights'],
  ['openings', 'Doors and windows'],
  ['openingLabels', 'Their sizes and height from the floor'],
  ['outlets', 'Outlets and switches'],
  ['outletLabels', 'Outlet labels'],
  ['outletHeights', 'Outlet heights'],
  ['pipeEnds', 'Pipe ends at the devices (valves, mixers, traps)'],
  ['pipeEndLabels', 'Their type, thread and diameter'],
  ['pipeDims', 'Dimension lines: pipe ends (height from the floor, distance from the wall, 150 mm between hot and cold)'],
  ['wires', 'Cables'],
  ['cableLabels', 'Cable names'],
  ['panels', 'Panels'],
  ['deviceDims', 'Dimension lines: devices (height from the floor, distance from the wall)'],
  ['openingDims', 'Dimension lines: doors and windows (height from the floor, distance from the wall)'],
  ['lightDims', 'Dimension lines: lights (distance from two walls, in the plan view)'],
  ['legend', 'Legend'],
];

/** The body and buttons of the export dialog for wall layouts (one sheet per room of a floor plan). */
export function WallLayoutExport({ onClose }: { onClose: () => void }) {
  const project = useStore((s) => s.project);
  const ui = useFloorUI();
  const { notify } = useStore.getState();
  const [planId, setPlanId] = useState(activePlan(project, ui.planId)?.id ?? '');
  const plan = project.floorPlans.find((f) => f.id === planId) ?? project.floorPlans[0];
  const rooms = useMemo(() => (plan ? detectRooms(plan) : []), [plan]);
  const [chosen, setChosen] = useState<string[] | null>(null); // null = all
  const [opts, setOpts] = useState<WallLayoutOptions>(DEFAULT_WALL_LAYOUT_OPTIONS);
  const [pdf, setPdf] = useState<Omit<WallPdfOptions, 'planId' | 'layoutOptions'>>(DEFAULT_WALL_PDF_OPTIONS);
  const [busy, setBusy] = useState(false);
  useEffect(() => setChosen(null), [planId]);

  if (!plan) {
    return (
      <div className="modal-body">
        <p className="meta">Add a floor plan and draw walls round the rooms first.</p>
      </div>
    );
  }
  const ids = chosen ?? rooms.map((r) => r.id);
  const safe = (s: string) => s.trim().replace(/[\\/:*?"<>|]+/g, '-') || 'project';
  const run = async () => {
    setBusy(true);
    try {
      const bytes = await buildWallLayoutPdf(project, { ...pdf, planId: plan.id, roomIds: chosen ?? [], layoutOptions: opts });
      const saved = await saveFile(`${safe(project.name)} - ${safe(plan.name)} - wall layouts.pdf`, bytes, PDF_FILE);
      if (saved) {
        notify(`Exported ${saved}`);
        onClose();
      }
    } catch (e) {
      notify(`Export failed: ${(e as Error).message}`, 'error');
    } finally {
      setBusy(false);
    }
  };

  return (
    <>
      <div className="modal-body">
        <fieldset>
          <legend>Floor plan and rooms</legend>
          {project.floorPlans.length > 1 && (
            <label className="field inline">
              <span className="field-label">Floor plan</span>
              <select aria-label="Floor plan" value={plan.id} onChange={(e) => setPlanId(e.target.value)}>
                {project.floorPlans.map((f) => (
                  <option key={f.id} value={f.id}>
                    {f.name}
                  </option>
                ))}
              </select>
            </label>
          )}
          {rooms.length === 0 ? (
            <p className="meta">No closed rooms found: draw walls round an area with the wall tool.</p>
          ) : (
            <div className="choose">
              <label className="check">
                <input type="checkbox" checked={chosen === null} onChange={(e) => setChosen(e.target.checked ? null : [])} /> All rooms ({rooms.length})
              </label>
              {rooms.map((r) => (
                <label key={r.id} className="check">
                  <input type="checkbox" checked={ids.includes(r.id)} onChange={(e) => setChosen(e.target.checked ? [...ids, r.id] : ids.filter((x) => x !== r.id))} /> {r.name}
                  <span className="meta"> {r.areaM2.toFixed(1)} m²</span>
                </label>
              ))}
            </div>
          )}
          <div className="seg">
            <button className={pdf.layout === 'perRoom' ? 'on' : ''} onClick={() => setPdf({ ...pdf, layout: 'perRoom' })}>
              A page for each room
            </button>
            <button className={pdf.layout === 'combined' ? 'on' : ''} onClick={() => setPdf({ ...pdf, layout: 'combined' })}>
              All rooms together
            </button>
          </div>
        </fieldset>
        <div className="cols">
          <fieldset>
            <legend>Show</legend>
            {FLAGS.map(([k, label]) => (
              <label key={k} className="check">
                <input type="checkbox" checked={opts[k]} onChange={(e) => setOpts({ ...opts, [k]: e.target.checked })} /> {label}
              </label>
            ))}
          </fieldset>
          <fieldset>
            <legend>Kinds of cable and outlet</legend>
            {FLOOR_MEDIA.map((m) => (
              <label key={m.id} className="check">
                <input type="checkbox" checked={opts.media[m.id]} onChange={(e) => setOpts({ ...opts, media: { ...opts.media, [m.id]: e.target.checked } })} />
                <span className="swatch" style={{ background: m.color }} aria-hidden /> {m.label}
              </label>
            ))}
          </fieldset>
          <fieldset>
            <legend>Kinds of pipe end</legend>
            {PIPE_GROUPS.map((g) => (
              <label key={g.id} className="check">
                <input type="checkbox" checked={opts.pipeGroups[g.id]} disabled={!opts.pipeEnds} onChange={(e) => setOpts({ ...opts, pipeGroups: { ...opts.pipeGroups, [g.id]: e.target.checked } })} />
                <span className="swatch" style={{ background: serviceInfo(g.id === 'air' ? 'air-supply' : g.id).color }} aria-hidden /> {g.label}
              </label>
            ))}
          </fieldset>
          <fieldset>
            <legend>Document</legend>
            <label className="check" title="Pages with four 3D pictures of every selected room (walls cut at 1.5 m)">
              <input type="checkbox" checked={pdf.renders.rooms} onChange={(e) => setPdf({ ...pdf, renders: { ...pdf.renders, rooms: e.target.checked } })} /> 3D views of every room
            </label>
            <label className="check" title="A page with four 3D pictures of the whole floor">
              <input type="checkbox" checked={pdf.renders.floor} onChange={(e) => setPdf({ ...pdf, renders: { ...pdf.renders, floor: e.target.checked } })} /> 3D views of the whole floor
            </label>
            <label className="check">
              <input type="checkbox" checked={pdf.titleBlock} onChange={(e) => setPdf({ ...pdf, titleBlock: e.target.checked })} /> Title and scale
            </label>
            <label className="check">
              <input type="checkbox" checked={pdf.pageNumbers} onChange={(e) => setPdf({ ...pdf, pageNumbers: e.target.checked })} /> Page numbers
            </label>
            <label className="field inline">
              <span className="field-label">Paper</span>
              <select value={pdf.pageSize} onChange={(e) => setPdf({ ...pdf, pageSize: e.target.value as 'a4' | 'a3' })}>
                <option value="a4">A4</option>
                <option value="a3">A3</option>
              </select>
            </label>
            <label className="field inline">
              <span className="field-label">Orientation</span>
              <select value={pdf.orientation} onChange={(e) => setPdf({ ...pdf, orientation: e.target.value as WallPdfOptions['orientation'] })}>
                <option value="auto">Automatic</option>
                <option value="landscape">Landscape</option>
                <option value="portrait">Portrait</option>
              </select>
            </label>
          </fieldset>
        </div>
      </div>
      <div className="modal-actions">
        <button onClick={onClose} disabled={busy}>
          Cancel
        </button>
        <button className="primary" onClick={run} disabled={busy || !ids.length || !rooms.length}>
          <Icon name="pdf" /> {busy ? 'Building PDF...' : `Export ${ids.length} room${ids.length === 1 ? '' : 's'}`}
        </button>
      </div>
    </>
  );
}
