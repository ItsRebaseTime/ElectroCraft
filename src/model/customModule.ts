// Modules (devices): validation of module files, the equipment definition made from a module, .ecm files, and the helpers of
// modules with internal connections (switches and inputs). The art of a device is in deviceArt.ts.
import { boxArt, newShape, sanitizeArt, terminalsOf } from './deviceArt';
import type { Category, CustomModule, EquipmentDef, InputMode, Item, ModuleDevice, ModuleInput, ModuleLogic, ModuleSwitch, NetworkBack, NetworkInfo, NetworkPort, NetworkPower, ParamDef, ParamValue, Role } from './types';

export const MODULE_FORMAT = 'electrocraft-modules';
export const MODULE_VERSION = 3;

export const POLE_CONFIG_KEYS = ['1P', '1P+N', '2P', '3P', '3P+N', '4P', '2P+N', '4P+N'];
export const DEVICE_CATEGORIES: Category[] = ['protection', 'switching', 'connection', 'indication', 'sockets', 'sources', 'loads'];
export const DEVICE_ROLES: { value: Role; label: string }[] = [
  { value: 'protection', label: 'Protection (poles conduct, can trip)' },
  { value: 'switch', label: 'Switch (poles conduct, manual on/off)' },
  { value: 'meter', label: 'Meter (poles conduct, shows current)' },
  { value: 'terminal', label: 'Terminal block (poles conduct, comb bridges)' },
  { value: 'bus', label: 'Bus bar (all terminals joined)' },
  { value: 'patch', label: 'Patch panel (separate jacks)' },
  { value: 'indicator', label: 'Indicator lamp (phase to neutral)' },
  { value: 'load', label: 'Load (draws current L to N)' },
  { value: 'source', label: 'Supply (energises L1 L2 L3 N PE)' },
  { value: 'module', label: 'Module (terminals joined inside, switches and inputs)' },
  { value: 'us_breaker', label: 'US breaker (fed from the bus by row)' },
  { value: 'us_main', label: 'US main breaker' },
];
const ROLE_VALUES = DEVICE_ROLES.map((r) => r.value as string);
const CATEGORY_VALUES = [...DEVICE_CATEGORIES, 'custom', 'library'] as string[];

const rid = () => Math.random().toString(36).slice(2, 9);
const clamp = (v: unknown, lo: number, hi: number, fallback: number) => {
  const n = Number(v);
  return Number.isFinite(n) ? Math.min(hi, Math.max(lo, n)) : fallback;
};
const COLOR = /^(#[0-9a-fA-F]{3,8}|none|transparent)$/;
const color = (v: unknown, fallback: string) => (typeof v === 'string' && COLOR.test(v) ? v : fallback);
const str = (v: unknown, max: number, fallback = '') => (typeof v === 'string' ? v.slice(0, max) : fallback);

function sanitizeParam(raw: unknown): ParamDef | null {
  if (!raw || typeof raw !== 'object') return null;
  const r = raw as Partial<ParamDef> & { options?: unknown };
  if (typeof r.key !== 'string' || !/^\w{1,24}$/.test(r.key)) return null;
  const type = r.type === 'select' || r.type === 'number' || r.type === 'text' || r.type === 'boolean' ? r.type : 'text';
  const value = (v: unknown): ParamValue | null => (typeof v === 'string' ? v.slice(0, 80) : typeof v === 'number' && Number.isFinite(v) ? v : typeof v === 'boolean' ? v : null);
  const out: ParamDef = { key: r.key, label: str(r.label, 40, r.key), type, default: value(r.default) ?? (type === 'number' ? 0 : type === 'boolean' ? false : '') };
  if (type === 'select') {
    out.options = (Array.isArray(r.options) ? r.options : [])
      .slice(0, 60)
      .map((o) => {
        if (typeof o === 'object' && o) {
          const so = o as { value?: unknown; label?: unknown; hex?: unknown };
          const v = value(so.value);
          if (v === null || typeof v === 'boolean') return null;
          return { value: v, ...(typeof so.label === 'string' ? { label: so.label.slice(0, 60) } : {}), ...(typeof so.hex === 'string' && /^#[0-9a-fA-F]{3,8}$/.test(so.hex) ? { hex: so.hex } : {}) };
        }
        const v = value(o);
        return v === null || typeof v === 'boolean' ? null : v;
      })
      .filter((o): o is NonNullable<typeof o> => o !== null);
  }
  if (typeof r.unit === 'string') out.unit = r.unit.slice(0, 8);
  for (const k of ['min', 'max', 'step'] as const) if (typeof r[k] === 'number' && Number.isFinite(r[k])) out[k] = r[k];
  if (typeof r.show === 'string' && r.show) out.show = r.show.slice(0, 100);
  if (r.group === 'config' || r.group === 'rating') out.group = r.group;
  return out;
}

function sanitizeNetwork(raw: unknown): NetworkInfo | null {
  if (!raw || typeof raw !== 'object') return null;
  const r = raw as Partial<NetworkInfo>;
  const num = (v: unknown, lo: number, hi: number, fb: number) => Math.round(clamp(v, lo, hi, fb) * 10) / 10;
  const ports: NetworkPort[] = (Array.isArray(r.ports) ? r.ports : [])
    .filter((p): p is NetworkPort => !!p && typeof p === 'object' && typeof (p as NetworkPort).id === 'string' && /^\w{1,12}$/.test((p as NetworkPort).id))
    .slice(0, 48)
    .map((p) => {
      const out: NetworkPort = { id: p.id, label: str(p.label, 8, p.id), kind: p.kind === 'sfp' ? 'sfp' : 'rj45', speed: str(p.speed, 8, '1G'), x: num(p.x, 0, 600, 0), ...(p.side === 'back' ? { side: 'back' as const } : {}), ...(p.row ? { row: Math.max(0, Math.min(3, Math.round(Number(p.row)))) } : {}) };
      if (p.poe && typeof p.poe === 'object') out.poe = { std: p.poe.std === 'bt' ? 'bt' : p.poe.std === 'af' ? 'af' : 'at', maxW: num(p.poe.maxW, 0, 100, 30) };
      if (p.poeIn) out.poeIn = true;
      return out;
    });
  if (!ports.length) return null;
  const power: NetworkPower[] = (Array.isArray(r.power) ? r.power : [])
    .filter((o): o is NetworkPower => !!o && typeof o === 'object' && typeof (o as NetworkPower).id === 'string' && /^[\w.+-]{1,16}$/.test((o as NetworkPower).id))
    .slice(0, 8)
    .map((o) => ({ id: o.id, label: str(o.label, 48, o.id), source: (['internal', 'external', 'poe', 'usbc'] as const).includes(o.source) ? o.source : 'internal', budgetW: num(o.budgetW, 0, 2000, 0) }));
  return {
    widthMm: num(r.widthMm, 20, 600, 100),
    depthMm: num(r.depthMm, 20, 600, 100),
    heightMm: num(r.heightMm, 5, 200, 30),
    color: color(r.color, '#e8ebef'),
    ports,
    back: (Array.isArray(r.back) ? r.back : [])
      .filter((b): b is NetworkBack => !!b && typeof b === 'object')
      .slice(0, 8)
      .map((b) => ({ kind: (['ac', 'dc', 'usbc', 'ground', 'reset'] as const).includes(b.kind) ? b.kind : 'dc', label: str(b.label, 12, ''), x: num(b.x, 0, 600, 0) })),
    power: power.length ? power : [{ id: 'none', label: 'No PoE', source: 'internal', budgetW: 0 }],
  };
}

function sanitizeLogic(raw: unknown): ModuleLogic | undefined {
  if (!raw || typeof raw !== 'object') return undefined;
  const r = raw as Partial<ModuleLogic>;
  const ids = (v: unknown): string[] => (Array.isArray(v) ? v.filter((x): x is string => typeof x === 'string' && x.length <= 24).slice(0, 80) : []);
  const groups = (Array.isArray(r.groups) ? r.groups : []).map(ids).filter((g) => g.length > 1).slice(0, 80);
  const switches: ModuleSwitch[] = (Array.isArray(r.switches) ? r.switches : [])
    .filter((s): s is ModuleSwitch => !!s && typeof s === 'object' && typeof (s as ModuleSwitch).id === 'string' && /^\w{1,24}$/.test((s as ModuleSwitch).id))
    .slice(0, 24)
    .map((s) => ({ id: s.id, ...(typeof s.name === 'string' && s.name ? { name: s.name.slice(0, 24) } : {}), no: ids(s.no), nc: ids(s.nc) }));
  const swIds = new Set(switches.map((s) => s.id));
  const inputs: ModuleInput[] = (Array.isArray(r.inputs) ? r.inputs : [])
    .filter((i): i is ModuleInput => !!i && typeof i === 'object' && typeof (i as ModuleInput).id === 'string' && /^\w{1,24}$/.test((i as ModuleInput).id))
    .slice(0, 24)
    .map((i) => ({
      id: i.id,
      ...(typeof i.name === 'string' && i.name ? { name: i.name.slice(0, 24) } : {}),
      terminal: str(i.terminal, 24),
      ref: str(i.ref, 24),
      mode: INPUT_MODES.some((m) => m.value === i.mode) ? i.mode : 'momentary',
      targets: ids(i.targets).filter((t) => swIds.has(t)),
    }));
  return { groups, ...(switches.length ? { switches } : {}), ...(inputs.length ? { inputs } : {}) };
}

/** Validate the device part of a module; null when it cannot be used. */
export function sanitizeDevice(raw: unknown): ModuleDevice | null {
  if (!raw || typeof raw !== 'object') return null;
  const r = raw as Partial<ModuleDevice>;
  const art = sanitizeArt(r.art);
  if (!art) return null;
  const role = ROLE_VALUES.includes(r.role as string) ? (r.role as Role) : null;
  if (!role) return null;
  const mount = r.mount === 'free' || r.mount === 'us' ? r.mount : 'din';
  const poleMode = r.poleMode === 'config' || r.poleMode === 'count' ? r.poleMode : 'none';
  const d: ModuleDevice = {
    category: CATEGORY_VALUES.includes(r.category as string) ? (r.category as Category) : 'protection',
    role,
    icon: str(r.icon, 24, 'flashOutline'),
    mount,
    ...(r.mounting === 'plate' || r.mounting === 'both' ? { mounting: r.mounting } : {}),
    poleMode,
    params: (Array.isArray(r.params) ? r.params : []).map(sanitizeParam).filter((p): p is ParamDef => p !== null).slice(0, 40),
    art,
  };
  if (r.region === 'eu' || r.region === 'us' || r.region === 'all') d.region = r.region;
  if (r.tileAxis === 'x' || r.tileAxis === 'y') d.tileAxis = r.tileAxis;
  if (r.mirrorTerminals) d.mirrorTerminals = true;
  if (r.noStrip) d.noStrip = true;
  if (r.hidden) d.hidden = true;
  if (r.stateful) d.stateful = true;
  if (r.tripsOnOverload) d.tripsOnOverload = true;
  if (typeof r.summary === 'string' && r.summary) d.summary = r.summary.slice(0, 80);
  const net = sanitizeNetwork(r.network);
  if (net) d.network = net;
  const logic = sanitizeLogic(r.module);
  if (logic) d.module = logic;
  if (poleMode === 'config') {
    const cfgs = (Array.isArray(r.poleConfigs) ? r.poleConfigs : []).filter((c): c is string => typeof c === 'string' && POLE_CONFIG_KEYS.includes(c));
    d.poleConfigs = cfgs.length ? Array.from(new Set(cfgs)) : ['1P'];
  }
  if (poleMode === 'count') {
    const c = (r.count ?? {}) as Partial<NonNullable<ModuleDevice['count']>>;
    const min = Math.round(clamp(c.min, 1, 48, 2));
    const max = Math.round(clamp(c.max, min, 48, Math.max(min, 24)));
    d.count = { min, max, default: Math.round(clamp(c.default, min, max, min)), label: str(c.label, 24, 'Terminals') };
  }
  return d;
}

export function sanitizeModule(raw: unknown): CustomModule | null {
  if (!raw || typeof raw !== 'object') return null;
  const r = raw as Partial<CustomModule>;
  const device = sanitizeDevice(r.device);
  if (!device) return null;
  return {
    id: typeof r.id === 'string' && /^[\w.-]{1,40}$/.test(r.id) ? r.id : `mod-${rid()}`,
    name: str(r.name, 60, 'Device') || 'Device',
    description: str(r.description, 200),
    designation: str(r.designation, 3, 'X') || 'X',
    device,
  };
}

/** The equipment definition of a module (what the app lists, places and simulates) and its art. */
export function buildModuleDef(m: CustomModule, category: Category = m.device.category): { def: EquipmentDef; art: ModuleDevice['art'] } {
  const d = m.device;
  const def: EquipmentDef = {
    id: m.id,
    name: m.name || 'Device',
    ...(m.description ? { description: m.description } : {}),
    category,
    role: d.role,
    designation: (m.designation || 'X').slice(0, 3),
    icon: d.icon,
    mount: d.mount,
    ...(d.mounting ? { mounting: d.mounting } : {}),
    ...(d.region ? { region: d.region } : {}),
    ...(d.tileAxis ? { tileAxis: d.tileAxis } : {}),
    ...(d.mirrorTerminals ? { mirrorTerminals: true } : {}),
    ...(d.noStrip ? { noStrip: true } : {}),
    ...(d.hidden ? { hidden: true } : {}),
    poleMode: d.poleMode,
    ...(d.poleConfigs ? { poleConfigs: d.poleConfigs } : {}),
    ...(d.count ? { count: d.count } : {}),
    params: d.params,
    ...(d.stateful ? { stateful: true } : {}),
    ...(d.tripsOnOverload ? { tripsOnOverload: true } : {}),
    ...(d.summary ? { summary: d.summary } : {}),
    ...(d.network ? { network: d.network } : {}),
    ...(d.module ? { module: d.module } : {}),
  };
  return { def, art: d.art };
}

/** A new device module to start from: an editable copy of an existing device's definition and art. */
export function deviceModuleFrom(def: EquipmentDef, art: ModuleDevice['art'], base: { name: string; description?: string; designation: string } = def): CustomModule {
  return {
    id: `mod-${rid()}`,
    name: base.name,
    description: base.description ?? '',
    designation: base.designation,
    device: {
      category: def.category,
      role: def.role,
      icon: def.icon,
      mount: def.mount,
      ...(def.mounting ? { mounting: def.mounting } : {}),
      ...(def.region ? { region: def.region } : {}),
      ...(def.tileAxis ? { tileAxis: def.tileAxis } : {}),
      ...(def.mirrorTerminals ? { mirrorTerminals: true } : {}),
      ...(def.noStrip ? { noStrip: true } : {}),
      ...(def.hidden ? { hidden: true } : {}),
      poleMode: def.poleMode ?? 'none',
      ...(def.poleConfigs ? { poleConfigs: [...def.poleConfigs] } : {}),
      ...(def.count ? { count: { ...def.count } } : {}),
      params: structuredClone(def.params),
      ...(def.stateful ? { stateful: true } : {}),
      ...(def.tripsOnOverload ? { tripsOnOverload: true } : {}),
      ...(def.summary ? { summary: def.summary } : {}),
      ...(def.network ? { network: structuredClone(def.network) } : {}),
      ...(def.module ? { module: structuredClone(def.module) } : {}),
      art: structuredClone(art),
    },
  };
}

/** A new empty device: a fixed 2-module box with two terminals. */
export function newDevice(): CustomModule {
  const w = 36;
  const h = 90;
  const d = 60;
  const art = boxArtWithTerminals(w, h, d);
  return {
    id: `mod-${rid()}`,
    name: 'New device',
    description: '',
    designation: 'X',
    device: { category: 'custom', role: 'terminal', icon: 'module', mount: 'din', poleMode: 'none', params: [], art },
  };
}

/** Terminal ids of a device as the simulator knows them: the names of its device-scope terminals, and `T<n>` / `B<n>` for the poles. */
export function terminalNames(m: Pick<CustomModule, 'device'>): string[] {
  const out: string[] = [];
  for (const t of terminalsOf(m.device.art)) out.push(t.scope === 'pole' ? `${t.name === 'top' ? 'T' : t.name === 'bottom' ? 'B' : t.name}0` : t.name);
  return Array.from(new Set(out));
}

// ---------------------------------------------------------------- switches and inputs of modules

/** NO, NC or CO (changeover) label of a switch. */
export const contactLabel = (sw: Pick<ModuleSwitch, 'no' | 'nc'>) => (sw.no.length > 1 && sw.nc.length > 1 ? 'CO' : sw.nc.length > 1 ? 'NC' : 'NO');

export const INPUT_MODES: { value: InputMode; label: string }[] = [
  { value: 'momentary', label: 'Follow the input (actuated while energised)' },
  { value: 'toggle', label: 'Toggle on each rising edge' },
  { value: 'set', label: 'Set: energising actuates (latching)' },
  { value: 'reset', label: 'Reset: energising releases (latching)' },
];

/** The actuation mode an input has on this placed device: its own override, else the module's default. */
export function effectiveInputMode(item: Pick<Item, 'inputModes'>, input: Pick<ModuleInput, 'id' | 'mode'>): InputMode {
  const o = item.inputModes?.[input.id];
  return o && INPUT_MODES.some((m) => m.value === o) ? o : input.mode;
}

/** The conditions a shape can be shown for: the device's own state, and the switches and inputs of a module. */
export function showOptionsFor(d: Pick<ModuleDevice, 'module'>): { value: string; label: string }[] {
  const out = [
    { value: '', label: 'Always' },
    { value: 'on', label: 'Switch on' },
    { value: '!on', label: 'Switch off' },
    { value: 'tripped', label: 'Tripped' },
    { value: 'powered', label: 'Carrying current' },
    { value: '!powered', label: 'Not powered' },
  ];
  for (const sw of d.module?.switches ?? []) {
    const n = sw.name || sw.id;
    out.push({ value: `sw-${sw.id}`, label: `${n}: actuated` }, { value: `!sw-${sw.id}`, label: `${n}: released` }, { value: `swc-${sw.id}`, label: `${n}: contact closed` }, { value: `!swc-${sw.id}`, label: `${n}: contact open` });
  }
  for (const inp of d.module?.inputs ?? []) {
    const n = inp.name || inp.id;
    out.push({ value: `in-${inp.id}`, label: `Input ${n}: energised` }, { value: `!in-${inp.id}`, label: `Input ${n}: not energised` });
  }
  return out;
}

// ---------------------------------------------------------------- module files (.ecm)

export interface ModuleFile {
  modules: CustomModule[];
  warnings: string[];
}

export function serializeModules(modules: CustomModule[]): string {
  return JSON.stringify({ format: MODULE_FORMAT, version: MODULE_VERSION, modules }, null, 2);
}

/** Read modules from a `.ecm` file or from a whole project (`.ec`). */
export function parseModules(text: string): ModuleFile {
  let raw: unknown;
  try {
    raw = JSON.parse(text);
  } catch {
    throw new Error('This file is not valid JSON.');
  }
  const o = raw as { format?: string; version?: number; modules?: unknown } | null;
  if (!o || typeof o !== 'object' || (o.format !== MODULE_FORMAT && o.format !== 'electrocraft' && o.format !== 'homecraft')) throw new Error('This is not a HomeCraft module or project file.');
  if (o.format === MODULE_FORMAT && typeof o.version === 'number' && o.version > MODULE_VERSION) throw new Error(`This file was saved by a newer version (format ${o.version}).`);
  if (o.format === MODULE_FORMAT && typeof o.version === 'number' && o.version < MODULE_VERSION) throw new Error(`This module file is from an older version (format ${o.version}) that is no longer supported.`);
  const list = Array.isArray(o.modules) ? o.modules : [];
  const modules: CustomModule[] = [];
  const warnings: string[] = [];
  for (const item of list) {
    const m = sanitizeModule(item);
    if (m) modules.push(m);
    else warnings.push('A module entry could not be read and was skipped.');
  }
  return { modules, warnings };
}

/** Give imported modules ids that do not clash with `existing`, so they can live next to modules of the same name. */
export function reidentify(incoming: CustomModule[], existing: CustomModule[]): CustomModule[] {
  const used = new Set(existing.map((m) => m.id));
  const names = new Set(existing.map((m) => m.name));
  return incoming.map((m) => {
    let id = m.id;
    while (used.has(id)) id = `mod-${rid()}`;
    used.add(id);
    let name = m.name;
    if (names.has(name)) name = `${name} (imported)`;
    names.add(name);
    return { ...m, id, name };
  });
}

/** A copy of a module under a new id and a unique name ("X copy", "X copy 2" ...), to use as the base of a variation. */
export function cloneModule(src: CustomModule, existing: CustomModule[]): CustomModule {
  const used = new Set(existing.map((m) => m.id));
  const names = new Set(existing.map((m) => m.name));
  let id = `mod-${rid()}`;
  while (used.has(id)) id = `mod-${rid()}`;
  const base = `${src.name.replace(/ copy( \d+)?$/, '')} copy`;
  let name = base;
  for (let n = 2; names.has(name); n++) name = `${base} ${n}`;
  return { ...(JSON.parse(JSON.stringify(src)) as CustomModule), id, name };
}

function boxArtWithTerminals(w: number, h: number, d: number) {
  const art = boxArt(w, h, d, '#eceff3');
  art.tile = { w, h };
  art.faces.front.shapes.push(
    newShape('terminal', { id: 't1', name: 'Top', x: w / 2, y: 8, terminal: { name: 'T1', dir: 'up', label: '1', net: '' } }),
    newShape('terminal', { id: 't2', name: 'Bottom', x: w / 2, y: h - 8, terminal: { name: 'T2', dir: 'down', label: '2', net: '' } }),
  );
  return art;
}
