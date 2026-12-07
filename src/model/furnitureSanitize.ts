// Reads the furniture of a loaded file: what is wrong or unknown is dropped, text and counts are limited.
import { calc } from './calc';
import type { DeviceSuggestion, FloorObject, FurnitureDef, FurnNeed, FurnParam, FurnPart, NeedKind, ParamValue } from './types';

const isObj = (v: unknown): v is Record<string, unknown> => !!v && typeof v === 'object' && !Array.isArray(v);
const str = (v: unknown, max: number, fb = '') => (typeof v === 'string' ? v.slice(0, max) : fb);
const finite = (v: unknown, lo: number, hi: number, fb: number) => {
  const n = Number(v);
  return Number.isFinite(n) ? Math.min(hi, Math.max(lo, n)) : fb;
};
const formula = (v: unknown, fb = '0') => (typeof v === 'string' && v.length <= 200 ? v : fb);
const COLOR = /^#[0-9a-fA-F]{3,8}$/;
export const NEED_KINDS: NeedKind[] = ['power', 'network', 'coax', 'fiber', 'light', 'switch', 'cold', 'hot', 'waste', 'heat', 'air-fresh', 'air-supply', 'air-extract', 'air-exhaust'];
const SIDES = ['back', 'left', 'right', 'front', 'top'] as const;

function sanitizeParam(r: unknown): FurnParam | null {
  if (!isObj(r) || typeof r.key !== 'string' || !/^[A-Za-z_][A-Za-z0-9_]{0,23}$/.test(r.key)) return null;
  const type = r.type === 'boolean' || r.type === 'select' || r.type === 'text' ? r.type : 'number';
  const p: FurnParam = { key: r.key, label: str(r.label, 40, r.key), type, default: type === 'boolean' ? Boolean(r.default) : type === 'text' ? str(r.default, 40) : type === 'select' ? (typeof r.default === 'number' ? r.default : str(r.default, 40)) : finite(r.default, -1e6, 1e6, 0) };
  if (type === 'number') {
    if (typeof r.min === 'number') p.min = finite(r.min, -1e6, 1e6, 0);
    if (typeof r.max === 'number') p.max = finite(r.max, -1e6, 1e6, 1e6);
    if (typeof r.step === 'number') p.step = finite(r.step, 0.001, 1e5, 1);
  }
  if (type === 'select' && Array.isArray(r.options)) p.options = r.options.slice(0, 30).flatMap((o): (string | number | { value: string | number; label?: string })[] => (typeof o === 'string' || typeof o === 'number' ? [o] : isObj(o) && (typeof o.value === 'string' || typeof o.value === 'number') ? [{ value: o.value, ...(typeof o.label === 'string' ? { label: str(o.label, 40) } : {}) }] : []));
  if (typeof r.unit === 'string') p.unit = str(r.unit, 8);
  if (typeof r.auto === 'string' && r.auto.length <= 200) p.auto = r.auto;
  return p;
}

function sanitizePart(r: unknown, ids: Set<string>): FurnPart | null {
  if (!isObj(r) || typeof r.id !== 'string' || !/^[A-Za-z_][A-Za-z0-9_]{0,23}$/.test(r.id) || ids.has(r.id)) return null;
  ids.add(r.id);
  const part: FurnPart = {
    id: r.id,
    shape: r.shape === 'cylinder' ? 'cylinder' : 'box',
    x: formula(r.x),
    y: formula(r.y),
    z: formula(r.z),
    w: formula(r.w, '100'),
    h: formula(r.h, '100'),
    d: formula(r.d, '100'),
    op: r.op === 'subtract' || r.op === 'intersect' ? r.op : 'add',
    color: typeof r.color === 'string' && COLOR.test(r.color) ? r.color : '#b8a58c',
  };
  if (typeof r.show === 'string' && r.show) part.show = formula(r.show, '1');
  if (isObj(r.repeat)) part.repeat = { n: formula(r.repeat.n, '1'), ...(typeof r.repeat.dx === 'string' ? { dx: formula(r.repeat.dx) } : {}), ...(typeof r.repeat.dy === 'string' ? { dy: formula(r.repeat.dy) } : {}), ...(typeof r.repeat.dz === 'string' ? { dz: formula(r.repeat.dz) } : {}) };
  return part;
}

function sanitizeNeed(r: unknown, ids: Set<string>): FurnNeed | null {
  if (!isObj(r) || typeof r.id !== 'string' || ids.has(r.id) || !NEED_KINDS.includes(r.kind as NeedKind)) return null;
  ids.add(r.id);
  const n: FurnNeed = { id: str(r.id, 24), kind: r.kind as NeedKind, x: formula(r.x), y: formula(r.y), side: SIDES.includes(r.side as (typeof SIDES)[number]) ? (r.side as FurnNeed['side']) : 'back' };
  if (typeof r.count === 'number') n.count = Math.round(finite(r.count, 1, 12, 1));
  if (typeof r.note === 'string' && r.note) n.note = r.note.slice(0, 120);
  if (r.dedicated === true) n.dedicated = true;
  if (typeof r.show === 'string' && r.show.trim()) n.show = formula(r.show);
  return n;
}

export function sanitizeFurnitureDef(r: unknown): FurnitureDef | null {
  if (!isObj(r) || typeof r.id !== 'string' || !r.id || r.id.length > 60) return null;
  const params = (Array.isArray(r.params) ? r.params : []).slice(0, 30).map(sanitizeParam).filter((p): p is FurnParam => !!p);
  for (const need of ['width', 'depth', 'height']) if (!params.some((p) => p.key === need)) params.unshift({ key: need, label: need[0].toUpperCase() + need.slice(1), type: 'number', unit: 'mm', default: 500, min: 10, max: 20000, step: 10 });
  const pids = new Set<string>();
  const nids = new Set<string>();
  const def: FurnitureDef = {
    id: r.id,
    name: str(r.name, 60, r.id) || r.id,
    category: str(r.category, 30, 'Other'),
    params,
    parts: (Array.isArray(r.parts) ? r.parts : []).slice(0, 80).map((p) => sanitizePart(p, pids)).filter((p): p is FurnPart => !!p),
    needs: (Array.isArray(r.needs) ? r.needs : []).slice(0, 30).map((n) => sanitizeNeed(n, nids)).filter((n): n is FurnNeed => !!n),
  };
  if (r.mount === 'wall' || r.mount === 'ceiling') def.mount = r.mount;
  if (typeof r.mountY === 'string') def.mountY = formula(r.mountY);
  if (typeof r.appliance === 'string') def.appliance = r.appliance.slice(0, 30);
  if (r.fixed === true) def.fixed = true;
  if (isObj(r.light) && typeof r.light.y === 'string') def.light = { watts: finite(r.light.watts, 1, 5000, 40), y: formula(r.light.y), ...(typeof r.light.x === 'string' ? { x: formula(r.light.x) } : {}), ...(typeof r.light.z === 'string' ? { z: formula(r.light.z) } : {}) };
  return def;
}

export function sanitizeFurnitureDefs(raw: unknown): FurnitureDef[] {
  const seen = new Set<string>();
  const out: FurnitureDef[] = [];
  for (const r of (Array.isArray(raw) ? raw : []).slice(0, 300)) {
    const d = sanitizeFurnitureDef(r);
    if (d && !seen.has(d.id)) {
      seen.add(d.id);
      out.push(d);
    }
  }
  return out;
}

export function sanitizeObjects(raw: unknown, uniq: (v: unknown, prefix: string) => string, wallIds: Set<string>): FloorObject[] {
  const out: FloorObject[] = [];
  for (const r of (Array.isArray(raw) ? raw : []).slice(0, 5000)) {
    if (!isObj(r) || typeof r.def !== 'string') continue;
    const o: FloorObject = { id: uniq(r.id, 'o'), def: r.def.slice(0, 60), x: finite(r.x, -40_000, 40_000, 0), y: finite(r.y, -40_000, 40_000, 0), rot: ((finite(r.rot, -3600, 3600, 0) % 360) + 360) % 360, label: str(r.label, 30, 'Object') || 'Object' };
    if (isObj(r.params)) {
      const params: Record<string, ParamValue> = {};
      for (const [k, v] of Object.entries(r.params).slice(0, 30)) if (/^[A-Za-z_][A-Za-z0-9_]{0,23}$/.test(k) && (typeof v === 'number' ? Number.isFinite(v) : typeof v === 'string' || typeof v === 'boolean')) params[k] = typeof v === 'string' ? v.slice(0, 40) : (v as number | boolean);
      if (Object.keys(params).length) o.params = params;
    }
    if (typeof r.elevationMm === 'number') o.elevationMm = finite(r.elevationMm, -5000, 20_000, 0);
    if (typeof r.layer === 'string') o.layer = r.layer.slice(0, 40);
    if (typeof r.fixed === 'boolean') o.fixed = r.fixed;
    if (isObj(r.attach) && typeof r.attach.wall === 'string' && wallIds.has(r.attach.wall)) o.attach = { wall: r.attach.wall, side: r.attach.side === -1 ? -1 : 1 };
    out.push(o);
  }
  return out;
}

/** Is the formula good (for the designer to show what is wrong)? */
export function formulaError(src: string, names: string[]): string | null {
  try {
    calc(src, Object.fromEntries(names.map((n) => [n, 1])));
    return null;
  } catch (e) {
    return e instanceof Error ? e.message : 'wrong formula';
  }
}

// ---------------------------------------------------------------- files of designed furniture (.ecf)

export const FURNITURE_FORMAT = 'homecraft-furniture';

export function serializeFurniture(defs: FurnitureDef[]): string {
  return JSON.stringify({ format: FURNITURE_FORMAT, version: 1, furniture: defs.map(({ builtin: _b, ...d }) => (void _b, d)) }, null, 2);
}

export function parseFurniture(text: string): FurnitureDef[] {
  let raw: unknown;
  try {
    raw = JSON.parse(text);
  } catch {
    throw new Error('This file is not valid JSON.');
  }
  if (!isObj(raw) || raw.format !== FURNITURE_FORMAT) throw new Error('This is not a HomeCraft furniture file.');
  const defs = sanitizeFurnitureDefs(raw.furniture);
  if (!defs.length) throw new Error('The file has no furniture in it.');
  return defs;
}

const NEED_SET = new Set<string>(NEED_KINDS);

export function sanitizeSuggestions(raw: unknown, uniq: (v: unknown, prefix: string) => string, pointIds: Set<string>, objectIds: Set<string>): DeviceSuggestion[] {
  const out: DeviceSuggestion[] = [];
  const keys = new Set<string>();
  for (const r of (Array.isArray(raw) ? raw : []).slice(0, 8000)) {
    if (!isObj(r) || typeof r.key !== 'string' || keys.has(r.key) || !NEED_SET.has(r.kind as string)) continue;
    keys.add(r.key);
    const s: DeviceSuggestion = {
      id: uniq(r.id, 's'),
      key: r.key.slice(0, 80),
      kind: r.kind as NeedKind,
      x: finite(r.x, -40_000, 40_000, 0),
      y: finite(r.y, -40_000, 40_000, 0),
      nx: finite(r.nx, -1, 1, 0),
      ny: finite(r.ny, -1, 1, 0),
      heightMm: r.heightMm === 'ceiling' ? 'ceiling' : finite(r.heightMm, 0, 20_000, 300),
      count: Math.round(finite(r.count, 1, 12, 1)),
      label: str(r.label, 80, 'Device'),
      status: r.status === 'accepted' || r.status === 'rejected' ? r.status : 'suggested',
    };
    if (typeof r.note === 'string' && r.note) s.note = r.note.slice(0, 120);
    if (typeof r.object === 'string' && objectIds.has(r.object)) {
      s.object = r.object;
      if (typeof r.need === 'string') s.need = r.need.slice(0, 24);
    }
    if (typeof r.wall === 'string') s.wall = r.wall.slice(0, 40);
    if (s.status === 'accepted' && isObj(r.made)) {
      const made: NonNullable<DeviceSuggestion['made']> = {};
      if (typeof r.made.point === 'string' && pointIds.has(r.made.point)) made.point = r.made.point;
      if (Array.isArray(r.made.fixtures)) made.fixtures = r.made.fixtures.filter((f): f is string => typeof f === 'string').slice(0, 4);
      if (made.point || made.fixtures?.length) s.made = made;
    }
    out.push(s);
  }
  return out;
}
