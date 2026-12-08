import { readFileSync, writeFileSync } from 'node:fs';
import { describe, expect, it } from 'vitest';
import { parseProject, serializeProject } from './project';
import { allFurniture, objectsOf } from './furniture';
import './furnitureLibrary';
import { PLUMB_DEVICES } from './plumbDevices';
import { addPlumbingComponents, addShowroom, PLUMBING_COMPONENTS, SHOWROOM } from './catalogueShowroom';
import { detectRooms } from './walls';
import { solverCheck } from './catalogueCheck';

const FILE = 'src/assets/examples/equipment-catalogue.ec';

if (process.env.WRITE_EXAMPLES) {
  describe('the catalogue is written', () => {
    it('with the showroom and the plumbing components', () => {
      const { project } = parseProject(readFileSync(FILE, 'utf8'));
      addShowroom(project);
      addPlumbingComponents(project);
      writeFileSync(FILE, serializeProject(project) + '\n');
    });
  });
}

describe('the equipment catalogue rooms', () => {
  const { project } = parseProject(readFileSync(FILE, 'utf8'));
  it('the showroom has every piece of furniture and equipment, each named, none on top of another', () => {
    const plan = project.floorPlans.find((p) => p.name === SHOWROOM);
    expect(plan, 'a floor plan called Showroom: WRITE_EXAMPLES=1 npx vitest run src/model/catalogueShowroom.test.ts').toBeTruthy();
    const have = new Set(objectsOf(plan!).map((o) => o.def));
    const missing = allFurniture(project).filter((d) => !have.has(d.id)).map((d) => d.id);
    expect(missing, 'add these to the Showroom (WRITE_EXAMPLES=1)').toEqual([]);
    expect(objectsOf(plan!).every((o) => !!o.label)).toBe(true);
    expect(detectRooms(plan!).some((r) => r.name === SHOWROOM)).toBe(true);
    expect(solverCheck(project, plan!)).toEqual([]);
  });
  it('the plumbing components panel has every plumbing device', () => {
    const panel = project.plumbingPanels?.find((p) => p.name === PLUMBING_COMPONENTS);
    expect(panel, 'a plumbing panel called Plumbing components').toBeTruthy();
    const have = new Set(panel!.devices.map((d) => d.kind));
    const missing = PLUMB_DEVICES.filter((d) => d.id !== 'pipe-end' && !have.has(d.id)).map((d) => d.id);
    expect(missing).toEqual([]);
    // inside the board
    for (const d of panel!.devices) {
      expect(d.x).toBeGreaterThanOrEqual(0);
      expect(d.y).toBeGreaterThanOrEqual(0);
      expect(d.x).toBeLessThan(panel!.size!.w);
      expect(d.y).toBeLessThan(panel!.size!.h);
    }
  });
});
