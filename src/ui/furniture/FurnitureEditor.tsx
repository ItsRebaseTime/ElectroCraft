import { useCallback, useMemo, useState } from 'react';
import * as THREE from 'three';
import { allFurniture, FURNITURE_CATEGORIES, furnitureDef, resolveFurniture } from '../../model/furniture';
import { formulaError, NEED_KINDS } from '../../model/furnitureSanitize';
import { APPLIANCES } from '../../model/plumbing';
import type { FurnNeed, FurnParam, FurnPart, FurnitureDef, ParamValue } from '../../model/types';
import { buildFurnitureGroup } from '../../render3d/furnitureModel';
import { useStore } from '../../store/store';
import { Icon } from '../Icon';
import { Field, NumberField, TextField } from '../fields';
import { Viewport3D } from '../view3d/Viewport3D';
import { exportFurnitureToFile, removeFurnitureDef, saveFurnitureDef, useFurnitureUI } from './furnitureState';

type Tab = 'parts' | 'params' | 'needs' | 'piece';
const ID = /^[A-Za-z_][A-Za-z0-9_]{0,23}$/;
const rid = () => Math.random().toString(36).slice(2, 7);

const blankPart = (id: string, shape: 'box' | 'cylinder'): FurnPart => ({ id, shape, x: '0', y: '0', z: '0', w: shape === 'box' ? 'width' : '300', h: shape === 'box' ? '100' : '100', d: shape === 'box' ? 'depth' : '300', op: 'add', color: '#b08968' });

function newDef(): FurnitureDef {
  return {
    id: `my-${rid()}`,
    name: 'My piece',
    category: 'Other',
    params: [
      { key: 'width', label: 'Width', type: 'number', unit: 'mm', default: 800, min: 50, max: 10000, step: 10 },
      { key: 'depth', label: 'Depth', type: 'number', unit: 'mm', default: 500, min: 50, max: 10000, step: 10 },
      { key: 'height', label: 'Height', type: 'number', unit: 'mm', default: 800, min: 20, max: 5000, step: 10 },
    ],
    parts: [{ ...blankPart('body', 'box'), h: 'height' }],
    needs: [],
  };
}

/** A copy to edit: a new id (and a new name) when it is one that comes with the program. */
function startFrom(id: string | null, project: ReturnType<typeof useStore.getState>['project']): { def: FurnitureDef; isNew: boolean } {
  const src = id ? furnitureDef(project, id) : undefined;
  if (!src) return { def: newDef(), isNew: true };
  const copy = JSON.parse(JSON.stringify(src)) as FurnitureDef;
  delete copy.builtin;
  if (src.builtin) {
    copy.id = `${src.id}-${rid()}`;
    copy.name = `${src.name} (mine)`;
    return { def: copy, isNew: true };
  }
  return { def: copy, isNew: false };
}

export default function FurnitureEditor() {
  const { open, editingId, close } = useFurnitureUI();
  const project = useStore((s) => s.project);
  if (!open) return null;
  return <Editor key={editingId ?? 'new'} editingId={editingId} project={project} close={close} />;
}

function Editor({ editingId, project, close }: { editingId: string | null; project: ReturnType<typeof useStore.getState>['project']; close: () => void }) {
  const start = useMemo(() => startFrom(editingId, project), [editingId, project]);
  const [def, setDef] = useState<FurnitureDef>(start.def);
  const [tab, setTab] = useState<Tab>('parts');
  const [sel, setSel] = useState<string>(start.def.parts[0]?.id ?? '');
  const [preview, setPreview] = useState<Record<string, ParamValue>>({});
  const notify = useStore((s) => s.notify);
  const names = useMemo(() => [...def.params.map((p) => p.key), ...def.parts.flatMap((p) => ['x', 'y', 'z', 'w', 'h', 'd', 'x2', 'y2', 'z2'].map((k) => `${p.id}.${k}`))], [def]);
  const resolved = useMemo(() => resolveFurniture(def, preview), [def, preview]);
  const part = def.parts.find((p) => p.id === sel);
  const patch = (fn: (d: FurnitureDef) => void) =>
    setDef((d) => {
      const c = JSON.parse(JSON.stringify(d)) as FurnitureDef;
      fn(c);
      return c;
    });
  const patchPart = (id: string, p: Partial<FurnPart>) => patch((d) => void Object.assign(d.parts.find((q) => q.id === id)!, p));
  const build = useCallback(
    () => {
      const g = new THREE.Group();
      const piece = buildFurnitureGroup(def, preview, {});
      g.add(piece);
      const floor = new THREE.GridHelper(Math.max(2000, resolved.width * 1.6, resolved.depth * 1.6), 10, 0x9ca3af, 0xd1d5db);
      g.add(floor);
      return g;
    },
    // eslint-disable-next-line react-hooks/exhaustive-deps
    [def, preview],
  );
  const addPart = (shape: 'box' | 'cylinder') => {
    let n = def.parts.length + 1;
    while (def.parts.some((p) => p.id === `part${n}`)) n++;
    const id = `part${n}`;
    patch((d) => void d.parts.push(blankPart(id, shape)));
    setSel(id);
  };
  const dupPart = () => {
    if (!part) return;
    let n = 2;
    while (def.parts.some((p) => p.id === `${part.id}${n}`)) n++;
    const id = `${part.id}${n}`.slice(0, 24);
    patch((d) => void d.parts.splice(d.parts.findIndex((p) => p.id === part.id) + 1, 0, { ...JSON.parse(JSON.stringify(part)), id }));
    setSel(id);
  };
  const problems: string[] = [];
  if (!/^[A-Za-z0-9_-]{1,60}$/.test(def.id)) problems.push('The id must be letters, digits, - and _ .');
  if (!def.name.trim()) problems.push('Give the piece a name.');
  if (!def.parts.length) problems.push('A piece needs at least one part.');
  if (allFurniture(project).some((d) => d.id === def.id && (d.builtin || (start.isNew && true)))) problems.push('That id is taken by another piece.');
  const save = () => {
    if (problems.length) return notify(problems[0], 'error');
    saveFurnitureDef({ ...def, name: def.name.trim() });
    notify(`"${def.name.trim()}" is in the project: find it in the furniture list.`, 'info');
    close();
  };
  const fx = (label: string, src: string, set: (v: string) => void, hint?: string) => {
    const err = formulaError(src, names);
    return (
      <Field label={label} hint={hint}>
        <div>
          <TextField value={src} onCommit={set} />
          {err && <div className="meta" style={{ color: '#b45309' }}>{err}</div>}
        </div>
      </Field>
    );
  };
  const others = def.parts.filter((p) => p.id !== sel);
  const [snapTo, setSnapTo] = useState('');
  const target = snapTo && others.some((p) => p.id === snapTo) ? snapTo : others[others.length - 1]?.id;
  const snap = (what: 'right' | 'left' | 'top' | 'under' | 'front' | 'behind' | 'alignx' | 'width' | 'height' | 'depth') => {
    if (!part || !target) return;
    const o = target;
    const m: Record<string, Partial<FurnPart>> = {
      right: { x: `${o}.x2` },
      left: { x: `${o}.x - (${part.w})` },
      top: { y: `${o}.y2` },
      under: { y: `${o}.y - (${part.h})` },
      front: { z: `${o}.z2` },
      behind: { z: `${o}.z - (${part.d})` },
      alignx: { x: `${o}.x` },
      width: { w: `${o}.w` },
      height: { h: `${o}.h` },
      depth: { d: `${o}.d` },
    };
    patchPart(part.id, m[what]);
  };

  return (
    <div className="modal-backdrop" onClick={close}>
      <div className="modal furn-editor" role="dialog" aria-modal="true" aria-label="Furniture designer" onClick={(e) => e.stopPropagation()}>
        <div className="modal-head">
          <h2>
            <Icon name="furniture" /> {start.isNew ? 'New piece of furniture' : 'Edit furniture'}
          </h2>
          <div className="row gap-s">
            {!start.isNew && (
              <button className="danger" title="Remove it from the project (and from the plans)" onClick={() => { removeFurnitureDef(def.id); close(); }}>
                <Icon name="trash" size={16} /> Delete
              </button>
            )}
            <button onClick={() => void exportFurnitureToFile([def])} title="Save as a .ecf file to share or import into another project">
              <Icon name="exportFile" size={18} /> Export
            </button>
            <button onClick={close}>Cancel</button>
            <button className="primary" onClick={save}>
              <Icon name="check" size={18} /> Save to project
            </button>
          </div>
        </div>
        <div className="me-tabs">
          {([['parts', 'Parts'], ['params', 'Settings'], ['needs', 'Connections'], ['piece', 'Piece']] as [Tab, string][]).map(([id, label]) => (
            <button key={id} className={tab === id ? 'on' : ''} aria-pressed={tab === id} onClick={() => setTab(id)}>
              {label}
            </button>
          ))}
        </div>
        <div className="furn-body">
          <div className="furn-side">
            {tab === 'parts' && (
              <>
                <p className="meta">
                  A piece is made of boxes and cylinders. A part can <b>cut</b> out of the parts before it (a sink bowl) or keep only what is inside it. Sizes are formulas in the settings
                  (<code>width</code>, <code>depth</code>, <code>height</code> ...) and in the parts above (<code>base.x2</code> is the right edge of <code>base</code>). x goes right, y up, z from the back to the front.
                </p>
                <div className="row gap-s">
                  <button onClick={() => addPart('box')}>
                    <Icon name="plus" size={14} /> Box
                  </button>
                  <button onClick={() => addPart('cylinder')}>
                    <Icon name="plus" size={14} /> Cylinder
                  </button>
                  <button disabled={!part} onClick={dupPart}>
                    Copy
                  </button>
                </div>
                <div className="furn-parts">
                  {def.parts.map((p, i) => (
                    <div key={p.id} className={`furn-part ${p.id === sel ? 'on' : ''}`}>
                      <button className="link" onClick={() => setSel(p.id)}>
                        <span className="swatch" style={{ background: p.color }} aria-hidden /> {p.id} <span className="meta">{p.shape}{p.op !== 'add' ? `, ${p.op === 'subtract' ? 'cut' : 'keep inside'}` : ''}</span>
                      </button>
                      <button className="icon-btn" aria-label="Earlier" disabled={i === 0} onClick={() => patch((d) => void d.parts.splice(i - 1, 0, d.parts.splice(i, 1)[0]))}>
                        ↑
                      </button>
                      <button className="icon-btn" aria-label="Later" disabled={i === def.parts.length - 1} onClick={() => patch((d) => void d.parts.splice(i + 1, 0, d.parts.splice(i, 1)[0]))}>
                        ↓
                      </button>
                      <button className="icon-btn" aria-label="Delete part" onClick={() => { patch((d) => void d.parts.splice(i, 1)); setSel(def.parts[i === 0 ? 1 : i - 1]?.id ?? ''); }}>
                        <Icon name="trash" size={14} />
                      </button>
                    </div>
                  ))}
                </div>
                {part && (
                  <div className="furn-form">
                    <Field label="Name" hint="letters, digits, _ ; other parts refer to it">
                      <TextField value={part.id} onCommit={(v) => {
                        const id = v.trim();
                        if (!ID.test(id) || def.parts.some((q) => q.id === id)) return notify('That name is not allowed or is used by another part.', 'error');
                        patch((d) => void (d.parts.find((q) => q.id === part.id)!.id = id));
                        setSel(id);
                      }} />
                    </Field>
                    <Field label="Shape and operation">
                      <div className="row gap-s">
                        <select value={part.shape} onChange={(e) => patchPart(part.id, { shape: e.target.value === 'cylinder' ? 'cylinder' : 'box' })}>
                          <option value="box">Box</option>
                          <option value="cylinder">Cylinder (upright)</option>
                        </select>
                        <select value={part.op} onChange={(e) => patchPart(part.id, { op: e.target.value as FurnPart['op'] })}>
                          <option value="add">Add</option>
                          <option value="subtract">Cut out of the parts before</option>
                          <option value="intersect">Keep only what is inside</option>
                        </select>
                        <input type="color" aria-label="Colour" value={part.color.length === 7 ? part.color : '#b08968'} onChange={(e) => patchPart(part.id, { color: e.target.value })} />
                      </div>
                    </Field>
                    {fx('Left edge x', part.x, (v) => patchPart(part.id, { x: v }))}
                    {fx('Bottom y', part.y, (v) => patchPart(part.id, { y: v }))}
                    {fx('Back z', part.z, (v) => patchPart(part.id, { z: v }))}
                    {fx(part.shape === 'cylinder' ? 'Diameter' : 'Width', part.w, (v) => patchPart(part.id, { w: v }))}
                    {fx('Height', part.h, (v) => patchPart(part.id, { h: v }))}
                    {part.shape === 'box' && fx('Depth', part.d, (v) => patchPart(part.id, { d: v }))}
                    <Field label="Snap to a part" hint="fills in the formulas so this part sits against that one">
                      <div className="row gap-s" style={{ flexWrap: 'wrap' }}>
                        <select value={target ?? ''} onChange={(e) => setSnapTo(e.target.value)} disabled={!others.length}>
                          {others.map((o) => (
                            <option key={o.id}>{o.id}</option>
                          ))}
                        </select>
                        {([['right', 'beside, right'], ['left', 'beside, left'], ['top', 'on top'], ['under', 'under'], ['front', 'in front'], ['behind', 'behind'], ['alignx', 'same left edge'], ['width', 'same width'], ['height', 'same height'], ['depth', 'same depth']] as const).map(([k, l]) => (
                          <button key={k} className="small" disabled={!target} onClick={() => snap(k)}>
                            {l}
                          </button>
                        ))}
                      </div>
                    </Field>
                    {fx('Only while', part.show ?? '', (v) => patchPart(part.id, { show: v || undefined }), 'a formula that is not 0, e.g. sections > 2; empty: always')}
                    <Field label="Copies" hint="a row of copies, each moved on from the one before (seats, drawers, shelves)">
                      <label className="check">
                        <input type="checkbox" checked={!!part.repeat} onChange={(e) => patchPart(part.id, { repeat: e.target.checked ? { n: '2', dx: '100' } : undefined })} /> Repeat
                      </label>
                    </Field>
                    {part.repeat && (
                      <>
                        {fx('How many', part.repeat.n, (v) => patchPart(part.id, { repeat: { ...part.repeat!, n: v } }))}
                        {fx('Move x', part.repeat.dx ?? '0', (v) => patchPart(part.id, { repeat: { ...part.repeat!, dx: v } }))}
                        {fx('Move y', part.repeat.dy ?? '0', (v) => patchPart(part.id, { repeat: { ...part.repeat!, dy: v } }))}
                        {fx('Move z', part.repeat.dz ?? '0', (v) => patchPart(part.id, { repeat: { ...part.repeat!, dz: v } }))}
                      </>
                    )}
                  </div>
                )}
              </>
            )}

            {tab === 'params' && (
              <div className="furn-form">
                <p className="meta">The settings the user changes on the plan. Width, depth and height are always there. A setting with a formula (auto) follows the others until the user sets it.</p>
                {def.params.map((p, i) => (
                  <div key={p.key} className="furn-param">
                    <b>{p.key}</b>
                    <TextField value={p.label} onCommit={(v) => patch((d) => void (d.params[i].label = v.slice(0, 40)))} />
                    <NumberField value={Number(p.default)} onCommit={(v) => patch((d) => void (d.params[i].default = v))} />
                    <TextField value={p.auto ?? ''} placeholder="auto formula" onCommit={(v) => patch((d) => void (v ? (d.params[i].auto = v) : delete d.params[i].auto))} />
                    {!['width', 'depth', 'height'].includes(p.key) && (
                      <button className="icon-btn" aria-label="Delete setting" onClick={() => patch((d) => void d.params.splice(i, 1))}>
                        <Icon name="trash" size={14} />
                      </button>
                    )}
                  </div>
                ))}
                <button
                  onClick={() => {
                    let n = 1;
                    while (def.params.some((p) => p.key === `n${n}`)) n++;
                    patch((d) => void d.params.push({ key: `n${n}`, label: `Number ${n}`, type: 'number', default: 2, min: 0, max: 40, step: 1 } as FurnParam));
                  }}
                >
                  <Icon name="plus" size={14} /> Add a number
                </button>
              </div>
            )}

            {tab === 'needs' && (
              <div className="furn-form">
                <p className="meta">What the piece needs connected: sockets, network, water, drains. The planner puts a suggestion for each on the wall behind or beside it, at the place and height given (x along its width from the left, y above the floor). The last field is optional: the connection only counts while that formula is not 0, e.g. `built == 1` for a dishwasher chosen in a cabinet.</p>
                {def.needs.map((n, i) => (
                  <div key={n.id} className="furn-need">
                    <select value={n.kind} onChange={(e) => patch((d) => void (d.needs[i].kind = e.target.value as FurnNeed['kind']))}>
                      {NEED_KINDS.map((k) => (
                        <option key={k}>{k}</option>
                      ))}
                    </select>
                    <TextField value={n.x} onCommit={(v) => patch((d) => void (d.needs[i].x = v))} />
                    <TextField value={n.y} onCommit={(v) => patch((d) => void (d.needs[i].y = v))} />
                    <select value={n.side} onChange={(e) => patch((d) => void (d.needs[i].side = e.target.value as FurnNeed['side']))}>
                      {['back', 'left', 'right', 'front', 'top'].map((k) => (
                        <option key={k}>{k}</option>
                      ))}
                    </select>
                    <NumberField value={n.count ?? 1} min={1} max={12} step={1} onCommit={(v) => patch((d) => void (d.needs[i].count = v))} />
                    <TextField value={n.show ?? ''} onCommit={(v) => patch((d) => void (v ? (d.needs[i].show = v) : delete d.needs[i].show))} />
                    <button className="icon-btn" aria-label="Delete" onClick={() => patch((d) => void d.needs.splice(i, 1))}>
                      <Icon name="trash" size={14} />
                    </button>
                  </div>
                ))}
                <button onClick={() => patch((d) => void d.needs.push({ id: `need${rid()}`, kind: 'power', x: 'width/2', y: '300', side: 'back' }))}>
                  <Icon name="plus" size={14} /> Add a connection
                </button>
              </div>
            )}

            {tab === 'piece' && (
              <div className="furn-form">
                <Field label="Name">
                  <TextField value={def.name} onCommit={(v) => patch((d) => void (d.name = v.slice(0, 60)))} />
                </Field>
                <Field label="Group">
                  <select value={def.category} onChange={(e) => patch((d) => void (d.category = e.target.value))}>
                    {FURNITURE_CATEGORIES.map((c) => (
                      <option key={c}>{c}</option>
                    ))}
                  </select>
                </Field>
                <Field label="Stands">
                  <select value={def.mount ?? 'floor'} onChange={(e) => patch((d) => void (e.target.value === 'floor' ? delete d.mount : (d.mount = e.target.value as 'wall' | 'ceiling')))}>
                    <option value="floor">On the floor</option>
                    <option value="wall">Hangs on a wall</option>
                    <option value="ceiling">Hangs from the ceiling</option>
                  </select>
                </Field>
                <label className="check" title="Floor heating is not laid under it (kitchen units, a bath, a shower ...)">
                  <input type="checkbox" checked={!!def.fixed} onChange={(e) => patch((d) => void (e.target.checked ? (d.fixed = true) : delete d.fixed))} /> Built in: no floor heating under it
                </label>
                <label className="check" title="A lamp: it lights the room in the 3D view when it is on">
                  <input type="checkbox" checked={!!def.light} onChange={(e) => patch((d) => void (e.target.checked ? (d.light = { watts: 40, y: 'height/2' }) : delete d.light))} /> Gives light (a lamp)
                </label>
                {def.light && (
                  <>
                    {fx('Light height', def.light.y, (v) => patch((d) => void (d.light && (d.light.y = v))), 'mm above its bottom')}
                    <Field label="Power">
                      <NumberField value={def.light.watts} min={1} max={5000} step={5} unit="W" onCommit={(v) => patch((d) => void (d.light && (d.light.watts = v)))} />
                    </Field>
                  </>
                )}
                {def.mount === 'wall' && fx('Height of its bottom', def.mountY ?? '1000', (v) => patch((d) => void (d.mountY = v)), 'mm above the floor')}
                <Field label="Plumbing appliance" hint="what the pipes of this piece are sized for (a basin, a WC ...)">
                  <select value={def.appliance ?? ''} onChange={(e) => patch((d) => void (e.target.value ? (d.appliance = e.target.value) : delete d.appliance))}>
                    <option value="">None</option>
                    {APPLIANCES.map((a) => (
                      <option key={a.id} value={a.id}>
                        {a.label}
                      </option>
                    ))}
                  </select>
                </Field>
              </div>
            )}
            {problems.length > 0 && <p className="meta" style={{ color: '#b45309' }}>{problems[0]}</p>}
            {resolved.errors.length > 0 && <p className="meta" style={{ color: '#b45309' }}>{resolved.errors[0]}</p>}
          </div>
          <div className="furn-preview">
            <div className="row gap-s" style={{ flexWrap: 'wrap' }}>
              {def.params
                .filter((p) => p.type === 'number')
                .slice(0, 6)
                .map((p) => (
                  <label key={p.key} className="meta">
                    {p.label}
                    <NumberField value={Math.round((resolved.params[p.key] ?? 0) * 10) / 10} min={p.min ?? 0} max={p.max ?? 100000} step={p.step ?? 10} onCommit={(v) => setPreview((q) => ({ ...q, [p.key]: v }))} />
                  </label>
                ))}
              <button className="small" onClick={() => setPreview({})}>
                Usual sizes
              </button>
            </div>
            <div className="dev-preview-3d">
              <Viewport3D build={build} preset="iso" />
            </div>
            <p className="meta">
              {Math.round(resolved.width)} × {Math.round(resolved.depth)} × {Math.round(resolved.height)} mm, {resolved.parts.length} parts.
            </p>
          </div>
        </div>
      </div>
    </div>
  );
}
