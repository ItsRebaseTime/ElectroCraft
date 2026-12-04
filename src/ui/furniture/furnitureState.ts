import { create } from 'zustand';
import { parseFurniture, serializeFurniture } from '../../model/furnitureSanitize';
import { furnitureDef } from '../../model/furniture';
import { openTextFile, saveFile } from '../../io/files';
import { useStore } from '../../store/store';
import type { FurnitureDef } from '../../model/types';

interface FurnitureUI {
  open: boolean;
  /** The piece being changed (a copy of it is edited); null for a new one. */
  editingId: string | null;
  openEditor: (id?: string | null) => void;
  close: () => void;
}

export const useFurnitureUI = create<FurnitureUI>((set) => ({
  open: false,
  editingId: null,
  openEditor: (id = null) => set({ open: true, editingId: id }),
  close: () => set({ open: false, editingId: null }),
}));

export const FURNITURE_FILE = { name: 'HomeCraft furniture', extension: 'ecf', mime: 'application/json' };

/** Keep a designed piece in the project (replacing the one with its id). */
export function saveFurnitureDef(def: FurnitureDef) {
  const { builtin: _b, ...clean } = def;
  void _b;
  useStore.getState().mutate((d) => {
    const list = (d.furnitureDefs ??= []);
    const i = list.findIndex((q) => q.id === clean.id);
    if (i >= 0) list[i] = clean;
    else list.push(clean);
  });
}

export function removeFurnitureDef(id: string) {
  useStore.getState().mutate((d) => {
    d.furnitureDefs = (d.furnitureDefs ?? []).filter((q) => q.id !== id);
    // what stands on the plans goes with it
    for (const p of d.floorPlans) if (p.objects) p.objects = p.objects.filter((o) => o.def !== id);
  });
}

export async function exportFurnitureToFile(defs: FurnitureDef[]) {
  await saveFile('furniture.ecf', serializeFurniture(defs), FURNITURE_FILE);
}

export async function importFurnitureFromFile() {
  const notify = useStore.getState().notify;
  try {
    const f = await openTextFile(FURNITURE_FILE);
    if (!f) return;
    const defs = parseFurniture(f.text);
    for (const d of defs) {
      // a piece with the id of one that comes with the program (or one of the project) gets a new id
      let id = d.id;
      while (furnitureDef(useStore.getState().project, id)) id = `${d.id}-${Math.random().toString(36).slice(2, 5)}`;
      saveFurnitureDef({ ...d, id });
    }
    notify(`${defs.length} piece${defs.length === 1 ? '' : 's'} of furniture added to the project.`, 'info');
  } catch (e) {
    notify(e instanceof Error ? e.message : 'The file could not be read.', 'error');
  }
}
