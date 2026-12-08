import { cornerAngle, edgeLength, faceNodes, faceStats, roofNode, roofUid } from '../../model/roof';
import type { RoofFace, RoofNode } from '../../model/types';
import { useStore } from '../../store/store';
import { Field, NumberField } from '../fields';
import { Icon } from '../Icon';
import { compass } from './RoofPalette';
import { editRoof, useRoofUI } from './roofState';

/** The properties of what is selected on the roof: a corner, an edge, a surface, a measured line, or the roof itself. */
export function RoofProperties() {
  const project = useStore((s) => s.project);
  const roof = project.roof;
  const ui = useRoofUI();
  const sel = ui.selection;

  // the scale of the picture from two clicked points and the real distance
  if (ui.scaleDraft?.b && roof?.image) {
    const { a, b } = ui.scaleDraft;
    const drawn = Math.hypot(b!.x - a.x, b!.y - a.y);
    return (
      <div className="props">
        <h3>
          <Icon name="ruler" /> Scale of the picture
        </h3>
        <p className="meta">The two points are {(drawn / 1000).toFixed(2)} m apart now.</p>
        <Field label="Real distance" hint="mm">
          <NumberField
            value={Math.round(drawn)}
            min={100}
            max={200000}
            step={100}
            onCommit={(real) => {
              const f = real / drawn;
              editRoof((r) => {
                if (!r.image) return;
                // the picture grows about the first point
                r.image.pxPerM /= f;
                r.image.x = Math.round(a.x + (r.image.x - a.x) * f);
                r.image.y = Math.round(a.y + (r.image.y - a.y) * f);
              });
              useRoofUI.getState().setScaleDraft(null);
            }}
          />
        </Field>
        <button className="small" onClick={() => useRoofUI.getState().setScaleDraft(null)}>Cancel</button>
      </div>
    );
  }
  if (!roof) {
    return (
      <div className="props">
        <h3>
          <Icon name="floor" /> Roof
        </h3>
        <p className="meta">No roof yet: draw it over the outer walls from a usual shape, or surface by surface.</p>
      </div>
    );
  }

  if (sel.kind === 'node' && sel.id) {
    const n = roofNode(roof, sel.id);
    if (!n) return null;
    const set = (fn: (q: RoofNode) => void) => editRoof((r) => void (roofNode(r, n.id) && fn(roofNode(r, n.id)!)));
    return (
      <div className="props">
        <h3>
          <Icon name="wall" /> Corner
        </h3>
        <Field label="East" hint="mm from the left of the building">
          <NumberField value={n.x} min={-1e6} max={1e6} step={10} onCommit={(v) => set((q) => void (q.x = v))} />
        </Field>
        <Field label="South" hint="mm from the top of the building">
          <NumberField value={n.y} min={-1e6} max={1e6} step={10} onCommit={(v) => set((q) => void (q.y = v))} />
        </Field>
        <Field label="Height above the eaves" hint="mm">
          <NumberField value={Math.round(n.h)} min={-5000} max={30000} step={10} onCommit={(v) => set((q) => void ((q.h = v), (q.fixed = true)))} />
        </Field>
        <label className="field">
          <input type="checkbox" checked={!!n.fixed} onChange={(e) => set((q) => void (e.target.checked ? (q.fixed = true) : delete q.fixed))} /> Height is known (otherwise it is worked out from the measures)
        </label>
      </div>
    );
  }
  if (sel.kind === 'edge' && sel.id && sel.b) {
    const a = sel.id;
    const b = sel.b;
    const len = edgeLength(roof, a, b);
    const measure = roof.lengths.find((l) => !l.hidden && ((l.a === a && l.b === b) || (l.a === b && l.b === a)));
    return (
      <div className="props">
        <h3>
          <Icon name="ruler" /> Edge
        </h3>
        <p className="meta">On the plan {(len.planMm / 1000).toFixed(3)} m, along the slope {(len.trueMm / 1000).toFixed(3)} m.</p>
        <Field label="Real length" hint="mm, measured along the edge">
          <NumberField
            value={Math.round(measure?.mm ?? len.trueMm)}
            min={100}
            max={200000}
            step={10}
            onCommit={(v) =>
              editRoof((r) => {
                const m = r.lengths.find((l) => !l.hidden && ((l.a === a && l.b === b) || (l.a === b && l.b === a)));
                if (m) m.mm = v;
                else r.lengths.push({ id: roofUid('l'), a, b, mm: v });
              })
            }
          />
        </Field>
        {measure && (
          <button className="small" onClick={() => editRoof((r) => void (r.lengths = r.lengths.filter((l) => l.id !== measure.id)))}>
            Forget this measure
          </button>
        )}
      </div>
    );
  }
  if (sel.kind === 'length' && sel.id) {
    const l = roof.lengths.find((q) => q.id === sel.id);
    if (!l) return null;
    return (
      <div className="props">
        <h3>
          <Icon name="ruler" /> Measured line
        </h3>
        <p className="meta">A distance between two corners, not seen from above. It decides their heights.</p>
        <Field label="Distance" hint="mm">
          <NumberField value={l.mm} min={100} max={200000} step={10} onCommit={(v) => editRoof((r) => void (r.lengths.find((q) => q.id === l.id)!.mm = v))} />
        </Field>
        <button className="small" onClick={() => (editRoof((r) => void (r.lengths = r.lengths.filter((q) => q.id !== l.id))), ui.select({ kind: null, id: null }))}>
          Delete
        </button>
      </div>
    );
  }
  if (sel.kind === 'face' && sel.id) {
    const f = roof.faces.find((q) => q.id === sel.id);
    if (!f) return null;
    const st = faceStats(roof, f);
    const set = (fn: (q: RoofFace) => void) => editRoof((r) => void (r.faces.find((q) => q.id === f.id) && fn(r.faces.find((q) => q.id === f.id)!)));
    return (
      <div className="props">
        <h3>
          <Icon name="floor" /> Roof surface
        </h3>
        <Field label="Name">
          <input value={f.name ?? ''} onChange={(e) => set((q) => void (q.name = e.target.value.slice(0, 40) || undefined))} />
        </Field>
        <label className="field">
          <input type="checkbox" checked={!!f.flat} onChange={(e) => set((q) => void (e.target.checked ? ((q.flat = true), delete q.pitchDeg) : delete q.flat))} /> Flat roof (all corners at one height)
        </label>
        {!f.flat && (
          <Field label="Pitch" hint="degrees from the horizontal (empty: what the corner heights give)">
            <NumberField value={f.pitchDeg ?? Math.round(st.pitchDeg * 10) / 10} min={0} max={89} step={1} onCommit={(v) => set((q) => void (q.pitchDeg = v))} />
          </Field>
        )}
        <p className="meta">
          Area {st.areaM2.toFixed(2)} m² ({st.planAreaM2.toFixed(2)} m² on the plan).
          {st.azimuthDeg !== null && ` Runs off to the ${compass(st.azimuthDeg)}.`}
        </p>
        <p className="meta">
          Corner angles: {faceNodes(roof, f).map((_, i) => `${cornerAngle(roof, f, i).toFixed(1)}°`).join(', ')}
        </p>
        <p className="meta">Click an edge of the surface to give its real length.</p>
        {f.pitchDeg !== undefined && !f.flat && (
          <button className="small" onClick={() => set((q) => void delete q.pitchDeg)}>
            Forget the pitch
          </button>
        )}
      </div>
    );
  }
  return (
    <div className="props">
      <h3>
        <Icon name="floor" /> Roof
      </h3>
      <Field label="Roof thickness" hint="mm, with the covering">
        <NumberField value={roof.thicknessMm} min={10} max={1000} step={10} onCommit={(v) => editRoof((r) => void (r.thicknessMm = v))} />
      </Field>
      <Field label="Overhang" hint="mm beyond the walls (for a roof drawn from the walls)">
        <NumberField value={roof.overhangMm} min={0} max={3000} step={50} onCommit={(v) => editRoof((r) => void (r.overhangMm = v))} />
      </Field>
      {roof.faces.some((f) => f.flat) && (
        <Field label="Parapet" hint="mm above a flat roof">
          <NumberField value={roof.parapetMm ?? 0} min={0} max={2000} step={50} onCommit={(v) => editRoof((r) => void (r.parapetMm = v))} />
        </Field>
      )}
      {roof.image && (
        <>
          <Field label="Picture east" hint="mm, its left edge">
            <NumberField value={roof.image.x} min={-1e6} max={1e6} step={100} onCommit={(v) => editRoof((r) => void (r.image && (r.image.x = v)))} />
          </Field>
          <Field label="Picture south" hint="mm, its top edge">
            <NumberField value={roof.image.y} min={-1e6} max={1e6} step={100} onCommit={(v) => editRoof((r) => void (r.image && (r.image.y = v)))} />
          </Field>
          <Field label="Picture scale" hint="px per metre">
            <NumberField value={Math.round(roof.image.pxPerM * 100) / 100} min={0.1} max={100000} step={1} onCommit={(v) => editRoof((r) => void (r.image && (r.image.pxPerM = v)))} />
          </Field>
        </>
      )}
      <p className="meta">Select a surface, an edge or a corner to give its real measures. In 3D, click two corners to measure a line between them that cannot be seen from above.</p>
    </div>
  );
}
