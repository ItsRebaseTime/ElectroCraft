import { PANEL_MODELS, MICRO_MODELS } from './solarLibrary';
import type { Roof, SolarMicro, SolarPanel, SolarString, SolarSystem } from './types';

const isObj = (v: unknown): v is Record<string, unknown> => !!v && typeof v === 'object' && !Array.isArray(v);
const fin = (v: unknown, lo: number, hi: number, d: number): number => (typeof v === 'number' && Number.isFinite(v) ? Math.min(hi, Math.max(lo, v)) : d);
const str = (v: unknown, max = 60): string => (typeof v === 'string' ? v.slice(0, max) : '');

/** A solar system read from a file: panels on faces that exist, strings and microinverters of panels that exist, numbers in range. */
export function sanitizeSolar(raw: unknown, roof: Roof | undefined): SolarSystem | undefined {
  if (!isObj(raw) || !roof) return undefined;
  const s = isObj(raw.site) ? raw.site : {};
  const site: SolarSystem['site'] = { lat: fin(s.lat, -90, 90, 50), lon: fin(s.lon, -180, 180, 10), northDeg: ((fin(s.northDeg, -3600, 3600, 0) % 360) + 360) % 360, albedo: fin(s.albedo, 0, 1, 0.2) };
  if (typeof s.utcOffsetH === 'number') site.utcOffsetH = fin(s.utcOffsetH, -12, 14, 0);
  if (typeof s.sky === 'number') site.sky = fin(s.sky, 0.05, 1, 1);
  const faces = new Set(roof.faces.map((f) => f.id));
  const seen = new Set<string>();
  const panels: SolarPanel[] = [];
  for (const p of Array.isArray(raw.panels) ? raw.panels.slice(0, 2000) : []) {
    if (!isObj(p) || typeof p.id !== 'string' || seen.has(p.id) || typeof p.face !== 'string' || !faces.has(p.face)) continue;
    seen.add(p.id);
    const model = PANEL_MODELS.some((m) => m.id === p.model) ? String(p.model) : PANEL_MODELS[0].id;
    const panel: SolarPanel = { id: p.id.slice(0, 40), face: p.face, x: fin(p.x, -1e6, 1e6, 0), y: fin(p.y, -1e6, 1e6, 0), model };
    if (p.landscape === true) panel.landscape = true;
    if (typeof p.tiltDeg === 'number') panel.tiltDeg = fin(p.tiltDeg, 0, 60, 12);
    if (typeof p.facing === 'number') panel.facing = ((fin(p.facing, -3600, 3600, 180) % 360) + 360) % 360;
    panels.push(panel);
  }
  const used = new Set<string>();
  const strings: SolarString[] = [];
  for (const t of Array.isArray(raw.strings) ? raw.strings.slice(0, 200) : []) {
    if (!isObj(t) || typeof t.id !== 'string' || !Array.isArray(t.panels) || typeof t.inverter !== 'string') continue;
    const ps = t.panels.filter((id): id is string => typeof id === 'string' && seen.has(id) && !used.has(id)).slice(0, 60);
    if (!ps.length) continue;
    ps.forEach((id) => used.add(id));
    strings.push({ id: t.id.slice(0, 40), panels: ps, inverter: t.inverter.slice(0, 40), mppt: Math.round(fin(t.mppt, 0, 8, 0)) });
  }
  const micros: SolarMicro[] = [];
  for (const m of Array.isArray(raw.micros) ? raw.micros.slice(0, 2000) : []) {
    if (!isObj(m) || typeof m.id !== 'string' || !Array.isArray(m.panels)) continue;
    const ps = m.panels.filter((id): id is string => typeof id === 'string' && seen.has(id) && !used.has(id)).slice(0, 4);
    if (!ps.length) continue;
    ps.forEach((id) => used.add(id));
    const micro: SolarMicro = { id: m.id.slice(0, 40), model: MICRO_MODELS.some((q) => q.id === m.model) ? String(m.model) : MICRO_MODELS[0].id, panels: ps };
    const to = str(m.acTo, 40);
    if (to) micro.acTo = to;
    micros.push(micro);
  }
  return { site, panels, strings, micros };
}
