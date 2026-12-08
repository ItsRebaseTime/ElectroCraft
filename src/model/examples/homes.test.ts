// The example homes are built by running the stages of the workflow on drawn plans. `WRITE_EXAMPLES=1 npx vitest run src/model/examples`
// writes the .ec files; the other tests check what is in them: nothing open in the review, everything routed, every habitable room heated.
import { readFileSync, writeFileSync } from 'node:fs';
import { beforeAll, describe, expect, it } from 'vitest';
import { layoutIssues } from '../furnitureLayout';
import { heatingIssues } from '../heating';
import { parseProject, serializeProject } from '../project';
import { reviewProject } from '../review';
import { routeSummary } from '../routing/autoroute';
import { buildApartment } from './apartment';
import { buildModernHouse } from './modernHouse';
import { buildOldHouse } from './oldHouse';
import type { Project } from '../types';

const DIR = 'src/assets/examples/';
const HOMES: [string, () => Project][] = [['apartment.ec', buildApartment], ['old-house.ec', buildOldHouse], ['modern-house.ec', buildModernHouse]];

if (process.env.WRITE_EXAMPLES) {
  describe('the example homes are written', () => {
    it.each(HOMES)('%s', { timeout: 120000 }, (file, build) => {
      writeFileSync(DIR + file, serializeProject(build()) + '\n');
    });
  });
}

describe.each(HOMES)('%s', (file) => {
  let project!: Project;
  let warnings: string[] = [];
  beforeAll(() => {
    const parsed = parseProject(readFileSync(DIR + file, 'utf8'));
    project = parsed.project;
    warnings = parsed.warnings;
  });
  it('opens without warnings, in the review stage', () => {
    expect(warnings).toEqual([]);
    expect(project.stage).toBe(12);
  });
  it('has nothing open in the review: no problems, nothing unconnected, no furniture in the wrong place', () => {
    expect(reviewProject(project).map((c) => `${c.level}: ${c.text}`)).toEqual([]);
  });
  it('has every cable and pipe routed inside the building', () => {
    for (const plan of project.floorPlans) for (const t of routeSummary(plan)) expect(t.routed, `${plan.name} ${t.type}`).toBe(t.total);
  });
  it('heats every habitable room, with the same kind of heating throughout', () => {
    for (const plan of project.floorPlans) expect(heatingIssues(project, plan).map((i) => i.text)).toEqual([]);
    const kinds = new Set(project.floorPlans.flatMap((p) => [...(p.zones ?? []).filter((z) => z.kind === 'heat-water').map(() => 'floor'), ...(p.objects ?? []).filter((o) => o.def.startsWith('hvac-radiator')).map(() => 'radiators')]));
    expect(kinds.size).toBe(1);
  });
  it('has furniture where it can stand', () => {
    for (const plan of project.floorPlans) expect(layoutIssues(project, plan).map((i) => i.text)).toEqual([]);
  });
});
