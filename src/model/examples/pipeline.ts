// The stages of the workflow run on a drawn home, in the order a user would: suggest the devices and accept them, connect, route.
import { arrangeConnections } from '../connections';
import { syncFloorLinks } from '../floorSync';
import { settlePoints } from '../mounting';
import { acceptSuggestion, placeDevices, rejectSuggestion } from '../placement';
import { syncPlumbingLinks } from '../plumbSync';
import { autoRoute, unroute } from '../routing/autoroute';
import type { Project } from '../types';

export const syncAll = (project: Project) => {
  syncFloorLinks(project);
  syncPlumbingLinks(project);
};

export interface StageReport {
  accepted: number;
  circuits: number;
  pipes: number;
  failed: string[];
  warnings: string[];
}

/** Devices (all kinds) suggested and accepted on every plan; `skip` rejects the suggestions it is true for. */
export function acceptDevices(project: Project, skip: (s: { need?: string; kind: string }) => boolean = () => false): number {
  let n = 0;
  syncAll(project);
  for (const plan of project.floorPlans) {
    placeDevices(project, plan, { rooms: true });
    for (const s of plan.suggestions ?? []) {
      if (s.status !== 'suggested') continue;
      if (skip(s)) rejectSuggestion(plan, s.id);
      else if (!acceptSuggestion(project, plan, s.id)) n++;
    }
  }
  // by the rules: the outlets and lights off the edges, frames and each other (the whole plan: the homes are drawn by code)
  for (const plan of project.floorPlans) settlePoints(plan);
  syncAll(project);
  return n;
}

/** The connections arranged and everything routed inside the building. */
export function connectAndRoute(project: Project): Pick<StageReport, 'circuits' | 'pipes' | 'failed' | 'warnings'> {
  const out = { circuits: 0, pipes: 0, failed: [] as string[], warnings: [] as string[] };
  for (const plan of project.floorPlans) {
    const r = arrangeConnections(project, plan);
    out.circuits += r.circuits;
    out.pipes += r.pipes;
    out.warnings.push(...r.warnings);
  }
  syncAll(project);
  for (const plan of project.floorPlans) {
    unroute(plan);
    out.failed.push(...autoRoute(project, plan).failed.map((f) => `${plan.name}: ${f}`));
  }
  syncAll(project);
  return out;
}
