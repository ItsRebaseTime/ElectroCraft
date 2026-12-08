import { create } from 'zustand';
import { useStore } from '../../store/store';
import { createRoof } from '../../model/roof';
import { solveRoof, type RoofSolveReport } from '../../model/roofSolve';
import type { Roof } from '../../model/types';

export type RoofTool = 'select' | 'pan' | 'face' | 'scale';
export interface RoofSelection {
  kind: 'node' | 'face' | 'edge' | 'length' | null;
  id: string | null;
  /** An edge: its two nodes. */
  b?: string;
}
export interface RoofViewport {
  x: number;
  y: number;
  /** Pixels per mm. */
  z: number;
}

interface RoofUI {
  tool: RoofTool;
  selection: RoofSelection;
  /** The face being drawn: ids of nodes that exist, or places where a node will be made when the face is closed. */
  draft: ({ node: string } | { x: number; y: number })[];
  scaleDraft: { a: { x: number; y: number }; b?: { x: number; y: number } } | null;
  vp: RoofViewport | null;
  /** 3D: the first corner picked for a line between two corners. */
  pickedNode: string | null;
  report: RoofSolveReport | null;
  setTool: (t: RoofTool) => void;
  select: (s: RoofSelection) => void;
  setDraft: (d: RoofUI['draft']) => void;
  setScaleDraft: (d: RoofUI['scaleDraft']) => void;
  setVp: (v: RoofViewport | null) => void;
  setPicked: (id: string | null) => void;
  setReport: (r: RoofSolveReport | null) => void;
}

export const useRoofUI = create<RoofUI>((set) => ({
  tool: 'select',
  selection: { kind: null, id: null },
  draft: [],
  scaleDraft: null,
  vp: null,
  pickedNode: null,
  report: null,
  setTool: (tool) => set({ tool, draft: [], scaleDraft: null }),
  select: (selection) => set({ selection }),
  setDraft: (draft) => set({ draft }),
  setScaleDraft: (scaleDraft) => set({ scaleDraft }),
  setVp: (vp) => set({ vp }),
  setPicked: (pickedNode) => set({ pickedNode }),
  setReport: (report) => set({ report }),
}));

/** Change the roof (made if there is none), solve the heights again, and remember how well the measures fit. */
export function editRoof(fn: (roof: Roof) => void, record = true) {
  let report: RoofSolveReport | null = null;
  useStore.getState().mutate((d) => {
    d.roof ??= createRoof();
    fn(d.roof);
    report = solveRoof(d.roof);
  }, record);
  useRoofUI.getState().setReport(report);
}
