// The "modern house" example is built here by running the real stages (walls, zones, furniture, suggested devices, connections, routes).
import { STAGE } from './stageNo';
// Run with WRITE_EXAMPLES=1 to rebuild src/assets/examples/modern-house.ec, then check the diff.
import { readFileSync, writeFileSync } from 'node:fs';
import { describe, expect, it } from 'vitest';
import { addFloorPlan0, modernize } from './exampleModern';
import { parseProject, serializeProject } from './project';
import { reviewProject } from './review';
import { routeSummary } from './routing/autoroute';

const FILE = 'src/assets/examples/modern-house.ec';
const REBUILT = ['house-floorplan.ec', 'apartment.ec'];

if (process.env.WRITE_EXAMPLES) {
  describe('modern house example', () => {
    it('is written', () => {
      const { project, report } = addFloorPlan0();
      console.log(JSON.stringify(report));
      writeFileSync(FILE, serializeProject(project) + '\n');
    });
    it.each(REBUILT)('brings %s into the new system', (f) => {
      const { project } = parseProject(readFileSync('src/assets/examples/' + f, 'utf8'));
      const rep = JSON.stringify(modernize(project)); writeFileSync('/tmp/modernize-' + f + '.json', rep);
      writeFileSync('src/assets/examples/' + f, serializeProject(project) + '\n');
    });
  });
} else {
  describe('modern house example', () => {
    const { project, warnings } = parseProject(readFileSync(FILE, 'utf8'));
    const plan = project.floorPlans[0];
    it('loads cleanly in the last stage', () => {
      expect(warnings).toEqual([]);
      expect(project.stage).toBe(STAGE.review);
    });
    it('has every thing the stages make', () => {
      expect(plan.walls!.some((w) => w.bulge)).toBe(true);
      expect(plan.zones!.map((z) => z.kind).sort()).toEqual(['heat-film', 'heat-water', 'nogo']);
      expect(plan.objects!.length).toBeGreaterThan(20);
      expect(plan.plumbing!.pipes.some((p) => p.service === 'air-supply')).toBe(true);
      expect(plan.plumbing!.pipes.some((p) => p.service === 'heat' && [p.a, p.b].some((e) => 'fixture' in e))).toBe(true);
      expect(plan.points.length).toBeGreaterThan(15);
      expect(plan.plumbing!.nodes.some((n) => n.kind === 'port')).toBe(true);
    });
    it('is routed completely and has nothing left to fix', () => {
      for (const t of routeSummary(plan)) expect(t.routed, t.type).toBe(t.total);
      expect(reviewProject(project).filter((c) => c.level === 'error')).toEqual([]);
      expect((plan.suggestions ?? []).filter((s) => s.status === 'suggested')).toEqual([]);
    });
  });
}

