import { useEffect } from 'react';
import { peakWatts } from '../../model/solar';
import { inverterSpec, MICRO_MODELS, PANEL_MODELS, panelModel } from '../../model/solarLibrary';
import { solarIssues, solarObjects, stringVoltages } from '../../model/solarCheck';
import { useStore } from '../../store/store';
import { NumberField } from '../fields';
import { Icon } from '../Icon';
import { editSolar, useSolarUI, type SolarTool } from './solarState';

const TOOLS: { id: SolarTool; label: string; hint: string }[] = [
  { id: 'select', label: 'Select', hint: 'Select, move and delete panels, strings and microinverters' },
  { id: 'pan', label: 'Pan', hint: 'Move the view' },
  { id: 'fill', label: 'Fill surface', hint: 'Fill a roof surface with panels' },
  { id: 'panel', label: 'Panel', hint: 'Put a single panel on a surface' },
  { id: 'string', label: 'String', hint: 'Wire panels in series to an inverter input' },
  { id: 'micro', label: 'Microinverter', hint: 'Put a microinverter under one or more panels' },
];

/** The switch between the roof (panels and wires) and the floor plan (where the inverters and batteries stand). */
export function SolarModeSwitch() {
  const mode = useSolarUI((s) => s.mode);
  const set = useSolarUI((s) => s.set);
  return (
    <span className="seg small" role="group" aria-label="Solar workspace" style={{ margin: '4px 8px' }}>
      <button className={mode === 'roof' ? 'on' : ''} aria-pressed={mode === 'roof'} onClick={() => set({ mode: 'roof' })}>
        Roof
      </button>
      <button className={mode === 'plan' ? 'on' : ''} aria-pressed={mode === 'plan'} title="Place the inverters, batteries and AC boxes on the floor plan" onClick={() => set({ mode: 'plan' })}>
        Inverters on the floor plan
      </button>
    </span>
  );
}

/** Stage Solar: the tools, the panel and the inverters, the wiring, and what is wrong. */
export function SolarPalette() {
  const project = useStore((s) => s.project);
  const solar = project.solar;
  const ui = useSolarUI();
  const objects = solarObjects(project);
  const inverters = objects.filter((o) => ['string', 'hybrid'].includes(inverterSpec(project, o)?.kind ?? ''));
  const boxes = objects.filter((o) => ['acbox', 'hybrid'].includes(inverterSpec(project, o)?.kind ?? ''));
  const spec = ui.inverter ? inverterSpec(project, objects.find((o) => o.id === ui.inverter) ?? objects[0]) : null;
  const issues = solarIssues(project);
  // keep a valid inverter chosen
  useEffect(() => {
    if (!inverters.some((o) => o.id === ui.inverter)) ui.set({ inverter: inverters[0]?.id ?? '' });
    if (ui.acTo && !boxes.some((o) => o.id === ui.acTo)) ui.set({ acTo: '' });
    // eslint-disable-next-line react-hooks/exhaustive-deps
  }, [inverters.map((o) => o.id).join(), boxes.map((o) => o.id).join()]);
  const flat = project.roof?.faces.some((f) => f.flat);
  const label = (o: (typeof objects)[number]) => `${o.label}${inverterSpec(project, o) ? ` (${(inverterSpec(project, o)!.acW / 1000).toFixed(0)} kW)` : ''}`;
  return (
    <>
      <SolarModeSwitch />
      <div className="group">
        <div className="group-head static">
          <Icon name="floor" size={16} /> Solar tools
        </div>
        <div className="kind-row" style={{ flexWrap: 'wrap', gap: 4, margin: '2px 8px' }}>
          {TOOLS.map((t) => (
            <button key={t.id} className={`entry kind ${ui.tool === t.id ? 'sel' : ''}`} title={t.hint} onClick={() => ui.set({ tool: t.id, draft: [] })}>
              <span className="entry-text">
                <span className="entry-name">{t.label}</span>
              </span>
            </button>
          ))}
        </div>
      </div>
      <div className="group">
        <div className="group-head static">
          <Icon name="module" size={16} /> Panels <span className="meta count">{solar?.panels.length || ''}</span>
        </div>
        <label className="field" style={{ margin: '2px 8px' }}>
          <span>Model</span>
          <select value={ui.model} onChange={(e) => ui.set({ model: e.target.value })}>
            {PANEL_MODELS.map((m) => (
              <option key={m.id} value={m.id}>
                {m.name}
              </option>
            ))}
          </select>
        </label>
        <label className="check" style={{ margin: '2px 8px' }}>
          <input type="checkbox" checked={ui.landscape} onChange={(e) => ui.set({ landscape: e.target.checked })} /> Landscape (long side along the eaves)
        </label>
        <label className="field" style={{ margin: '2px 8px' }}>
          <span>Free edge (mm)</span>
          <NumberField value={ui.setbackMm} min={0} max={2000} step={50} onCommit={(v) => ui.set({ setbackMm: v })} />
        </label>
        {flat && (
          <>
            <label className="field" style={{ margin: '2px 8px' }}>
              <span>Rack tilt (degrees)</span>
              <NumberField value={ui.tiltDeg} min={0} max={50} step={1} onCommit={(v) => ui.set({ tiltDeg: v })} />
            </label>
            <label className="field" style={{ margin: '2px 8px' }}>
              <span>Racks face (degrees from the top of the plan)</span>
              <NumberField value={ui.facing} min={0} max={359} step={5} onCommit={(v) => ui.set({ facing: v })} />
            </label>
          </>
        )}
        <p className="meta" style={{ margin: '2px 8px' }}>
          {solar?.panels.length ? `${solar.panels.length} panels, ${(peakWatts(solar) / 1000).toFixed(2)} kWp (${panelModel(ui.model).longMm} x ${panelModel(ui.model).shortMm} mm)` : 'No panels yet: use Fill surface.'}
        </p>
      </div>
      <div className="group">
        <div className="group-head static">
          <Icon name="wire" size={16} /> Wiring
        </div>
        {!inverters.length && <p className="meta" style={{ margin: '2px 8px' }}>No inverter yet: place one on the floor plan (Inverters on the floor plan).</p>}
        <label className="field" style={{ margin: '2px 8px' }}>
          <span>String to the inverter</span>
          <select value={ui.inverter} onChange={(e) => ui.set({ inverter: e.target.value, mppt: 0 })}>
            {inverters.map((o) => (
              <option key={o.id} value={o.id}>
                {label(o)}
              </option>
            ))}
          </select>
        </label>
        {spec && spec.mppts > 0 && (
          <label className="field" style={{ margin: '2px 8px' }}>
            <span>Input (MPPT)</span>
            <select value={ui.mppt} onChange={(e) => ui.set({ mppt: Number(e.target.value) })}>
              {Array.from({ length: spec.mppts }, (_, i) => (
                <option key={i} value={i}>
                  {i + 1}
                </option>
              ))}
            </select>
          </label>
        )}
        {ui.tool === 'string' && (
          <button className="small primary" style={{ margin: '4px 8px' }} disabled={!ui.draft.length || !ui.inverter} onClick={() => window.dispatchEvent(new KeyboardEvent('keydown', { key: 'Enter' }))}>
            Finish string ({ui.draft.length} panels)
          </button>
        )}
        <label className="field" style={{ margin: '2px 8px' }}>
          <span>Microinverter</span>
          <select value={ui.microModel} onChange={(e) => ui.set({ microModel: e.target.value })}>
            {MICRO_MODELS.map((m) => (
              <option key={m.id} value={m.id}>
                {m.name}
              </option>
            ))}
          </select>
        </label>
        <label className="field" style={{ margin: '2px 8px' }}>
          <span>AC cable goes to</span>
          <select value={ui.acTo} onChange={(e) => ui.set({ acTo: e.target.value })}>
            <option value="">(not chosen)</option>
            {boxes.map((o) => (
              <option key={o.id} value={o.id}>
                {label(o)}
              </option>
            ))}
          </select>
        </label>
        {solar?.strings.map((s, i) => {
          const v = stringVoltages(solar.panels.find((p) => p.id === s.panels[0])?.model ?? ui.model, s.panels.length);
          return (
            <button key={s.id} className={`entry ${ui.selection.kind === 'string' && ui.selection.ids.includes(s.id) ? 'sel' : ''}`} onClick={() => ui.select({ kind: 'string', ids: [s.id] })}>
              <span className="entry-text">
                <span className="entry-name">String {i + 1}: {s.panels.length} panels</span>
                <span className="meta">{v.vmpHot.toFixed(0)}-{v.vocCold.toFixed(0)} V, input {s.mppt + 1}</span>
              </span>
            </button>
          );
        })}
        {solar?.micros.length ? <p className="meta" style={{ margin: '2px 8px' }}>{solar.micros.length} microinverter{solar.micros.length === 1 ? '' : 's'}.</p> : null}
        <button className="small" style={{ margin: '4px 8px' }} disabled={!solar?.strings.length && !solar?.micros.length} onClick={() => editSolar((s) => ((s.strings = []), (s.micros = [])))}>
          Remove all wiring
        </button>
      </div>
      <div className="group" data-testid="solar-issues">
        <div className="group-head static">
          <Icon name="check" size={16} /> Checks <span className="meta count">{issues.length || ''}</span>
        </div>
        {!issues.length ? (
          <p className="meta" style={{ margin: '2px 8px' }}>{solar?.panels.length ? 'The wiring suits the inverters.' : 'Nothing to check yet.'}</p>
        ) : (
          issues.map((i, n) => (
            <p key={n} className="meta" style={{ margin: '2px 8px', color: '#b45309' }}>
              {i.text}
            </p>
          ))
        )}
      </div>
    </>
  );
}
