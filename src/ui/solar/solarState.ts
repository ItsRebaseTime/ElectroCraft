import { create } from 'zustand';
import { useStore } from '../../store/store';
import { createSolar } from '../../model/solar';
import type { SolarSystem } from '../../model/types';

export type SolarTool = 'select' | 'pan' | 'panel' | 'fill' | 'string' | 'micro';
export interface SolarSelection {
  kind: 'panel' | 'string' | 'micro' | null;
  ids: string[];
}

interface SolarUI {
  /** Roof: panels and wires on the roof; plan: the inverters and batteries on the floor plan. */
  mode: 'roof' | 'plan';
  tool: SolarTool;
  selection: SolarSelection;
  /** The panels of a string or a microinverter being wired, in order. */
  draft: string[];
  model: string;
  microModel: string;
  landscape: boolean;
  setbackMm: number;
  tiltDeg: number;
  facing: number;
  /** The inverter (floor plan object) and its input the next string goes to, and where a microinverter's AC goes. */
  inverter: string;
  mppt: number;
  acTo: string;
  /** The moment shown: month, day, clock hours. */
  month: number;
  day: number;
  hours: number;
  year: number;
  showMap: boolean;
  set: (p: Partial<Omit<SolarUI, 'set' | 'select'>>) => void;
  select: (s: SolarSelection) => void;
}

export const useSolarUI = create<SolarUI>((set) => ({
  mode: 'roof',
  tool: 'select',
  selection: { kind: null, ids: [] },
  draft: [],
  model: 'mono-410',
  microModel: 'micro-1',
  landscape: false,
  setbackMm: 300,
  tiltDeg: 12,
  facing: 180,
  inverter: '',
  mppt: 0,
  acTo: '',
  month: 6,
  day: 21,
  hours: 12,
  year: new Date().getFullYear(),
  showMap: false,
  set: (p) => set(p),
  select: (selection) => set({ selection }),
}));

/** Change the solar system (made if there is none). */
export function editSolar(fn: (s: SolarSystem) => void, record = true) {
  useStore.getState().mutate((d) => {
    d.solar ??= createSolar();
    fn(d.solar);
  }, record);
}
