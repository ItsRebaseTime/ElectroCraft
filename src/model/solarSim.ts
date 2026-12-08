// What the solar system produces: where the sun is (NOAA), how much light a tilted panel gets (a clear-sky model, scaled by the weather
// factor of the site), what shades it (the roof, chimneys, the rows in front of it), and what comes out of the panels, strings, microinverters
// and inverters. A good estimate for planning, not a forecast: there is no weather data in the program.
import { toWorld } from './floor3d';
import { furnitureDef, objectsOf, paramValues } from './furniture';
import { faceNodes, roofHeightAt, topPlan } from './roof';
import { panelCorners, panelPlane, type V3 } from './solar';
import { inverterSpec, microModel, panelModel } from './solarLibrary';
import type { FloorObject, Project, Roof, SolarPanel, SolarSite } from './types';

const rad = (d: number) => (d * Math.PI) / 180;
const deg = (r: number) => (r * 180) / Math.PI;

export interface Sun {
  /** Degrees clockwise from true north, and above the horizon. */
  azimuth: number;
  elevation: number;
}

/** The position of the sun (NOAA solar calculator): for an instant (UTC) at a latitude and a longitude (east positive). */
export function sunPosition(utc: Date, lat: number, lon: number): Sun {
  const jd = utc.getTime() / 86400000 + 2440587.5;
  const T = (jd - 2451545) / 36525;
  const L0 = (280.46646 + T * (36000.76983 + 0.0003032 * T)) % 360;
  const M = 357.52911 + T * (35999.05029 - 0.0001537 * T);
  const e = 0.016708634 - T * (0.000042037 + 0.0000001267 * T);
  const C = Math.sin(rad(M)) * (1.914602 - T * (0.004817 + 0.000014 * T)) + Math.sin(rad(2 * M)) * (0.019993 - 0.000101 * T) + Math.sin(rad(3 * M)) * 0.000289;
  const trueLong = L0 + C;
  const omega = 125.04 - 1934.136 * T;
  const lambda = trueLong - 0.00569 - 0.00478 * Math.sin(rad(omega));
  const eps0 = 23 + (26 + (21.448 - T * (46.815 + T * (0.00059 - T * 0.001813))) / 60) / 60;
  const eps = eps0 + 0.00256 * Math.cos(rad(omega));
  const decl = Math.asin(Math.sin(rad(eps)) * Math.sin(rad(lambda)));
  const y = Math.tan(rad(eps / 2)) ** 2;
  const eqTime = 4 * deg(y * Math.sin(2 * rad(L0)) - 2 * e * Math.sin(rad(M)) + 4 * e * y * Math.sin(rad(M)) * Math.cos(2 * rad(L0)) - 0.5 * y * y * Math.sin(4 * rad(L0)) - 1.25 * e * e * Math.sin(2 * rad(M)));
  const minutes = utc.getUTCHours() * 60 + utc.getUTCMinutes() + utc.getUTCSeconds() / 60;
  const tst = (((minutes + eqTime + 4 * lon) % 1440) + 1440) % 1440;
  const H = tst / 4 - 180;
  const cosZ = Math.sin(rad(lat)) * Math.sin(decl) + Math.cos(rad(lat)) * Math.cos(decl) * Math.cos(rad(H));
  const zen = Math.acos(Math.max(-1, Math.min(1, cosZ)));
  const sinZ = Math.sin(zen) || 1e-9;
  const cosA = (Math.sin(rad(lat)) * Math.cos(zen) - Math.sin(decl)) / (Math.cos(rad(lat)) * sinZ);
  const a = deg(Math.acos(Math.max(-1, Math.min(1, cosA))));
  return { azimuth: H > 0 ? (a + 180) % 360 : (540 - a) % 360, elevation: 90 - deg(zen) };
}

/** The UTC offset used for the clock: the typed one, else the longitude's hour zone. */
export const utcOffset = (site: Pick<SolarSite, 'lon' | 'utcOffsetH'>): number => site.utcOffsetH ?? Math.round(site.lon / 15);

/** The instant for a day of the year and a local clock time (hours, 0 to 24) at a site. */
export function instant(site: Pick<SolarSite, 'lon' | 'utcOffsetH'>, year: number, month: number, day: number, hours: number): Date {
  return new Date(Date.UTC(year, month - 1, day, 0, 0, 0) + (hours - utcOffset(site)) * 3600000);
}

export interface Light {
  /** Direct light on a surface facing the sun, diffuse on the ground, W/m2. */
  dni: number;
  dhi: number;
}
/** Clear sky light for a sun elevation (Meinel: the air mass dims the sun; the sky gives a tenth of it as diffuse light), times the weather factor. */
export function clearSky(elevation: number, sky = 1): Light {
  if (elevation <= 0.5) return { dni: 0, dhi: 0 };
  const am = 1 / (Math.sin(rad(elevation)) + 0.50572 * (6.07995 + elevation) ** -1.6364);
  const dni = 1353 * 0.7 ** (am ** 0.678);
  return { dni: dni * sky, dhi: 0.1 * dni * sky };
}

/** The direction to the sun in the frame of the plan (x to the right, y down the plan, h up), by the way the plan is turned. */
export function sunVector(site: Pick<SolarSite, 'northDeg'>, sun: Sun): V3 {
  const nd = rad(site.northDeg);
  const sE = Math.sin(rad(sun.azimuth)) * Math.cos(rad(sun.elevation));
  const sN = Math.cos(rad(sun.azimuth)) * Math.cos(rad(sun.elevation));
  // plan right = (cos nd, -sin nd) in (east, north); plan up (north on the plan) = (sin nd, cos nd); the plan's y points down the plan
  return { x: sE * Math.cos(nd) - sN * Math.sin(nd), y: -(sE * Math.sin(nd) + sN * Math.cos(nd)), h: Math.sin(rad(sun.elevation)) };
}

type Tri = [V3, V3, V3];

/** Triangles of a polygon (ear clipping), for the roof surfaces that shade. */
function triangulate(pts: V3[]): Tri[] {
  const idx = pts.map((_, i) => i);
  const area = pts.reduce((s, p, i) => s + (p.x * pts[(i + 1) % pts.length].y - pts[(i + 1) % pts.length].x * p.y), 0);
  if (area < 0) idx.reverse();
  const out: Tri[] = [];
  let guard = 0;
  while (idx.length > 3 && guard++ < 500) {
    let cut = false;
    for (let k = 0; k < idx.length; k++) {
      const [ia, ib, ic] = [idx[(k + idx.length - 1) % idx.length], idx[k], idx[(k + 1) % idx.length]];
      const [a, b, c] = [pts[ia], pts[ib], pts[ic]];
      if ((b.x - a.x) * (c.y - a.y) - (b.y - a.y) * (c.x - a.x) <= 0) continue;
      const hit = idx.some((j) => j !== ia && j !== ib && j !== ic && pointInTri(pts[j], a, b, c));
      if (hit) continue;
      out.push([a, b, c]);
      idx.splice(k, 1);
      cut = true;
      break;
    }
    if (!cut) break;
  }
  if (idx.length === 3) out.push([pts[idx[0]], pts[idx[1]], pts[idx[2]]]);
  return out;
}
const pointInTri = (p: V3, a: V3, b: V3, c: V3): boolean => {
  const s = (p1: V3, p2: V3, p3: V3) => (p1.x - p3.x) * (p2.y - p3.y) - (p2.x - p3.x) * (p1.y - p3.y);
  const d1 = s(p, a, b), d2 = s(p, b, c), d3 = s(p, c, a);
  return !((d1 < 0 || d2 < 0 || d3 < 0) && (d1 > 0 || d2 > 0 || d3 > 0));
};

/** Does a ray from `o` along `d` hit a triangle (Moller-Trumbore)? */
function hits(o: V3, d: V3, t: Tri): boolean {
  const e1 = { x: t[1].x - t[0].x, y: t[1].y - t[0].y, h: t[1].h - t[0].h };
  const e2 = { x: t[2].x - t[0].x, y: t[2].y - t[0].y, h: t[2].h - t[0].h };
  const p = { x: d.y * e2.h - d.h * e2.y, y: d.h * e2.x - d.x * e2.h, h: d.x * e2.y - d.y * e2.x };
  const det = e1.x * p.x + e1.y * p.y + e1.h * p.h;
  if (Math.abs(det) < 1e-9) return false;
  const inv = 1 / det;
  const s = { x: o.x - t[0].x, y: o.y - t[0].y, h: o.h - t[0].h };
  const u = (s.x * p.x + s.y * p.y + s.h * p.h) * inv;
  if (u < 0 || u > 1) return false;
  const q = { x: s.y * e1.h - s.h * e1.y, y: s.h * e1.x - s.x * e1.h, h: s.x * e1.y - s.y * e1.x };
  const v = (d.x * q.x + d.y * q.y + d.h * q.h) * inv;
  if (v < 0 || u + v > 1) return false;
  return (e2.x * q.x + e2.y * q.y + e2.h * q.h) * inv > 1;
}

const box = (x: number, y: number, w: number, d: number, h0: number, h1: number, rotDeg: number): Tri[] => {
  const c = Math.cos(rad(rotDeg));
  const s = Math.sin(rad(rotDeg));
  const corner = (dx: number, dy: number, h: number): V3 => ({ x: x + dx * c - dy * s, y: y + dx * s + dy * c, h });
  const b = [corner(-w / 2, -d / 2, h0), corner(w / 2, -d / 2, h0), corner(w / 2, d / 2, h0), corner(-w / 2, d / 2, h0)];
  const t = [corner(-w / 2, -d / 2, h1), corner(w / 2, -d / 2, h1), corner(w / 2, d / 2, h1), corner(-w / 2, d / 2, h1)];
  const out: Tri[] = [[t[0], t[1], t[2]], [t[0], t[2], t[3]]];
  for (let i = 0; i < 4; i++) {
    const j = (i + 1) % 4;
    out.push([b[i], b[j], t[j]], [b[i], t[j], t[i]]);
  }
  return out;
};

/** What shades the panels: the roof surfaces, the chimneys and the panels themselves (a rack shades the row behind it). */
interface Scene {
  roof: Roof;
  faces: { id: string; tris: Tri[] }[];
  fixed: Tri[];
  panels: { id: string; face: string; tris: Tri[] }[];
}
function buildScene(project: Project, panels: SolarPanel[]): Scene | null {
  const roof = project.roof;
  if (!roof) return null;
  const faces = roof.faces.map((f) => ({ id: f.id, tris: triangulate(faceNodes(roof, f).map((n) => ({ x: n.x, y: n.y, h: n.h }))) }));
  const fixed: Tri[] = [];
  const top = topPlan(project);
  if (top) {
    for (const ob of objectsOf(top)) {
      if (ob.def !== 'hvac-chimney') continue;
      const d = furnitureDef(project, ob.def);
      if (!d) continue;
      const v = paramValues(d, ob.params);
      const w = toWorld(top, ob);
      const h = roofHeightAt(roof, w.x, w.z) ?? 0;
      fixed.push(...box(w.x, w.z, v.width ?? 400, v.depth ?? 400, h - 300, h + 600, ob.rot));
    }
    // a parapet shades the panels near it
    if (roof.parapetMm) {
      for (const f of roof.faces.filter((q) => q.flat)) {
        const pts = faceNodes(roof, f);
        pts.forEach((p, i) => {
          const q = pts[(i + 1) % pts.length];
          const len = Math.hypot(q.x - p.x, q.y - p.y);
          fixed.push(...box((p.x + q.x) / 2, (p.y + q.y) / 2, len, 150, p.h, p.h + roof.parapetMm!, deg(Math.atan2(q.y - p.y, q.x - p.x))));
        });
      }
    }
  }
  const quads = panels.map((p) => {
    const c = panelCorners(roof, p);
    return { id: p.id, face: p.face, tris: [[c[0], c[1], c[2]], [c[0], c[2], c[3]]] as Tri[] };
  });
  return { roof, faces, fixed, panels: quads };
}

export interface PanelResult {
  /** Light on the panel, W/m2, and whether the direct light is blocked. */
  poa: number;
  shaded: boolean;
  /** What the panel gives on its own: W, and its voltage and current at the maximum power point. */
  dcW: number;
  volts: number;
  amps: number;
}
export interface StringResult {
  volts: number;
  amps: number;
  dcW: number;
  /** Outside the voltage window of the input: it gives nothing. */
  outOfWindow: boolean;
}
export interface InverterResult {
  dcW: number;
  acW: number;
  /** The inverter limits its output (the panels could give more). */
  clipped: boolean;
}
export interface Simulation {
  sun: Sun;
  panels: Record<string, PanelResult>;
  strings: Record<string, StringResult>;
  inverters: Record<string, InverterResult>;
  micros: Record<string, InverterResult>;
  /** AC power of the whole system, W. */
  acW: number;
  /** DC power of all panels as if each stood alone (what shading and mismatch cost is the difference). */
  panelsW: number;
}

const LOSS = 0.92; // wiring, soiling, mismatch, low light
const AMBIENT = 20;

/** The system at an instant. `scene` can be passed when simulating many instants. */
export function simulateAt(project: Project, utc: Date, scene = buildScene(project, project.solar?.panels ?? [])): Simulation {
  const solar = project.solar;
  const empty: Simulation = { sun: { azimuth: 0, elevation: -90 }, panels: {}, strings: {}, inverters: {}, micros: {}, acW: 0, panelsW: 0 };
  if (!solar || !scene) return empty;
  const site = solar.site;
  const sun = sunPosition(utc, site.lat, site.lon);
  const out: Simulation = { ...empty, sun };
  if (sun.elevation <= 0.5) {
    for (const p of solar.panels) out.panels[p.id] = { poa: 0, shaded: false, dcW: 0, volts: 0, amps: 0 };
    return out;
  }
  const light = clearSky(sun.elevation, site.sky ?? 1);
  const ghi = light.dni * Math.sin(rad(sun.elevation)) + light.dhi;
  // the sun in the frame of the plan (x east of the plan, y south of it), by the way the plan is turned
  const dir = sunVector(site, sun);
  for (const p of solar.panels) {
    const m = panelModel(p.model);
    const face = scene.roof.faces.find((f) => f.id === p.face);
    const pl = panelPlane(scene.roof, face, p);
    const cos = Math.max(0, pl.n.x * dir.x + pl.n.y * dir.y + pl.n.h * dir.h);
    // shade: a ray from the middle of the panel to the sun
    const o: V3 = { x: pl.centre.x + pl.n.x * 40, y: pl.centre.y + pl.n.y * 40, h: pl.centre.h + pl.n.h * 40 };
    const mine = scene.panels.find((q) => q.id === p.id);
    const blockers: Tri[] = [...scene.fixed, ...scene.faces.filter((f) => f.id !== p.face).flatMap((f) => f.tris), ...scene.panels.filter((q) => q.id !== p.id && (!face || face.flat || q.face !== p.face)).flatMap((q) => q.tris)];
    const shaded = cos > 0 && blockers.some((t) => hits(o, dir, t));
    void mine;
    const beam = shaded ? 0 : light.dni * cos;
    const poa = beam + light.dhi * ((1 + pl.n.h) / 2) + site.albedo * ghi * ((1 - pl.n.h) / 2);
    const tc = AMBIENT + ((m.noct - 20) / 800) * poa;
    const dcW = Math.max(0, m.wp * (poa / 1000) * (1 + (m.coefP / 100) * (tc - 25)) * LOSS);
    const amps = Math.max(0, m.imp * (poa / 1000));
    out.panels[p.id] = { poa, shaded, dcW, volts: amps > 0 ? dcW / amps : 0, amps };
    out.panelsW += dcW;
  }
  const objects = new Map<string, FloorObject>(project.floorPlans.flatMap((pl) => objectsOf(pl)).map((o) => [o.id, o]));
  // strings in series: the weakest panel sets the current
  const perInv = new Map<string, { dc: number; spec: NonNullable<ReturnType<typeof inverterSpec>> }>();
  const mpptAmps = new Map<string, number>();
  for (const s of solar.strings) {
    const inv = objects.get(s.inverter);
    const spec = inv ? inverterSpec(project, inv) : null;
    const rs = s.panels.map((id) => out.panels[id]).filter(Boolean);
    if (!spec || !rs.length) {
      out.strings[s.id] = { volts: 0, amps: 0, dcW: 0, outOfWindow: false };
      continue;
    }
    const amps = Math.min(...rs.map((r) => r.amps));
    const volts = rs.reduce((a, r) => a + r.volts, 0);
    const outOfWindow = volts < spec.mpptMin || volts > spec.mpptMax;
    const dcW = outOfWindow ? 0 : volts * amps;
    out.strings[s.id] = { volts, amps, dcW, outOfWindow };
    const key = `${s.inverter}:${s.mppt}`;
    mpptAmps.set(key, (mpptAmps.get(key) ?? 0) + amps);
    const e = perInv.get(s.inverter) ?? perInv.set(s.inverter, { dc: 0, spec }).get(s.inverter)!;
    // an input takes only its maximum current: the rest is lost
    const limit = Math.min(1, spec.maxA / Math.max(1e-9, mpptAmps.get(key)!));
    e.dc += dcW * limit;
  }
  for (const [id, e] of perInv) {
    const raw = e.dc * e.spec.eff;
    const acW = Math.min(raw, e.spec.acW);
    out.inverters[id] = { dcW: e.dc, acW, clipped: raw > e.spec.acW };
    out.acW += acW;
  }
  for (const m of solar.micros) {
    const model = microModel(m.model);
    const dcW = m.panels.slice(0, model.inputs).reduce((a, id) => a + Math.min(out.panels[id]?.dcW ?? 0, 9999), 0);
    const raw = dcW * model.eff;
    const acW = Math.min(raw, model.acVA);
    out.micros[m.id] = { dcW, acW, clipped: raw > model.acVA };
    out.acW += acW;
  }
  return out;
}

export interface DayCurve {
  /** Clock hours and AC power, W, every `stepMin` minutes. */
  points: { hours: number; acW: number; panelsW: number; sunElevation: number }[];
  kWh: number;
  /** What the panels alone would give (DC, before shading mismatch and inverters), kWh: shown while nothing is wired yet. */
  panelsKWh: number;
  peakW: number;
  /** Energy that went into a battery (kWh), when there is one (what exceeds a base load of the house). */
  storedKWh: number;
}

/** The power through a day, and the energy. `baseLoadW` is what the house uses all day (the rest charges the battery). */
export function simulateDay(project: Project, year: number, month: number, day: number, stepMin = 30, baseLoadW = 400): DayCurve {
  const solar = project.solar;
  const scene = buildScene(project, solar?.panels ?? []);
  const points: DayCurve['points'] = [];
  let kWh = 0;
  let panelsKWh = 0;
  let stored = 0;
  const capacity = project.floorPlans.flatMap((pl) => objectsOf(pl)).reduce((a, o) => a + (inverterSpec(project, o)?.batteryKWh ?? 0), 0);
  const chargeW = project.floorPlans.flatMap((pl) => objectsOf(pl)).reduce((a, o) => a + (inverterSpec(project, o)?.kind === 'hybrid' ? inverterSpec(project, o)!.chargeW : 0), 0);
  for (let m = 0; m <= 24 * 60; m += stepMin) {
    const hours = m / 60;
    const r = solar ? simulateAt(project, instant(solar.site, year, month, day, hours), scene) : null;
    const acW = r?.acW ?? 0;
    points.push({ hours, acW, panelsW: r?.panelsW ?? 0, sunElevation: r?.sun.elevation ?? -90 });
    if (m > 0) {
      const dt = stepMin / 60;
      const prev = points[points.length - 2].acW;
      const avg = (prev + acW) / 2;
      kWh += (avg / 1000) * dt;
      panelsKWh += (((points[points.length - 2].panelsW + points[points.length - 1].panelsW) / 2) / 1000) * dt;
      if (capacity > 0 && stored < capacity) stored = Math.min(capacity, stored + (Math.min(Math.max(0, avg - baseLoadW), chargeW || avg) / 1000) * dt);
    }
  }
  return { points, kWh, panelsKWh, peakW: Math.max(0, ...points.map((p) => p.acW)), storedKWh: stored };
}

/** The energy of the months of a year (the 15th of each month stands for the month), kWh. */
export function simulateYear(project: Project, year: number): { months: number[]; kWh: number; panelsMonths: number[]; panelsKWh: number } {
  const days = [31, (year % 4 === 0 && year % 100 !== 0) || year % 400 === 0 ? 29 : 28, 31, 30, 31, 30, 31, 31, 30, 31, 30, 31];
  const sims = days.map((n, i) => ({ n, d: simulateDay(project, year, i + 1, 15, 60) }));
  const months = sims.map((x) => x.d.kWh * x.n);
  const panelsMonths = sims.map((x) => x.d.panelsKWh * x.n);
  return { months, kWh: months.reduce((a, b) => a + b, 0), panelsMonths, panelsKWh: panelsMonths.reduce((a, b) => a + b, 0) };
}
