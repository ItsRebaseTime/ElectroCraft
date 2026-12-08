// The equipment catalogue's rooms: a showroom with every piece of furniture and equipment in one large room, and a plumbing panel with every
// plumbing component. Built by catalogueShowroom.test.ts with WRITE_EXAMPLES=1 into equipment-catalogue.ec; the tests keep them complete.
import { addFloorShape, createFloorPlan } from './floor';
import { addObject, allFurniture, FURNITURE_CATEGORIES, resolveFurniture } from './furniture';
import './furnitureLibrary';
import { createDevice, createPlumbPanel, deviceSize, DEVICE_GROUPS, PLUMB_DEVICES } from './plumbDevices';
import { addOpening, addWall, mmToPx } from './walls';
import type { FloorPlan, Project } from './types';

export const SHOWROOM = 'Showroom';
export const PLUMBING_COMPONENTS = 'Plumbing components';
const PX_PER_M = 50;
const GAP = 700;
const ROOM_W = 42_000;

/** Every furniture and equipment definition of the program in one room, in rows by category, each with its name. */
export function addShowroom(project: Project): FloorPlan {
  project.floorPlans = project.floorPlans.filter((p) => p.name !== SHOWROOM);
  const plan = createFloorPlan(SHOWROOM);
  plan.pxPerM = PX_PER_M;
  const px = (mm: number) => mmToPx(plan, mm);
  const margin = 2500;
  let y = margin;
  const cats = [...FURNITURE_CATEGORIES, ...new Set(allFurniture(project).map((d) => d.category).filter((c) => !FURNITURE_CATEGORIES.includes(c)))];
  for (const cat of cats) {
    const defs = allFurniture(project).filter((d) => d.category === cat).sort((a, b) => a.name.localeCompare(b.name));
    if (!defs.length) continue;
    const title = addFloorShape(plan, 'text', px(margin), px(y + 200));
    title.text = cat.toUpperCase();
    title.fontSize = 18;
    y += 800;
    let x = margin;
    let rowDepth = 0;
    const rowItems: { def: (typeof defs)[number]; w: number; d: number; x: number }[] = [];
    const flush = () => {
      for (const it of rowItems) {
        const o = addObject(plan, it.def, px(it.x + it.w / 2), px(y + rowDepth / 2));
        o.label = it.def.name;
      }
      y += rowDepth + GAP + 500; // room under the row for the names
      rowItems.length = 0;
      rowDepth = 0;
      x = margin;
    };
    for (const def of defs) {
      const r = resolveFurniture(def, {});
      if (x + r.width > ROOM_W - margin && rowItems.length) flush();
      rowItems.push({ def, w: r.width, d: r.depth, x });
      x += r.width + GAP;
      rowDepth = Math.max(rowDepth, r.depth);
    }
    flush();
  }
  const W = ROOM_W;
  const H = y + margin / 2;
  plan.w = Math.ceil(px(W + margin));
  plan.h = Math.ceil(px(H + margin));
  const o = margin / 2; // the walls are this far out from the first things
  const corners = [[o, o], [W - o, o], [W - o, H], [o, H]] as const;
  corners.forEach((c, i) => {
    const n = corners[(i + 1) % 4];
    addWall(plan, px(c[0]), px(c[1]), px(n[0]), px(n[1]));
  });
  addOpening(plan, 'door', { x: px(W / 2), y: px(H) }, 20);
  (plan.rooms ??= []).push({ id: 'showroom', x: Math.round(px(W / 2)), y: Math.round(px(o + 200)), name: SHOWROOM });
  project.floorPlans.push(plan);
  return plan;
}

/** Every component of the plumbing panel (but the pipe from a plan, which only stands for one) on one large board, in rows by group. */
export function addPlumbingComponents(project: Project) {
  project.plumbingPanels = (project.plumbingPanels ?? []).filter((p) => p.name !== PLUMBING_COMPONENTS);
  const panel = createPlumbPanel(PLUMBING_COMPONENTS, { room: 'Showroom', notes: 'Every component of the plumbing panel, in rows by group. Copy what you need.' });
  const BOARD_W = 3900; // the board can be 4 m wide at most
  let y = 150;
  const pad = 120;
  for (const group of DEVICE_GROUPS) {
    const defs = PLUMB_DEVICES.filter((d) => d.group === group && d.id !== 'pipe-end');
    if (!defs.length) continue;
    let x = pad;
    let rowH = 0;
    const row: ReturnType<typeof createDevice>[] = [];
    const flush = () => {
      for (const d of row) d.y = Math.round(y + (rowH - deviceSize(d).h) / 2);
      panel.devices.push(...row);
      y += rowH + pad;
      row.length = 0;
      rowH = 0;
      x = pad;
    };
    for (const def of defs) {
      const d = createDevice(def.id, 0, 0, { label: def.name });
      const s = deviceSize(d);
      if (x + s.w > BOARD_W - pad && row.length) flush();
      d.x = Math.round(x);
      row.push(d);
      x += s.w + pad;
      rowH = Math.max(rowH, s.h);
    }
    flush();
  }
  panel.size = { w: BOARD_W + 100, h: Math.min(4000, Math.ceil(y + 100)), d: 400 };
  (project.plumbingPanels ??= []).push(panel);
  return panel;
}
