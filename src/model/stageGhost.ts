// Going back to an earlier stage: what belongs to a later stage is not shown and cannot be touched (it is not removed).
import type { FloorCircuit, PlumbPipe, Project } from './types';

/** The stage in which each kind of thing is made: furniture 2, devices and panels 3, links 4, routes 5. */
export const THING_STAGE = { object: 2, suggestion: 3, point: 3, marker: 3, fixture: 3 } as const;
export const linkStage = (x: Pick<FloorCircuit | PlumbPipe, 'routed'>): 4 | 5 => (x.routed === false ? 4 : 5);

/** Is a thing of stage `made` ghosted while the project is at its stage? (A project without a stage shows everything.) */
export const isGhost = (project: Pick<Project, 'stage'>, made: number): boolean => !!project.stage && made > project.stage;

/** Opacity of what belongs to a later stage: invisible. */
export const GHOST_OPACITY = 0;
