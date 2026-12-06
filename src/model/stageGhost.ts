// Going back to an earlier stage: what belongs to a later stage is not shown and cannot be touched (it is not removed).
import type { FloorCircuit, NeedKind, PlumbPipe, Project } from './types';

/** The stage in which each kind of thing is made: furniture 2, electrical devices and panels 3, plumbing devices 4, links 5, routes 6. */
export const THING_STAGE = { object: 2, point: 3, marker: 3, fixture: 4, plumb: 4 } as const;
export const linkStage = (x: Pick<FloorCircuit | PlumbPipe, 'routed'>): 5 | 6 => (x.routed === false ? 5 : 6);

/** Is a kind of device a plumbing one (water, drain), as opposed to an electrical one? */
export const isPlumbingKind = (k: NeedKind): boolean => k === 'cold' || k === 'hot' || k === 'waste';
/** The stage a suggested device is made in: electrical devices 3, plumbing devices 4. */
export const suggestionStage = (s: { kind: NeedKind }): 3 | 4 => (isPlumbingKind(s.kind) ? 4 : 3);

/** Is a thing of stage `made` ghosted while the project is at its stage? (A project without a stage shows everything.) */
export const isGhost = (project: Pick<Project, 'stage'>, made: number): boolean => !!project.stage && made > project.stage;

/** Opacity of what belongs to a later stage: invisible. */
export const GHOST_OPACITY = 0;
