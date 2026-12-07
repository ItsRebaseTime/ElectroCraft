// Going back to an earlier stage: what belongs to a later stage is not shown and cannot be touched (it is not removed).
import type { FloorCircuit, NeedKind, PlumbPipe, Project } from './types';

/** The stage in which each kind of thing is made: equipment and furniture 2 (HVAC) and 3, plumbing devices 4, electrical devices and panels on the plan 6, links 8, routes 9. */
export const THING_STAGE = { object: 2, plumb: 4, fixture: 4, point: 6, marker: 6 } as const;
export const linkStage = (x: Pick<FloorCircuit | PlumbPipe, 'routed'>): 8 | 9 => (x.routed === false ? 8 : 9);

/** Is a kind of device a plumbing one (water, drain), as opposed to an electrical one? */
export const isPlumbingKind = (k: NeedKind): boolean => k === 'cold' || k === 'hot' || k === 'waste';
/** Heating water and the ducts of a ventilation unit belong to the HVAC stage. */
export const isHvacKind = (k: NeedKind): boolean => k === 'heat' || k.startsWith('air-');
/** The stage a suggested device is made in: plumbing devices 4, electrical devices 6. */
export const suggestionStage = (s: { kind: NeedKind }): 2 | 4 | 6 => (isHvacKind(s.kind) ? 2 : isPlumbingKind(s.kind) ? 4 : 6);

/** Is a thing of stage `made` ghosted while the project is at its stage? (A project without a stage shows everything.) */
export const isGhost = (project: Pick<Project, 'stage'>, made: number): boolean => !!project.stage && made > project.stage;

/** Opacity of what belongs to a later stage: invisible. */
export const GHOST_OPACITY = 0;
