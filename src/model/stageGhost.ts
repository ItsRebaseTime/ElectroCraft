// Going back to an earlier stage: what belongs to a later stage is not shown and cannot be touched (it is not removed).
import { STAGE } from './stageNo';
import type { FloorCircuit, NeedKind, PlumbPipe, Project } from './types';

/** The stage in which each kind of thing is made: equipment and furniture (HVAC and furniture), plumbing devices, electrical devices and panels on the plan, links, routes. */
export const THING_STAGE = { object: STAGE.hvac, plumb: STAGE.plumbing, fixture: STAGE.plumbing, point: STAGE.electrical, marker: STAGE.electrical } as const;
export const linkStage = (x: Pick<FloorCircuit | PlumbPipe, 'routed'>): typeof STAGE.connections | typeof STAGE.routing => (x.routed === false ? STAGE.connections : STAGE.routing);

/** Is a kind of device a plumbing one (water, drain), as opposed to an electrical one? */
export const isPlumbingKind = (k: NeedKind): boolean => k === 'cold' || k === 'hot' || k === 'waste';
/** Heating water and the ducts of a ventilation unit belong to the HVAC stage. */
export const isHvacKind = (k: NeedKind): boolean => k === 'heat' || k.startsWith('air-');
/** The stage a suggested device is made in: heating and ventilation in the HVAC stage, water and drain in the plumbing stage, the rest in the electrical stage. */
export const suggestionStage = (s: { kind: NeedKind }): typeof STAGE.hvac | typeof STAGE.plumbing | typeof STAGE.electrical => (isHvacKind(s.kind) ? STAGE.hvac : isPlumbingKind(s.kind) ? STAGE.plumbing : STAGE.electrical);

/** Is a thing of stage `made` ghosted while the project is at its stage? (A project without a stage shows everything.) */
export const isGhost = (project: Pick<Project, 'stage'>, made: number): boolean => !!project.stage && made > project.stage;

/** Opacity of what belongs to a later stage: invisible. */
export const GHOST_OPACITY = 0;
