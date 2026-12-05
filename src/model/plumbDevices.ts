// The devices of a plumbing panel: valves, collectors, bends and other fittings, filters, meters, pumps ... each with its ports,
// which of its ports are joined inside, and (for the powered ones) the electrical load it puts on an electrical panel.
import { plumbUid } from './plumbing';
import type { ParamDef, ParamValue, PlumbDevice, PlumbPanel, PlumbPortRef, PlumbService, Vec } from './types';

export type PlumbGlyph =
  | 'inlet' | 'outlet' | 'ball' | 'check' | 'evalve' | 'prv' | 'mixing' | 'diverter' | 'backflow'
  | 'manifold' | 'header' | 'bend' | 'tee' | 'cross' | 'wye' | 'reducer' | 'adapter' | 'union' | 'cap'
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
}

export type DeviceGroup = 'Supply and drain' | 'Valves' | 'Collectors' | 'Bends and fittings' | 'Filters and treatment' | 'Meters and sensors' | 'Heating and pumps' | 'Waste';
export const DEVICE_GROUPS: DeviceGroup[] = ['Supply and drain', 'Valves', 'Collectors', 'Bends and fittings', 'Filters and treatment', 'Meters and sensors', 'Heating and pumps', 'Waste'];

export interface PlumbDeviceDef {
  id: string;
  name: string;
  description: string;
  group: DeviceGroup | 'Linked';
  glyph: PlumbGlyph;
  /** Size in panel units before turning. */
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
  part: string;
}

const num = (p: Record<string, ParamValue>, k: string, d: number) => (typeof p[k] === 'number' ? (p[k] as number) : d);
const str = (p: Record<string, ParamValue>, k: string, d: string) => (typeof p[k] === 'string' ? (p[k] as string) : d);
const fixed = (w: number, h: number) => () => ({ w, h });
const pair = (a = 'a', b = 'b'): ((p: Record<string, ParamValue>, on: boolean) => [string, string][]) => () => [[a, b]];
const inline = (service: PlumbService | 'any' = 'any'): PortDef[] => [
  { id: 'a', label: 'In', side: 'l', at: 0.5, service },
  { id: 'b', label: 'Out', side: 'r', at: 0.5, service },
];
const select = (key: string, label: string, options: (string | number)[], def: string | number, unit?: string): ParamDef => ({ key, label, type: 'select', options, default: def, ...(unit ? { unit } : {}) });
const numberParam = (key: string, label: string, def: number, min: number, max: number, step: number, unit?: string): ParamDef => ({ key, label, type: 'number', default: def, min, max, step, ...(unit ? { unit } : {}) });
const power = (watts: number, volts = 230): ParamDef[] => [
  select('volts', 'Supply', [12, 24, 230, 400], volts, 'V'),
  numberParam('watts', 'Power', watts, 1, 20000, 1, 'W'),
  { key: 'powerPanel', label: 'Electrical panel', type: 'text', default: '' },
];
const valveSimple = (id: string, name: string, description: string, glyph: PlumbGlyph, params: ParamDef[] = [], part = name): PlumbDeviceDef => ({
  id, name, description, group: 'Valves', glyph, size: fixed(60, 40), ports: () => inline(), through: (_p, on) => (on ? [['a', 'b']] : []), params, switchable: 'valve', part,
});
const fitting2 = (id: string, name: string, description: string, glyph: PlumbGlyph, params: ParamDef[] = [], group: PlumbDeviceDef['group'] = 'Bends and fittings', part = name): PlumbDeviceDef => ({
  id, name, description, group, glyph, size: fixed(52, 34), ports: () => inline(), through: pair(), params, part,
});
const pass = (id: string, name: string, description: string, glyph: PlumbGlyph, group: PlumbDeviceDef['group'], params: ParamDef[] = [], extra: Partial<PlumbDeviceDef> = {}): PlumbDeviceDef => ({
  id, name, description, group, glyph, size: fixed(64, 44), ports: () => inline(), through: pair(), params, part: name, ...extra,
});

export const PLUMB_DEVICES: PlumbDeviceDef[] = [
  // ---- supply and drain
  {
    id: 'inlet', name: 'Water supply', description: 'Where the water comes in: the mains, a well, a rain tank or a booster. Water flows from here when it is switched on.', group: 'Supply and drain', glyph: 'inlet',
    size: fixed(74, 46), ports: () => [{ id: 'out', label: 'Out', side: 'r', at: 0.5, service: 'cold' }], through: () => [],
    params: [select('source', 'Source', ['Mains', 'Well', 'Rain tank', 'Booster'], 'Mains'), numberParam('bar', 'Pressure', 3, 0.5, 10, 0.1, 'bar'), numberParam('dn', 'Connection (outer diameter)', 32, 12, 160, 1, 'mm')], switchable: 'valve', part: 'Water supply connection',
  },
  {
    id: 'outlet', name: 'Waste outlet', description: 'Where the waste leaves: the sewer, a septic tank or a pump pit.', group: 'Supply and drain', glyph: 'outlet',
    size: fixed(74, 46), ports: () => [{ id: 'in', label: 'In', side: 'l', at: 0.5, service: 'waste' }], through: () => [],
    params: [select('target', 'Goes to', ['Sewer', 'Septic tank', 'Pump pit', 'Soakaway'], 'Sewer'), numberParam('dn', 'Connection (outer diameter)', 110, 32, 315, 1, 'mm')], part: 'Waste connection',
  },
  {
    id: 'heatsrc', name: 'Heat source (floor heating)', description: 'Boiler, heat pump or district heat: the flow and return of the floor heating.', group: 'Supply and drain', glyph: 'heater',
    size: fixed(84, 56), ports: () => [{ id: 'flow', label: 'Flow', side: 'r', at: 0.3, service: 'heat' }, { id: 'return', label: 'Return', side: 'r', at: 0.7, service: 'heat' }], through: () => [],
    params: [numberParam('kw', 'Output', 6, 1, 60, 0.5, 'kW'), select('source', 'Source', ['Heat pump', 'Gas boiler', 'District heat', 'Electric boiler'], 'Heat pump')], part: 'Heat source',
  },
  // ---- valves
  valveSimple('ball', 'Ball valve', 'Isolation valve; click it to open or close.', 'ball', [], 'Ball valve'),
  valveSimple('check', 'Check valve', 'Lets water pass one way only (a to b).', 'check', [], 'Check valve'),
  valveSimple('backflow', 'Backflow preventer', 'Stops used water flowing back into the mains.', 'backflow', [], 'Backflow preventer'),
  valveSimple('prv', 'Pressure reducing valve', 'Brings the pressure down to the set value.', 'prv', [numberParam('bar', 'Set pressure', 3, 0.5, 8, 0.1, 'bar')], 'Pressure reducing valve'),
  {
    ...valveSimple('evalve', 'Electric valve', 'Motorised ball valve or solenoid; open while it has power. It is a load in the electrical panel.', 'evalve', [
      select('type', 'Type', ['Motorised ball valve', 'Solenoid valve'], 'Motorised ball valve'),
      select('normal', 'Without power', ['closed', 'open'], 'closed'),
      ...power(10, 24),
    ], 'Electric valve'),
    power: { watts: 10, volts: 24 }, electric: true, switchable: 'power',
  },
  {
    id: 'mixing', name: 'Thermostatic mixing valve', description: 'Mixes hot and cold water to a set temperature.', group: 'Valves', glyph: 'mixing', size: fixed(64, 56),
    ports: () => [{ id: 'hot', label: 'Hot', side: 'l', at: 0.3, service: 'hot' }, { id: 'cold', label: 'Cold', side: 'l', at: 0.7, service: 'cold' }, { id: 'out', label: 'Mixed', side: 'r', at: 0.5, service: 'hot' }],
    through: () => [['hot', 'out'], ['cold', 'out']], params: [numberParam('tempC', 'Set temperature', 40, 30, 65, 1, '°C')], part: 'Thermostatic mixing valve',
  },
  {
    id: 'diverter', name: 'Diverter valve (3-way)', description: 'Sends the water to one of two outlets.', group: 'Valves', glyph: 'diverter', size: fixed(64, 56),
    ports: () => [{ id: 'in', label: 'In', side: 'l', at: 0.5, service: 'any' }, { id: 'out1', label: 'Out 1', side: 'r', at: 0.3, service: 'any' }, { id: 'out2', label: 'Out 2', side: 'r', at: 0.7, service: 'any' }],
    through: (_p, on) => [['in', on ? 'out1' : 'out2']], params: [], switchable: 'valve', part: '3-way diverter valve',
  },
  // ---- collectors
  {
    id: 'manifold', name: 'Manifold (collector)', description: 'One feed, several outlets: one pipe to each fixture or group.', group: 'Collectors', glyph: 'manifold',
    size: (p) => ({ w: 78, h: 28 + 22 * Math.round(num(p, 'outlets', 4)) }),
    ports: (p) => [{ id: 'in', label: 'In', side: 'l', at: 0.5, service: 'any' }, ...Array.from({ length: Math.round(num(p, 'outlets', 4)) }, (_, i) => ({ id: `o${i + 1}`, label: `${i + 1}`, side: 'r' as const, at: (i + 0.5) / Math.round(num(p, 'outlets', 4)), service: 'any' as const }))],
    through: (p) => Array.from({ length: Math.round(num(p, 'outlets', 4)) }, (_, i) => ['in', `o${i + 1}`] as [string, string]),
    params: [numberParam('outlets', 'Outlets', 4, 2, 12, 1), select('thread', 'Outlet thread', ['G 3/4" eurocone', 'G 1/2"', 'G 1"'], 'G 3/4" eurocone'), { key: 'flow', label: 'Flow meters on the outlets', type: 'boolean', default: false }],
    part: 'Manifold',
  },
  {
    id: 'header', name: 'Waste header', description: 'Gathers several drains into one.', group: 'Collectors', glyph: 'header',
    size: (p) => ({ w: 78, h: 28 + 22 * Math.round(num(p, 'inlets', 3)) }),
    ports: (p) => [...Array.from({ length: Math.round(num(p, 'inlets', 3)) }, (_, i) => ({ id: `i${i + 1}`, label: `${i + 1}`, side: 'l' as const, at: (i + 0.5) / Math.round(num(p, 'inlets', 3)), service: 'waste' as const })), { id: 'out', label: 'Out', side: 'r', at: 0.5, service: 'waste' }],
    through: (p) => Array.from({ length: Math.round(num(p, 'inlets', 3)) }, (_, i) => [`i${i + 1}`, 'out'] as [string, string]),
    params: [numberParam('inlets', 'Inlets', 3, 2, 8, 1)], part: 'Waste header',
  },
  // ---- bends and fittings
  {
    id: 'bend', name: 'Bend', description: 'An elbow: 90°, 60°, 45°, 30°, 22.5° or 15°.', group: 'Bends and fittings', glyph: 'bend', size: fixed(40, 40),
    ports: (p) => [{ id: 'a', label: 'A', side: 'l', at: 0.5, service: 'any' }, { id: 'b', label: 'B', side: num(p, 'angle', 90) >= 90 ? 'b' : 'r', at: 0.5, service: 'any' }],
    through: pair(), params: [select('angle', 'Angle', [90, 60, 45, 30, 22.5, 15], 90, '°')], part: 'Bend',
  },
  {
    id: 'tee', name: 'Tee', description: 'A branch at 90°.', group: 'Bends and fittings', glyph: 'tee', size: fixed(44, 44),
    ports: () => [{ id: 'a', label: 'A', side: 'l', at: 0.5, service: 'any' }, { id: 'b', label: 'B', side: 'r', at: 0.5, service: 'any' }, { id: 'c', label: 'C', side: 'b', at: 0.5, service: 'any' }],
    through: () => [['a', 'b'], ['a', 'c'], ['b', 'c']], params: [], part: 'Tee',
  },
  {
    id: 'wye', name: 'Wye (45° branch)', description: 'A branch at 45° for a drain.', group: 'Bends and fittings', glyph: 'wye', size: fixed(52, 44),
    ports: () => [{ id: 'a', label: 'A', side: 'l', at: 0.5, service: 'waste' }, { id: 'b', label: 'B', side: 'r', at: 0.5, service: 'waste' }, { id: 'c', label: 'C', side: 'b', at: 0.8, service: 'waste' }],
    through: () => [['a', 'b'], ['a', 'c'], ['b', 'c']], params: [], part: 'Wye 45°',
  },
  {
    id: 'cross', name: 'Cross', description: 'Four ways.', group: 'Bends and fittings', glyph: 'cross', size: fixed(44, 44),
    ports: () => [{ id: 'a', label: 'A', side: 'l', at: 0.5, service: 'any' }, { id: 'b', label: 'B', side: 'r', at: 0.5, service: 'any' }, { id: 'c', label: 'C', side: 'b', at: 0.5, service: 'any' }, { id: 'd', label: 'D', side: 't', at: 0.5, service: 'any' }],
    through: () => [['a', 'b'], ['a', 'c'], ['a', 'd'], ['b', 'c'], ['b', 'd'], ['c', 'd']], params: [], part: 'Cross',
  },
  fitting2('reducer', 'Reducer', 'Goes from one diameter to another.', 'reducer', [numberParam('from', 'Large side', 25, 12, 160, 1, 'mm'), numberParam('to', 'Small side', 20, 12, 160, 1, 'mm')], 'Bends and fittings', 'Reducer'),
  fitting2('adapter', 'Adapter', 'Joins one kind of pipe to another, or a pipe to a thread (BSP).', 'adapter', [
    select('joinA', 'Side A', ['press', 'compression', 'solder', 'fusion', 'solvent', 'pushfit', 'crimp', 'threaded', 'flange', 'rubber-ring', 'electrofusion', 'clamp'], 'press'),
    select('joinB', 'Side B', ['threaded', 'press', 'compression', 'solder', 'fusion', 'solvent', 'pushfit', 'crimp', 'flange', 'rubber-ring', 'electrofusion', 'clamp'], 'threaded'),
    select('thread', 'Thread', ['G 1/2"', 'G 3/4"', 'G 1"', 'G 1 1/4"', 'G 1 1/2"', 'G 2"'], 'G 3/4"'),
    select('gender', 'Thread type', ['male', 'female'], 'male'),
  ], 'Bends and fittings', 'Adapter'),
  fitting2('union', 'Union / coupling', 'Joins two pipes; a union can be opened.', 'union', [select('type', 'Type', ['union', 'coupling'], 'union')], 'Bends and fittings', 'Union'),
  {
    id: 'cap', name: 'End cap', description: 'Closes a pipe.', group: 'Bends and fittings', glyph: 'cap', size: fixed(36, 30),
    ports: () => [{ id: 'a', label: 'A', side: 'l', at: 0.5, service: 'any' }], through: () => [], params: [], part: 'End cap',
  },
  // ---- filters and treatment
  pass('filter-sediment', 'Sediment filter', 'A cartridge that keeps sand and rust out; the bowl can be unscrewed.', 'filter', 'Filters and treatment', [select('micron', 'Rating', [5, 20, 50, 100], 20, 'µm'), select('housing', 'Housing', ['10"', '20"', 'Big Blue 20"'], '10"')], { part: 'Sediment filter' }),
  pass('filter-carbon', 'Carbon filter', 'Takes out chlorine, taste and smell.', 'filter', 'Filters and treatment', [select('housing', 'Housing', ['10"', '20"', 'Big Blue 20"'], '10"')], { part: 'Carbon filter' }),
  pass('filter-backwash', 'Self-cleaning filter', 'A filter that flushes itself clean (backwash).', 'filter', 'Filters and treatment', [select('micron', 'Rating', [50, 90, 100, 200], 90, 'µm')], { part: 'Self-cleaning filter' }),
  pass('strainer', 'Y-strainer', 'A coarse mesh strainer in line.', 'strainer', 'Filters and treatment', [select('mesh', 'Mesh', [200, 400, 800], 400, 'µm')], { part: 'Y-strainer' }),
  pass('uv', 'UV steriliser', 'Ultraviolet disinfection; needs power.', 'uv', 'Filters and treatment', power(30, 230), { power: { watts: 30, volts: 230 }, switchable: 'power', part: 'UV steriliser' }),
  {
    id: 'softener', name: 'Water softener', description: 'Ion exchange softener with a salt tank; the regeneration brine goes to the drain.', group: 'Filters and treatment', glyph: 'softener', size: fixed(84, 70),
    ports: () => [{ id: 'in', label: 'In', side: 'l', at: 0.35, service: 'cold' }, { id: 'out', label: 'Out', side: 'r', at: 0.35, service: 'cold' }, { id: 'drain', label: 'Drain', side: 'b', at: 0.5, service: 'waste' }],
    through: () => [['in', 'out']], params: [numberParam('litres', 'Resin', 25, 8, 200, 1, 'L'), ...power(8, 230)], power: { watts: 8, volts: 230 }, switchable: 'power', part: 'Water softener',
  },
  pass('descaler', 'Electromagnetic descaler', 'Clips on the pipe and keeps lime from sticking; it needs power but touches no water.', 'descaler', 'Filters and treatment', power(10, 230), { power: { watts: 10, volts: 230 }, switchable: 'power', part: 'Electromagnetic descaler' }),
  pass('dosing', 'Dosing unit', 'Adds polyphosphate or another additive.', 'dosing', 'Filters and treatment', [select('additive', 'Additive', ['Polyphosphate', 'Silicate', 'Chlorine', 'Other'], 'Polyphosphate')], { part: 'Dosing unit' }),
  // ---- meters and sensors
  pass('meter-cold', 'Water meter (cold)', 'Counts the cold water that passes.', 'meter', 'Meters and sensors', [select('class', 'Class', ['R160', 'R250', 'R315'], 'R160'), select('nominal', 'Qn', [1.5, 2.5, 3.5, 6, 10, 15], 2.5, 'm³/h')], { meter: 'cold', part: 'Cold water meter' }),
  pass('meter-hot', 'Water meter (hot)', 'Counts the hot water that passes.', 'meter', 'Meters and sensors', [select('class', 'Class', ['R160', 'R250', 'R315'], 'R160'), select('nominal', 'Qn', [1.5, 2.5, 3.5, 6, 10, 15], 2.5, 'm³/h')], { meter: 'hot', part: 'Hot water meter' }),
  pass('meter-waste', 'Waste flow meter', 'Measures what runs out (an ultrasonic clamp-on or an open-channel meter).', 'meter', 'Meters and sensors', [select('principle', 'Principle', ['Ultrasonic clamp-on', 'Electromagnetic', 'Open channel'], 'Ultrasonic clamp-on'), ...power(5, 24)], { meter: 'waste', power: { watts: 5, volts: 24 }, switchable: 'power', part: 'Waste flow meter' }),
  pass('flow-sensor', 'Flow sensor (electronic)', 'Pulse flow meter that reports to a controller.', 'sensor', 'Meters and sensors', [select('output', 'Output', ['Pulse', '4-20 mA', 'M-Bus', 'Modbus'], 'Pulse'), ...power(2, 24)], { meter: 'cold', power: { watts: 2, volts: 24 }, switchable: 'power', part: 'Electronic flow meter' }),
  {
    id: 'gauge', name: 'Pressure gauge', description: 'A manometer on a stub.', group: 'Meters and sensors', glyph: 'gauge', size: fixed(40, 40),
    ports: () => [{ id: 'a', label: 'A', side: 'b', at: 0.5, service: 'any' }], through: () => [], params: [numberParam('range', 'Range', 10, 4, 25, 1, 'bar')], part: 'Pressure gauge',
  },
  // ---- heating and pumps
  {
    id: 'heater', name: 'Water heater', description: 'Heats the cold water that comes in and gives it out hot.', group: 'Heating and pumps', glyph: 'heater', size: fixed(84, 100),
    ports: () => [{ id: 'cold', label: 'Cold in', side: 'l', at: 0.85, service: 'cold' }, { id: 'hot', label: 'Hot out', side: 'r', at: 0.85, service: 'hot' }],
    through: (_p, on) => (on ? [['cold', 'hot']] : []), params: [numberParam('litres', 'Volume', 80, 5, 1000, 1, 'L'), select('energy', 'Heated by', ['Electric', 'Heat pump', 'Gas', 'Heat exchanger'], 'Electric'), ...power(2000, 230)], power: { watts: 2000, volts: 230 }, switchable: 'power', part: 'Water heater',
  },
  pass('pump-booster', 'Booster pump', 'Raises the pressure.', 'pump', 'Heating and pumps', power(750, 230), { power: { watts: 750, volts: 230 }, switchable: 'power', part: 'Booster pump' }),
  pass('pump-circ', 'Circulation pump', 'Keeps the hot water moving round the loop.', 'pump', 'Heating and pumps', power(40, 230), { power: { watts: 40, volts: 230 }, switchable: 'power', part: 'Circulation pump' }),
  {
    id: 'vessel', name: 'Expansion vessel', description: 'Takes up the expansion of heated water.', group: 'Heating and pumps', glyph: 'vessel', size: fixed(48, 64),
    ports: () => [{ id: 'a', label: 'A', side: 'b', at: 0.5, service: 'any' }], through: () => [], params: [numberParam('litres', 'Volume', 18, 2, 500, 1, 'L')], part: 'Expansion vessel',
  },
  pass('tank', 'Storage tank', 'A buffer tank with an inlet and an outlet.', 'tank', 'Heating and pumps', [numberParam('litres', 'Volume', 500, 50, 10000, 10, 'L')], { part: 'Storage tank' }),
  // ---- waste
  fitting2('trap', 'Trap (siphon)', 'A water seal that keeps sewer gas out.', 'trap', [], 'Waste', 'Trap'),
  fitting2('cleanout', 'Clean-out (inspection)', 'An access point to clear a blockage.', 'cleanout', [], 'Waste', 'Clean-out'),
  fitting2('backwater', 'Backwater valve', 'Stops the sewer flowing back into the house.', 'backwater', [], 'Waste', 'Backwater valve'),
  pass('grease', 'Grease separator', 'Keeps fat out of the drain.', 'grease', 'Waste', [numberParam('litres', 'Volume', 40, 10, 2000, 1, 'L')], { part: 'Grease separator' }),
  pass('lift-pump', 'Sewage lift pump', 'Pumps waste up to the drain when it lies lower.', 'pump', 'Waste', power(400, 230), { power: { watts: 400, volts: 230 }, switchable: 'power', part: 'Sewage lift pump' }),
  // ---- made from the floor plan
  {
    id: 'pipe-end', name: 'Pipe from the plan', description: 'Where a pipe of the floor plan arrives at this panel.', group: 'Linked', glyph: 'pipeend', hidden: true, size: fixed(170, 30),
    ports: () => [{ id: 'p', label: '', side: 'r', at: 0.5, service: 'any' }], through: () => [], params: [{ key: 'out', label: 'Waste leaves the panel here (to the waste exit or to other pipes)', type: 'boolean', default: false }], part: 'Pipe connection',
  },
];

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
export const isPowered = (d: Pick<PlumbDevice, 'kind'>): boolean => !!plumbDef(d.kind)?.power;
export const deviceWatts = (d: Pick<PlumbDevice, 'kind' | 'params'>): number => num(d.params, 'watts', plumbDef(d.kind)?.power?.watts ?? 0);
export const deviceVolts = (d: Pick<PlumbDevice, 'kind' | 'params'>): number => num(d.params, 'volts', plumbDef(d.kind)?.power?.volts ?? 230);

export const deviceTitle = (d: PlumbDevice): string => d.label || plumbDef(d.kind)?.name || d.kind;
export const strParam = str;

// ---------------------------------------------------------------- panels

export function createPlumbPanel(name = 'Plumbing panel', init: Partial<PlumbPanel> = {}): PlumbPanel {
  return { id: plumbUid('wp'), name, code: '', floor: 'Ground floor', room: '', devices: [], pipes: [], notes: '', ...init };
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
export function connectPorts(panel: PlumbPanel, a: PlumbPortRef, b: PlumbPortRef, spec: { service: PlumbService; material: string; dn: number }): string | null {
  if (a.device === b.device && a.port === b.port) return 'Choose two different ports.';
  const da = panel.devices.find((d) => d.id === a.device);
  const db = panel.devices.find((d) => d.id === b.device);
  if (!da || !db) return 'The device is gone.';
  if (portUsed(panel, a.device, a.port) || portUsed(panel, b.device, b.port)) return 'A port takes one pipe: use a tee or a manifold to branch.';
  const sa = portService(panel, da, a.port);
  const sb = portService(panel, db, b.port);
  if (sa !== 'any' && sa !== spec.service && !(sa === 'hot' && spec.service === 'cold')) return `That port carries ${sa} water, not ${spec.service}.`;
  if (sb !== 'any' && sb !== spec.service && !(sb === 'hot' && spec.service === 'cold')) return `That port carries ${sb} water, not ${spec.service}.`;
  panel.pipes.push({ id: plumbUid('wq'), service: spec.service, material: spec.material, dn: spec.dn, from: a, to: b });
  return null;
}

export function removeDevice(panel: PlumbPanel, id: string) {
  panel.devices = panel.devices.filter((d) => d.id !== id);
  panel.pipes = panel.pipes.filter((p) => p.from.device !== id && p.to.device !== id);
}

/** After a device changed (a manifold with fewer outlets), pipes on ports that no longer exist are removed. */
export function dropDeadPipes(panel: PlumbPanel) {
  panel.pipes = panel.pipes.filter((p) =>
    [p.from, p.to].every((r) => {
      const d = panel.devices.find((x) => x.id === r.device);
      return !!d && devicePorts(d).some((q) => q.id === r.port);
    }),
  );
}
