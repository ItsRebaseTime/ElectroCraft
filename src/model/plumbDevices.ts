// The devices of a plumbing panel: valves, collectors, brass fittings, filters, meters, pumps ... with their real sizes (mm), the thread or press
// end of each port, which ports are joined inside, and (for the powered ones) the electrical load they put on an electrical panel.
import { plumbUid } from './plumbing';
import { DRAIN_SIZES, NIPPLE_LENGTHS, mates, PRESS_SIZES, THREAD_IDS, pipeFits, thread, type Conn, type Gender, type PressFamily } from './plumbConn';
import type { ParamDef, ParamValue, PlumbDevice, PlumbPanel, PlumbPortRef, PlumbService, Vec } from './types';

export type PlumbGlyph =
  | 'inlet' | 'outlet' | 'ball' | 'check' | 'evalve' | 'prv' | 'mixing' | 'diverter' | 'backflow'
  | 'manifold' | 'header' | 'bend' | 'tee' | 'cross' | 'wye' | 'reducer' | 'adapter' | 'union' | 'cap' | 'nipple' | 'coupling' | 'bushing'
  | 'filter' | 'strainer' | 'uv' | 'softener' | 'descaler' | 'dosing'
  | 'meter' | 'sensor' | 'gauge'
  | 'heater' | 'pump' | 'vessel' | 'tank'
  | 'trap' | 'cleanout' | 'backwater' | 'grease' | 'pipeend';

export type PortSide = 'l' | 'r' | 't' | 'b';
export interface PortDef {
  id: string;
  label: string;
  side: PortSide;
  /** Where along its side, 0 to 1. */
  at: number;
  service: PlumbService | 'any';
  /** What the end is: a thread, a press end, a drain socket. */
  conn: Conn;
}

export type DeviceGroup = 'Supply and drain' | 'Valves' | 'Collectors' | 'Brass connectors' | 'Bends and fittings' | 'Filters and treatment' | 'Meters and sensors' | 'Heating and pumps' | 'Waste';
export const DEVICE_GROUPS: DeviceGroup[] = ['Supply and drain', 'Valves', 'Collectors', 'Brass connectors', 'Bends and fittings', 'Filters and treatment', 'Meters and sensors', 'Heating and pumps', 'Waste'];

export interface PlumbDeviceDef {
  id: string;
  name: string;
  description: string;
  group: DeviceGroup | 'Linked';
  glyph: PlumbGlyph;
  /** Size in mm before turning: width along the board, height up the board. */
  size: (p: Record<string, ParamValue>) => { w: number; h: number };
  ports: (p: Record<string, ParamValue>) => PortDef[];
  /** Pairs of ports that are joined inside while the device passes water (valves only while open). */
  through: (p: Record<string, ParamValue>, on: boolean) => [string, string][];
  params: ParamDef[];
  /** Has an on / open switch: valves, powered devices. */
  switchable?: 'valve' | 'power';
  /** Needs electrical power: it becomes a load in an electrical panel. */
  power?: { watts: number; volts: number };
  /** A valve closed when it has no power (an electric valve is open only while powered, or the other way round: see the param `normal`). */
  electric?: boolean;
  /** The kind of flow reading shown on the symbol. */
  meter?: PlumbService;
  /** Not offered in the palette. */
  hidden?: boolean;
  /** What the parts list calls it. */
  part: (p: Record<string, ParamValue>) => string;
}

const num = (p: Record<string, ParamValue>, k: string, d: number) => (typeof p[k] === 'number' ? (p[k] as number) : d);
const str = (p: Record<string, ParamValue>, k: string, d: string) => (typeof p[k] === 'string' ? (p[k] as string) : d);
const pair = (a = 'a', b = 'b'): ((p: Record<string, ParamValue>, on: boolean) => [string, string][]) => () => [[a, b]];
const select = (key: string, label: string, options: (string | number)[], def: string | number, unit?: string): ParamDef => ({ key, label, type: 'select', options, default: def, ...(unit ? { unit } : {}) });
const numberParam = (key: string, label: string, def: number, min: number, max: number, step: number, unit?: string): ParamDef => ({ key, label, type: 'number', default: def, min, max, step, ...(unit ? { unit } : {}) });
const power = (watts: number, volts = 230): ParamDef[] => [
  select('volts', 'Supply', [12, 24, 230, 400], volts, 'V'),
  numberParam('watts', 'Power', watts, 1, 20000, 1, 'W'),
  { key: 'powerPanel', label: 'Electrical panel', type: 'text', default: '' },
];
const threadParam = (def = 'G 3/4"'): ParamDef => select('thread', 'Thread', THREAD_IDS, def);
const dnParam = (def: number, label = 'Drain pipe (outer diameter)'): ParamDef => select('dn', label, DRAIN_SIZES, def, 'mm');

/** The thread a device is made for. */
const spec = (p: Record<string, ParamValue>, def: string) => thread(str(p, 'thread', def));
const T = (size: string, g: Gender): Conn => ({ t: 'thread', size, g });
const sock = (p: Record<string, ParamValue>, def: number): Conn => ({ t: 'socket', dn: num(p, 'dn', def) });
const named = (name: string) => () => name;
const rnd = (v: number) => Math.round(v);
/** The outlets of a manifold whose valve is shut. */
export const closedOutlets = (p: Record<string, ParamValue>): Set<number> => new Set(str(p, 'closed', '').split(/[ ,;]+/).map(Number).filter((n) => Number.isInteger(n) && n > 0));

/** Two ends in line: a to the left, b to the right. */
const inline = (a: Conn, b: Conn, service: PlumbService | 'any' = 'any', at = 0.5): PortDef[] => [
  { id: 'a', label: 'In', side: 'l', at, service, conn: a },
  { id: 'b', label: 'Out', side: 'r', at, service, conn: b },
];

/** A valve or other in-line body with a female thread each end. */
const inlineFF = (id: string, name: string, description: string, glyph: PlumbGlyph, group: PlumbDeviceDef['group'], k: { len: number; h: number }, def: string, params: ParamDef[] = [], extra: Partial<PlumbDeviceDef> = {}): PlumbDeviceDef => ({
  id, name, description, group, glyph,
  size: (p) => ({ w: rnd(spec(p, def).valve * k.len), h: rnd(spec(p, def).hex * k.h) }),
  ports: (p) => inline(T(spec(p, def).id, 'f'), T(spec(p, def).id, 'f')),
  through: extra.switchable ? (_p, on) => (on ? [['a', 'b']] : []) : pair(), params: [threadParam(def), ...params], part: (p) => `${name} ${str(p, 'thread', def)}`, ...extra,
});

const HOUSING: Record<string, { w: number; h: number }> = { '10"': { w: 110, h: 300 }, '20"': { w: 110, h: 520 }, 'Big Blue 20"': { w: 140, h: 560 } };

export const PLUMB_DEVICES: PlumbDeviceDef[] = [
  // ---- supply and drain
  {
    id: 'inlet', name: 'Water supply', description: 'Where the water comes in: the mains, a well, a rain tank or a booster. Water flows from here when it is switched on.', group: 'Supply and drain', glyph: 'inlet',
    size: () => ({ w: 100, h: 70 }), ports: () => [{ id: 'out', label: 'Out', side: 'r', at: 0.5, service: 'cold', conn: { t: 'any' } }], through: () => [],
    params: [select('source', 'Source', ['Mains', 'Well', 'Rain tank', 'Booster'], 'Mains'), numberParam('bar', 'Pressure', 3, 0.5, 10, 0.1, 'bar'), select('dn', 'Connection (outer diameter)', [20, 25, 32, 40, 50, 63, 75, 90, 110], 32, 'mm')], switchable: 'valve', part: named('Water supply connection'),
  },
  {
    id: 'outlet', name: 'Waste outlet', description: 'Where the waste leaves: the sewer, a septic tank or a pump pit. The socket has the diameter of the drain pipe.', group: 'Supply and drain', glyph: 'outlet',
    size: (p) => ({ w: 100, h: Math.max(70, rnd(num(p, 'dn', 110) * 0.8)) }), ports: (p) => [{ id: 'in', label: 'In', side: 'l', at: 0.5, service: 'waste', conn: sock(p, 110) }], through: () => [],
    params: [select('target', 'Goes to', ['Sewer', 'Septic tank', 'Pump pit', 'Soakaway'], 'Sewer'), dnParam(110)], part: (p) => `Waste connection Ø${num(p, 'dn', 110)}`,
  },
  {
    id: 'heatsrc', name: 'Heating connection (flow and return)', description: 'The flow and return of the floor heating where they leave the panel. The heat pump or boiler itself is too big for a panel: place it on the floor plan.', group: 'Supply and drain', glyph: 'heater',
    size: () => ({ w: 150, h: 120 }), ports: (p) => [{ id: 'flow', label: 'Flow', side: 'r', at: 0.3, service: 'heat', conn: T(spec(p, 'G 1"').id, 'm') }, { id: 'return', label: 'Return', side: 'r', at: 0.7, service: 'heat', conn: T(spec(p, 'G 1"').id, 'm') }], through: () => [],
    params: [numberParam('kw', 'Output', 6, 1, 60, 0.5, 'kW'), select('source', 'Source', ['Heat pump', 'Gas boiler', 'District heat', 'Electric boiler'], 'Heat pump'), threadParam('G 1"')], part: named('Heat source'),
  },
  // ---- valves (female thread both ends)
  inlineFF('ball', 'Ball valve', 'Brass isolation valve with a lever; click it to open or close.', 'ball', 'Valves', { len: 1, h: 3.2 }, 'G 3/4"', [], { switchable: 'valve' }),
  inlineFF('check', 'Check valve', 'Lets water pass one way only (a to b).', 'check', 'Valves', { len: 0.9, h: 1.6 }, 'G 3/4"', [], { switchable: 'valve' }),
  inlineFF('backflow', 'Backflow preventer', 'Stops used water flowing back into the mains.', 'backflow', 'Valves', { len: 1.8, h: 2.2 }, 'G 3/4"', [], { switchable: 'valve' }),
  inlineFF('prv', 'Pressure reducing valve', 'Brings the pressure down to the set value.', 'prv', 'Valves', { len: 1.2, h: 2.4 }, 'G 3/4"', [numberParam('bar', 'Set pressure', 3, 0.5, 8, 0.1, 'bar')], { switchable: 'valve' }),
  inlineFF('evalve', 'Electric valve', 'Motorised ball valve or solenoid; open while it has power. It is a load in the electrical panel.', 'evalve', 'Valves', { len: 1.5, h: 2.8 }, 'G 3/4"', [
    select('type', 'Type', ['Motorised ball valve', 'Solenoid valve'], 'Motorised ball valve'),
    select('normal', 'Without power', ['closed', 'open'], 'closed'),
    ...power(10, 24),
  ], { power: { watts: 10, volts: 24 }, electric: true, switchable: 'power' }),
  {
    id: 'mixing', name: 'Thermostatic mixing valve', description: 'Mixes hot and cold water to a set temperature.', group: 'Valves', glyph: 'mixing',
    size: (p) => ({ w: rnd(spec(p, 'G 3/4"').hex * 3.4), h: rnd(spec(p, 'G 3/4"').hex * 3.2) }),
    ports: (p) => [
      { id: 'hot', label: 'Hot', side: 'l', at: 0.3, service: 'hot', conn: T(spec(p, 'G 3/4"').id, 'f') },
      { id: 'cold', label: 'Cold', side: 'l', at: 0.7, service: 'cold', conn: T(spec(p, 'G 3/4"').id, 'f') },
      { id: 'out', label: 'Mixed', side: 'r', at: 0.5, service: 'hot', conn: T(spec(p, 'G 3/4"').id, 'f') },
    ],
    through: () => [['hot', 'out'], ['cold', 'out']], params: [threadParam('G 3/4"'), numberParam('tempC', 'Set temperature', 40, 30, 65, 1, '°C')], part: (p) => `Thermostatic mixing valve ${str(p, 'thread', 'G 3/4"')}`,
  },
  {
    id: 'diverter', name: 'Diverter valve (3-way)', description: 'Sends the water to one of two outlets.', group: 'Valves', glyph: 'diverter',
    size: (p) => ({ w: rnd(spec(p, 'G 3/4"').hex * 3.2), h: rnd(spec(p, 'G 3/4"').hex * 3.2) }),
    ports: (p) => [
      { id: 'in', label: 'In', side: 'l', at: 0.5, service: 'any', conn: T(spec(p, 'G 3/4"').id, 'f') },
      { id: 'out1', label: 'Out 1', side: 'r', at: 0.3, service: 'any', conn: T(spec(p, 'G 3/4"').id, 'f') },
      { id: 'out2', label: 'Out 2', side: 'r', at: 0.7, service: 'any', conn: T(spec(p, 'G 3/4"').id, 'f') },
    ],
    through: (_p, on) => [['in', on ? 'out1' : 'out2']], params: [threadParam('G 3/4"')], switchable: 'valve', part: (p) => `3-way diverter valve ${str(p, 'thread', 'G 3/4"')}`,
  },
  // ---- collectors
  {
    id: 'manifold', name: 'Manifold (collector)', description: 'One feed, several outlets at the usual 50 mm spacing: one pipe to each fixture or group.', group: 'Collectors', glyph: 'manifold',
    size: (p) => ({ w: 110, h: 50 * Math.round(num(p, 'outlets', 4)) + 20 }),
    ports: (p) => {
      const n = Math.round(num(p, 'outlets', 4));
      const h = 50 * n + 20;
      return [
        { id: 'in', label: 'In', side: 'l', at: 0.5, service: 'any', conn: T(str(p, 'inThread', 'G 1"'), 'f') },
        ...Array.from({ length: n }, (_, i) => ({ id: `o${i + 1}`, label: `${i + 1}`, side: 'r' as const, at: (35 + 50 * i) / h, service: 'any' as const, conn: T(str(p, 'thread', 'G 3/4"'), 'm') })),
      ];
    },
    // an outlet with a closed valve passes no water
    through: (p) => {
      const closed = closedOutlets(p);
      return Array.from({ length: Math.round(num(p, 'outlets', 4)) }, (_, i) => i + 1).filter((n) => !closed.has(n)).map((n) => ['in', `o${n}`] as [string, string]);
    },
    params: [
      numberParam('outlets', 'Outlets', 4, 2, 12, 1),
      select('thread', 'Outlet thread (3/4" is the euro-cone)', ['G 1/2"', 'G 3/4"', 'G 1"'], 'G 3/4"'),
      select('inThread', 'Inlet thread', ['G 3/4"', 'G 1"', 'G 1 1/4"'], 'G 1"'),
      select('valves', 'Valves on the outlets', ['None', 'Manual valves', 'Electric valves'], 'None'),
      { key: 'closed', label: 'Closed outlets (numbers, e.g. 2, 3)', type: 'text', default: '', show: "valves != 'None'" },
      select('volts', 'Electric valve supply', [24, 230], 24, 'V'),
      { key: 'powerPanel', label: 'Electrical panel', type: 'text', default: '' },
      { key: 'flow', label: 'Flow meters on the outlets', type: 'boolean', default: false },
    ],
    part: (p) => `Manifold ${Math.round(num(p, 'outlets', 4))} outlets${str(p, 'valves', 'None') === 'None' ? '' : `, ${str(p, 'valves', 'None').toLowerCase()}`}`,
  },
  {
    id: 'header', name: 'Waste header', description: 'Gathers several drains into one.', group: 'Collectors', glyph: 'header',
    size: (p) => ({ w: 110, h: Math.round(num(p, 'inlets', 3)) * Math.max(50, rnd(num(p, 'dn', 50) * 1.2)) + 20 }),
    ports: (p) => {
      const n = Math.round(num(p, 'inlets', 3));
      const pitch = Math.max(50, rnd(num(p, 'dn', 50) * 1.2));
      const h = n * pitch + 20;
      return [
        ...Array.from({ length: n }, (_, i) => ({ id: `i${i + 1}`, label: `${i + 1}`, side: 'l' as const, at: (10 + pitch / 2 + pitch * i) / h, service: 'waste' as const, conn: sock(p, 50) })),
        { id: 'out', label: 'Out', side: 'r', at: 0.5, service: 'waste', conn: { t: 'socket', dn: Math.min(315, num(p, 'dn', 50) >= 110 ? 160 : 110) } },
      ];
    },
    through: (p) => Array.from({ length: Math.round(num(p, 'inlets', 3)) }, (_, i) => [`i${i + 1}`, 'out'] as [string, string]),
    params: [numberParam('inlets', 'Inlets', 3, 2, 8, 1), dnParam(50, 'Inlet drain pipe')], part: (p) => `Waste header ${Math.round(num(p, 'inlets', 3))} inlets`,
  },
  // ---- brass connectors
  {
    id: 'nipple', name: 'Brass nipple', description: 'A threaded brass pipe, male at both ends, in the usual lengths: it joins two female ports rigidly with a fixed distance between the devices.', group: 'Brass connectors', glyph: 'nipple',
    size: (p) => ({ w: Math.max(6, rnd(num(p, 'length', 50) - 2 * spec(p, 'G 3/4"').engage)), h: spec(p, 'G 3/4"').hex }),
    ports: (p) => inline(T(spec(p, 'G 3/4"').id, 'm'), T(spec(p, 'G 3/4"').id, 'm')),
    through: pair(), params: [threadParam('G 3/4"'), select('length', 'Length (overall)', NIPPLE_LENGTHS, 50, 'mm')], part: (p) => `Brass nipple ${str(p, 'thread', 'G 3/4"')} x ${num(p, 'length', 50)} mm`,
  },
  {
    id: 'coupling', name: 'Brass coupling (socket)', description: 'Female at both ends: joins two male ends (nipples) rigidly.', group: 'Brass connectors', glyph: 'coupling',
    size: (p) => ({ w: rnd(2 * spec(p, 'G 3/4"').engage), h: spec(p, 'G 3/4"').hex }),
    ports: (p) => inline(T(spec(p, 'G 3/4"').id, 'f'), T(spec(p, 'G 3/4"').id, 'f')),
    through: pair(), params: [threadParam('G 3/4"')], part: (p) => `Brass coupling ${str(p, 'thread', 'G 3/4"')}`,
  },
  {
    id: 'bushing', name: 'Reducing bush', description: 'Male on the large thread, female on the small one: goes from one thread size to the next.', group: 'Brass connectors', glyph: 'bushing',
    size: (p) => ({ w: rnd(spec(p, 'G 1"').engage + 8), h: spec(p, 'G 1"').hex }),
    ports: (p) => inline(T(spec(p, 'G 1"').id, 'm'), T(str(p, 'to', 'G 3/4"'), 'f')),
    through: pair(), params: [threadParam('G 1"'), select('to', 'Small side', THREAD_IDS, 'G 3/4"')], part: (p) => `Reducing bush ${str(p, 'thread', 'G 1"')} to ${str(p, 'to', 'G 3/4"')}`,
  },
  {
    id: 'reducer', name: 'Reducing socket', description: 'Female on both sides, from one thread size to another.', group: 'Brass connectors', glyph: 'reducer',
    size: (p) => ({ w: rnd(spec(p, 'G 1"').engage * 2 + 6), h: spec(p, 'G 1"').hex }),
    ports: (p) => inline(T(spec(p, 'G 1"').id, 'f'), T(str(p, 'to', 'G 3/4"'), 'f')),
    through: pair(), params: [threadParam('G 1"'), select('to', 'Small side', THREAD_IDS, 'G 3/4"')], part: (p) => `Reducing socket ${str(p, 'thread', 'G 1"')} to ${str(p, 'to', 'G 3/4"')}`,
  },
  {
    id: 'adapter', name: 'Press adapter (brass to pipe)', description: 'Press end for a PEX, copper or stainless pipe at one side, a brass thread at the other: it connects a threaded device to the pipes that come from the floor plan.', group: 'Brass connectors', glyph: 'adapter',
    size: (p) => ({ w: rnd(36 + spec(p, 'G 3/4"').engage), h: Math.max(spec(p, 'G 3/4"').hex, rnd(num(p, 'dn', 20) + 8)) }),
    ports: (p) => inline(pressConn(p), T(spec(p, 'G 3/4"').id, str(p, 'gender', 'male') === 'male' ? 'm' : 'f')),
    through: pair(),
    params: [
      select('mat', 'Pipe', ['PEX / multilayer', 'Copper', 'Stainless steel'], 'PEX / multilayer'),
      select('dn', 'Pipe outer diameter', [15, 16, 18, 20, 22, 25, 28, 32, 35, 42, 54], 20, 'mm'),
      threadParam('G 3/4"'),
      select('gender', 'Thread', ['male', 'female'], 'male'),
    ],
    part: (p) => `Press adapter ${str(p, 'mat', 'PEX / multilayer')} Ø${pressConn(p).t === 'press' ? (pressConn(p) as { dn: number }).dn : ''} to ${str(p, 'thread', 'G 3/4"')} ${str(p, 'gender', 'male')}`,
  },
  {
    id: 'union', name: 'Union', description: 'Brass union: two threaded ends that can be opened to take a device out.', group: 'Brass connectors', glyph: 'union',
    size: (p) => ({ w: rnd(spec(p, 'G 3/4"').hex * 1.9), h: rnd(spec(p, 'G 3/4"').hex * 1.2) }),
    ports: (p) => inline(T(spec(p, 'G 3/4"').id, 'f'), T(spec(p, 'G 3/4"').id, 'f')),
    through: pair(), params: [threadParam('G 3/4"')], part: (p) => `Brass union ${str(p, 'thread', 'G 3/4"')}`,
  },
  {
    id: 'cap', name: 'End cap / plug', description: 'Closes a threaded port: a cap on a male thread, a plug in a female one.', group: 'Brass connectors', glyph: 'cap',
    size: (p) => ({ w: rnd(spec(p, 'G 3/4"').engage + 6), h: spec(p, 'G 3/4"').hex }),
    ports: (p) => [{ id: 'a', label: 'A', side: 'l', at: 0.5, service: 'any', conn: T(spec(p, 'G 3/4"').id, str(p, 'gender', 'female') === 'female' ? 'f' : 'm') }],
    through: () => [], params: [threadParam('G 3/4"'), select('gender', 'Fits on', ['female', 'male'], 'female')], part: (p) => `${str(p, 'gender', 'female') === 'female' ? 'Cap' : 'Plug'} ${str(p, 'thread', 'G 3/4"')}`,
  },
  // ---- bends and fittings (brass, female threads)
  {
    id: 'bend', name: 'Bend', description: 'A brass elbow: 90°, 60°, 45°, 30°, 22.5° or 15°.', group: 'Bends and fittings', glyph: 'bend',
    size: (p) => (num(p, 'angle', 90) >= 90 ? { w: rnd(spec(p, 'G 3/4"').hex * 1.7), h: rnd(spec(p, 'G 3/4"').hex * 1.7) } : { w: rnd(spec(p, 'G 3/4"').hex * 2.2), h: rnd(spec(p, 'G 3/4"').hex * 1.4) }),
    ports: (p) => [
      { id: 'a', label: 'A', side: 'l', at: 0.5, service: 'any', conn: T(spec(p, 'G 3/4"').id, 'f') },
      { id: 'b', label: 'B', side: num(p, 'angle', 90) >= 90 ? 'b' : 'r', at: 0.5, service: 'any', conn: T(spec(p, 'G 3/4"').id, 'f') },
    ],
    through: pair(), params: [threadParam('G 3/4"'), select('angle', 'Angle', [90, 60, 45, 30, 22.5, 15], 90, '°')], part: (p) => `Bend ${num(p, 'angle', 90)}° ${str(p, 'thread', 'G 3/4"')}`,
  },
  {
    id: 'tee', name: 'Tee', description: 'A brass tee: a branch at 90°.', group: 'Bends and fittings', glyph: 'tee',
    size: (p) => ({ w: rnd(spec(p, 'G 3/4"').hex * 2.3), h: rnd(spec(p, 'G 3/4"').hex * 1.7) }),
    ports: (p) => [
      { id: 'a', label: 'A', side: 'l', at: 0.5 - 0.5 * 0.0, service: 'any', conn: T(spec(p, 'G 3/4"').id, 'f') },
      { id: 'b', label: 'B', side: 'r', at: 0.5, service: 'any', conn: T(spec(p, 'G 3/4"').id, 'f') },
      { id: 'c', label: 'C', side: 'b', at: 0.5, service: 'any', conn: T(str(p, 'branch', str(p, 'thread', 'G 3/4"')), 'f') },
    ],
    through: () => [['a', 'b'], ['a', 'c'], ['b', 'c']], params: [threadParam('G 3/4"'), select('branch', 'Branch thread', THREAD_IDS, 'G 3/4"')], part: (p) => `Tee ${str(p, 'thread', 'G 3/4"')}`,
  },
  {
    id: 'wye', name: 'Wye (45° branch)', description: 'A branch at 45° for a drain.', group: 'Bends and fittings', glyph: 'wye',
    size: (p) => ({ w: rnd(num(p, 'dn', 50) * 2.4 + 40), h: rnd(num(p, 'dn', 50) * 1.6 + 30) }),
    ports: (p) => [
      { id: 'a', label: 'A', side: 'l', at: 0.5, service: 'waste', conn: sock(p, 50) },
      { id: 'b', label: 'B', side: 'r', at: 0.5, service: 'waste', conn: sock(p, 50) },
      { id: 'c', label: 'C', side: 'b', at: 0.8, service: 'waste', conn: sock(p, 50) },
    ],
    through: () => [['a', 'b'], ['a', 'c'], ['b', 'c']], params: [dnParam(50)], part: (p) => `Wye 45° Ø${num(p, 'dn', 50)}`,
  },
  {
    id: 'cross', name: 'Cross', description: 'Four ways.', group: 'Bends and fittings', glyph: 'cross',
    size: (p) => ({ w: rnd(spec(p, 'G 3/4"').hex * 2.3), h: rnd(spec(p, 'G 3/4"').hex * 2.3) }),
    ports: (p) => (['a', 'b', 'c', 'd'] as const).map((id, i) => ({ id, label: id.toUpperCase(), side: (['l', 'r', 'b', 't'] as const)[i], at: 0.5, service: 'any' as const, conn: T(spec(p, 'G 3/4"').id, 'f') })),
    through: () => [['a', 'b'], ['a', 'c'], ['a', 'd'], ['b', 'c'], ['b', 'd'], ['c', 'd']], params: [threadParam('G 3/4"')], part: (p) => `Cross ${str(p, 'thread', 'G 3/4"')}`,
  },
  // ---- filters and treatment
  {
    id: 'filter-sediment', name: 'Sediment filter', description: 'A cartridge that keeps sand and rust out; the bowl can be unscrewed.', group: 'Filters and treatment', glyph: 'filter',
    size: (p) => HOUSING[str(p, 'housing', '10"')] ?? HOUSING['10"'], ports: (p) => housingPorts(p), through: pair(), params: [select('micron', 'Rating', [5, 20, 50, 100], 20, 'µm'), select('housing', 'Housing', Object.keys(HOUSING), '10"'), threadParam('G 3/4"')], part: (p) => `Sediment filter ${str(p, 'housing', '10"')}`,
  },
  {
    id: 'filter-carbon', name: 'Carbon filter', description: 'Takes out chlorine, taste and smell.', group: 'Filters and treatment', glyph: 'filter',
    size: (p) => HOUSING[str(p, 'housing', '10"')] ?? HOUSING['10"'], ports: (p) => housingPorts(p), through: pair(), params: [select('housing', 'Housing', Object.keys(HOUSING), '10"'), threadParam('G 3/4"')], part: (p) => `Carbon filter ${str(p, 'housing', '10"')}`,
  },
  {
    id: 'filter-backwash', name: 'Self-cleaning filter', description: 'A filter that flushes itself clean (backwash).', group: 'Filters and treatment', glyph: 'filter',
    size: () => ({ w: 150, h: 330 }), ports: (p) => housingPorts(p, 'G 1"'), through: pair(), params: [select('micron', 'Rating', [50, 90, 100, 200], 90, 'µm'), threadParam('G 1"')], part: named('Self-cleaning filter'),
  },
  {
    id: 'strainer', name: 'Y-strainer', description: 'A coarse mesh strainer in line.', group: 'Filters and treatment', glyph: 'strainer',
    size: (p) => ({ w: rnd(spec(p, 'G 3/4"').valve * 1.1), h: rnd(spec(p, 'G 3/4"').hex * 2.6) }), ports: (p) => inline(T(spec(p, 'G 3/4"').id, 'f'), T(spec(p, 'G 3/4"').id, 'f')), through: pair(), params: [threadParam('G 3/4"'), select('mesh', 'Mesh', [200, 400, 800], 400, 'µm')], part: (p) => `Y-strainer ${str(p, 'thread', 'G 3/4"')}`,
  },
  {
    id: 'uv', name: 'UV steriliser', description: 'Ultraviolet disinfection; needs power.', group: 'Filters and treatment', glyph: 'uv',
    size: () => ({ w: 360, h: 100 }), ports: (p) => inline(T(spec(p, 'G 3/4"').id, 'f'), T(spec(p, 'G 3/4"').id, 'f')), through: pair(), params: [threadParam('G 3/4"'), ...power(30, 230)], power: { watts: 30, volts: 230 }, switchable: 'power', part: named('UV steriliser'),
  },
  {
    id: 'softener', hidden: true, name: 'Water softener', description: 'Ion exchange softener with a salt tank; the regeneration brine goes to the drain.', group: 'Filters and treatment', glyph: 'softener',
    size: (p) => ({ w: 280, h: 480 + rnd(num(p, 'litres', 25) * 4) }),
    ports: (p) => [
      { id: 'in', label: 'In', side: 'l', at: 0.12, service: 'cold', conn: T(spec(p, 'G 1"').id, 'f') },
      { id: 'out', label: 'Out', side: 'r', at: 0.12, service: 'cold', conn: T(spec(p, 'G 1"').id, 'f') },
      { id: 'drain', label: 'Drain', side: 'b', at: 0.5, service: 'waste', conn: { t: 'socket', dn: 32 } },
    ],
    through: () => [['in', 'out']], params: [numberParam('litres', 'Resin', 25, 8, 200, 1, 'L'), threadParam('G 1"'), ...power(8, 230)], power: { watts: 8, volts: 230 }, switchable: 'power', part: (p) => `Water softener ${num(p, 'litres', 25)} L`,
  },
  {
    id: 'descaler', name: 'Electromagnetic descaler', description: 'Clips on the pipe and keeps lime from sticking; it needs power but touches no water.', group: 'Filters and treatment', glyph: 'descaler',
    size: () => ({ w: 150, h: 80 }), ports: () => inline({ t: 'any' }, { t: 'any' }), through: pair(), params: power(10, 230), power: { watts: 10, volts: 230 }, switchable: 'power', part: named('Electromagnetic descaler'),
  },
  {
    id: 'dosing', name: 'Dosing unit', description: 'Adds polyphosphate or another additive.', group: 'Filters and treatment', glyph: 'dosing',
    size: () => ({ w: 180, h: 230 }), ports: (p) => inline(T(spec(p, 'G 1/2"').id, 'f'), T(spec(p, 'G 1/2"').id, 'f'), 'any', 0.2), through: pair(), params: [threadParam('G 1/2"'), select('additive', 'Additive', ['Polyphosphate', 'Silicate', 'Chlorine', 'Other'], 'Polyphosphate')], part: named('Dosing unit'),
  },
  // ---- meters and sensors
  ...(['cold', 'hot'] as const).map((svc) => ({
    id: `meter-${svc}`, name: `Water meter (${svc})`, description: `Counts the ${svc} water that passes: the threaded ends are male, the length follows the size.`, group: 'Meters and sensors' as const, glyph: 'meter' as const,
    size: (p: Record<string, ParamValue>) => ({ w: meterSpec(p).len, h: 140 }), ports: (p: Record<string, ParamValue>) => inline(T(meterSpec(p).thread, 'm'), T(meterSpec(p).thread, 'm')), through: pair(),
    params: [select('class', 'Class', ['R160', 'R250', 'R315'], 'R160'), select('nominal', 'Qn', [1.5, 2.5, 3.5, 6, 10, 15], 2.5, 'm³/h')], meter: svc, part: (p: Record<string, ParamValue>) => `${svc === 'cold' ? 'Cold' : 'Hot'} water meter Qn ${num(p, 'nominal', 2.5)}`,
  })),
  {
    id: 'meter-waste', name: 'Waste flow meter', description: 'Measures what runs out (an ultrasonic clamp-on or an open-channel meter).', group: 'Meters and sensors', glyph: 'meter',
    size: () => ({ w: 220, h: 130 }), ports: () => inline({ t: 'any' }, { t: 'any' }, 'waste'), through: pair(), params: [select('principle', 'Principle', ['Ultrasonic clamp-on', 'Electromagnetic', 'Open channel'], 'Ultrasonic clamp-on'), ...power(5, 24)], meter: 'waste', power: { watts: 5, volts: 24 }, switchable: 'power', part: named('Waste flow meter'),
  },
  {
    id: 'flow-sensor', name: 'Flow sensor (electronic)', description: 'Pulse flow meter that reports to a controller.', group: 'Meters and sensors', glyph: 'sensor',
    size: () => ({ w: 90, h: 80 }), ports: (p) => inline(T(spec(p, 'G 1/2"').id, 'm'), T(spec(p, 'G 1/2"').id, 'm')), through: pair(), params: [threadParam('G 1/2"'), select('output', 'Output', ['Pulse', '4-20 mA', 'M-Bus', 'Modbus'], 'Pulse'), ...power(2, 24)], meter: 'cold', power: { watts: 2, volts: 24 }, switchable: 'power', part: named('Electronic flow meter'),
  },
  {
    id: 'gauge', name: 'Pressure gauge', description: 'A manometer on a stub (G 1/4" male).', group: 'Meters and sensors', glyph: 'gauge',
    size: () => ({ w: 63, h: 90 }), ports: () => [{ id: 'a', label: 'A', side: 'b', at: 0.5, service: 'any', conn: T('G 1/4"', 'm') }], through: () => [], params: [numberParam('range', 'Range', 10, 4, 25, 1, 'bar')], part: (p) => `Pressure gauge 0-${num(p, 'range', 10)} bar`,
  },
  // ---- heating and pumps
  {
    id: 'heater', hidden: true, name: 'Water heater', description: 'Heats the cold water that comes in and gives it out hot (male G 3/4" nipples).', group: 'Heating and pumps', glyph: 'heater',
    size: (p) => {
      const dia = Math.min(600, Math.max(300, rnd(Math.sqrt(num(p, 'litres', 80)) * 50)));
      return { w: dia, h: rnd((num(p, 'litres', 80) * 1e6) / (Math.PI * (dia / 2) ** 2)) + 160 };
    },
    ports: () => [{ id: 'cold', label: 'Cold in', side: 'l', at: 0.93, service: 'cold', conn: T('G 3/4"', 'm') }, { id: 'hot', label: 'Hot out', side: 'r', at: 0.93, service: 'hot', conn: T('G 3/4"', 'm') }],
    through: (_p, on) => (on ? [['cold', 'hot']] : []), params: [numberParam('litres', 'Volume', 80, 5, 1000, 1, 'L'), select('energy', 'Heated by', ['Electric', 'Heat pump', 'Gas', 'Heat exchanger'], 'Electric'), ...power(2000, 230)], power: { watts: 2000, volts: 230 }, switchable: 'power', part: (p) => `Water heater ${num(p, 'litres', 80)} L`,
  },
  {
    id: 'pump-booster', name: 'Booster pump', description: 'Raises the pressure.', group: 'Heating and pumps', glyph: 'pump',
    size: () => ({ w: 260, h: 230 }), ports: (p) => inline(T(spec(p, 'G 1 1/4"').id, 'm'), T(spec(p, 'G 1 1/4"').id, 'm'), 'any', 0.7), through: pair(), params: [threadParam('G 1 1/4"'), ...power(750, 230)], power: { watts: 750, volts: 230 }, switchable: 'power', part: named('Booster pump'),
  },
  {
    id: 'pump-circ', name: 'Circulation pump', description: 'Keeps the hot water moving round the loop; 130 mm between the threaded ends.', group: 'Heating and pumps', glyph: 'pump',
    size: () => ({ w: 130, h: 140 }), ports: (p) => inline(T(spec(p, 'G 1 1/2"').id, 'm'), T(spec(p, 'G 1 1/2"').id, 'm'), 'any', 0.62), through: pair(), params: [threadParam('G 1 1/2"'), ...power(40, 230)], power: { watts: 40, volts: 230 }, switchable: 'power', part: named('Circulation pump'),
  },
  {
    id: 'vessel', name: 'Expansion vessel', description: 'Takes up the expansion of heated water (male G 3/4" connection at the bottom).', group: 'Heating and pumps', glyph: 'vessel',
    size: (p) => {
      const dia = Math.min(600, Math.max(100, rnd(270 * Math.cbrt(num(p, 'litres', 18) / 18))));
      return { w: dia, h: rnd(dia * 1.3) };
    },
    ports: () => [{ id: 'a', label: 'A', side: 'b', at: 0.5, service: 'any', conn: T('G 3/4"', 'm') }], through: () => [], params: [numberParam('litres', 'Volume', 18, 2, 500, 1, 'L')], part: (p) => `Expansion vessel ${num(p, 'litres', 18)} L`,
  },
  {
    id: 'tank', hidden: true, name: 'Storage tank', description: 'A buffer tank with an inlet and an outlet.', group: 'Heating and pumps', glyph: 'tank',
    size: (p) => {
      const dia = rnd(Math.cbrt((2 * num(p, 'litres', 500) * 1e6) / Math.PI));
      return { w: dia, h: dia * 2 };
    },
    ports: (p) => inline(T(spec(p, 'G 1 1/4"').id, 'f'), T(spec(p, 'G 1 1/4"').id, 'f'), 'any', 0.9).map((q, i) => (i === 0 ? { ...q, at: 0.85 } : { ...q, at: 0.15 })), through: pair(), params: [threadParam('G 1 1/4"'), numberParam('litres', 'Volume', 500, 50, 10000, 10, 'L')], part: (p) => `Storage tank ${num(p, 'litres', 500)} L`,
  },
  // ---- waste (sockets)
  {
    id: 'trap', name: 'Trap (siphon)', description: 'A water seal that keeps sewer gas out.', group: 'Waste', glyph: 'trap',
    size: (p) => ({ w: rnd(num(p, 'dn', 50) * 3 + 30), h: rnd(num(p, 'dn', 50) * 2.6 + 30) }), ports: (p) => inline(sock(p, 50), sock(p, 50), 'waste', 0.3), through: pair(), params: [dnParam(50)], part: (p) => `Trap Ø${num(p, 'dn', 50)}`,
  },
  {
    id: 'cleanout', name: 'Clean-out (inspection)', description: 'An access point to clear a blockage.', group: 'Waste', glyph: 'cleanout',
    size: (p) => ({ w: rnd(num(p, 'dn', 110) * 2.2 + 30), h: rnd(num(p, 'dn', 110) * 1.5 + 30) }), ports: (p) => inline(sock(p, 110), sock(p, 110), 'waste'), through: pair(), params: [dnParam(110)], part: (p) => `Clean-out Ø${num(p, 'dn', 110)}`,
  },
  {
    id: 'backwater', name: 'Backwater valve', description: 'Stops the sewer flowing back into the house.', group: 'Waste', glyph: 'backwater',
    size: (p) => ({ w: rnd(num(p, 'dn', 110) * 2.6 + 40), h: rnd(num(p, 'dn', 110) * 1.6 + 40) }), ports: (p) => inline(sock(p, 110), sock(p, 110), 'waste'), through: pair(), params: [dnParam(110)], part: (p) => `Backwater valve Ø${num(p, 'dn', 110)}`,
  },
  {
    id: 'grease', hidden: true, name: 'Grease separator', description: 'Keeps fat out of the drain.', group: 'Waste', glyph: 'grease',
    size: (p) => ({ w: 500, h: 300 + rnd(num(p, 'litres', 40) * 2) }), ports: (p) => inline(sock(p, 110), sock(p, 110), 'waste', 0.3), through: pair(), params: [dnParam(110), numberParam('litres', 'Volume', 40, 10, 2000, 1, 'L')], part: (p) => `Grease separator ${num(p, 'litres', 40)} L`,
  },
  {
    id: 'lift-pump', hidden: true, name: 'Sewage lift pump', description: 'Pumps waste up to the drain when it lies lower.', group: 'Waste', glyph: 'pump',
    size: () => ({ w: 380, h: 420 }), ports: (p) => [{ id: 'a', label: 'In', side: 'l', at: 0.8, service: 'waste', conn: sock(p, 110) }, { id: 'b', label: 'Out', side: 'r', at: 0.2, service: 'waste', conn: sock(p, 50) }], through: pair(), params: [dnParam(110, 'Inlet'), ...power(400, 230)], power: { watts: 400, volts: 230 }, switchable: 'power', part: named('Sewage lift pump'),
  },
  // ---- made from the floor plan
  {
    id: 'pipe-end', name: 'Pipe from the plan', description: 'Where a pipe of the floor plan arrives at this panel.', group: 'Linked', glyph: 'pipeend', hidden: true, size: () => ({ w: 170, h: 30 }),
    ports: () => [{ id: 'p', label: '', side: 'r', at: 0.5, service: 'any', conn: { t: 'any' } }], through: () => [], params: [{ key: 'out', label: 'Waste leaves the panel here (to the waste exit or to other pipes)', type: 'boolean', default: false }, { key: 'src', label: 'Hot water comes in here (from a water heater on the floor plan)', type: 'boolean', default: false }], part: named('Pipe connection'),
  },
];

/** The press end of an adapter: the family and size, with the size moved to one that exists for the family. */
function pressConn(p: Record<string, ParamValue>): Conn {
  const mat = str(p, 'mat', 'PEX / multilayer');
  const fam: PressFamily = mat.startsWith('Copper') ? 'copper' : mat.startsWith('Stainless') ? 'stainless' : 'pex';
  const want = num(p, 'dn', 20);
  const dn = PRESS_SIZES[fam].reduce((b, s) => (Math.abs(s - want) < Math.abs(b - want) ? s : b), PRESS_SIZES[fam][0]);
  return { t: 'press', fam, dn };
}

/** A water meter: the thread and length of a nominal flow. */
function meterSpec(p: Record<string, ParamValue>): { thread: string; len: number } {
  const qn = num(p, 'nominal', 2.5);
  if (qn <= 1.5) return { thread: 'G 3/4"', len: 110 };
  if (qn <= 2.5) return { thread: 'G 1"', len: 130 };
  if (qn <= 3.5) return { thread: 'G 1 1/4"', len: 260 };
  if (qn <= 6) return { thread: 'G 1 1/2"', len: 260 };
  return { thread: 'G 2"', len: 300 };
}

/** A filter housing: the head with the ports at the top, the bowl hanging below. */
function housingPorts(p: Record<string, ParamValue>, def = 'G 3/4"'): PortDef[] {
  const t = spec(p, def).id;
  const h = (HOUSING[str(p, 'housing', '10"')] ?? { h: 330 }).h;
  const at = Math.min(0.2, 40 / h + 0.02);
  return inline(T(t, 'f'), T(t, 'f'), 'any', at);
}

export const plumbDef = (kind: string): PlumbDeviceDef | undefined => PLUMB_DEVICES.find((d) => d.id === kind);
export const paletteDevices = (): PlumbDeviceDef[] => PLUMB_DEVICES.filter((d) => !d.hidden);

export const defaultDeviceParams = (def: PlumbDeviceDef): Record<string, ParamValue> => Object.fromEntries(def.params.map((p) => [p.key, p.default]));

export function createDevice(kind: string, x: number, y: number, init: Partial<PlumbDevice> = {}): PlumbDevice {
  const def = plumbDef(kind);
  if (!def) throw new Error(`Unknown plumbing device "${kind}"`);
  return { id: plumbUid('d'), kind, x: Math.round(x), y: Math.round(y), params: defaultDeviceParams(def), on: def.switchable === 'valve' || def.switchable === 'power' ? true : true, label: '', ...init };
}

export const deviceSize = (d: Pick<PlumbDevice, 'kind' | 'params' | 'rot'>): { w: number; h: number } => {
  const def = plumbDef(d.kind);
  const s = def ? def.size(d.params) : { w: 60, h: 40 };
  return d.rot === 90 || d.rot === 270 ? { w: s.h, h: s.w } : s;
};
export const devicePorts = (d: Pick<PlumbDevice, 'kind' | 'params'>): PortDef[] => plumbDef(d.kind)?.ports(d.params) ?? [];

const SIDE_DIR: Record<PortSide, Vec> = { l: { x: -1, y: 0 }, r: { x: 1, y: 0 }, t: { x: 0, y: -1 }, b: { x: 0, y: 1 } };
const SIDES: PortSide[] = ['t', 'r', 'b', 'l'];
const turn = (side: PortSide, rot: number): PortSide => SIDES[(SIDES.indexOf(side) + rot / 90) % 4];

/** Where a port is (panel coordinates) and the way a pipe leaves it. */
export function portGeometry(d: PlumbDevice, portId: string): { at: Vec; dir: Vec; side: PortSide } | null {
  const def = plumbDef(d.kind);
  const port = def?.ports(d.params).find((p) => p.id === portId);
  if (!def || !port) return null;
  const base = def.size(d.params);
  const rot = d.rot ?? 0;
  const side = turn(port.side, rot);
  // the box after turning, with the origin at the top left
  const w = rot === 90 || rot === 270 ? base.h : base.w;
  const h = rot === 90 || rot === 270 ? base.w : base.h;
  // the position along the side turns with it: going clockwise, 'at' keeps its direction along the new side for r and b, reverses for others
  let at = port.at;
  if (rot === 90) at = port.side === 'l' || port.side === 'r' ? 1 - port.at : port.at;
  else if (rot === 180) at = 1 - port.at;
  else if (rot === 270) at = port.side === 'l' || port.side === 'r' ? port.at : 1 - port.at;
  const local = side === 'l' ? { x: 0, y: at * h } : side === 'r' ? { x: w, y: at * h } : side === 't' ? { x: at * w, y: 0 } : { x: at * w, y: h };
  return { at: { x: d.x + local.x, y: d.y + local.y }, dir: SIDE_DIR[side], side };
}

/** The ports joined inside a device right now. */
export function devicePassages(d: PlumbDevice): [string, string][] {
  const def = plumbDef(d.kind);
  if (!def) return [];
  let on = d.on;
  // an electric valve normally open is open without power: the switch says whether it has power
  if (def.electric && d.params.normal === 'open') on = !d.on;
  // a heater that is switched off gives no hot water
  if (def.id === 'heater') on = d.on;
  return def.through(d.params, def.switchable === 'valve' || def.electric || def.id === 'heater' ? on : true);
}

/** Does the device stand between the supply and a user: does it need power at all (an electric valve, a pump, a softener ...)? */
/** A manifold with electric valves on its outlets draws about 2.5 W for each (thermal actuators). */
const electricManifold = (d: Pick<PlumbDevice, 'kind' | 'params'>) => d.kind === 'manifold' && str(d.params, 'valves', 'None') === 'Electric valves';
export const isPowered = (d: Pick<PlumbDevice, 'kind' | 'params'>): boolean => !!plumbDef(d.kind)?.power || electricManifold(d);
export const deviceWatts = (d: Pick<PlumbDevice, 'kind' | 'params'>): number => (electricManifold(d) ? Math.round(num(d.params, 'outlets', 4) * 2.5) : num(d.params, 'watts', plumbDef(d.kind)?.power?.watts ?? 0));
export const deviceVolts = (d: Pick<PlumbDevice, 'kind' | 'params'>): number => num(d.params, 'volts', plumbDef(d.kind)?.power?.volts ?? 230);

export const deviceTitle = (d: PlumbDevice): string => d.label || plumbDef(d.kind)?.name || d.kind;
export const strParam = str;

// ---------------------------------------------------------------- panels

/** Boards as they are built: width x height x depth, mm. */
export const PANEL_SIZES: { label: string; w: number; h: number; d: number }[] = [
  { label: 'Small (600 x 800 x 150)', w: 600, h: 800, d: 150 },
  { label: 'Medium (800 x 1000 x 200)', w: 800, h: 1000, d: 200 },
  { label: 'Large (1000 x 1400 x 250)', w: 1000, h: 1400, d: 250 },
  { label: 'Plant room wall (1500 x 1800 x 300)', w: 1500, h: 1800, d: 300 },
];
export const DEFAULT_PANEL_SIZE = { w: 800, h: 1000, d: 200 };
export const panelSize = (p: Pick<PlumbPanel, 'size'>) => p.size ?? DEFAULT_PANEL_SIZE;
/** The height of the pipe axis above the board, mm: every device is built so its connections lie on this line, so parts meet and pipes run straight. */
export const AXIS_Z = 60;

export function createPlumbPanel(name = 'Plumbing panel', init: Partial<PlumbPanel> = {}): PlumbPanel {
  return { id: plumbUid('wp'), name, code: '', floor: 'Ground floor', room: '', devices: [], pipes: [], notes: '', size: { ...DEFAULT_PANEL_SIZE }, ...init };
}

export const portKey = (r: PlumbPortRef) => `${r.device}:${r.port}`;
/** Is a port already used by a pipe? */
export const portUsed = (panel: PlumbPanel, device: string, port: string) => panel.pipes.some((p) => (p.from.device === device && p.from.port === port) || (p.to.device === device && p.to.port === port));

/** The service a port carries: its own, or that of the pipe on it. */
export function portService(_panel: PlumbPanel, device: PlumbDevice, portId: string): PlumbService | 'any' {
  const def = plumbDef(device.kind);
  const own = def?.ports(device.params).find((p) => p.id === portId)?.service ?? 'any';
  if (device.link) return 'any';
  return own;
}

/** Connect two ports with a pipe (the service, material and diameter follow the connected pipe or the ports). Returns a message when not allowed. */
export function connectPorts(panel: PlumbPanel, a: PlumbPortRef, b: PlumbPortRef, spec: { service: PlumbService; material: string; dn: number }, opts: { strict?: boolean } = {}): string | null {
  if (a.device === b.device && a.port === b.port) return 'Choose two different ports.';
  const da = panel.devices.find((d) => d.id === a.device);
  const db = panel.devices.find((d) => d.id === b.device);
  if (!da || !db) return 'The device is gone.';
  if (portUsed(panel, a.device, a.port) || portUsed(panel, b.device, b.port)) return 'A port takes one pipe: use a tee or a manifold to branch.';
  const sa = portService(panel, da, a.port);
  const sb = portService(panel, db, b.port);
  if (sa !== 'any' && sa !== spec.service && !(sa === 'hot' && spec.service === 'cold')) return `That port carries ${sa} water, not ${spec.service}.`;
  if (sb !== 'any' && sb !== spec.service && !(sb === 'hot' && spec.service === 'cold')) return `That port carries ${sb} water, not ${spec.service}.`;
  if (opts.strict) {
    // a pipe goes on a press end (or a drain socket) of its size: a thread needs an adapter first
    for (const [dev, ref] of [[da, a], [db, b]] as const) {
      const why = pipeFits(devicePorts(dev).find((q) => q.id === ref.port)?.conn ?? { t: 'any' }, spec);
      if (why) return why;
    }
  }
  panel.pipes.push({ id: plumbUid('wq'), service: spec.service, material: spec.material, dn: spec.dn, from: a, to: b });
  return null;
}

export function removeDevice(panel: PlumbPanel, id: string) {
  panel.devices = panel.devices.filter((d) => d.id !== id);
  panel.pipes = panel.pipes.filter((p) => p.from.device !== id && p.to.device !== id);
}

/** After a device changed (a manifold with fewer outlets), pipes on ports that no longer exist are removed. */
export function dropDeadPipes(panel: PlumbPanel) {
  panel.pipes = panel.pipes.filter((p) => {
    const ends = [p.from, p.to].map((r) => {
      const d = panel.devices.find((x) => x.id === r.device);
      return d ? devicePorts(d).find((q) => q.id === r.port) : undefined;
    });
    if (!ends[0] || !ends[1]) return false;
    // a joint holds only while the two threads still screw together
    return !p.rigid || mates(ends[0].conn, ends[1].conn);
  });
}
