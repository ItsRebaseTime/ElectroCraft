import { create } from 'zustand';

/** View-only state of the 3D mode (camera, toggles). Nothing here is saved or goes into the undo history. */
interface View3D {
  /** The workspace is shown in 3D instead of the flat editor. */
  on: boolean;
  /** Panel 3D: draw the wires. */
  wires: boolean;
  /** Panel 3D: the plastic cover with slots for the faceplates. */
  cover: boolean;
  /** Panel 3D: draw the enclosure door (closed) in front of the devices. */
  door: boolean;
  /** Floor 3D */
  ceilings: boolean;
  floors: boolean;
  outlets: boolean;
  cables: boolean;
  /** Plumbing: show the fixtures and pipes. */
  pipes: boolean;
  /** Make the walls see-through so the routes inside them show. */
  inWalls: boolean;
  panelDetail: boolean;
  image: boolean;
  imageOpacity: number;
  roomLabels: boolean;
  /** Distance between the layers (mm per step), an exploded view. */
  spread: number;
  /** Section: walls are cut at this height (mm); null = whole. */
  cutAt: number | null;
  /** Vertical sections: the plan is cut at this x / z (mm); null = whole. */
  cutX: number | null;
  cutZ: number | null;
  /** The measure tool is on, and the last distance measured (mm). */
  measure: boolean;
  measured: number | null;
  /** Show every floor plan stacked into a building, not just the one being edited. */
  building: boolean;
  set: (patch: Partial<Omit<View3D, 'set' | 'setOn' | 'setWires' | 'setDoor'>>) => void;
  setOn: (on: boolean) => void;
  setWires: (v: boolean) => void;
  setDoor: (v: boolean) => void;
}

export const useView3D = create<View3D>((set) => ({
  on: false,
  wires: true,
  door: false,
  cover: false,
  ceilings: true,
  floors: true,
  outlets: true,
  cables: true,
  pipes: true,
  inWalls: true,
  panelDetail: true,
  image: true,
  imageOpacity: 0.6,
  roomLabels: true,
  spread: 0,
  cutAt: null,
  cutX: null,
  cutZ: null,
  measure: false,
  measured: null,
  building: false,
  set: (patch) => set(patch),
  setOn: (on) => set({ on }),
  setWires: (wires) => set({ wires }),
  setDoor: (door) => set({ door }),
}));
