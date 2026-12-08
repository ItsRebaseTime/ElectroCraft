// What the solar stage can use: panel models, microinverter models, and how the inverters and batteries (floor plan objects) are read.
import { furnitureDef, paramValues } from './furniture';
import './furnitureLibrary';
import type { FloorObject, Project } from './types';

export interface PanelModel {
  id: string;
  name: string;
  /** Peak power at 1000 W/m2, W. */
  wp: number;
  /** Open circuit voltage and short circuit current at 25 C; voltage and current at the maximum power point. */
  voc: number;
  isc: number;
  vmp: number;
  imp: number;
  /** Change of the power and of the open circuit voltage per degree, %/K. */
  coefP: number;
  coefVoc: number;
  /** Cell temperature at 800 W/m2, 20 C ambient, 1 m/s wind, C. */
  noct: number;
  /** Size in mm (long side, short side) and the weight. */
  longMm: number;
  shortMm: number;
  kg: number;
}

export const PANEL_MODELS: PanelModel[] = [
  { id: 'mono-410', name: 'Mono 410 W (108 half-cut cells)', wp: 410, voc: 37.4, isc: 13.9, vmp: 31.3, imp: 13.1, coefP: -0.35, coefVoc: -0.27, noct: 44, longMm: 1722, shortMm: 1134, kg: 21 },
  { id: 'mono-450', name: 'Mono 450 W (144 half-cut cells)', wp: 450, voc: 41.5, isc: 13.8, vmp: 34.6, imp: 13.0, coefP: -0.34, coefVoc: -0.26, noct: 44, longMm: 1903, shortMm: 1134, kg: 23 },
  { id: 'mono-520', name: 'Mono 520 W (large format)', wp: 520, voc: 46.9, isc: 14.1, vmp: 39.4, imp: 13.2, coefP: -0.34, coefVoc: -0.26, noct: 45, longMm: 2256, shortMm: 1133, kg: 28 },
  { id: 'black-380', name: 'All-black 380 W (roof integrated look)', wp: 380, voc: 35.6, isc: 13.6, vmp: 29.9, imp: 12.7, coefP: -0.36, coefVoc: -0.28, noct: 43, longMm: 1722, shortMm: 1134, kg: 20 },
];
export const panelModel = (id: string | undefined): PanelModel => PANEL_MODELS.find((m) => m.id === id) ?? PANEL_MODELS[0];

export interface MicroModel {
  id: string;
  name: string;
  /** Panels it takes (one input each). */
  inputs: number;
  /** Rated AC output, VA, and the most it takes in per input: voltage window and maximum DC voltage, short circuit current. */
  acVA: number;
  mppt: [number, number];
  maxDcV: number;
  maxIsc: number;
  /** Efficiency (0 to 1). */
  eff: number;
}
export const MICRO_MODELS: MicroModel[] = [
  { id: 'micro-1', name: 'Microinverter, 1 panel (400 VA)', inputs: 1, acVA: 400, mppt: [22, 55], maxDcV: 60, maxIsc: 16, eff: 0.965 },
  { id: 'micro-2', name: 'Microinverter, 2 panels (800 VA)', inputs: 2, acVA: 800, mppt: [22, 55], maxDcV: 60, maxIsc: 16, eff: 0.965 },
  { id: 'micro-4', name: 'Microinverter, 4 panels (1600 VA)', inputs: 4, acVA: 1600, mppt: [22, 55], maxDcV: 60, maxIsc: 16, eff: 0.96 },
];
export const microModel = (id: string | undefined): MicroModel => MICRO_MODELS.find((m) => m.id === id) ?? MICRO_MODELS[0];
/** The most microinverters that fit on one 16 A branch circuit (about 1.2 kVA of AC per... practice: 80 % of the breaker at 230 V). */
export const MICRO_BRANCH_VA = 0.8 * 16 * 230;

export type InverterKind = 'string' | 'hybrid' | 'battery' | 'acbox';
export interface InverterSpec {
  kind: InverterKind;
  /** AC output, W. */
  acW: number;
  phases: 1 | 3;
  /** Number of inputs (MPPT) and for each: the voltage window of the maximum power point, the most DC voltage and current. */
  mppts: number;
  mpptMin: number;
  mpptMax: number;
  maxDcV: number;
  maxA: number;
  /** Battery capacity (kWh) and charge power (W) of a hybrid inverter or a battery. */
  batteryKWh: number;
  chargeW: number;
  /** Efficiency (0 to 1). */
  eff: number;
}

const INVERTER_DEFS = new Set(['solar-inverter-string', 'solar-inverter-hybrid', 'solar-battery', 'solar-ac-box']);
export const isSolarObject = (o: Pick<FloorObject, 'def'>): boolean => INVERTER_DEFS.has(o.def);

/** What an inverter, battery or AC box on a plan can do, from its parameters. */
export function inverterSpec(project: Pick<Project, 'furnitureDefs'>, o: FloorObject): InverterSpec | null {
  const d = furnitureDef(project, o.def);
  if (!d || !INVERTER_DEFS.has(o.def)) return null;
  const v = paramValues(d, o.params);
  const kind: InverterKind = o.def === 'solar-inverter-string' ? 'string' : o.def === 'solar-inverter-hybrid' ? 'hybrid' : o.def === 'solar-battery' ? 'battery' : 'acbox';
  return {
    kind,
    acW: (v.kw ?? 0) * 1000,
    phases: v.phases === 3 ? 3 : 1,
    mppts: Math.round(v.mppts ?? 0),
    mpptMin: v.mpptMin ?? 120,
    mpptMax: v.mpptMax ?? 800,
    maxDcV: v.maxDcV ?? 1000,
    maxA: v.maxA ?? 16,
    batteryKWh: v.kwh ?? 0,
    chargeW: (v.chargeKw ?? 0) * 1000,
    eff: kind === 'hybrid' ? 0.97 : 0.98,
  };
}
