import { useEffect, useState } from 'react';
import { syncConfigs } from '../../model/artEdit';
import { DEVICE_CATEGORIES, DEVICE_ROLES, POLE_CONFIG_KEYS, cloneModule, newDevice } from '../../model/customModule';
import { moduleById, POLE_CONFIG_LABELS } from '../../model/defs';
import { terminalsOf } from '../../model/deviceArt';
import type { CustomModule, ModuleDevice, ParamDef } from '../../model/types';
import { useStore } from '../../store/store';
import { Field, NumberField, TextField } from '../fields';
import { Icon } from '../Icon';
import { ArtEditor } from './ArtEditor';
import { DevicePreview } from './DevicePreview';
import { LogicEditor } from './LogicEditor';
import { ParamEditor } from './ParamEditor';
import { initialPreview, previewKey, type PreviewState } from './preview';
import { exportModulesToFile, saveModule, useModuleUI } from './moduleState';

const DESIGNATIONS = ['F', 'Q', 'K', 'X', 'H', 'P', 'S', 'E', 'A', 'M', 'T', 'G', 'W', 'XS'];
const ICONS = ['breaker', 'rcd', 'isolator', 'switch', 'contactor', 'fuse', 'spd', 'meter', 'lamp', 'terminal', 'busbar', 'socket', 'gridsupply', 'load', 'flash', 'flashOutline', 'module'];
const CATEGORY_NAMES: Record<string, string> = { protection: 'Protection', switching: 'Switching', connection: 'Connection', indication: 'Indication & metering', sockets: 'Sockets', sources: 'Supply', loads: 'Loads' };

type Tab = 'art' | 'device' | 'params' | 'logic';

function ModuleEditorInner({ initial }: { initial: CustomModule }) {
  const { closeEditor } = useModuleUI.getState();
  const notify = useStore((s) => s.notify);
  const [m, setM] = useState<CustomModule>(initial);
  const [tab, setTab] = useState<Tab>('art');
  const [pv, setPv] = useState<PreviewState>(() => initialPreview(initial));
  const [view3d, setView3d] = useState(false);
  const isNew = !useStore.getState().project.modules.some((x) => x.id === initial.id);
  const dev = m.device;
  const patch = (p: Partial<CustomModule>) => setM((d) => ({ ...d, ...p }));
  /** Change the device; the configurations of the art follow what the device offers. */
  const setDev = (p: Partial<ModuleDevice>) =>
    setM((d) => {
      const device = { ...d.device, ...p };
      return { ...d, device: { ...device, art: syncConfigs(device.art, device) } };
    });
  const setTile = (w: number, h: number) => setM((d) => ({ ...d, device: { ...d.device, art: syncConfigs({ ...d.device.art, tile: { w, h } }, d.device) } }));
  const configs = dev.poleConfigs ?? [];
  // the preview stays on a configuration the device has
  const state: PreviewState = { ...pv, poleConfig: previewKey(m, pv) };

  useEffect(() => {
    if (tab === 'logic' && dev.role !== 'module') setTab('art');
  }, [tab, dev.role]);

  const save = () => {
    if (!m.name.trim()) return notify('Give the device a name.', 'error');
    const keys = dev.params.map((p) => p.key);
    if (new Set(keys).size !== keys.length) return notify('Parameter keys must be unique.', 'error');
    if (dev.poleMode === 'config' && !dev.poleConfigs?.length) return notify('Choose at least one pole configuration.', 'error');
    const terms = terminalsOf(dev.art).filter((t) => t.scope === 'device').map((t) => t.name);
    if (new Set(terms).size !== terms.length) return notify('Every connection point of the front needs its own name.', 'error');
    if (dev.role === 'module' && !terms.length) return notify('A module needs at least one terminal on its front face.', 'error');
    saveModule({ ...m, name: m.name.trim() });
    notify(`Device "${m.name.trim()}" saved to the project. Find it under Custom modules.`);
    closeEditor();
  };

  const tabs: { id: Tab; label: string }[] = [{ id: 'art', label: 'Shape and look' }, { id: 'device', label: 'Device' }, { id: 'params', label: 'Parameters' }, ...(dev.role === 'module' ? [{ id: 'logic' as Tab, label: 'Inside' }] : [])];

  return (
    <div className="modal-backdrop" onClick={closeEditor}>
      <div className="modal module-editor" role="dialog" aria-modal="true" aria-label="Device designer" onClick={(e) => e.stopPropagation()}>
        <div className="modal-head">
          <h2>
            <Icon name="module" /> {isNew ? 'New device' : 'Edit device'}
          </h2>
          <div className="row gap-s">
            <button onClick={() => exportModulesToFile([{ ...m, name: m.name.trim() || 'Device' }])} title="Save this design as a .ecm file you can share or import into another project">
              <Icon name="exportFile" size={18} /> Export
            </button>
            <button onClick={closeEditor}>Cancel</button>
            <button className="primary" onClick={save}>
              <Icon name="check" size={18} /> Save to project
            </button>
          </div>
        </div>
        <div className="me-tabs">
          {tabs.map((t) => (
            <button key={t.id} className={tab === t.id ? 'on' : ''} aria-pressed={tab === t.id} onClick={() => setTab(t.id)}>
              {t.label}
            </button>
          ))}
        </div>

        <div className="dev-body" data-tab={tab}>
          {tab === 'art' && (
            <div className="art-layout">
              <section className="art-preview">
                <span className="seg small" role="group" aria-label="Preview">
                  <button className={!view3d ? 'on' : ''} aria-pressed={!view3d} onClick={() => setView3d(false)}>
                    Flat
                  </button>
                  <button className={view3d ? 'on' : ''} aria-pressed={view3d} title="The device carved from its outlines" onClick={() => setView3d(true)}>
                    3D
                  </button>
                </span>
                <PreviewControls m={m} state={state} setState={setPv} />
                <div className="me-canvas-wrap">
                  <DevicePreview m={m} state={state} view3d={view3d} />
                </div>
              </section>
              <ArtEditor m={m} setM={setM} preview={state} />
            </div>
          )}

          {tab === 'device' && (
            <div className="dev-settings">
              <section>
                <h4>General</h4>
                <Field label="Name">
                  <TextField value={m.name} onCommit={(v) => patch({ name: v.slice(0, 60) })} />
                </Field>
                <Field label="Description">
                  <TextField value={m.description} onCommit={(v) => patch({ description: v.slice(0, 200) })} />
                </Field>
                <Field label="Marking letter" hint="Automatic marking, e.g. F gives -F1, -F2">
                  <span className="row gap-s">
                    <select aria-label="Marking letter" value={DESIGNATIONS.includes(m.designation) ? m.designation : ''} onChange={(e) => e.target.value && patch({ designation: e.target.value })}>
                      {!DESIGNATIONS.includes(m.designation) && <option value="">{m.designation}</option>}
                      {DESIGNATIONS.map((d) => (
                        <option key={d}>{d}</option>
                      ))}
                    </select>
                    <TextField value={m.designation} onCommit={(v) => patch({ designation: v.trim().toUpperCase().slice(0, 3) || 'X' })} />
                  </span>
                </Field>
                <Field label="Palette group" hint="Project devices are always listed under Custom modules; this is used when it ships with the app">
                  <select value={dev.category} onChange={(e) => setDev({ category: e.target.value as ModuleDevice['category'] })}>
                    {DEVICE_CATEGORIES.map((c) => (
                      <option key={c} value={c}>
                        {CATEGORY_NAMES[c]}
                      </option>
                    ))}
                  </select>
                </Field>
                <Field label="Icon">
                  <select value={dev.icon} onChange={(e) => setDev({ icon: e.target.value })}>
                    {Array.from(new Set([...ICONS, dev.icon])).map((i) => (
                      <option key={i}>{i}</option>
                    ))}
                  </select>
                </Field>
              </section>

              <section>
                <h4>Behaviour</h4>
                <Field label="Role" hint="What the simulator does with it">
                  <select value={dev.role} onChange={(e) => setDev({ role: e.target.value as ModuleDevice['role'] })}>
                    {DEVICE_ROLES.map((r) => (
                      <option key={r.value} value={r.value}>
                        {r.label}
                      </option>
                    ))}
                  </select>
                </Field>
                <Field label="Mounting">
                  <select value={dev.mount} onChange={(e) => setDev({ mount: e.target.value as ModuleDevice['mount'] })}>
                    <option value="din">DIN rail</option>
                    <option value="free">Free (anywhere, like a supply or load)</option>
                    <option value="us">US breaker space</option>
                  </select>
                </Field>
                {dev.mount === 'din' && (
                  <Field label="Fixed with" hint="A DIN clip, or screws / cable ties on a perforated mounting plate">
                    <select value={dev.mounting ?? 'din'} onChange={(e) => setDev({ mounting: e.target.value === 'din' ? undefined : (e.target.value as 'plate' | 'both') })}>
                      <option value="din">DIN rail</option>
                      <option value="plate">Mounting plate</option>
                      <option value="both">DIN rail or plate</option>
                    </select>
                  </Field>
                )}
                <Field label="Offered in">
                  <select value={dev.region ?? 'eu'} onChange={(e) => setDev({ region: e.target.value as 'eu' | 'us' | 'all' })}>
                    <option value="eu">European panels</option>
                    <option value="us">US load centers</option>
                    <option value="all">Both</option>
                  </select>
                </Field>
                <Field label="Poles repeat">
                  <select value={dev.tileAxis ?? 'x'} onChange={(e) => setDev({ tileAxis: e.target.value === 'y' ? 'y' : undefined })}>
                    <option value="x">Along the rail (DIN)</option>
                    <option value="y">Down the column (US breaker)</option>
                  </select>
                </Field>
                {(
                  [
                    ['stateful', 'Has an on/off state (lever, knob, fuse carrier)'],
                    ['tripsOnOverload', 'Trips or blows when the current exceeds its rating'],
                    ['mirrorTerminals', 'Terminals can be mirrored for the right-hand column'],
                    ['noStrip', 'The art carries its own text (no label strip)'],
                  ] as const
                ).map(([k, label]) => (
                  <label key={k} className="check pad">
                    <input type="checkbox" checked={!!dev[k]} onChange={(e) => setDev({ [k]: e.target.checked || undefined } as Partial<ModuleDevice>)} /> {label}
                  </label>
                ))}
                <Field label="Label text" hint="Tokens such as {curve}{In}">
                  <TextField value={dev.summary ?? ''} onCommit={(v) => setDev({ summary: v || undefined })} />
                </Field>
              </section>

              <section>
                <h4>Size and poles</h4>
                <div className="row gap-s">
                  <Field label="One pole is" hint="mm wide: the pitch the poles repeat at (18 for a DIN module)">
                    <NumberField value={dev.art.tile.w} min={3} max={1000} step={0.5} unit="mm" onCommit={(v) => setTile(v, dev.art.tile.h)} />
                  </Field>
                  <Field label="and" hint="mm high">
                    <NumberField value={dev.art.tile.h} min={3} max={1000} step={0.5} unit="mm" onCommit={(v) => setTile(dev.art.tile.w, v)} />
                  </Field>
                </div>
                <Field label="Poles">
                  <select
                    value={dev.poleMode}
                    onChange={(e) => {
                      const poleMode = e.target.value as ModuleDevice['poleMode'];
                      setDev({ poleMode, ...(poleMode === 'config' ? { poleConfigs: dev.poleConfigs?.length ? dev.poleConfigs : ['1P'] } : {}), ...(poleMode === 'count' ? { count: dev.count ?? { min: 2, max: 24, default: 12, label: 'Terminals' } } : {}) });
                    }}
                  >
                    <option value="none">Fixed layout</option>
                    <option value="config">Choose a configuration (1P, 3P+N ...)</option>
                    <option value="count">Free number of terminals</option>
                  </select>
                </Field>
                {dev.poleMode === 'config' && (
                  <div className="sw-terms" aria-label="Offered pole configurations">
                    {POLE_CONFIG_KEYS.map((c) => (
                      <label key={c} className="check sw-term" title={POLE_CONFIG_LABELS[c]}>
                        <input
                          type="checkbox"
                          checked={configs.includes(c)}
                          onChange={(e) => {
                            const next = POLE_CONFIG_KEYS.filter((k) => (k === c ? e.target.checked : configs.includes(k)));
                            if (next.length) setDev({ poleConfigs: next });
                          }}
                        />{' '}
                        {c}
                      </label>
                    ))}
                  </div>
                )}
                {dev.poleMode === 'config' && <p className="meta">Every configuration has its own outlines (Shape and look: pick it in the preview and draw).</p>}
                {dev.poleMode === 'count' && dev.count && (
                  <>
                    <Field label="Label">
                      <TextField value={dev.count.label} onCommit={(v) => setDev({ count: { ...dev.count!, label: v || 'Terminals' } })} />
                    </Field>
                    {(['min', 'max', 'default'] as const).map((k) => (
                      <Field key={k} label={k === 'default' ? 'Default' : k === 'min' ? 'Minimum' : 'Maximum'}>
                        <NumberField
                          value={dev.count![k]}
                          min={1}
                          max={48}
                          step={1}
                          onCommit={(v) => {
                            const c = { ...dev.count!, [k]: Math.round(v) };
                            c.max = Math.max(c.max, c.min);
                            c.default = Math.min(c.max, Math.max(c.min, c.default));
                            setDev({ count: c });
                          }}
                        />
                      </Field>
                    ))}
                  </>
                )}
              </section>
            </div>
          )}

          {tab === 'params' && <ParamsTab dev={dev} setDev={setDev} />}
          {tab === 'logic' && <LogicEditor m={m} setM={setM} />}
        </div>
      </div>
    </div>
  );
}

function ParamsTab({ dev, setDev }: { dev: ModuleDevice; setDev: (p: Partial<ModuleDevice>) => void }) {
  const setParam = (i: number, p: Partial<ParamDef>) => setDev({ params: dev.params.map((x, j) => (j === i ? { ...x, ...p } : x)) });
  const moveParam = (i: number, dir: -1 | 1) => {
    const list = [...dev.params];
    [list[i], list[i + dir]] = [list[i + dir], list[i]];
    setDev({ params: list });
  };
  return (
    <div className="dev-params">
      <div className="row spread">
        <h4>Parameters</h4>
        <button
          className="small"
          onClick={() => {
            let n = dev.params.length + 1;
            while (dev.params.some((p) => p.key === `p${n}`)) n++;
            setDev({ params: [...dev.params, { key: `p${n}`, label: `Parameter ${n}`, type: 'number', default: 0, min: 0, max: 100, step: 1 }] });
          }}
        >
          <Icon name="plus" size={16} /> Add
        </button>
      </div>
      <p className="meta">Parameters become fields in the properties panel and can be used in shapes as tokens ({'{{In}}'}) and in conditions. The simulator reads these keys: In, Un, P, cosphi, phases, curve, IdN, type, Icn, Uc, feeder, role, count.</p>
      {dev.params.map((p, i) => (
        <ParamEditor key={`${p.key}-${i}`} param={p} first={i === 0} last={i === dev.params.length - 1} onChange={(q) => setParam(i, q)} onRemove={() => setDev({ params: dev.params.filter((_x, j) => j !== i) })} onMove={(dir) => moveParam(i, dir)} />
      ))}
      {!dev.params.length && <p className="empty">No parameters yet.</p>}
    </div>
  );
}

/** Which configuration, parameter choices and state the preview and the drawing show. */
function PreviewControls({ m, state, setState }: { m: CustomModule; state: PreviewState; setState: (s: PreviewState) => void }) {
  const dev = m.device;
  const configs = dev.poleConfigs ?? [];
  return (
    <div className="me-tools dev-controls">
      {dev.poleMode === 'config' && (
        <label className="check">
          Poles
          <select aria-label="Preview poles" value={state.poleConfig} onChange={(e) => setState({ ...state, poleConfig: e.target.value })}>
            {configs.map((c) => (
              <option key={c}>{c}</option>
            ))}
          </select>
        </label>
      )}
      {dev.poleMode === 'count' && dev.count && (
        <label className="check">
          {dev.count.label}
          <NumberField value={state.count} min={dev.count.min} max={dev.count.max} step={1} onCommit={(v) => setState({ ...state, count: Math.round(v) })} />
        </label>
      )}
      {dev.params
        .filter((p) => p.type === 'select' && p.options?.length)
        .slice(0, 3)
        .map((p) => (
          <label key={p.key} className="check">
            {p.label}
            <select aria-label={`Preview ${p.label}`} value={String(state.params[p.key] ?? p.default)} onChange={(e) => setState({ ...state, params: { ...state.params, [p.key]: (p.options ?? []).map((o) => (typeof o === 'object' ? o.value : o)).find((v) => String(v) === e.target.value) ?? e.target.value } })}>
              {(p.options ?? []).map((o) => {
                const v = typeof o === 'object' ? o.value : o;
                return (
                  <option key={String(v)} value={String(v)}>
                    {typeof o === 'object' ? (o.label ?? String(o.value)) : String(o)}
                  </option>
                );
              })}
            </select>
          </label>
        ))}
      {(
        [
          ['on', 'On'],
          ['tripped', 'Tripped'],
          ['powered', 'Current'],
        ] as const
      ).map(([k, label]) => (
        <label key={k} className="check">
          <input type="checkbox" checked={state[k]} onChange={(e) => setState({ ...state, [k]: e.target.checked })} /> {label}
        </label>
      ))}
      {(dev.module?.switches ?? []).map((s) => (
        <label key={s.id} className="check">
          <input type="checkbox" checked={!!state.sw[s.id]} onChange={(e) => setState({ ...state, sw: { ...state.sw, [s.id]: e.target.checked } })} /> {s.name ?? s.id}
        </label>
      ))}
      {(dev.module?.inputs ?? []).map((i) => (
        <label key={i.id} className="check">
          <input type="checkbox" checked={!!state.inp[i.id]} onChange={(e) => setState({ ...state, inp: { ...state.inp, [i.id]: e.target.checked } })} /> {i.name ?? i.id}
        </label>
      ))}
    </div>
  );
}

/** The designer, mounted only while open so every opening starts from the stored device (or a fresh one). */
export function ModuleEditor() {
  const open = useModuleUI((s) => s.editorOpen);
  const id = useModuleUI((s) => s.editingId);
  const modules = useStore((s) => s.project.modules);
  if (!open) return null;
  const existing = modules.find((x) => x.id === id);
  let initial: CustomModule;
  if (existing) initial = structuredClone(existing);
  else {
    // a new device starts as a copy of the MCB: a working definition and art to change
    const src = moduleById([], 'mcb');
    initial = src ? { ...cloneModule(src, modules), name: 'New device', description: '' } : newDevice();
  }
  return <ModuleEditorInner key={id ?? 'new'} initial={initial} />;
}
