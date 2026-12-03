// The plumbing of the example projects. Run with WRITE_EXAMPLES=1 to rebuild it into the .ec files (then check the diff).
import { readFileSync, writeFileSync } from 'node:fs';
import { describe, expect, it } from 'vitest';
import { parseProject, serializeProject } from './project';
import { addExamplePlumbing } from './plumbExamples';
import { plumbingBom } from './plumbBom';
import { simulatePlumbing } from './plumbSim';
import type { Project } from './types';

const DIR = 'src/assets/examples/';

const apartment = (p: Project) =>
  addExamplePlumbing(p, {
    panel: { name: 'Water panel', code: 'WP1', room: 'Utility room', litres: 80 },
    plans: [
      {
        planId: p.floorPlans[0].id,
        marker: { x: 1290, y: 470 },
        trunks: { cold: 470, hot: 425, waste: 500 },
        fixtures: [
          ['shower', 750, 355, 'SH1'], ['basin', 850, 365, 'WB1'], ['wc', 925, 350, 'WC1'],
          ['kitchen-sink', 1050, 370, 'KS1'], ['dishwasher', 1150, 370, 'DW1'],
          ['washer', 900, 570, 'WM1'], ['utility-sink', 1000, 570, 'US1'],
        ],
      },
    ],
  });

const house = (p: Project) => {
  const ground = p.floorPlans.find((f) => f.name === 'Ground floor')!;
  const first = p.floorPlans.find((f) => f.name === 'First floor')!;
  addExamplePlumbing(p, {
    panel: { name: 'Water panel', code: 'WP1', room: 'Bathroom', litres: 150 },
    plans: [
      {
        planId: ground.id,
        marker: { x: 960, y: 790 },
        trunks: { cold: 745, hot: 725, waste: 830 },
        fixtures: [
          ['shower', 745, 485, 'SH1'], ['basin', 840, 480, 'WB1'], ['wc', 925, 485, 'WC1'],
          ['kitchen-sink', 690, 90, 'KS1'], ['dishwasher', 780, 90, 'DW1'],
          ['washer', 780, 790, 'WM1'], ['tap', 600, 828, 'OT1'],
        ],
      },
      {
        planId: first.id,
        marker: { x: 960, y: 790 },
        trunks: { cold: 745, hot: 725, waste: 830 },
        fixtures: [['shower', 745, 485, 'SH2'], ['basin', 840, 480, 'WB2'], ['wc', 925, 485, 'WC2']],
      },
    ],
  });
};

const targets: [string, (p: Project) => void][] = [
  ['apartment.ec', apartment],
  ['house-floorplan.ec', house],
];

describe.each(targets)('plumbing of %s', (file, build) => {
  if (process.env.WRITE_EXAMPLES) {
    it('is written', () => {
      const { project } = parseProject(readFileSync(DIR + file, 'utf8'));
      project.plumbingPanels = [];
      for (const pl of project.floorPlans) delete pl.plumbing;
      for (const panel of project.panels) panel.items = panel.items.filter((i) => !i.link?.circuit.startsWith('plumb:'));
      build(project);
      writeFileSync(DIR + file, serializeProject(project) + '\n');
    });
    return;
  }
  const { project } = parseProject(readFileSync(DIR + file, 'utf8'));
  it('has fixtures, branching pipes and a plumbing panel with no problems', () => {
    expect(project.plumbingPanels?.length).toBeGreaterThan(0);
    for (const plan of project.floorPlans) expect(plan.plumbing?.fixtures.length ?? 0).toBeGreaterThan(0);
    for (const panel of project.plumbingPanels!) {
      expect(simulatePlumbing(project, panel).issues).toEqual([]);
      expect(panel.devices.some((d) => d.kind === 'meter-hot')).toBe(true);
    }
  });
  it('needs tees, reducers and an adapter between materials', () => {
    const bom = plumbingBom(project).map((l) => l.text).join('\n');
    expect(bom).toMatch(/tee/);
    expect(bom).toMatch(/wye 45°/);
    expect(bom).toMatch(/reducer/);
    expect(bom).toMatch(/Transition adapter/);
  });
  it('puts the powered devices in the electrical panel', () => {
    const loads = project.panels.flatMap((p) => p.items.filter((i) => i.link?.circuit.startsWith('plumb:')));
    expect(loads.length).toBeGreaterThanOrEqual(3); // heater, descaler, shut-off valve
  });
});
