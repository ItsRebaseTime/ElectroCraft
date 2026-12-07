import { create } from 'zustand';
import { NONE, useFloorUI } from '../floor/floorState';
import { DEFAULT_PIPE, type DeviceKind } from '../../model/plumbing';
import type { PlumbEnd, PlumbPortRef, PlumbService, Vec } from '../../model/types';

export type PlumbTool = 'select' | 'pipe' | 'fixture' | 'junction' | 'valve' | 'meter' | 'check' | 'cleanout' | 'exit' | 'marker' | 'device' | 'pan';
export type PlumbSelKind = 'fixture' | 'node' | 'pipe' | 'marker' | 'device' | 'ppipe' | null;
export interface PlumbSelection {
  kind: PlumbSelKind;
  id: string | null;
}
export const NO_SEL: PlumbSelection = { kind: null, id: null };

export interface PlumbViewport {
  x: number;
  y: number;
  z: number;
}

interface PlumbUI {
  /** The plan with its fixtures and pipes, or the inside of a plumbing panel. */
  mode: 'plan' | 'panel';
  tool: PlumbTool;
  /** The device the fixture tool places (valve, faucet, siphon), what is connected to it, and which water a valve supplies. */
  fixtureKind: DeviceKind;
  appliance: string;
  valveService: 'cold' | 'hot';
  deviceKind: string;
  /** The service a new pipe gets when it starts at a panel or a free point, and the material and diameter new pipes get per service. */
  service: PlumbService;
  spec: Record<PlumbService, { material: string; dn: number }>;
  markerPanel: string | null;
  panelId: string | null;
  selection: PlumbSelection;
  /** A pipe being drawn on the plan: where it started, its bends so far, and the service. */
  pipeDraft: { from: PlumbEnd; service: PlumbService; bends: Vec[] } | null;
  /** A pipe being drawn in a panel: the port it started at. */
  portDraft: PlumbPortRef | null;
  ortho: boolean;
  sim: boolean;
  viewports: Record<string, PlumbViewport>;
  setMode: (m: 'plan' | 'panel') => void;
  setTool: (t: PlumbTool) => void;
  setFixtureKind: (k: DeviceKind) => void;
  setApplianceKind: (k: string) => void;
  setValveService: (s: 'cold' | 'hot') => void;
  setDeviceKind: (k: string) => void;
  setService: (s: PlumbService) => void;
  setSpec: (s: PlumbService, spec: { material: string; dn: number }) => void;
  setMarkerPanel: (id: string | null) => void;
  setPanel: (id: string | null) => void;
  select: (s: PlumbSelection) => void;
  setPipeDraft: (d: PlumbUI['pipeDraft']) => void;
  setPortDraft: (d: PlumbPortRef | null) => void;
  setOrtho: (v: boolean) => void;
  setSim: (v: boolean) => void;
  setViewport: (id: string, vp: PlumbViewport) => void;
}

export const usePlumbUI = create<PlumbUI>((set) => ({
  mode: 'plan',
  tool: 'select',
  fixtureKind: 'faucet',
  appliance: 'basin',
  valveService: 'cold',
  deviceKind: 'ball',
  service: 'cold',
  spec: { cold: { ...DEFAULT_PIPE.cold }, hot: { ...DEFAULT_PIPE.hot }, waste: { ...DEFAULT_PIPE.waste }, heat: { ...DEFAULT_PIPE.heat } },
  markerPanel: null,
  panelId: null,
  selection: NO_SEL,
  pipeDraft: null,
  portDraft: null,
  ortho: true,
  sim: true,
  viewports: {},
  setMode: (mode) => set({ mode, tool: 'select', selection: NO_SEL, pipeDraft: null, portDraft: null }),
  setTool: (tool) => set({ tool, pipeDraft: null, portDraft: null }),
  setFixtureKind: (fixtureKind) => set({ fixtureKind, tool: 'fixture', pipeDraft: null }),
  setApplianceKind: (appliance) => set({ appliance }),
  setValveService: (valveService) => set({ valveService }),
  setDeviceKind: (deviceKind) => set({ deviceKind, tool: 'device', portDraft: null }),
  setService: (service) => set({ service }),
  setSpec: (s, spec) => set((st) => ({ spec: { ...st.spec, [s]: spec } })),
  setMarkerPanel: (markerPanel) => set({ markerPanel, tool: markerPanel ? 'marker' : 'select' }),
  setPanel: (panelId) => set({ panelId, selection: NO_SEL, portDraft: null }),
  // a plumbing item and a suggestion (a plan item) are never selected together
  select: (selection) => {
    if (selection.kind && useFloorUI.getState().selection.kind) useFloorUI.getState().select(NONE);
    set({ selection });
  },
  setPipeDraft: (pipeDraft) => set({ pipeDraft }),
  setPortDraft: (portDraft) => set({ portDraft }),
  setOrtho: (ortho) => set({ ortho }),
  setSim: (sim) => set({ sim }),
  setViewport: (id, vp) => set((s) => ({ viewports: { ...s.viewports, [id]: vp } })),
}));
