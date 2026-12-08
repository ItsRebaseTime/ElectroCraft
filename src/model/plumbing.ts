// Plumbing: the pipe materials (metric, outer diameters), the fixtures of a floor plan and the pipe network drawn on it.
// Pure helpers on the project data; the plumbing panels are in plumbDevices.ts, the flow in plumbSim.ts.
import { endPlace } from './plumbEndPlace';
import type { PlanPlumbing, PlumbEnd, PlumbFixture, PlumbMarker, PlumbNode, PlumbPipe, PlumbService, FloorPlan, Vec } from './types';

const rid = () => Math.random().toString(36).slice(2, 9);
export const plumbUid = (prefix: string) => prefix + rid();

// ---------------------------------------------------------------- services

export interface ServiceInfo {
  id: PlumbService;
  label: string;
  color: string;
  /** Pipe colour in the planner (cold blue, hot red, waste brown). */
  short: string;
}
export const PLUMB_SERVICES: ServiceInfo[] = [
  { id: 'cold', label: 'Cold water', color: '#1d6fd6', short: 'C' },
  { id: 'hot', label: 'Hot water', color: '#d93025', short: 'H' },
  { id: 'waste', label: 'Waste', color: '#8a5a2b', short: 'W' },
  { id: 'heat', label: 'Heating water', color: '#e8710a', short: 'F' },
  { id: 'air-fresh', label: 'Fresh air (from outside)', color: '#0f9d58', short: 'FA' },
  { id: 'air-supply', label: 'Supply air (to the rooms)', color: '#0ea5e9', short: 'SA' },
  { id: 'air-extract', label: 'Extract air (from the rooms)', color: '#a16207', short: 'EA' },
  { id: 'air-exhaust', label: 'Exhaust air (to outside)', color: '#7c3aed', short: 'XA' },
];
/** The four duct services of a ventilation unit. */
export const AIR_SERVICES: PlumbService[] = ['air-fresh', 'air-supply', 'air-extract', 'air-exhaust'];
export const isAir = (s: PlumbService): boolean => s.startsWith('air-');
export const serviceInfo = (s: PlumbService): ServiceInfo => PLUMB_SERVICES.find((x) => x.id === s) ?? PLUMB_SERVICES[0];

// ---------------------------------------------------------------- pipe materials

/** How two pipes or a pipe and a fitting are joined. */
export type JointType = 'solvent' | 'fusion' | 'electrofusion' | 'solder' | 'press' | 'compression' | 'pushfit' | 'crimp' | 'threaded' | 'flange' | 'rubber-ring' | 'clamp';

export const JOINTS: Record<JointType, string> = {
  solvent: 'solvent weld (glue)',
  fusion: 'socket fusion',
  electrofusion: 'electrofusion',
  solder: 'soldered capillary',
  press: 'press fit',
  compression: 'compression',
  pushfit: 'push-fit',
  crimp: 'crimp ring',
  threaded: 'threaded (BSP)',
  flange: 'flanged',
  'rubber-ring': 'rubber ring socket',
  clamp: 'no-hub clamp',
};

export interface PipeMaterial {
  id: string;
  name: string;
  /** The short name used in labels and the parts list. */
  short: string;
  services: PlumbService[];
  /** Outer diameters in mm. */
  sizes: number[];
  joints: JointType[];
  /** Highest temperature in °C the material is used at (cold supply is 0 = not limited here). */
  maxC: number;
  /** Colour of the pipe in the 3D view and the parts list. */
  tint: string;
  note: string;
}

export const PIPE_MATERIALS: PipeMaterial[] = [
  { id: 'pex', name: 'PEX-a (cross-linked polyethylene)', short: 'PEX', services: ['cold', 'hot', 'heat'], sizes: [16, 20, 25, 32, 40, 50, 63], joints: ['press', 'compression', 'crimp'], maxC: 95, tint: '#e8ecef', note: 'Flexible, few joints; the usual choice for manifold (home-run) systems.' },
  { id: 'pex-al', name: 'PEX-Al-PEX (multilayer)', short: 'PEX-Al', services: ['cold', 'hot', 'heat'], sizes: [16, 20, 26, 32, 40, 50, 63], joints: ['press', 'compression', 'pushfit'], maxC: 95, tint: '#c7ced6', note: 'Aluminium core: keeps its shape when bent, oxygen-tight.' },
  { id: 'pert', name: 'PE-RT (raised temperature polyethylene)', short: 'PE-RT', services: ['cold', 'hot', 'heat'], sizes: [16, 20, 25, 32], joints: ['press', 'compression'], maxC: 70, tint: '#f1c4a6', note: 'Like PEX, welds with fusion fittings too.' },
  { id: 'pprc', name: 'PP-R (polypropylene random)', short: 'PP-R', services: ['cold', 'hot'], sizes: [20, 25, 32, 40, 50, 63, 75, 90, 110], joints: ['fusion', 'threaded'], maxC: 70, tint: '#86b36b', note: 'Heat-fused joints are as strong as the pipe; common in risers and plant rooms.' },
  { id: 'copper', name: 'Copper (EN 1057)', short: 'Cu', services: ['cold', 'hot'], sizes: [12, 15, 18, 22, 28, 35, 42, 54, 64, 76, 88, 108], joints: ['solder', 'press', 'compression'], maxC: 110, tint: '#c8753a', note: 'Durable and hygienic; not for very soft or acidic water.' },
  { id: 'stainless', name: 'Stainless steel 316L', short: 'SS', services: ['cold', 'hot'], sizes: [15, 18, 22, 28, 35, 42, 54, 76, 88, 108], joints: ['press', 'compression'], maxC: 110, tint: '#b8c0c8', note: 'Thin-walled, press-fitted; very long lived.' },
  { id: 'pvcu', name: 'PVC-U pressure pipe', short: 'PVC-U', services: ['cold'], sizes: [16, 20, 25, 32, 40, 50, 63, 75, 90, 110], joints: ['solvent', 'threaded', 'flange'], maxC: 45, tint: '#9db4c9', note: 'Cold water only; solvent-welded.' },
  { id: 'cpvc', name: 'PVC-C (chlorinated PVC)', short: 'PVC-C', services: ['cold', 'hot'], sizes: [16, 20, 25, 32, 40, 50, 63], joints: ['solvent', 'threaded'], maxC: 90, tint: '#d9d2b6', note: 'Hot and cold; solvent-welded.' },
  { id: 'pe100', name: 'PE 100 (HDPE) pressure pipe', short: 'PE100', services: ['cold'], sizes: [20, 25, 32, 40, 50, 63, 75, 90, 110, 125, 160], joints: ['fusion', 'electrofusion', 'compression'], maxC: 40, tint: '#33414e', note: 'Buried mains and garden supply; compression or electrofusion fittings.' },
  { id: 'pvc-waste', name: 'PVC-U waste (EN 1329)', short: 'PVC', services: ['waste'], sizes: [32, 40, 50, 75, 90, 110, 125, 160, 200], joints: ['solvent', 'rubber-ring'], maxC: 60, tint: '#cfd3d6', note: 'Grey; solvent-welded or rubber-ring sockets.' },
  { id: 'pp-waste', name: 'PP waste, push-fit (HT)', short: 'PP', services: ['waste'], sizes: [32, 40, 50, 75, 110, 125, 160], joints: ['rubber-ring'], maxC: 95, tint: '#b9c0c6', note: 'Heat resistant (dishwasher, washing machine); rubber-ring sockets.' },
  { id: 'pe-waste', name: 'HDPE waste', short: 'HDPE', services: ['waste'], sizes: [32, 40, 50, 56, 63, 75, 90, 110, 125, 160], joints: ['fusion', 'electrofusion'], maxC: 80, tint: '#2f3a44', note: 'Welded joints; used where noise or chemicals matter.' },
  { id: 'cast-iron', name: 'Cast iron SML (no-hub)', short: 'SML', services: ['waste'], sizes: [50, 70, 100, 125, 150, 200], joints: ['clamp'], maxC: 100, tint: '#4b4f55', note: 'Quiet and fire safe; joined with stainless clamps.' },
  { id: 'duct-spiral', name: 'Spiral-seam steel duct (galvanised)', short: 'Spiro', services: ['air-fresh', 'air-supply', 'air-extract', 'air-exhaust'], sizes: [80, 100, 125, 150, 160, 200, 250, 315], joints: ['clamp'], maxC: 80, tint: '#b8c0c8', note: 'Rigid round duct with rubber-ring couplings; the usual choice for main runs.' },
  { id: 'duct-pvc', name: 'Smooth rigid duct (PVC / PP, antibacterial)', short: 'Duct', services: ['air-fresh', 'air-supply', 'air-extract', 'air-exhaust'], sizes: [75, 90, 110, 125, 160, 200], joints: ['rubber-ring'], maxC: 60, tint: '#e5e7eb', note: 'Smooth inside, easy to clean; used from the unit to the diffusers.' },
  { id: 'duct-flex', name: 'Semi-rigid flexible duct (HDPE, antibacterial)', short: 'Flex', services: ['air-fresh', 'air-supply', 'air-extract', 'air-exhaust'], sizes: [63, 75, 90, 100, 125, 150, 160], joints: ['clamp'], maxC: 60, tint: '#9ca3af', note: 'Bends round obstacles; short runs and the last metre to a diffuser.' },
  { id: 'duct-ins', name: 'Insulated flexible duct (fresh air and exhaust)', short: 'Ins.duct', services: ['air-fresh', 'air-exhaust'], sizes: [125, 160, 200, 250, 315], joints: ['clamp'], maxC: 80, tint: '#4b5563', note: 'Insulated against condensation: for the ducts to and from outside.' },
  { id: 'duct-rect', name: 'Rectangular duct (galvanised, width x height)', short: 'Rect', services: ['air-fresh', 'air-supply', 'air-extract', 'air-exhaust'], sizes: [150, 200, 250, 300, 400, 500, 600], joints: ['clamp'], maxC: 80, tint: '#a8b2bd', note: 'Flat in a low ceiling void: the size is the width, the height is set on the duct.' },
  { id: 'duct-flat', name: 'Flat duct (204 x 60, low profile)', short: 'Flat', services: ['air-fresh', 'air-supply', 'air-extract', 'air-exhaust'], sizes: [204], joints: ['clamp'], maxC: 60, tint: '#cbd5e1', note: 'A 60 mm high duct that fits in a screed or a thin ceiling; 204 mm wide.' },
  { id: 'pvc-sewer', name: 'PVC-U sewer SN4', short: 'PVC-S', services: ['waste'], sizes: [110, 160, 200, 250, 315], joints: ['rubber-ring'], maxC: 40, tint: '#c27a3d', note: 'Orange-brown buried drain to the sewer or the septic tank.' },
];
export const pipeMaterial = (id: string): PipeMaterial => PIPE_MATERIALS.find((m) => m.id === id) ?? PIPE_MATERIALS[0];
export const materialsFor = (service: PlumbService): PipeMaterial[] => PIPE_MATERIALS.filter((m) => m.services.includes(service));

/** The material and diameter a new pipe of a service gets. */
export const DEFAULT_PIPE: Record<PlumbService, { material: string; dn: number }> = {
  cold: { material: 'pex', dn: 20 },
  hot: { material: 'pex', dn: 20 },
  waste: { material: 'pvc-waste', dn: 50 },
  heat: { material: 'pert', dn: 16 },
  'air-fresh': { material: 'duct-ins', dn: 160 },
  'air-supply': { material: 'duct-pvc', dn: 125 },
  'air-extract': { material: 'duct-pvc', dn: 125 },
  'air-exhaust': { material: 'duct-ins', dn: 160 },
};

/** The nearest size a material comes in. */
export function nearestSize(material: string, dn: number): number {
  const sizes = pipeMaterial(material).sizes;
  return sizes.reduce((best, s) => (Math.abs(s - dn) < Math.abs(best - dn) ? s : best), sizes[0]);
}

/** A material and diameter that exist for the service. */
export function pipeSpec(service: PlumbService, material?: string, dn?: number): { material: string; dn: number } {
  const ok = material && pipeMaterial(material).id === material && pipeMaterial(material).services.includes(service);
  const mat = ok ? material! : DEFAULT_PIPE[service].material;
  return { material: mat, dn: nearestSize(mat, typeof dn === 'number' && Number.isFinite(dn) ? dn : DEFAULT_PIPE[service].dn) };
}

/** Inner diameter estimate in mm (for the flow velocity): the wall is about a ninth of the outer diameter for plastics and 1.5 mm or less for metals. */
export function innerDiameter(material: string, dn: number): number {
  const m = pipeMaterial(material);
  if (m.id === 'copper' || m.id === 'stainless') return Math.max(5, dn - (dn <= 22 ? 2 : dn <= 54 ? 3 : 4));
  if (m.services.includes('waste') && m.services.length === 1) return Math.max(10, dn - Math.max(2, dn / 25));
  return Math.max(8, dn * 0.72);
}

// ---------------------------------------------------------------- devices on a plan and what is connected to them

/**
 * What a plan holds is only three kinds of device, the points where a pipe ends: a valve (a supply of cold or hot water), a faucet
 * (cold and hot together, or cold only) and a siphon (the trap, where the waste leaves). What is connected to them (a basin, a WC, a
 * washing machine, anything) is a setting, the "appliance": it sets the usual pipe diameter, valve type, flow and height, and every
 * one of them can be overridden for an unusual appliance.
 */
export type DeviceKind = 'valve' | 'faucet' | 'siphon';

export interface FixtureConnection {
  service: PlumbService;
  label: string;
}

export interface DeviceInfo {
  id: DeviceKind;
  label: string;
  prefix: string;
  hint: string;
}
export const PLUMB_DEVICE_KINDS: DeviceInfo[] = [
  { id: 'valve', label: 'Valve', prefix: 'V', hint: 'A supply point with an isolation valve: cold or hot water (a WC, a washing machine, a heater)' },
  { id: 'faucet', label: 'Faucet', prefix: 'F', hint: 'A tap or mixer: cold and hot water together (or cold only)' },
  { id: 'siphon', label: 'Siphon (trap)', prefix: 'S', hint: 'A trap where the waste leaves a fixture into the drain' },
];
export const deviceInfo = (id: string): DeviceInfo => PLUMB_DEVICE_KINDS.find((k) => k.id === id) ?? PLUMB_DEVICE_KINDS[1];
export const isDeviceKind = (id: unknown): id is DeviceKind => PLUMB_DEVICE_KINDS.some((k) => k.id === id);

/** What can be connected to a device: the usual diameters, valve types, flow and heights of its kind. */
export interface Appliance {
  id: string;
  label: string;
  prefix: string;
  /** Peak use in litres per minute (supply) and what runs out (waste); the figures of EN 806-3 / EN 12056 rounded. */
  flowLpm: number;
  wasteLpm: number;
  /** The device its supply comes through (none: it has no supply), and whether it is cold and hot or cold only. */
  supply: 'valve' | 'faucet' | null;
  hot: boolean;
  /** Pipe outer diameters of its supply and waste connections (mm). */
  supplyDn: number;
  wasteDn: number;
  /** The valve (or tap) and the trap it usually has. */
  valve: string;
  trap: string;
  /** Usual height of its supply and its waste connection above the floor, mm (3D). */
  supplyHeight: number;
  wasteHeight: number;
  /** Ducts: the air through a connection of this appliance, m³/h. */
  airM3h?: number;
}

export const APPLIANCES: Appliance[] = [
  { id: 'basin', label: 'Wash basin', prefix: 'WB', flowLpm: 6, wasteLpm: 6, supply: 'faucet', hot: true, supplyDn: 16, wasteDn: 40, valve: 'Mixer tap, angle valves 1/2"', trap: 'Bottle trap', supplyHeight: 550, wasteHeight: 500 },
  { id: 'kitchen-sink', label: 'Kitchen sink', prefix: 'KS', flowLpm: 8, wasteLpm: 8, supply: 'faucet', hot: true, supplyDn: 16, wasteDn: 50, valve: 'Mixer tap, angle valves 1/2"', trap: 'Tubular trap with standpipe', supplyHeight: 550, wasteHeight: 500 },
  { id: 'shower', label: 'Shower', prefix: 'SH', flowLpm: 9, wasteLpm: 9, supply: 'faucet', hot: true, supplyDn: 16, wasteDn: 50, valve: 'Thermostatic shower mixer', trap: 'Shower trap (50 mm)', supplyHeight: 1000, wasteHeight: 100 },
  { id: 'bath', label: 'Bath', prefix: 'BT', flowLpm: 15, wasteLpm: 15, supply: 'faucet', hot: true, supplyDn: 20, wasteDn: 50, valve: 'Bath mixer', trap: 'Bath trap with overflow', supplyHeight: 550, wasteHeight: 150 },
  { id: 'wc', label: 'WC', prefix: 'WC', flowLpm: 6, wasteLpm: 9, supply: 'valve', hot: false, supplyDn: 16, wasteDn: 110, valve: 'Angle valve 1/2"', trap: 'Integrated WC trap (P or S)', supplyHeight: 200, wasteHeight: 200 },
  { id: 'bidet', label: 'Bidet', prefix: 'BD', flowLpm: 6, wasteLpm: 6, supply: 'faucet', hot: true, supplyDn: 16, wasteDn: 40, valve: 'Bidet mixer', trap: 'Bottle trap', supplyHeight: 400, wasteHeight: 150 },
  { id: 'urinal', label: 'Urinal', prefix: 'UR', flowLpm: 3, wasteLpm: 3, supply: 'valve', hot: false, supplyDn: 16, wasteDn: 50, valve: 'Flush valve', trap: 'Urinal trap', supplyHeight: 1000, wasteHeight: 400 },
  { id: 'washer', label: 'Washing machine', prefix: 'WM', flowLpm: 10, wasteLpm: 25, supply: 'valve', hot: false, supplyDn: 16, wasteDn: 50, valve: 'Washing machine valve 3/4"', trap: 'Standpipe trap', supplyHeight: 1000, wasteHeight: 600 },
  { id: 'dishwasher', label: 'Dishwasher', prefix: 'DW', flowLpm: 6, wasteLpm: 15, supply: 'valve', hot: false, supplyDn: 16, wasteDn: 40, valve: 'Angle valve 1/2" with check', trap: 'Trap with dishwasher spigot', supplyHeight: 500, wasteHeight: 400 },
  { id: 'utility-sink', label: 'Utility sink', prefix: 'US', flowLpm: 10, wasteLpm: 10, supply: 'faucet', hot: true, supplyDn: 16, wasteDn: 50, valve: 'Mixer tap, angle valves 1/2"', trap: 'Bottle trap', supplyHeight: 700, wasteHeight: 500 },
  { id: 'tap', label: 'Outdoor tap', prefix: 'OT', flowLpm: 12, wasteLpm: 0, supply: 'faucet', hot: false, supplyDn: 20, wasteDn: 50, valve: 'Frost-proof garden tap', trap: 'No trap', supplyHeight: 600, wasteHeight: 0 },
  { id: 'water-heater', label: 'Water heater', prefix: 'WH', flowLpm: 12, wasteLpm: 0, supply: 'faucet', hot: true, supplyDn: 20, wasteDn: 50, valve: 'Isolation valves 3/4" with safety group', trap: 'No trap', supplyHeight: 200, wasteHeight: 0 },
  { id: 'hvac-unit', label: 'Ventilation unit', prefix: 'VU', flowLpm: 0, wasteLpm: 0, supply: 'valve', hot: false, supplyDn: 160, wasteDn: 32, valve: 'Duct spigot with a clamp', trap: 'Condensate trap', supplyHeight: 2400, wasteHeight: 200, airM3h: 0 },
  { id: 'diffuser', label: 'Diffuser or grille', prefix: 'DF', flowLpm: 0, wasteLpm: 0, supply: 'valve', hot: false, supplyDn: 125, wasteDn: 32, valve: 'Duct connection box', trap: '', supplyHeight: 2450, wasteHeight: 0, airM3h: 30 },
  { id: 'wall-fan', label: 'Wall fan', prefix: 'WF', flowLpm: 0, wasteLpm: 0, supply: 'valve', hot: false, supplyDn: 100, wasteDn: 32, valve: 'Duct spigot', trap: '', supplyHeight: 2200, wasteHeight: 0, airM3h: 60 },
  { id: 'duct-fan', label: 'Duct fan', prefix: 'DFN', flowLpm: 0, wasteLpm: 0, supply: 'valve', hot: false, supplyDn: 125, wasteDn: 32, valve: 'Duct spigot', trap: '', supplyHeight: 2400, wasteHeight: 0, airM3h: 0 },
  { id: 'heat-pump', label: 'Heat pump', prefix: 'HP', flowLpm: 0, wasteLpm: 0, supply: 'valve', hot: false, supplyDn: 32, wasteDn: 32, valve: 'Isolation valves with flexible hoses', trap: 'Condensate trap', supplyHeight: 300, wasteHeight: 100 },
  { id: 'heat-interface', label: 'District heating unit', prefix: 'DH', flowLpm: 0, wasteLpm: 0, supply: 'valve', hot: false, supplyDn: 25, wasteDn: 32, valve: 'Isolation valves and heat meter', trap: 'Safety valve drain', supplyHeight: 1000, wasteHeight: 0 },
  { id: 'furnace', label: 'Furnace (boiler)', prefix: 'FU', flowLpm: 0, wasteLpm: 0, supply: 'valve', hot: false, supplyDn: 32, wasteDn: 32, valve: 'Isolation valves, safety group and flexible hoses', trap: 'Condensate neutraliser and trap', supplyHeight: 300, wasteHeight: 100 },
  { id: 'radiator', label: 'Radiator', prefix: 'RA', flowLpm: 0, wasteLpm: 0, supply: 'valve', hot: false, supplyDn: 16, wasteDn: 32, valve: 'Radiator valve and lockshield', trap: '', supplyHeight: 200, wasteHeight: 0 },
  { id: 'floor-drain', label: 'Floor drain', prefix: 'FD', flowLpm: 0, wasteLpm: 15, supply: null, hot: false, supplyDn: 16, wasteDn: 50, valve: '', trap: 'Floor drain trap', supplyHeight: 0, wasteHeight: 0 },
  { id: 'other', label: 'Other (set it yourself)', prefix: 'X', flowLpm: 6, wasteLpm: 6, supply: 'faucet', hot: true, supplyDn: 16, wasteDn: 50, valve: 'Isolation valve', trap: 'Bottle trap', supplyHeight: 600, wasteHeight: 300 },
];
/** The appliances that give heat to the heating pipes: the plan's furnace, heat pump or district heating unit. */
export const HEAT_SOURCES: readonly string[] = ['furnace', 'heat-pump', 'heat-interface'];
export const applianceKind = (id?: string): Appliance => APPLIANCES.find((k) => k.id === id) ?? APPLIANCES[APPLIANCES.length - 1];
/** Kept for the code that names things by their appliance. */
export const applianceOf = (f: Pick<PlumbFixture, 'appliance'>): Appliance => applianceKind(f.appliance);

const C: FixtureConnection = { service: 'cold', label: 'Cold' };
const H: FixtureConnection = { service: 'hot', label: 'Hot' };
const W: FixtureConnection = { service: 'waste', label: 'Waste' };

/** The connections of a device, in the order they are drawn: a valve one supply, a faucet cold and hot (or cold only), a siphon the waste. */
export const fixtureConnections = (f: Pick<PlumbFixture, 'kind'> & Partial<Pick<PlumbFixture, 'service' | 'hot'>>): FixtureConnection[] =>
  f.kind === 'siphon' ? [W] : f.kind === 'valve' ? [f.service === 'hot' ? H : f.service && f.service !== 'cold' ? { service: f.service, label: serviceInfo(f.service).label } : C] : f.hot === false ? [C] : [C, H];

/** Peak flow in L/min: its own setting, else what the connected appliance usually draws (a siphon: what it discharges). */
export const fixtureFlow = (f: PlumbFixture): number => (typeof f.flowLpm === 'number' ? f.flowLpm : f.kind === 'siphon' ? applianceOf(f).wasteLpm : applianceOf(f).flowLpm);
/** Outer diameter of the pipe that connects to the device, mm. */
export const fixtureDn = (f: PlumbFixture): number => (typeof f.dn === 'number' ? f.dn : f.kind === 'siphon' ? applianceOf(f).wasteDn : applianceOf(f).supplyDn);
/** The valve, tap or trap fitted. */
export const fixtureValve = (f: PlumbFixture): string => f.valveType || (f.kind === 'siphon' ? applianceOf(f).trap : applianceOf(f).valve);
/** Height of the connection above the floor, mm. */
export const fixtureHeight = (f: PlumbFixture): number => (typeof f.heightMm === 'number' ? f.heightMm : f.kind === 'siphon' ? applianceOf(f).wasteHeight : applianceOf(f).supplyHeight);
/** What the device is called: "Faucet: Wash basin". */
export const fixtureName = (f: PlumbFixture): string => `${deviceInfo(f.kind).label.replace(' (trap)', '')}: ${applianceOf(f).label}`;

/** Offset between the devices of one appliance placed together (faucet above, siphon below), px at zoom 1. */
export const SIPHON_DROP = 36;

/** Radius of the symbol of a fixture, a node or a panel marker on the plan, in px at zoom 1. */
export const SYMBOL_R = 14;

/** Where a connection is, relative to its fixture's centre. */
export function connectionOffset(service: PlumbService, r = SYMBOL_R): Vec {
  return service === 'cold' ? { x: -r * 0.7, y: -r * 1.05 } : service === 'hot' ? { x: r * 0.7, y: -r * 1.05 } : { x: 0, y: r * 1.1 };
}
/** Where a pipe of a service meets a plumbing panel marker, relative to its centre. */
export function markerOffset(service: PlumbService, r = SYMBOL_R * 1.2): Vec {
  return service === 'cold' ? { x: -r * 1.3, y: 0 } : service === 'hot' ? { x: r * 1.3, y: 0 } : service === 'heat' || isAir(service) ? { x: 0, y: -r } : { x: 0, y: r };
}

export function nextFixtureLabel(pl: Pick<PlanPlumbing, 'fixtures'>, prefix: string): string {
  const used = new Set(pl.fixtures.map((f) => f.label));
  for (let n = 1; ; n++) if (!used.has(`${prefix}${n}`)) return `${prefix}${n}`;
}

// ---------------------------------------------------------------- the network of a plan

export const emptyPlumbing = (): PlanPlumbing => ({ fixtures: [], nodes: [], pipes: [], markers: [] });
/** The plumbing of a plan (created when missing). */
export const plumbingOf = (plan: FloorPlan): PlanPlumbing => (plan.plumbing ??= emptyPlumbing());
export const hasPlumbing = (plan: FloorPlan): boolean => !!plan.plumbing && (plan.plumbing.fixtures.length > 0 || plan.plumbing.pipes.length > 0 || plan.plumbing.markers.length > 0);

/** Place a device (valve, faucet or siphon) with the appliance connected to it; its diameter, valve and flow follow the appliance until set by hand. */
export function addFixture(plan: FloorPlan, device: DeviceKind, x: number, y: number, appliance = 'basin', label?: string): PlumbFixture {
  const pl = plumbingOf(plan);
  const app = applianceKind(appliance);
  const f: PlumbFixture = { id: plumbUid('x'), kind: device, appliance: app.id, x: Math.round(x), y: Math.round(y), label: label ?? nextFixtureLabel(pl, app.prefix) };
  if (device === 'faucet' && !app.hot) f.hot = false;
  pl.fixtures.push(f);
  return f;
}

/** The devices an appliance needs, placed together: its supply (faucet or valve) and its siphon below. */
export function addAppliance(plan: FloorPlan, appliance: string, x: number, y: number, label?: string): PlumbFixture[] {
  const app = applianceKind(appliance);
  const tag = label ?? nextFixtureLabel(plumbingOf(plan), app.prefix);
  const out: PlumbFixture[] = [];
  if (app.supply) out.push(addFixture(plan, app.supply, x, y, app.id, tag));
  if (app.wasteLpm > 0 || !app.supply) out.push(addFixture(plan, 'siphon', x, y + (app.supply ? SIPHON_DROP : 0), app.id, tag));
  return out;
}

/**
 * Connect another appliance to a device: its usual diameter, valve type, flow and height replace the ones set by hand, and the pipes
 * that end at the device take the new diameter (to the nearest size of their material). Set them again afterwards for an unusual one.
 */
export function setAppliance(plan: FloorPlan, fixtureId: string, appliance: string) {
  const pl = plan.plumbing;
  const f = pl?.fixtures.find((x) => x.id === fixtureId);
  if (!pl || !f) return;
  const app = applianceKind(appliance);
  f.appliance = app.id;
  delete f.flowLpm;
  delete f.dn;
  delete f.valveType;
  delete f.heightMm;
  if (f.kind === 'faucet') {
    if (app.hot) delete f.hot;
    else f.hot = false;
  }
  const dn = fixtureDn(f);
  for (const p of pl.pipes) if (('fixture' in p.a && p.a.fixture === f.id) || ('fixture' in p.b && p.b.fixture === f.id)) p.dn = nearestSize(p.material, dn);
}

export function addPlumbMarker(plan: FloorPlan, panelId: string, x: number, y: number): PlumbMarker {
  const pl = plumbingOf(plan);
  const have = pl.markers.find((m) => m.panelId === panelId);
  if (have) {
    have.x = Math.round(x);
    have.y = Math.round(y);
    return have;
  }
  const m: PlumbMarker = { id: plumbUid('pm'), panelId, x: Math.round(x), y: Math.round(y) };
  pl.markers.push(m);
  return m;
}

export function addNode(plan: FloorPlan, kind: PlumbNode['kind'], service: PlumbService, x: number, y: number): PlumbNode {
  const n: PlumbNode = { id: plumbUid('n'), kind, service, x: Math.round(x * 100) / 100, y: Math.round(y * 100) / 100 };
  plumbingOf(plan).nodes.push(n);
  return n;
}

const sameEnd = (a: PlumbEnd, b: PlumbEnd) =>
  ('fixture' in a && 'fixture' in b && a.fixture === b.fixture && a.service === b.service) || ('node' in a && 'node' in b && a.node === b.node) || ('marker' in a && 'marker' in b && a.marker === b.marker);
export const endTouches = (e: PlumbEnd, f: { fixture?: string; node?: string; marker?: string }) => ('fixture' in e && e.fixture === f.fixture) || ('node' in e && e.node === f.node) || ('marker' in e && e.marker === f.marker);

/** Where an end of a pipe is on the plan. */
export function endPosition(plan: FloorPlan, e: PlumbEnd, service: PlumbService): Vec | null {
  const pl = plan.plumbing;
  if (!pl) return null;
  if ('fixture' in e) {
    const f = pl.fixtures.find((x) => x.id === e.fixture);
    if (!f) return null;
    // where the fitting comes out of the wall (or beside a device away from the walls)
    return endPlace(plan, f, e.service).pos;
  }
  if ('node' in e) {
    const n = pl.nodes.find((x) => x.id === e.node);
    return n ? { x: n.x, y: n.y } : null;
  }
  const m = pl.markers.find((x) => x.id === e.marker);
  if (!m) return null;
  const o = markerOffset(service);
  return { x: m.x + o.x, y: m.y + o.y };
}

/** The polyline of a pipe on the plan, or null when an end is missing. */
export function pipePath(plan: FloorPlan, p: PlumbPipe): Vec[] | null {
  const a = endPosition(plan, p.a, p.service);
  const b = endPosition(plan, p.b, p.service);
  if (!a || !b) return null;
  return p.routed === false ? [a, b] : [a, ...(p.bends ?? []), b];
}

export const polyLength = (pts: Vec[]) => pts.reduce((a, p, i) => (i ? a + Math.hypot(p.x - pts[i - 1].x, p.y - pts[i - 1].y) : 0), 0);

/** Length of a pipe in metres following its route on the plan, or null without a scale. */
export function pipeMetres(plan: Pick<FloorPlan, 'pxPerM'> & { plumbing?: PlanPlumbing }, p: PlumbPipe, full?: FloorPlan): number | null {
  if (!(plan.pxPerM > 0)) return null;
  const path = pipePath((full ?? plan) as FloorPlan, p);
  return path ? polyLength(path) / plan.pxPerM : null;
}

/** The pipes that end at a fixture, node or marker. */
export const pipesAt = (pl: PlanPlumbing, at: { fixture?: string; node?: string; marker?: string }): PlumbPipe[] => pl.pipes.filter((p) => endTouches(p.a, at) || endTouches(p.b, at));

/** Is the connection (fixture + service) free, i.e. has no pipe? */
export const connectionFree = (pl: PlanPlumbing, fixture: string, service: PlumbService) => !pl.pipes.some((p) => [p.a, p.b].some((e) => 'fixture' in e && e.fixture === fixture && e.service === service));

export function addPipe(plan: FloorPlan, service: PlumbService, a: PlumbEnd, b: PlumbEnd, bends: Vec[] = [], spec?: { material?: string; dn?: number }, linked = false): PlumbPipe | string {
  const pl = plumbingOf(plan);
  if (sameEnd(a, b)) return 'A pipe needs two different ends.';
  for (const e of [a, b]) {
    if ('fixture' in e) {
      const fx = pl.fixtures.find((f) => f.id === e.fixture);
      if (!fx || !fixtureConnections(fx).some((c) => c.service === e.service)) return 'The device has no such connection.';
      if (e.service !== service) return `That connection takes ${serviceInfo(e.service).label.toLowerCase()}, not ${serviceInfo(service).label.toLowerCase()}.`;
      if (!connectionFree(pl, e.fixture, e.service)) return 'That connection already has a pipe: split it with a junction to branch.';
    }
    if ('node' in e) {
      const n = pl.nodes.find((x) => x.id === e.node);
      if (n && n.service !== service) return 'That junction carries another kind of pipe.';
      if (n && n.kind !== 'junction' && n.kind !== 'exit' && pipesAt(pl, { node: n.id }).length >= 2) return 'A valve or meter sits on a pipe and has two ends.';
    }
  }
  const sp = pipeSpec(service, spec?.material, spec?.dn);
  const pipe: PlumbPipe = { id: plumbUid('pp'), service, ...sp, a, b, ...(linked ? { routed: false as const } : {}), ...(bends.length && !linked ? { bends: bends.map((v) => ({ x: Math.round(v.x * 100) / 100, y: Math.round(v.y * 100) / 100 })) } : {}) };
  pl.pipes.push(pipe);
  return pipe;
}

/** The point of a pipe nearest to `at`: where along its polyline, and the squared distance. */
export function nearestOnPipe(plan: FloorPlan, p: PlumbPipe, at: Vec): { point: Vec; seg: number; dist: number } | null {
  const path = pipePath(plan, p);
  if (!path) return null;
  let best: { point: Vec; seg: number; dist: number } | null = null;
  for (let i = 1; i < path.length; i++) {
    const a = path[i - 1];
    const b = path[i];
    const dx = b.x - a.x;
    const dy = b.y - a.y;
    const l2 = dx * dx + dy * dy;
    const t = l2 ? Math.max(0, Math.min(1, ((at.x - a.x) * dx + (at.y - a.y) * dy) / l2)) : 0;
    const q = { x: a.x + dx * t, y: a.y + dy * t };
    const d = Math.hypot(at.x - q.x, at.y - q.y);
    if (!best || d < best.dist) best = { point: q, seg: i - 1, dist: d };
  }
  return best;
}

/**
 * Split a pipe at a point by putting a node on it (a junction, or an inline valve / meter): the pipe becomes two pipes of the same
 * kind that meet at the node, and the bends are shared out between them. A junction is then where other pipes can branch off.
 */
export function splitPipe(plan: FloorPlan, pipeId: string, at: Vec, kind: PlumbNode['kind'] = 'junction'): PlumbNode | null {
  const pl = plumbingOf(plan);
  const p = pl.pipes.find((x) => x.id === pipeId);
  if (!p) return null;
  const near = nearestOnPipe(plan, p, at);
  if (!near) return null;
  const node = addNode(plan, kind, p.service, near.point.x, near.point.y);
  const bends = p.bends ?? [];
  // seg i runs from path[i] to path[i+1]; bends[i-1] = path[i] for i >= 1
  const first = bends.slice(0, near.seg);
  const second = bends.slice(near.seg);
  const tail: PlumbPipe = { ...p, id: plumbUid('pp'), a: { node: node.id }, b: p.b, bends: second.length ? second : undefined };
  if (!tail.bends) delete tail.bends;
  p.b = { node: node.id };
  if (first.length) p.bends = first;
  else delete p.bends;
  pl.pipes.push(tail);
  return node;
}

/** Remove a pipe. */
export function removePipe(plan: FloorPlan, pipeId: string) {
  const pl = plan.plumbing;
  if (!pl) return;
  pl.pipes = pl.pipes.filter((p) => p.id !== pipeId);
  dropLoneNodes(pl);
}

/**
 * The rule for junctions: a junction joins at least two pipes (a bend or a coupling) and usually three (a tee). One with none is removed; one
 * with a single pipe is a dead end that joins nothing, so it is removed together with that pipe, and so on along the line until every junction
 * left has two or more. Returns whether anything was removed.
 */
export function pruneJunctions(pl: PlanPlumbing): boolean {
  let changed = false;
  for (let again = true; again; ) {
    again = false;
    for (const n of pl.nodes) {
      if (n.kind !== 'junction') continue;
      const at = pipesAt(pl, { node: n.id });
      if (at.length >= 2) continue;
      const gone = new Set(at.map((p) => p.id));
      pl.pipes = pl.pipes.filter((p) => !gone.has(p.id));
      pl.nodes = pl.nodes.filter((x) => x.id !== n.id);
      again = changed = true;
      break;
    }
  }
  return changed;
}

/** Nodes with no pipe left are removed (a junction needs two, see pruneJunctions). */
function dropLoneNodes(pl: PlanPlumbing) {
  pl.nodes = pl.nodes.filter((n) => pipesAt(pl, { node: n.id }).length > 0);
  pruneJunctions(pl);
}

/**
 * Remove a node. A node with two pipes of the same kind is taken out of the line: the two pipes become one again; with more it is
 * removed together with its pipes.
 */
export function removeNode(plan: FloorPlan, nodeId: string) {
  const pl = plan.plumbing;
  if (!pl) return;
  const touching = pipesAt(pl, { node: nodeId });
  if (touching.length === 2) {
    const [p, q] = touching;
    // orient: p ends at the node, q starts there
    const pa = 'node' in p.a && p.a.node === nodeId;
    const qa = 'node' in q.a && q.a.node === nodeId;
    const pBends = pa ? [...(p.bends ?? [])].reverse() : (p.bends ?? []);
    const qBends = qa ? (q.bends ?? []) : [...(q.bends ?? [])].reverse();
    const node = pl.nodes.find((n) => n.id === nodeId);
    const pEnd = pa ? p.b : p.a;
    const qEnd = qa ? q.b : q.a;
    const merged: PlumbPipe = { ...p, a: pEnd, b: qEnd, bends: [...pBends, ...(node ? [{ x: node.x, y: node.y }] : []), ...qBends] };
    // the node's own position is a real bend only when it is not on the line between its neighbours
    pl.pipes = pl.pipes.filter((x) => x.id !== p.id && x.id !== q.id);
    if (merged.bends && merged.bends.length === 1) {
      const a = endPos(pl, merged.a, merged.service);
      const b = endPos(pl, merged.b, merged.service);
      const m = merged.bends[0];
      if (a && b && collinear(a, m, b)) merged.bends = [];
    }
    if (!merged.bends?.length) delete merged.bends;
    pl.pipes.push(merged);
  } else {
    const ids = new Set(touching.map((p) => p.id));
    pl.pipes = pl.pipes.filter((p) => !ids.has(p.id));
  }
  pl.nodes = pl.nodes.filter((n) => n.id !== nodeId);
  dropLoneNodes(pl);
}

const endPos = (pl: PlanPlumbing, e: PlumbEnd, service: PlumbService): Vec | null => endPosition({ plumbing: pl } as unknown as FloorPlan, e, service);
const collinear = (a: Vec, b: Vec, c: Vec) => Math.abs((b.x - a.x) * (c.y - a.y) - (b.y - a.y) * (c.x - a.x)) < 0.5;

export function removeFixture(plan: FloorPlan, id: string) {
  const pl = plan.plumbing;
  if (!pl) return;
  pl.fixtures = pl.fixtures.filter((f) => f.id !== id);
  pl.pipes = pl.pipes.filter((p) => !endTouches(p.a, { fixture: id }) && !endTouches(p.b, { fixture: id }));
  dropLoneNodes(pl);
}

export function removePlumbMarker(plan: FloorPlan, id: string) {
  const pl = plan.plumbing;
  if (!pl) return;
  pl.markers = pl.markers.filter((m) => m.id !== id);
  pl.pipes = pl.pipes.filter((p) => !endTouches(p.a, { marker: id }) && !endTouches(p.b, { marker: id }));
  dropLoneNodes(pl);
}

/** Change the material of a pipe; the diameter moves to the nearest one the material comes in. */
export function setPipeMaterial(p: PlumbPipe, material: string) {
  const sp = pipeSpec(p.service, material, p.dn);
  p.material = sp.material;
  p.dn = sp.dn;
  // a rectangular duct has a height, a flat one its own
  if (sp.material === 'duct-rect') p.ductH = p.ductH ?? 100;
  else if (sp.material === 'duct-flat') p.ductH = 60;
  else delete p.ductH;
}

// ---------------------------------------------------------------- the network as a graph

/** A key for an end, to walk the network. */
export const endKey = (e: PlumbEnd): string => ('fixture' in e ? `f:${e.fixture}:${e.service}` : 'node' in e ? `n:${e.node}` : `m:${e.marker}`);

/**
 * The fixtures whose supply pipes reach a pipe end, walking the network away from the pipe's other end (so seen from the panel:
 * everything downstream of the pipe that arrives at it). Each fixture is listed once.
 */
export function fixturesBeyond(pl: PlanPlumbing, pipe: PlumbPipe, from: PlumbEnd): PlumbFixture[] {
  const out = new Map<string, PlumbFixture>();
  const seen = new Set<string>([pipe.id]);
  const walk = (end: PlumbEnd) => {
    if ('fixture' in end) {
      const f = pl.fixtures.find((x) => x.id === end.fixture);
      if (f) out.set(f.id, f);
      return;
    }
    if ('marker' in end) return;
    for (const p of pl.pipes) {
      if (seen.has(p.id)) continue;
      if (endTouches(p.a, { node: end.node }) || endTouches(p.b, { node: end.node })) {
        seen.add(p.id);
        walk(endTouches(p.a, { node: end.node }) ? p.b : p.a);
      }
    }
  };
  walk(from);
  return [...out.values()];
}

/** Fixtures of a plan whose waste pipe reaches neither a waste exit nor a plumbing panel (or that have no waste pipe at all). */
export function wasteWithoutExit(pl: PlanPlumbing): PlumbFixture[] {
  return pl.fixtures.filter((f) => {
    if (!fixtureConnections(f).some((c) => c.service === 'waste')) return false;
    const seen = new Set<string>();
    const queue: PlumbEnd[] = [{ fixture: f.id, service: 'waste' }];
    while (queue.length) {
      const at = queue.shift()!;
      for (const p of pl.pipes) {
        if (p.service !== 'waste' || seen.has(p.id)) continue;
        const a = sameEnd(p.a, at) ? p.b : sameEnd(p.b, at) ? p.a : null;
        if (!a) continue;
        seen.add(p.id);
        if ('marker' in a) return false;
        if ('node' in a && pl.nodes.find((n) => n.id === a.node)?.kind === 'exit') return false;
        if ('node' in a) queue.push(a);
      }
    }
    return true;
  });
}

/** Which end of a pipe is the one at a marker (a pipe may arrive at the panel with either end). */
export function markerEnd(pipe: PlumbPipe): { marker: string; far: PlumbEnd } | null {
  if ('marker' in pipe.a) return { marker: pipe.a.marker, far: pipe.b };
  if ('marker' in pipe.b) return { marker: pipe.b.marker, far: pipe.a };
  return null;
}

/**
 * Simultaneous demand of n fixtures in litres per minute: the sum of their peak flows, reduced as it becomes unlikely they all run
 * together (the usual square-root rule, never below a third).
 */
export function simultaneousFlow(flows: number[]): number {
  const sum = flows.reduce((a, b) => a + b, 0);
  const n = flows.filter((f) => f > 0).length;
  if (n <= 2) return sum;
  const biggest = Math.max(...flows);
  return Math.max(biggest * 2, sum * Math.max(1 / 3, 1 / Math.sqrt(n - 1)));
}

/** Demand in L/min of what is downstream of a pipe that arrives at a plumbing panel. */
export function pipeDemand(pl: PlanPlumbing, pipe: PlumbPipe): number {
  const me = markerEnd(pipe);
  if (!me) return 0;
  const fixes = fixturesBeyond(pl, pipe, me.far).filter((f) => fixtureConnections(f).some((c) => c.service === pipe.service));
  return simultaneousFlow(fixes.map((f) => (pipe.service === 'waste' ? fixtureFlow(f) || 15 : fixtureFlow(f))));
}

/** Flow velocity in m/s of a flow in L/min through a pipe. */
export function velocity(lpm: number, material: string, dn: number): number {
  const d = innerDiameter(material, dn) / 1000;
  return lpm / 60000 / (Math.PI * (d / 2) ** 2);
}
