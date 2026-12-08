// The check that a drain never rises: every routed waste pipe, followed in the direction the waste flows, falls or stays level, and where a pipe
// ends at a junction the next one starts no higher than the first one ended.
import { applianceOf } from '../plumbing';
import { pipeRoute3D } from '../plumbRoute3d';
import type { FloorPlan, PlumbEnd, Project } from '../types';
import { wasteFlow } from './flow';

export interface DrainIssue {
  text: string;
  pipe: string;
}

const TOL = 1; // mm

export function drainIssues(project: Project, plan: FloorPlan): DrainIssue[] {
  const pl = plan.plumbing;
  if (!pl) return [];
  const flow = wasteFlow(plan);
  const out: DrainIssue[] = [];
  const name = (e: PlumbEnd): string => {
    if ('fixture' in e) {
      const f = pl.fixtures.find((x) => x.id === e.fixture);
      return f ? `${applianceOf(f).label} ${f.label ?? ''}`.trim() : 'a fixture';
    }
    return 'node' in e ? pl.nodes.find((n) => n.id === e.node)?.label ?? 'a junction' : 'the panel';
  };
  // per pipe, in the direction of the flow: the heights along it
  const ends = new Map<string, { first: number; last: number; from: PlumbEnd; to: PlumbEnd }>();
  for (const p of pl.pipes.filter((q) => q.service === 'waste' && q.route && q.routed !== false)) {
    const up = flow.get(p.id);
    if (up === undefined) continue;
    const ys = (pipeRoute3D(plan, project, p) ?? []).map((q) => q.y);
    if (ys.length < 2) continue;
    const along = up ? ys : [...ys].reverse();
    let worst = 0;
    for (let i = 1; i < along.length; i++) worst = Math.max(worst, along[i] - along[i - 1]);
    ends.set(p.id, { first: along[0], last: along[along.length - 1], from: up ? p.a : p.b, to: up ? p.b : p.a });
    if (worst > TOL) out.push({ pipe: p.id, text: `A drain from ${name(up ? p.a : p.b)} to ${name(up ? p.b : p.a)} rises by ${worst.toFixed(0)} mm: waste cannot flow up.` });
  }
  // at a junction: what leaves it starts no higher than what arrives ended
  const key = (e: PlumbEnd) => ('node' in e ? `n${e.node}` : '');
  for (const a of ends.values()) {
    for (const b of ends.values()) {
      if (a === b || !key(a.to) || key(a.to) !== key(b.from)) continue;
      if (b.first > a.last + TOL) out.push({ pipe: '', text: `At ${name(a.to)} the drain goes on ${(b.first - a.last).toFixed(0)} mm higher than it came: waste cannot flow up.` });
    }
  }
  return out;
}
