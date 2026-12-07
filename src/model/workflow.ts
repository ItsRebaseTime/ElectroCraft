// The guided workflow: seven stages, what each asks of the user (a checklist worked out from the project), and `reconcile`, which
// carries edits of an earlier stage into the later ones (the suggestions follow moved furniture and walls).
import { objectsOf } from './furniture';
import { placeDevices } from './placement';
import { isHvacKind, isPlumbingKind } from './stageGhost';
import { dropStaleRoutes, routeSummary } from './routing/autoroute';
import { reviewProject } from './review';
import { zonesOf } from './zones';
import type { FloorPlan, Project } from './types';

export type Stage = 1 | 2 | 3 | 4 | 5 | 6 | 7 | 8 | 9 | 10;
export interface StageInfo {
  no: Stage;
  name: string;
  hint: string;
}
/** The stage numbers by what is done in them. */
export const STAGE = { floor: 1, hvac: 2, furniture: 3, plumbing: 4, plumbingPanel: 5, electrical: 6, electricalPanel: 7, connections: 8, routing: 9, review: 10 } as const;
export const LAST_STAGE = 10;
export const STAGES: StageInfo[] = [
  { no: 1, name: 'Floor plan', hint: 'Set up the floors, draw the walls, doors and windows.' },
  { no: 2, name: 'HVAC', hint: 'Place the heat pump, the ventilation unit, the diffusers, fans and air conditioners, and mark the floor heating zones; their pipes, ducts and cables are connected in the stages that follow.' },
  { no: 3, name: 'Furniture', hint: 'Place furniture and appliances. They snap to walls; their needs drive the next stages.' },
  { no: 4, name: 'Plumbing devices', hint: 'Suggest the water and drain connections of the appliances, then accept or reject them. Place the waste exit, and the plumbing panel on the plan, yourself; draw pipes and add fixtures by hand if you like.' },
  { no: 5, name: 'Plumbing panel', hint: 'Fill the plumbing panel: the valves, manifolds, filters, meters and pumps where the pipes of the house come together.' },
  { no: 6, name: 'Electrical devices', hint: 'Suggest sockets, switches, lights and network outlets from the furniture and the rooms, then accept or reject them. Place the electrical panel on the plan yourself.' },
  { no: 7, name: 'Electrical panel', hint: 'Fill the electrical panel: the breakers, RCDs and other devices on its rails, and the wires between them.' },
  { no: 8, name: 'Connections', hint: 'Arrange the connections: dashed links between the devices and the panels. Delete a wrong link or connect by hand.' },
  { no: 9, name: 'Routing', hint: 'Route the links inside the walls, under the floor and above the ceiling. Waste first, then water, then cables.' },
  { no: 10, name: 'Review', hint: 'Check what is open, choose what to show, and export.' },
];
/** The one workspace each stage works in: no tabs to switch (the plumbing stage draws on the plan, the panel stages are the panels). */
export function workspaceOf(stage: Stage): { view: 'floor' | 'plumbing' | 'panel'; plumbMode?: 'plan' | 'panel' } {
  if (stage === STAGE.plumbing) return { view: 'plumbing', plumbMode: 'plan' };
  if (stage === STAGE.plumbingPanel) return { view: 'plumbing', plumbMode: 'panel' };
  if (stage === STAGE.electricalPanel) return { view: 'panel' };
  return { view: 'floor' };
}
/** The floor-plan tools each stage uses (the toolbar shows only these; free editing shows all). 'optimize' is the cable optimizer button. */
export const FLOOR_TOOLS: Record<Stage, readonly string[]> = {
  1: ['select', 'pan', 'shape', 'wall', 'door', 'window', 'stair', 'scale'],
  2: ['select', 'pan', 'object', 'zone'],
  3: ['select', 'pan', 'object'],
  4: ['select', 'pan'],
  5: ['select', 'pan'],
  6: ['select', 'pan', 'point', 'panel'],
  7: ['select', 'pan'],
  8: ['select', 'pan', 'circuit'],
  9: ['select', 'pan', 'optimize'],
  10: ['select', 'pan'],
};
export const toolInStage = (stage: Stage | undefined, tool: string) => !stage || FLOOR_TOOLS[stage].includes(tool);
/** Parts of the window a stage has no use for: the project tree and the module library belong to the electrical panel, the PDF export to the review. */
export const showsTree = (stage: Stage | undefined) => !stage || stage === STAGE.electricalPanel;
export const showsModules = showsTree;
export const showsExport = (stage: Stage | undefined) => !stage || stage === STAGE.review || stage === STAGE.electricalPanel;
/** The stage a project opens in when it was saved without one: the guided bar is always on. A board only: its panel; a building: the review. */
export function defaultStage(project: Project): Stage {
  if (project.stage) return project.stage;
  if (!project.floorPlans.length) return project.panels.some((p) => p.items.length) ? STAGE.electricalPanel : STAGE.floor;
  return STAGE.review;
}
export const stageInfo = (n: Stage): StageInfo => STAGES[n - 1];

export interface ChecklistItem {
  text: string;
  done: boolean;
}

const count = (project: Project, f: (p: FloorPlan) => number) => project.floorPlans.reduce((a, p) => a + f(p), 0);

/** What the stage asks for, and whether it is done. */
export function checklist(project: Project, stage: Stage): ChecklistItem[] {
  const plans = project.floorPlans.length;
  switch (stage) {
    case STAGE.floor:
      return [
        { text: 'Add the floors of the building', done: plans > 0 },
        { text: 'Draw the outer and inner walls', done: count(project, (p) => (p.walls ?? []).length) > 0 },
        { text: 'Place doors and windows', done: count(project, (p) => (p.openings ?? []).length) > 0 },
      ];
    case STAGE.hvac:
      return [
        { text: 'Place the heating and ventilation equipment (heat pump, ventilation unit, diffusers, fans, air conditioners)', done: count(project, (p) => objectsOf(p).filter((o) => o.def.startsWith('hvac-')).length) > 0 },
        { text: 'Mark floor heating zones, if you have them (optional)', done: count(project, (p) => zonesOf(p).length) > 0 },
      ];
    case STAGE.furniture:
      return [{ text: 'Place the furniture and appliances', done: count(project, (p) => objectsOf(p).length) > 0 }];
    case STAGE.plumbing: {
      const plumbing = (p: FloorPlan) => (p.suggestions ?? []).filter((q) => isPlumbingKind(q.kind));
      const made = (p: FloorPlan) => plumbing(p).length + (p.plumbing?.fixtures.length ?? 0);
      return [
        { text: 'Suggest the water and drain connections', done: count(project, made) > 0 },
        { text: 'Accept or reject every suggestion', done: count(project, made) > 0 && count(project, (p) => plumbing(p).filter((q) => q.status === 'suggested').length) === 0 },
        { text: 'Place the waste exit', done: count(project, (p) => p.plumbing?.nodes.filter((n) => n.kind === 'exit').length ?? 0) > 0 },
        { text: 'Place the plumbing panel (the water supply) on the plan', done: count(project, (p) => p.plumbing?.markers.length ?? 0) > 0 },
      ];
    }
    case STAGE.plumbingPanel:
      return [{ text: 'Fill the plumbing panel with its valves, manifolds and meters', done: (project.plumbingPanels ?? []).some((q) => q.devices.length > 0) }];
    case STAGE.electrical: {
      const electrical = (p: FloorPlan) => (p.suggestions ?? []).filter((q) => !isPlumbingKind(q.kind) && !isHvacKind(q.kind));
      return [
        { text: 'Suggest the electrical devices (or place them yourself)', done: count(project, (p) => electrical(p).length + p.points.length) > 0 },
        { text: 'Accept or reject every suggestion', done: count(project, (p) => electrical(p).length + p.points.length) > 0 && count(project, (p) => electrical(p).filter((q) => q.status === 'suggested').length) === 0 },
        { text: 'Place the electrical panel on the plan', done: count(project, (p) => p.panels.length) > 0 },
      ];
    }
    case STAGE.electricalPanel:
      return [{ text: 'Fill the electrical panel with its breakers and devices', done: project.panels.some((q) => q.items.length > 0) }];
    case STAGE.connections:
      return [{ text: 'Arrange the connections', done: count(project, (p) => p.circuits.length + (p.plumbing?.pipes.length ?? 0)) > 0 }];
    case STAGE.routing: {
      const total = count(project, (p) => routeSummary(p).reduce((a, t) => a + t.total, 0));
      const routed = count(project, (p) => routeSummary(p).reduce((a, t) => a + t.routed, 0));
      return [{ text: 'Route all links', done: total > 0 && routed === total }];
    }
    default: {
      const open = reviewProject(project).filter((c) => c.level === 'error').length;
      return [{ text: 'No problems left in the review', done: open === 0 }];
    }
  }
}

/** How many items of the stages before `stage` still need attention (from the review). */
export const attention = (project: Project, stage: Stage) => reviewProject(project).filter((c) => c.stage < stage);

// ---------------------------------------------------------------- propagation

/** What of a plan the suggestions depend on, as one string. */
const basis = (p: FloorPlan): string =>
  JSON.stringify([
    (p.walls ?? []).map((w) => [w.id, w.x1, w.y1, w.x2, w.y2, w.bulge, w.thicknessMm]),
    (p.openings ?? []).map((o) => [o.id, o.wallId, o.t, o.widthMm]),
    objectsOf(p).map((o) => [o.id, o.def, o.x, o.y, o.rot, o.params]),
  ]);

/**
 * After an edit: in a project that follows the workflow, plans whose walls, openings or furniture changed get their suggestions
 * worked out again (moved ones follow, accepted outlets move with them). Returns the plans that were updated.
 */
export function reconcile(before: Project, after: Project): string[] {
  const done: string[] = [];
  if (after.stage) {
    for (const plan of after.floorPlans) {
      if (!plan.suggestions?.length) continue;
      const old = before.floorPlans.find((p) => p.id === plan.id);
      if (old && basis(old) === basis(plan)) continue;
      placeDevices(after, plan, { rooms: true });
      done.push(plan.id);
    }
  }
  // routes whose ends no longer meet what they connect go back to links
  for (const plan of after.floorPlans) dropStaleRoutes(plan);
  return done;
}
