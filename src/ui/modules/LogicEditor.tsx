import { terminalNames, contactLabel, INPUT_MODES } from '../../model/customModule';
import type { CustomModule, ModuleInput, ModuleLogic, ModuleSwitch } from '../../model/types';
import { Field, TextField } from '../fields';
import { Icon } from '../Icon';

const rid = () => Math.random().toString(36).slice(2, 7);

/** Checkboxes for a set of terminals. */
function TerminalPicker({ names, value, onChange, label }: { names: string[]; value: string[]; onChange: (v: string[]) => void; label: string }) {
  return (
    <div className="sw-terms" role="group" aria-label={label}>
      {names.map((n) => (
        <label key={n} className="check sw-term">
          <input type="checkbox" checked={value.includes(n)} onChange={(e) => onChange(e.target.checked ? [...value, n] : value.filter((x) => x !== n))} /> {n}
        </label>
      ))}
      {!names.length && <span className="meta">No terminals yet: add terminal shapes on the front face.</span>}
    </div>
  );
}

/** Internal connections, switches and inputs of a module (role Module). */
export function LogicEditor({ m, setM }: { m: CustomModule; setM: (fn: (m: CustomModule) => CustomModule) => void }) {
  const names = terminalNames(m);
  const logic: ModuleLogic = m.device.module ?? { groups: [] };
  const set = (fn: (l: ModuleLogic) => ModuleLogic) => setM((x) => ({ ...x, device: { ...x.device, module: fn(x.device.module ?? { groups: [] }) } }));
  const switches = logic.switches ?? [];
  const inputs = logic.inputs ?? [];
  const setSwitch = (id: string, p: Partial<ModuleSwitch>) => set((l) => ({ ...l, switches: (l.switches ?? []).map((s) => (s.id === id ? { ...s, ...p } : s)) }));
  const setInput = (id: string, p: Partial<ModuleInput>) => set((l) => ({ ...l, inputs: (l.inputs ?? []).map((s) => (s.id === id ? { ...s, ...p } : s)) }));
  return (
    <div className="logic-editor">
      <section>
        <div className="row spread">
          <h4>Joined terminals</h4>
          <button className="small" onClick={() => set((l) => ({ ...l, groups: [...l.groups, []] }))}>
            <Icon name="plus" size={16} /> Add
          </button>
        </div>
        <p className="meta">Terminals in the same group are joined inside the module (a terminal block, a bus bar, the coil of a contactor leads).</p>
        {logic.groups.map((g, i) => (
          <div key={i} className="sw-card">
            <div className="row spread">
              <strong>Group {i + 1}</strong>
              <button className="icon-btn" aria-label={`Remove group ${i + 1}`} onClick={() => set((l) => ({ ...l, groups: l.groups.filter((_x, j) => j !== i) }))}>
                <Icon name="trash" size={16} />
              </button>
            </div>
            <TerminalPicker names={names} value={g} label={`Terminals of group ${i + 1}`} onChange={(v) => set((l) => ({ ...l, groups: l.groups.map((x, j) => (j === i ? v : x)) }))} />
          </div>
        ))}
      </section>

      <section>
        <div className="row spread">
          <h4>Switches</h4>
          <button className="small" onClick={() => set((l) => ({ ...l, switches: [...(l.switches ?? []), { id: `k${rid()}`, name: `S${(l.switches?.length ?? 0) + 1}`, no: [], nc: [] }] }))}>
            <Icon name="plus" size={16} /> Add
          </button>
        </div>
        <p className="meta">A switch joins its NO terminals while it is actuated and its NC terminals while it is released. Shapes can follow it with the condition <code>sw-id</code>.</p>
        {switches.map((s) => (
          <div key={s.id} className="sw-card">
            <div className="row spread">
              <TextField value={s.name ?? s.id} onCommit={(v) => setSwitch(s.id, { name: v.slice(0, 24) || s.id })} />
              <span className="badge">{contactLabel(s)}</span>
              <code title="Use in the Shown when of a shape: sw-<id> actuated, swc-<id> contact closed">{s.id}</code>
              <button className="icon-btn" aria-label={`Remove ${s.name ?? s.id}`} onClick={() => set((l) => ({ ...l, switches: (l.switches ?? []).filter((x) => x.id !== s.id), inputs: (l.inputs ?? []).map((i) => ({ ...i, targets: i.targets.filter((t) => t !== s.id) })) }))}>
                <Icon name="trash" size={16} />
              </button>
            </div>
            <Field label="NO terminals">
              <TerminalPicker names={names} value={s.no} label={`NO terminals of ${s.name ?? s.id}`} onChange={(v) => setSwitch(s.id, { no: v })} />
            </Field>
            <Field label="NC terminals">
              <TerminalPicker names={names} value={s.nc} label={`NC terminals of ${s.name ?? s.id}`} onChange={(v) => setSwitch(s.id, { nc: v })} />
            </Field>
          </div>
        ))}
      </section>

      <section>
        <div className="row spread">
          <h4>Inputs</h4>
          <button className="small" disabled={!switches.length} onClick={() => set((l) => ({ ...l, inputs: [...(l.inputs ?? []), { id: `n${rid()}`, name: `IN${(l.inputs?.length ?? 0) + 1}`, terminal: names[0] ?? '', ref: '', mode: 'momentary', targets: l.switches?.[0] ? [l.switches[0].id] : [] }] }))}>
            <Icon name="plus" size={16} /> Add
          </button>
        </div>
        <p className="meta">An input (a coil, a control input) operates switches while its terminal carries a live phase.</p>
        {inputs.map((i) => (
          <div key={i.id} className="sw-card">
            <div className="row spread">
              <TextField value={i.name ?? i.id} onCommit={(v) => setInput(i.id, { name: v.slice(0, 24) || i.id })} />
              <code title="Use in the Shown when of a shape: in-<id>">{i.id}</code>
              <button className="icon-btn" aria-label={`Remove ${i.name ?? i.id}`} onClick={() => set((l) => ({ ...l, inputs: (l.inputs ?? []).filter((x) => x.id !== i.id) }))}>
                <Icon name="trash" size={16} />
              </button>
            </div>
            <Field label="Terminal">
              <select aria-label="Input terminal" value={i.terminal} onChange={(e) => setInput(i.id, { terminal: e.target.value })}>
                {names.map((n) => (
                  <option key={n}>{n}</option>
                ))}
              </select>
            </Field>
            <Field label="Return terminal">
              <select aria-label="Return terminal" value={i.ref} onChange={(e) => setInput(i.id, { ref: e.target.value })}>
                <option value="">None</option>
                {names.map((n) => (
                  <option key={n}>{n}</option>
                ))}
              </select>
            </Field>
            <Field label="Mode">
              <select aria-label="Input mode" value={i.mode} onChange={(e) => setInput(i.id, { mode: e.target.value as ModuleInput['mode'] })}>
                {INPUT_MODES.map((o) => (
                  <option key={o.value} value={o.value}>
                    {o.label}
                  </option>
                ))}
              </select>
            </Field>
            <Field label="Operates">
              <div className="sw-terms">
                {switches.map((s) => (
                  <label key={s.id} className="check sw-term">
                    <input type="checkbox" checked={i.targets.includes(s.id)} onChange={(e) => setInput(i.id, { targets: e.target.checked ? [...i.targets, s.id] : i.targets.filter((t) => t !== s.id) })} /> {s.name ?? s.id}
                  </label>
                ))}
              </div>
            </Field>
          </div>
        ))}
      </section>
    </div>
  );
}
