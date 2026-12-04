// The plumbing of the example projects. Run with WRITE_EXAMPLES=1 to rebuild it into the .ec files (then check the diff).
import { readFileSync, writeFileSync } from 'node:fs';
import { describe, expect, it } from 'vitest';
import { parseProject, serializeProject } from './project';
import { addExamplePlumbing } from './plumbExamples';
import { plumbingBom } from './plumbBom';
import { simulatePlumbing } from './plumbSim';
import type { Project } from './types';

const DIR = 'src/assets/examples/';

// Positions follow the furniture of the plan pictures: the bath and the counter with its sink are drawn on the north walls, the basin and
// the WC in the bathroom, the boiler next to the door of the utility room (the water panel stands beside it).
const apartment = (p: Project) =>
  addExamplePlumbing(p, {
    panel: { name: 'Water panel', code: 'WP1', room: 'Utility room', litres: 80 },
    plans: [
      {
        planId: p.floorPlans[0].id,
        marker: { x: 1030, y: 585 },
        trunks: { cold: 470, hot: 430, waste: 500 },
        exitLabel: 'Sewer exit',
        fixtures: [
          ['bath', 850, 110, 'BT1'], ['basin', 763, 322, 'WB1'], ['wc', 926, 322, 'WC1'],
          ['kitchen-sink', 1110, 97, 'KS1'], ['dishwasher', 1050, 97, 'DW1'],
          ['washer', 1200, 575, 'WM1'], ['utility-sink', 1290, 575, 'US1'],
        ],
      },
    ],
  });

// The house has its wet wall at the wall between the kitchen and the bathroom, with the water panel in the bathroom beside it.
const house = (p: Project) => {
  const ground = p.floorPlans.find((f) => f.name === 'Ground floor')!;
  const first = p.floorPlans.find((f) => f.name === 'First floor')!;
  addExamplePlumbing(p, {
    panel: { name: 'Water panel', code: 'WP1', room: 'Bathroom', litres: 150 },
    plans: [
      {
        planId: ground.id,
        marker: { x: 950, y: 640 },
        trunks: { cold: 560, hot: 540, waste: 505 },
        exitLabel: 'Sewer exit',
        fixtures: [
          ['shower', 735, 475, 'SH1'], ['basin', 820, 475, 'WB1'], ['wc', 895, 475, 'WC1'],
          ['kitchen-sink', 620, 395, 'KS1'], ['dishwasher', 680, 395, 'DW1'],
          ['washer', 780, 740, 'WM1'], ['tap', 900, 825, 'OT1'],
        ],
      },
      {
        planId: first.id,
        marker: { x: 950, y: 640 },
        trunks: { cold: 560, hot: 540, waste: 505 },
        exitLabel: 'Stack to the ground floor',
        fixtures: [['shower', 735, 475, 'SH2'], ['basin', 820, 475, 'WB2'], ['wc', 895, 475, 'WC2']],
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
