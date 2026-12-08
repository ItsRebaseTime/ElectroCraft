import { useMemo, useState } from 'react';
import { peakWatts } from '../../model/solar';
import { microModel, panelModel } from '../../model/solarLibrary';
import { instant, simulateAt, simulateDay, simulateYear, utcOffset } from '../../model/solarSim';
import { solarObjects } from '../../model/solarCheck';
import { useStore } from '../../store/store';
import { Field, NumberField } from '../fields';
import { Icon } from '../Icon';
import { SiteMap } from './SiteMap';
import { editSolar, useSolarUI } from './solarState';
import type { Project } from '../../model/types';

const MONTHS = ['Jan', 'Feb', 'Mar', 'Apr', 'May', 'Jun', 'Jul', 'Aug', 'Sep', 'Oct', 'Nov', 'Dec'];
const DAYS = [31, 29, 31, 30, 31, 30, 31, 31, 30, 31, 30, 31];
const compassPoint = (deg: number) => ['N', 'NE', 'E', 'SE', 'S', 'SW', 'W', 'NW'][Math.round(deg / 45) % 8];
const clock = (h: number) => `${String(Math.floor(h)).padStart(2, '0')}:${String(Math.round((h % 1) * 60)).padStart(2, '0')}`;
const SKIES = [
  { v: 1, label: 'Clear sky' },
  { v: 0.75, label: 'Mostly clear' },
  { v: 0.6, label: 'Average weather (a year in central Europe)' },
  { v: 0.35, label: 'Overcast' },
];

/** The power over a day: a curve with the chosen moment marked. */
function DayChart({ points, now, peak }: { points: { hours: number; acW: number }[]; now: number; peak: number }) {
  const W = 300, H = 110, top = Math.max(peak, 500);
  const x = (h: number) => (h / 24) * W;
  const y = (w: number) => H - 14 - (w / top) * (H - 24);
  const d = points.map((p, i) => `${i ? 'L' : 'M'}${x(p.hours).toFixed(1)},${y(p.acW).toFixed(1)}`).join(' ');
  return (
    <svg viewBox={`0 0 ${W} ${H}`} style={{ width: '100%' }} role="img" aria-label="Power over the day">
      <path d={`${d} L${W},${H - 14} L0,${H - 14} Z`} fill="#fde68a" fillOpacity={0.6} />
      <path d={d} fill="none" stroke="#d97706" strokeWidth={1.6} />
      <line x1={x(now)} y1={4} x2={x(now)} y2={H - 14} stroke="#1d4ed8" strokeWidth={1.2} strokeDasharray="3 2" />
      {[0, 6, 12, 18, 24].map((h) => (
        <text key={h} x={x(h)} y={H - 2} fontSize={9} textAnchor={h === 0 ? 'start' : h === 24 ? 'end' : 'middle'} fill="#6b7280">
          {h}h
        </text>
      ))}
      <text x={2} y={11} fontSize={9} fill="#6b7280">{(top / 1000).toFixed(1)} kW</text>
    </svg>
  );
}

function YearChart({ months }: { months: number[] }) {
  const W = 300, H = 110, top = Math.max(1, ...months);
  return (
    <svg viewBox={`0 0 ${W} ${H}`} style={{ width: '100%' }} role="img" aria-label="Energy per month">
      {months.map((m, i) => {
        const h = (m / top) * (H - 26);
        return (
          <g key={i}>
            <rect x={i * 25 + 3} y={H - 14 - h} width={19} height={h} fill="#f59e0b" />
            <text x={i * 25 + 12.5} y={H - 3} fontSize={8} textAnchor="middle" fill="#6b7280">{MONTHS[i][0]}</text>
            <text x={i * 25 + 12.5} y={H - 17 - h} fontSize={7} textAnchor="middle" fill="#6b7280">{Math.round(m)}</text>
          </g>
        );
      })}
    </svg>
  );
}

/** The solar properties: where the building is, the time to look at, and what the system gives then, through the day and the year. */
export function SolarProperties() {
  const project = useStore((s) => s.project);
  const solar = project.solar;
  const ui = useSolarUI();
  const [yearOf, setYearOf] = useState<{ key: string; months: number[]; kWh: number; panelsMonths: number[]; panelsKWh: number } | null>(null);
  const sim = useMemo(() => (solar ? simulateAt(project as Project, instant(solar.site, ui.year, ui.month, ui.day, ui.hours)) : null), [project, solar, ui.year, ui.month, ui.day, ui.hours]);
  const day = useMemo(() => (solar?.panels.length ? simulateDay(project as Project, ui.year, ui.month, ui.day, 30) : null), [project, solar, ui.year, ui.month, ui.day]);
  if (!solar) {
    return (
      <div className="props">
        <h3>
          <Icon name="module" /> Solar
        </h3>
        <p className="meta">Fill a roof surface with panels to start (the Fill surface tool), and place the inverter on the floor plan.</p>
        <button className="small" onClick={() => editSolar(() => undefined)}>Set the site first</button>
      </div>
    );
  }
  const site = solar.site;
  const setSite = (fn: (s: typeof site) => void) => editSolar((sys) => fn(sys.site));
  const key = JSON.stringify([solar.panels.length, solar.strings, solar.micros, site, ui.year, project.roof?.faces.length, solarObjects(project).map((o) => [o.id, o.params])]);
  const sel = ui.selection;
  const selected = sel.kind === 'panel' && sel.ids.length === 1 ? solar.panels.find((p) => p.id === sel.ids[0]) : null;
  const r = selected ? sim?.panels[selected.id] : null;
  const sky = SKIES.find((s) => Math.abs(s.v - (site.sky ?? 1)) < 0.01);
  // nothing wired: show what the panels alone would give
  const wired = solar.strings.length > 0 || solar.micros.length > 0;
  return (
    <div className="props" data-testid="solar-props">
      <h3>
        <Icon name="module" /> Solar
      </h3>
      {selected && (
        <div className="group-sub">
          <p className="meta">
            <b>{panelModel(selected.model).name}</b>: {r ? `${r.poa.toFixed(0)} W/m² on it, ${r.dcW.toFixed(0)} W${r.shaded ? ', in the shade' : ''}` : 'no light now'}.
          </p>
        </div>
      )}
      {sel.kind === 'micro' && solar.micros.find((m) => m.id === sel.ids[0]) && (
        <p className="meta">{microModel(solar.micros.find((m) => m.id === sel.ids[0])!.model).name}: {(sim?.micros[sel.ids[0]]?.acW ?? 0).toFixed(0)} W now.</p>
      )}
      {sel.kind === 'string' && sim?.strings[sel.ids[0]] && (
        <p className="meta">String: {sim.strings[sel.ids[0]].volts.toFixed(0)} V, {sim.strings[sel.ids[0]].amps.toFixed(1)} A, {sim.strings[sel.ids[0]].dcW.toFixed(0)} W{sim.strings[sel.ids[0]].outOfWindow ? ' (outside the voltage window: nothing)' : ''}.</p>
      )}

      <h4>Where the building is</h4>
      <Field label="Latitude" hint="degrees north">
        <NumberField value={site.lat} min={-90} max={90} step={0.1} onCommit={(v) => setSite((s) => void (s.lat = v))} />
      </Field>
      <Field label="Longitude" hint="degrees east">
        <NumberField value={site.lon} min={-180} max={180} step={0.1} onCommit={(v) => setSite((s) => void (s.lon = v))} />
      </Field>
      <Field label="Top of the plan points to" hint={`${site.northDeg.toFixed(0)}° (${compassPoint(site.northDeg)}): 0 = the top of the plan is north`}>
        <input type="range" min={0} max={359} step={1} value={site.northDeg} aria-label="Compass" onChange={(e) => setSite((s) => void (s.northDeg = Number(e.target.value)))} />
      </Field>
      <Field label="Clock" hint={`hours east of UTC; the zone of the longitude is ${Math.round(site.lon / 15)}`}>
        <NumberField value={utcOffset(site)} min={-12} max={14} step={1} onCommit={(v) => setSite((s) => void (s.utcOffsetH = v))} />
      </Field>
      <Field label="Ground" hint="reflection, 0 to 1 (grass 0.2, snow 0.7)">
        <NumberField value={site.albedo} min={0} max={1} step={0.05} onCommit={(v) => setSite((s) => void (s.albedo = v))} />
      </Field>
      <label className="check">
        <input type="checkbox" checked={ui.showMap} onChange={(e) => ui.set({ showMap: e.target.checked })} /> Show an online map (loads the map from openstreetmap.org)
      </label>
      {ui.showMap && <SiteMap />}

      <h4>The moment</h4>
      <div style={{ display: 'flex', gap: 6 }}>
        <select aria-label="Month" value={ui.month} onChange={(e) => ui.set({ month: Number(e.target.value), day: Math.min(ui.day, DAYS[Number(e.target.value) - 1]) })}>
          {MONTHS.map((m, i) => (
            <option key={m} value={i + 1}>{m}</option>
          ))}
        </select>
        <NumberField value={ui.day} min={1} max={DAYS[ui.month - 1]} step={1} onCommit={(v) => ui.set({ day: v })} />
      </div>
      <label className="slider" title="Time of day">
        {clock(ui.hours)}
        <input type="range" min={0} max={24} step={0.25} value={ui.hours} aria-label="Time of day" onChange={(e) => ui.set({ hours: Number(e.target.value) })} />
      </label>
      <Field label="Weather">
        <select value={sky?.v ?? 1} onChange={(e) => setSite((s) => void (s.sky = Number(e.target.value) === 1 ? undefined : Number(e.target.value)))}>
          {SKIES.map((s) => (
            <option key={s.v} value={s.v}>{s.label}</option>
          ))}
        </select>
      </Field>
      <p className="meta" data-testid="solar-now">
        Sun {sim && sim.sun.elevation > 0 ? `${sim.sun.elevation.toFixed(0)}° high in the ${compassPoint(sim.sun.azimuth)}` : 'below the horizon'}.{' '}
        <b>{sim ? (sim.acW / 1000).toFixed(2) : '0.00'} kW</b> AC from {(peakWatts(solar) / 1000).toFixed(2)} kWp
        {sim && sim.panelsW > 0 ? ` (the panels alone ${(sim.panelsW / 1000).toFixed(2)} kW DC)` : ''}.
      </p>
      {day && <DayChart points={day.points.map((p) => ({ hours: p.hours, acW: wired ? p.acW : p.panelsW }))} now={ui.hours} peak={Math.max(0, ...day.points.map((p) => (wired ? p.acW : p.panelsW)))} />}
      {day && (
        <p className="meta">
          That day: <b>{(wired ? day.kWh : day.panelsKWh).toFixed(1)} kWh</b>{wired ? '' : ' from the panels alone (wire them to an inverter or microinverters to see what comes out)'}, peak {(day.peakW / 1000).toFixed(2)} kW{day.storedKWh > 0 ? `, ${day.storedKWh.toFixed(1)} kWh would charge the battery` : ''}.
        </p>
      )}
      <h4>The year</h4>
      <button className="small" disabled={!solar.panels.length} onClick={() => { const y = simulateYear(project as Project, ui.year); setYearOf({ key, ...y }); }}>
        Calculate the year
      </button>
      {yearOf && yearOf.key === key && (
        <>
          <YearChart months={wired ? yearOf.months : yearOf.panelsMonths} />
          <p className="meta" data-testid="solar-year">
            {Math.round(wired ? yearOf.kWh : yearOf.panelsKWh)} kWh in {ui.year}{peakWatts(solar) ? `, ${Math.round((wired ? yearOf.kWh : yearOf.panelsKWh) / (peakWatts(solar) / 1000))} kWh per kWp` : ''}{wired ? '' : ' (panels alone, nothing wired)'} (weather: {sky?.label.toLowerCase() ?? 'custom'}).
          </p>
        </>
      )}
      {yearOf && yearOf.key !== key && <p className="meta">The system changed: calculate again.</p>}
      <p className="meta" style={{ marginTop: 8 }}>
        An estimate for planning: a clear-sky model scaled by the weather setting, with the shade of the roof, chimneys and rows of panels; there is no weather data in the program.
      </p>
    </div>
  );
}
