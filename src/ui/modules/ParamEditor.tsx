import type { ParamDef } from '../../model/types';
import { Field, NumberField, TextField } from '../fields';
import { Icon } from '../Icon';

function OptionsEditor({ param, onChange }: { param: ParamDef; onChange: (p: Partial<ParamDef>) => void }) {
  const opts = (param.options ?? []).map((o) => (typeof o === 'object' ? o : { value: o }));
  const set = (list: typeof opts) => onChange({ options: list });
  return (
    <div className="opt-table">
      {opts.map((o, i) => (
        <div key={i} className="opt-row">
          <TextField value={String(o.value)} placeholder="value" onCommit={(v) => set(opts.map((x, j) => (j === i ? { ...x, value: v.trim() !== '' && Number.isFinite(Number(v)) ? Number(v) : v } : x)))} />
          <TextField value={o.label ?? ''} placeholder="label" onCommit={(v) => set(opts.map((x, j) => (j === i ? { ...x, label: v || undefined } : x)))} />
          <input type="color" aria-label="Colour used by {{param#hex}}" title="Colour for {{param#hex}} tokens" value={/^#[0-9a-fA-F]{6}$/.test(o.hex ?? '') ? (o.hex as string) : '#888888'} onChange={(e) => set(opts.map((x, j) => (j === i ? { ...x, hex: e.target.value } : x)))} />
          <button className="icon-btn" aria-label="Remove option" onClick={() => set(opts.filter((_x, j) => j !== i))}>
            <Icon name="trash" size={16} />
          </button>
        </div>
      ))}
      <button className="small" onClick={() => set([...opts, { value: opts.length + 1 }])}>
        <Icon name="plus" size={16} /> Add option
      </button>
    </div>
  );
}

export function ParamEditor({ param, onChange, onRemove, onMove, first, last }: { param: ParamDef; onChange: (p: Partial<ParamDef>) => void; onRemove: () => void; onMove: (dir: -1 | 1) => void; first: boolean; last: boolean }) {
  const numeric = (k: 'min' | 'max' | 'step', label: string) => (
    <Field label={label}>
      <NumberField value={param[k] ?? 0} step={k === 'step' ? 0.1 : 1} onCommit={(v) => onChange({ [k]: v })} />
    </Field>
  );
  const optionValues = (param.options ?? []).map((o) => (typeof o === 'object' ? o.value : o));
  return (
    <div className="sw-card param-card">
      <div className="row gap-s">
        <TextField value={param.key} placeholder="key" onCommit={(v) => /^\w{1,24}$/.test(v) && onChange({ key: v })} />
        <button className="icon-btn" aria-label={`Move ${param.key} up`} disabled={first} onClick={() => onMove(-1)}>
          <Icon name="up2" size={16} />
        </button>
        <button className="icon-btn" aria-label={`Move ${param.key} down`} disabled={last} onClick={() => onMove(1)}>
          <Icon name="down2" size={16} />
        </button>
        <button className="icon-btn" aria-label={`Remove parameter ${param.key}`} onClick={onRemove}>
          <Icon name="trash" size={16} />
        </button>
      </div>
      <Field label="Label">
        <TextField value={param.label} onCommit={(v) => onChange({ label: v || param.key })} />
      </Field>
      <Field label="Type">
        <select value={param.type} onChange={(e) => onChange({ type: e.target.value as ParamDef['type'], ...(e.target.value === 'select' && !param.options?.length ? { options: [1, 2].map((value) => ({ value })) } : {}) })}>
          <option value="select">Choice</option>
          <option value="number">Number</option>
          <option value="text">Text</option>
          <option value="boolean">Yes / no</option>
        </select>
      </Field>
      <Field label="Section" hint="Where it appears in the properties panel">
        <select value={param.group ?? ''} onChange={(e) => onChange({ group: (e.target.value || undefined) as ParamDef['group'] })}>
          <option value="">Other</option>
          <option value="config">Configuration</option>
          <option value="rating">Rating</option>
        </select>
      </Field>
      {param.type === 'number' && (
        <>
          <Field label="Unit">
            <TextField value={param.unit ?? ''} onCommit={(v) => onChange({ unit: v || undefined })} />
          </Field>
          {numeric('min', 'Minimum')}
          {numeric('max', 'Maximum')}
          {numeric('step', 'Step')}
        </>
      )}
      <Field label="Default">
        {param.type === 'number' ? (
          <NumberField value={Number(param.default)} onCommit={(v) => onChange({ default: v })} />
        ) : param.type === 'boolean' ? (
          <input type="checkbox" checked={Boolean(param.default)} onChange={(e) => onChange({ default: e.target.checked })} aria-label="Default" />
        ) : param.type === 'select' ? (
          <select value={String(param.default)} onChange={(e) => onChange({ default: optionValues.find((v) => String(v) === e.target.value) ?? e.target.value })}>
            {optionValues.map((v) => (
              <option key={String(v)} value={String(v)}>
                {String(v)}
              </option>
            ))}
          </select>
        ) : (
          <TextField value={String(param.default)} onCommit={(v) => onChange({ default: v })} />
        )}
      </Field>
      <Field label="Show only when" hint='An expression such as "phases>=2"; empty = always'>
        <TextField value={param.show ?? ''} onCommit={(v) => onChange({ show: v.trim() || undefined })} />
      </Field>
      {param.type === 'select' && <OptionsEditor param={param} onChange={onChange} />}
    </div>
  );
}

