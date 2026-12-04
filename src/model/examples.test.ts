import { readFileSync, readdirSync } from 'node:fs';
import { describe, expect, it } from 'vitest';
import { syncFloorLinks } from './floorSync';
import { circuitCables, circuitOf, isPowerMedium } from './floor';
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

  it('the apartment has outlets of every kind in logical places, all connected', () => {
    const { project } = parseProject(readFileSync(dir + 'apartment.ec', 'utf8'));
    const plan = project.floorPlans[0];
    const kinds = new Set(plan.points.map((p) => p.kind));
    for (const k of ['socket', 'light', 'speaker', 'network', 'wifi', 'tv', 'fiber']) expect(kinds.has(k), k).toBe(true);
    expect(plan.points.every((p) => p.x > 60 && p.x < 1340 && p.y > 60 && p.y < 840)).toBe(true); // all inside the walls
    expect(plan.points.every((p) => circuitOf(plan, p.id) || plan.circuits.some((c) => c.hub === p.id))).toBe(true); // in a circuit, or the far end of a speaker cable
    expect(plan.points.find((p) => p.label === 'HOB')).toMatchObject({ phases: 2, watts: 5000 });
    expect(plan.panels).toHaveLength(2);
    expect(plan.circuits.filter((c) => c.medium === 'audio').every((c) => c.hub && !c.panel)).toBe(true);
    // a speaker device at both ends of every speaker cable, one device for each cable
    const audio = plan.circuits.filter((c) => c.medium === 'audio');
    expect(audio.length).toBeGreaterThanOrEqual(4);
    expect(new Set(audio.map((c) => c.hub)).size).toBe(audio.length);
    expect(plan.points.some((p) => (p.kind as string) === 'amp')).toBe(false);
    // the board has a breaker for every power circuit, and the patch panel takes every data cable
    const board = project.panels.find((p) => p.code === 'DB1')!;
    expect(board.items.filter((i) => i.link && !i.link.circuit.startsWith('plumb:') && i.defId === 'load')).toHaveLength(plan.circuits.filter((c) => isPowerMedium(c.medium)).length);
    const media = project.panels.find((p) => p.code === 'MC')!;
    const cables = media.items.filter((i) => i.link);
    expect(cables.length).toBe(plan.circuits.filter((c) => c.panel && !isPowerMedium(c.medium) && c.medium !== 'audio').reduce((a, c) => a + circuitCables(plan, c), 0));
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

describe('the walls of the floor plan examples', () => {
  const walls = import('./walls');
  it.each([
    ['house-floorplan.ec', ['Living room', 'Kitchen', 'Bedroom 1', 'Home office', 'Hall', 'Bathroom', 'Bedroom 2']],
    ['apartment.ec', ['Bedroom 1', 'Office', 'Bathroom', 'Kitchen', 'Hall', 'Living room', 'Utility room']],
  ])('%s has its walls traced: seven named rooms, all doors and windows on walls', async (f, names) => {
    const { detectRooms, wallsOf, openingsOf } = await walls;
    const { project, warnings } = parseProject(readFileSync(dir + f, 'utf8'));
    expect(warnings).toEqual([]);
    const plan = project.floorPlans[0];
    const rooms = detectRooms(plan);
    expect(rooms.map((r) => r.name).sort()).toEqual([...names].sort());
    expect(wallsOf(plan).length).toBeGreaterThanOrEqual(10);
    const ids = new Set(wallsOf(plan).map((w) => w.id));
    expect(openingsOf(plan).every((o) => ids.has(o.wallId))).toBe(true);
    expect(openingsOf(plan).filter((o) => o.kind === 'window').length).toBeGreaterThanOrEqual(7);
    // the picture's scale is 100 px per metre: rooms are of a believable size
    for (const r of rooms) expect(r.areaM2).toBeGreaterThan(3);
  });
});
