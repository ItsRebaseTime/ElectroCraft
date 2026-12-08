import { readFileSync, readdirSync } from 'node:fs';
import { describe, expect, it } from 'vitest';
import { syncFloorLinks } from './floorSync';
import { circuitOf, isPowerMedium } from './floor';
import { layoutPanel, termKey } from './geometry';
import { allDefs } from './defs';
import { parseProject } from './project';

const dir = 'src/assets/examples/';
const files = readdirSync(dir).filter((f) => f.endsWith('.ec'));

describe('the example projects', () => {
  it.each(files)('%s loads cleanly and every wire still ends at a terminal', (f) => {
    const { project, warnings } = parseProject(readFileSync(dir + f, 'utf8'));
    expect(warnings).toEqual([]);
    for (const panel of project.panels) {
      const layout = layoutPanel(panel);
      expect(layout.placed.size, `${f}: ${panel.name}`).toBe(panel.items.length);
      for (const w of panel.wires) {
        expect(layout.terminals.has(termKey(w.from.item, w.from.terminal)) && layout.terminals.has(termKey(w.to.item, w.to.terminal)), `${f}: a wire in ${panel.name}`).toBe(true);
      }
    }
    expect(syncFloorLinks(project), `${f}: panels and floor plans agree`).toBe(false);
  });

  it.each(['apartment.ec', 'old-house.ec', 'modern-house.ec'])('%s: every outlet is on the plan and in a circuit, every power circuit has its breaker, the patch panel takes every data cable', (f) => {
    const { project } = parseProject(readFileSync(dir + f, 'utf8'));
    for (const plan of project.floorPlans) {
      expect(plan.points.length).toBeGreaterThan(20);
      expect(plan.points.every((p) => p.x >= 0 && p.x <= plan.w && p.y >= 0 && p.y <= plan.h), `${f}: all on the plan`).toBe(true);
      expect(plan.points.every((p) => circuitOf(plan, p.id) || plan.circuits.some((c) => c.hub === p.id)), `${f}: in a circuit`).toBe(true);
    }
    const board = project.panels.find((p) => p.code === 'DB1')!;
    const power = project.floorPlans.flatMap((pl) => pl.circuits.filter((c) => isPowerMedium(c.medium)));
    // (the loads of the plumbing panel, pumps and valves, are in the board too)
    expect(board.items.filter((i) => i.link && !i.link.circuit.startsWith('plumb:') && i.defId === 'load')).toHaveLength(power.length);
    // every load has a breaker
    for (const load of board.items.filter((i) => i.link && i.defId === 'load')) expect(board.wires.some((w) => w.to.item === load.id && w.to.terminal.startsWith('L')), `${f}: a breaker for ${load.description}`).toBe(true);
    const media = project.panels.find((p) => p.code === 'MC1')!;
    const cables = media.items.filter((i) => i.link);
    expect(cables.length).toBeGreaterThan(0);
    expect(media.wires.filter((w) => w.to.terminal.startsWith('P')).length).toBe(cables.length);
  });
});

describe('the equipment catalogue', () => {
  it('has every built-in device and every shipped module, one panel per manufacturer', () => {
    const { project } = parseProject(readFileSync(dir + 'equipment-catalogue.ec', 'utf8'));
    const used = new Set(project.panels.flatMap((p) => p.items.map((i) => i.defId)));
    // the devices that are made by the floor plan sync or are not placed by hand
    const skipped = new Set(['floor_port']);
    const missing = allDefs().filter((d) => !d.hidden || d.id === 'keystone').filter((d) => !skipped.has(d.id) && !used.has(d.id)).map((d) => d.id);
    expect(missing, 'add these devices to the catalogue (see src/assets/examples/README.md)').toEqual([]);
    const names = project.panels.map((p) => p.name);
    expect(names).toContain('Generic');
    for (const v of new Set(allDefs().filter((d) => d.vendor).map((d) => d.vendor))) {
      const panel = project.panels.find((p) => p.name === v)!;
      expect(panel, `a panel for ${v}`).toBeTruthy();
      expect(new Set(panel.items.map((i) => i.defId))).toEqual(new Set(allDefs().filter((d) => d.vendor === v).map((d) => d.id)));
    }
  });
});

describe('the rooms of the example homes', () => {
  const walls = import('./walls');
  it.each([
    ['apartment.ec', ['Living room', 'Kitchen', 'Bedroom', 'Hall', 'Bathroom']],
    ['old-house.ec', ['Living room', 'Kitchen', 'Dining room', 'Hall', 'Utility room', 'WC', 'Pantry', 'Bedroom 1', 'Bedroom 2', 'Bedroom 3', 'Landing', 'Bedroom 4', 'Bathroom', 'Stairs', 'Shower room']],
    ['modern-house.ec', ['Living room', 'Cinema', 'Garage', 'Plant room', 'Hall', 'Master bedroom', 'Bedroom 2', 'Bedroom 3', 'Home office', 'Server room', 'Large bathroom', 'Laundry']],
  ])('%s has the rooms of its kind, all doors and windows on walls, rooms of a believable size', async (f, names) => {
    const { detectRooms, wallsOf, openingsOf } = await walls;
    const { project, warnings } = parseProject(readFileSync(dir + f, 'utf8'));
    expect(warnings).toEqual([]);
    const rooms = project.floorPlans.flatMap((plan) => detectRooms(plan).map((r) => ({ ...r, plan })));
    expect(rooms.map((r) => r.name).sort(), f).toEqual([...names].sort());
    for (const plan of project.floorPlans) {
      const ids = new Set(wallsOf(plan).map((w) => w.id));
      expect(openingsOf(plan).every((o) => ids.has(o.wallId))).toBe(true);
    }
    for (const r of rooms) expect(r.areaM2, r.name).toBeGreaterThan(3);
  });
});
