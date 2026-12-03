// Pipes in 3D (millimetres; x, height y, z = the plan's y): along the floor or the wall at the height of their service, dropping or
// rising to the connection of a fixture and to the plumbing panel; the pipes of an upper floor go on, down or up, to the panel.
import { toWorld } from './floor3d';
import { fixtureKind, markerOffset, pipePath, serviceInfo } from './plumbing';
import { mainPlumbMarker } from './plumbRiser';
import type { FloorPlan, PlumbEnd, PlumbPipe, PlumbService, Project } from './types';
import type { Vec3 } from './route3d';

/** Height of the run of each service above the floor, mm (hot above cold, waste near the floor). */
export const RUN_HEIGHT: Record<PlumbService, number> = { cold: 350, hot: 500, waste: 120 };
const PORT_RISE: Record<PlumbService, number> = { cold: 250, hot: 250, waste: 80 };

/** Height of an end of a pipe above the floor of its plan. */
export function endHeight(plan: FloorPlan, e: PlumbEnd, service: PlumbService): number {
  const pl = plan.plumbing;
  if ('fixture' in e) {
    const f = pl?.fixtures.find((x) => x.id === e.fixture);
    if (!f) return RUN_HEIGHT[service];
    return service === 'waste' ? Math.min(f.heightMm ?? fixtureKind(f.kind).height, 120) : (f.heightMm ?? fixtureKind(f.kind).height);
  }
  if ('node' in e) return pl?.nodes.find((n) => n.id === e.node)?.heightMm ?? RUN_HEIGHT[service];
  return (pl?.markers.find((m) => m.id === e.marker)?.heightMm ?? 1000) + PORT_RISE[service];
}

export function pipeRoute3D(plan: FloorPlan, project: Pick<Project, 'floorPlans'>, p: PlumbPipe): Vec3[] | null {
  const path = pipePath(plan, p);
  if (!path) return null;
  const run = p.heightMm ?? RUN_HEIGHT[p.service];
  const w = path.map((q) => toWorld(plan, q));
  const out: Vec3[] = [];
  const add = (x: number, y: number, z: number) => {
    const l = out[out.length - 1];
    if (!l || Math.hypot(l.x - x, l.y - y, l.z - z) > 0.5) out.push({ x, y, z });
  };
  const a = w[0];
  const b = w[w.length - 1];
  add(a.x, endHeight(plan, p.a, p.service), a.z);
  w.forEach((q) => add(q.x, run, q.z));
  add(b.x, endHeight(plan, p.b, p.service), b.z);
  // a riser: the panel itself is on another floor
  for (const e of [p.a, p.b]) {
    if (!('marker' in e)) continue;
    const marker = plan.plumbing?.markers.find((m) => m.id === e.marker);
    const main = marker && mainPlumbMarker(project.floorPlans, plan, marker);
    if (!marker || !main) continue;
    const at = e === p.a ? a : b;
    const o = markerOffset(p.service);
    const target = toWorld(main.plan, { x: main.marker.x + o.x, y: main.marker.y + o.y });
    const ty = (main.plan.elevationMm ?? 0) - (plan.elevationMm ?? 0) + (main.marker.heightMm ?? 1000) + PORT_RISE[p.service];
    const tx = target.x + (main.plan.offsetMm?.x ?? 0) - (plan.offsetMm?.x ?? 0);
    const tz = target.z + (main.plan.offsetMm?.z ?? 0) - (plan.offsetMm?.z ?? 0);
    const rise: Vec3[] = [{ x: at.x, y: ty, z: at.z }, { x: tx, y: ty, z: tz }];
    if (e === p.a) out.unshift(...rise.reverse());
    else out.push(...rise);
  }
  return out;
}

export const pipeColor = (s: PlumbService) => serviceInfo(s).color;
