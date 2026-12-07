// Going back to an earlier stage: what belongs to a later stage is not shown and cannot be touched (it is not removed).
import type { FloorCircuit, NeedKind, PlumbPipe, Project } from './types';

/** The stage in which each kind of thing is made: furniture 2, plumbing devices 3, electrical devices and panels on the plan 5, links 7, routes 8. */
export const THING_STAGE = { object: 2, plumb: 3, fixture: 3, point: 5, marker: 5 } as const;
export const linkStage = (x: Pick<FloorCircuit | PlumbPipe, 'routed'>): 7 | 8 => (x.routed === false ? 7 : 8);

/** Is a kind of device a plumbing one (water, drain), as opposed to an electrical one? */
export const isPlumbingKind = (k: NeedKind): boolean => k === 'cold' || k === 'hot' || k === 'waste';
/** The stage a suggested device is made in: plumbing devices 3, electrical devices 5. */
export const suggestionStage = (s: { kind: NeedKind }): 3 | 5 => (isPlumbingKind(s.kind) ? 3 : 5);

/** Is a thing of stage `made` ghosted while the project is at its stage? (A project without a stage shows everything.) */
export const isGhost = (project: Pick<Project, 'stage'>, made: number): boolean => !!project.stage && made > project.stage;

/** Opacity of what belongs to a later stage: invisible. */
export const GHOST_OPACITY = 0;
