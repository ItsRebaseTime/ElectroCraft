import { useRef, useState } from 'react';
import { loadFloorImage } from '../../io/floorImage';
import { buildingRect, faceStats, makeRoof, type RoofShape } from '../../model/roof';
import { useStore } from '../../store/store';
import { NumberField } from '../fields';
import { ask } from '../dialogs';
import { Icon } from '../Icon';
import { editRoof, useRoofUI, type RoofTool } from './roofState';

const SHAPES: { id: RoofShape; label: string }[] = [
  { id: 'gable', label: 'Gable (two slopes)' },
  { id: 'hip', label: 'Hip (four slopes)' },
  { id: 'mono', label: 'Mono pitch (one slope)' },
  { id: 'flat', label: 'Flat' },
];

const TOOLS: { id: RoofTool; label: string; hint: string }[] = [
  { id: 'select', label: 'Select', hint: 'Select and move corners, give measures' },
  { id: 'pan', label: 'Pan', hint: 'Move the view' },
  { id: 'face', label: 'Surface', hint: 'Draw a roof surface corner by corner' },
  { id: 'scale', label: 'Scale', hint: 'Set the scale of the picture from a known length' },
];

/** Stage Roof: the picture, the tools, a roof from a usual shape, and the list of surfaces. */
export function RoofPalette() {
  const project = useStore((s) => s.project);
  const roof = project.roof;
  const ui = useRoofUI();
  const file = useRef<HTMLInputElement>(null);
  const [shape, setShape] = useState<RoofShape>('gable');
  const [pitch, setPitch] = useState(30);
  const [overhang, setOverhang] = useState(400);
  const [ridge, setRidge] = useState<'x' | 'y'>('x');
  const rect = buildingRect(project);

  const draw = async () => {
    if (!rect) return;
    if (roof?.faces.length && !(await ask('Replace the roof surfaces with this shape? The picture stays.', 'Replace'))) return;
    const made = makeRoof(shape, rect, { pitchDeg: pitch, overhangMm: overhang, ridge });
    editRoof((r) => {
      r.nodes = made.nodes;
      r.faces = made.faces;
      r.lengths = [];
      r.overhangMm = made.overhangMm;
      if (made.parapetMm !== undefined) r.parapetMm = made.parapetMm;
      else delete r.parapetMm;
    });
    useRoofUI.getState().setVp(null);
  };
  const upload = async (f: File | null) => {
    if (!f) return;
    try {
      const im = await loadFloorImage(f);
      const at = rect ?? { x: 0, y: 0, w: 12000, h: 8000 };
      // the picture fills the building at first (set the scale and its place afterwards)
      editRoof((r) => {
        r.image = { ...im, pxPerM: (im.w / Math.max(1, at.w + 2 * overhang)) * 1000, x: at.x - overhang, y: at.y - overhang };
      });
    } catch (e) {
      useStore.getState().notify((e as Error).message, 'error');
    }
  };
  const total = roof?.faces.reduce((s, f) => s + faceStats(roof, f).areaM2, 0) ?? 0;
  return (
    <>
      <div className="group">
        <div className="group-head static">
          <Icon name="floor" size={16} /> Roof tools
        </div>
        <div className="kind-row" style={{ flexWrap: 'wrap', gap: 4, margin: '2px 8px' }}>
          {TOOLS.map((t) => (
            <button key={t.id} className={`entry kind ${ui.tool === t.id ? 'sel' : ''}`} title={t.hint} onClick={() => ui.setTool(t.id)}>
              <span className="entry-text">
                <span className="entry-name">{t.label}</span>
              </span>
            </button>
          ))}
        </div>
      </div>
      <div className="group">
        <div className="group-head static">
          <Icon name="picture" size={16} /> Picture of the roof from above
        </div>
        <input ref={file} type="file" accept="image/png,image/jpeg,image/webp" style={{ display: 'none' }} onChange={(e) => void upload(e.target.files?.[0] ?? null)} />
        <div style={{ display: 'flex', gap: 6, margin: '2px 8px' }}>
          <button className="small" onClick={() => file.current?.click()}>
            {roof?.image ? 'Replace picture...' : 'Upload picture...'}
          </button>
          {roof?.image && (
            <button className="small" onClick={() => editRoof((r) => void delete r.image)}>
              Remove
            </button>
          )}
        </div>
        <p className="meta" style={{ margin: '2px 8px' }}>A top-down photo or drawing. Set its scale with the Scale tool, then draw the surfaces over it.</p>
      </div>
      <div className="group">
        <div className="group-head static">
          <Icon name="wall" size={16} /> Roof from a shape
        </div>
        <label className="field" style={{ margin: '2px 8px' }}>
          <span>Shape</span>
          <select value={shape} onChange={(e) => setShape(e.target.value as RoofShape)}>
            {SHAPES.map((s) => (
              <option key={s.id} value={s.id}>
                {s.label}
              </option>
            ))}
          </select>
        </label>
        {shape !== 'flat' && (
          <label className="field" style={{ margin: '2px 8px' }}>
            <span>Pitch (degrees)</span>
            <NumberField value={pitch} min={1} max={80} step={1} onCommit={setPitch} />
          </label>
        )}
        {(shape === 'gable' || shape === 'hip') && (
          <label className="field" style={{ margin: '2px 8px' }}>
            <span>Ridge runs</span>
            <select value={ridge} onChange={(e) => setRidge(e.target.value as 'x' | 'y')}>
              <option value="x">East-west</option>
              <option value="y">North-south</option>
            </select>
          </label>
        )}
        <label className="field" style={{ margin: '2px 8px' }}>
          <span>Overhang (mm)</span>
          <NumberField value={overhang} min={0} max={3000} step={50} onCommit={setOverhang} />
        </label>
        <div style={{ margin: '4px 8px' }}>
          <button className="small primary" disabled={!rect} title={rect ? '' : 'Draw the outer walls of the top floor first'} onClick={() => void draw()}>
            Draw over the outer walls
          </button>
        </div>
      </div>
      <div className="group" data-testid="roof-faces">
        <div className="group-head static">
          <Icon name="floor" size={16} /> Surfaces <span className="meta count">{roof?.faces.length || ''}</span>
        </div>
        {!roof?.faces.length ? (
          <p className="meta" style={{ margin: '2px 8px' }}>No surfaces yet.</p>
        ) : (
          <>
            {roof.faces.map((f) => {
              const st = faceStats(roof, f);
              return (
                <button key={f.id} className={`entry ${ui.selection.kind === 'face' && ui.selection.id === f.id ? 'sel' : ''}`} onClick={() => ui.select({ kind: 'face', id: f.id })}>
                  <span className="entry-text">
                    <span className="entry-name">{f.name ?? 'Surface'}</span>
                    <span className="meta">
                      {f.flat || st.pitchDeg < 0.05 ? 'flat' : `${st.pitchDeg.toFixed(1)}°`}
                      {st.azimuthDeg !== null ? `, faces ${compass(st.azimuthDeg)}` : ''} · {st.areaM2.toFixed(1)} m²
                    </span>
                  </span>
                </button>
              );
            })}
            <p className="meta" style={{ margin: '2px 8px' }}>Total {total.toFixed(1)} m² of roof.</p>
          </>
        )}
        {ui.report && !ui.report.converged && ui.report.messages.map((m, i) => (
          <p key={i} className="meta" style={{ margin: '2px 8px', color: '#b91c1c' }}>{m}</p>
        ))}
        {!roof && <button className="small" style={{ margin: '4px 8px' }} onClick={() => editRoof(() => undefined)}>Start an empty roof</button>}
      </div>
    </>
  );
}

/** The compass point of a direction in degrees (0 = north). */
export const compass = (deg: number): string => ['north', 'north-east', 'east', 'south-east', 'south', 'south-west', 'west', 'north-west'][Math.round(deg / 45) % 8];
