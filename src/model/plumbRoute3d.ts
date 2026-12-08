// Pipes in 3D (millimetres; x, height y, z = the plan's y). Like the cables they never hang in the air: a pipe lies on the floor (or
// the ceiling, for a run that high) and follows the face of a wall where it passes one, at the height of its service; it rises
// to the connection of a fixture and of the plumbing panel. The pipes of an upper floor go on, down or up, to the panel, and the
// waste of a waste exit on an upper floor goes down in a stack to an exit of a lower floor.
import { toWorld } from './floor3d';
import { endPlace } from './plumbEndPlace';
import { fixtureHeight, markerOffset, pipePath, serviceInfo } from './plumbing';
import { CLEARANCE, facePoint, nearestFace, routeCable3D } from './route3d';
import { ceilingHeight, flatWalls } from './walls';
import { pipeSize, segsTo3D } from './routing/autoroute';
import { hopOver, type Solid } from './crossings3d';
import { planBounds } from './floor3d';
import { mainPlumbMarker } from './plumbRiser';
import type { FloorPlan, PlumbEnd, PlumbNode, PlumbPipe, PlumbService, Project } from './types';
import type { Vec3 } from './route3d';

/** Height of the run of each service above the floor, mm (hot above cold, waste near the floor). */
export const RUN_HEIGHT: Record<PlumbService, number> = { cold: 350, hot: 500, waste: 120, heat: 100, 'air-fresh': 2400, 'air-supply': 2400, 'air-extract': 2400, 'air-exhaust': 2400 };
const PORT_RISE: Record<PlumbService, number> = { cold: 200, hot: 450, waste: 60, heat: 60, 'air-fresh': 100, 'air-supply': 100, 'air-extract': 100, 'air-exhaust': 100 };

/** Height of an end of a pipe above the floor of its plan. */
export function endHeight(plan: FloorPlan, e: PlumbEnd, service: PlumbService): number {
  const pl = plan.plumbing;
  if ('fixture' in e) {
    const f = pl?.fixtures.find((x) => x.id === e.fixture);
    if (!f) return RUN_HEIGHT[service];
    // a drain only falls: it leaves the siphon at its height or at the floor run, whichever is higher
    return service === 'waste' ? Math.max(fixtureHeight(f), RUN_HEIGHT.waste) : fixtureHeight(f);
  }
  if ('node' in e) return pl?.nodes.find((n) => n.id === e.node)?.heightMm ?? RUN_HEIGHT[service];
  return (pl?.markers.find((m) => m.id === e.marker)?.heightMm ?? 1000) + PORT_RISE[service];
}

const nodePointY = (plan: FloorPlan, e: { node: string }, service: PlumbService) => {
  const n = plan.plumbing?.nodes.find((x) => x.id === e.node);
  return n ? nodePoint3D(plan, n).y : runOf(plan, service).surfaceY;
};

/** How near a wall a junction, valve or exit has to be to sit on its face (mm from the wall surface). */
const WALL_TOL = 250;

/** Height of a pipe run above the floor of its plan, and the surface it lies on away from walls (floor or ceiling). */
const runOf = (plan: FloorPlan, service: PlumbService, heightMm?: number) => {
  const run = heightMm ?? RUN_HEIGHT[service];
  const ceil = ceilingHeight(plan);
  return { run, surfaceY: run >= ceil / 2 ? ceil - CLEARANCE : CLEARANCE };
};

/** Where a junction, valve, meter or exit is in 3D: on the face of the wall when it is near one (at its height), else on the floor or ceiling. */
export function nodePoint3D(plan: FloorPlan, n: Pick<PlumbNode, 'x' | 'y' | 'heightMm' | 'service'>): Vec3 {
  const w = toWorld(plan, n);
  const { run, surfaceY } = runOf(plan, n.service);
  const near = nearestFace(plan, w, WALL_TOL);
  if (near) {
    const q = facePoint(near.face, near.s, n.heightMm ?? run);
    return q;
  }
  return { x: w.x, y: surfaceY, z: w.z };
}

/** The route of a pipe: only linked pipes are a straight line between their ends; a routed pipe follows floor, ceiling and wall faces. */
export function pipeRoute3D(plan: FloorPlan, project: Pick<Project, 'floorPlans'>, p: PlumbPipe): Vec3[] | null {
  const path = pipePath(plan, p);
  if (!path) return null;
  // routed inside the building: in the wall, under the floor
  if (p.route?.length && p.routed !== false) {
    const pts = segsTo3D(plan, new Map(flatWalls(plan).map((w) => [w.id, w])), p.route, p.service, pipeSize(p));
    // the pipe goes on to the fitting where it comes out of the wall (the router stops at the nearest node of its lattice)
    const fit = (e: PlumbEnd): Vec3 | null => {
      if (!('fixture' in e)) return null;
      const f = plan.plumbing?.fixtures.find((x) => x.id === e.fixture);
      return f ? endPlace(plan, f, e.service).world : null;
    };
    const fa = fit(p.a);
    const fb = fit(p.b);
    // a drain only falls: the stub to its fitting is never lower than the first stretch of the pipe (the lattice rounds heights to 50 mm); the 3D end sits where the pipe stops
    if (fa && pts.length) pts.unshift(p.service === 'waste' ? { ...fa, y: Math.max(fa.y, pts[0].y) } : { ...fa });
    if (fb && pts.length) pts.push(p.service === 'waste' ? { ...fb, y: Math.max(fb.y, pts[pts.length - 1].y) } : { ...fb });
    return pts.length > 1 ? pts : null;
  }
  const { run } = runOf(plan, p.service, p.heightMm);
  const w = path.map((q) => toWorld(plan, q));
  const out: Vec3[] = [];
  const add = (x: number, y: number, z: number) => {
    const l = out[out.length - 1];
    if (!l || Math.hypot(l.x - x, l.y - y, l.z - z) > 0.5) out.push({ x, y, z });
  };
  const a = w[0];
  const b = w[w.length - 1];
  if (p.routed === false) {
    add(a.x, endHeight(plan, p.a, p.service), a.z);
    w.forEach((q) => add(q.x, run, q.z));
    add(b.x, endHeight(plan, p.b, p.service), b.z);
  } else {
    // the heights of its two ends: a fixture connection or the panel at theirs, a junction on a wall face or the floor
    const end = (e: PlumbEnd): number => ('node' in e ? nodePointY(plan, e, p.service) : endHeight(plan, e, p.service));
    // at a plumbing panel all the pipes arrive at the board itself (on its wall), each at the height of its service
    const centre = (e: PlumbEnd) => (('marker' in e ? plan.plumbing?.markers.find((m) => m.id === e.marker) : undefined) ?? null);
    const ma = centre(p.a);
    const mb = centre(p.b);
    const route2 = path.map((q, i) => (i === 0 && ma ? { x: ma.x, y: ma.y } : i === path.length - 1 && mb ? { x: mb.x, y: mb.y } : q));
    const stops = path.map((_, i) => (i === 0 ? end(p.a) : i === path.length - 1 ? end(p.b) : null));
    const route = routeCable3D(plan, { panels: [], floorPlans: project.floorPlans }, route2, { trunkY: run, outlets: [], markers: [], stops });
    // the pipe is as thick as its diameter: floor and wall faces carry its centre one radius off
    const r = p.dn / 2;
    const ceil = ceilingHeight(plan);
    for (const q of route.pts) {
      const near = nearestFace(plan, q, 14);
      let { x, y, z } = q;
      if (near && Math.abs(near.dist - near.face.wall.thicknessMm / 2 - CLEARANCE) < 1.5) {
        x += near.face.n.x * Math.max(0, r - CLEARANCE + 2);
        z += near.face.n.z * Math.max(0, r - CLEARANCE + 2);
      }
      if (y <= CLEARANCE + 0.5) y = Math.max(y, r + 2);
      else if (y >= ceil - CLEARANCE - 0.5) y = Math.min(y, ceil - r - 2);
      add(x, y, z);
    }
    if (!out.length) return null;
    // the stub to the fixture / panel keeps its place when the ends are on wall faces: the route already starts there
  }
  // a riser: the panel itself is on another floor
  for (const e of [p.a, p.b]) {
    if (!('marker' in e)) continue;
    const marker = plan.plumbing?.markers.find((m) => m.id === e.marker);
    const main = marker && mainPlumbMarker(project.floorPlans, plan, marker);
    if (!marker || !main) continue;
    const at = e === p.a ? out[0] : out[out.length - 1];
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

/** The exit a stack of waste goes down to: the node of another plan that a waste exit names, with its plan. */
export function stackTarget(project: Pick<Project, 'floorPlans'>, plan: FloorPlan, n: PlumbNode): { plan: FloorPlan; node: PlumbNode } | null {
  if (n.kind !== 'exit' || !n.stack) return null;
  const tp = project.floorPlans.find((f) => f.id === n.stack!.plan);
  const tn = tp && tp !== plan ? tp.plumbing?.nodes.find((x) => x.id === n.stack!.node) : undefined;
  return tp && tn ? { plan: tp, node: tn } : null;
}

/** The stack of a waste exit on its way down (or up) to the exit it is joined to, in the frame of its own plan: straight along the wall, then across. */
export function stackRoute3D(project: Pick<Project, 'floorPlans'>, plan: FloorPlan, n: PlumbNode): Vec3[] | null {
  const t = stackTarget(project, plan, n);
  if (!t) return null;
  const from = nodePoint3D(plan, n);
  const q = nodePoint3D(t.plan, t.node);
  const to = {
    x: q.x + (t.plan.offsetMm?.x ?? 0) - (plan.offsetMm?.x ?? 0),
    y: q.y + (t.plan.elevationMm ?? 0) - (plan.elevationMm ?? 0),
    z: q.z + (t.plan.offsetMm?.z ?? 0) - (plan.offsetMm?.z ?? 0),
  };
  const pts: Vec3[] = [from];
  for (const p of [{ x: from.x, y: to.y, z: from.z }, to]) if (Math.hypot(p.x - pts[pts.length - 1].x, p.y - pts[pts.length - 1].y, p.z - pts[pts.length - 1].z) > 0.5) pts.push(p);
  return pts;
}

/** Length of a stack in metres, and the diameter and material of its pipe (the widest pipe that ends at the exit). */
export function stackInfo(project: Pick<Project, 'floorPlans'>, plan: FloorPlan, n: PlumbNode): { metres: number; material: string; dn: number } | null {
  const pts = stackRoute3D(project, plan, n);
  if (!pts) return null;
  let len = 0;
  for (let i = 1; i < pts.length; i++) len += Math.hypot(pts[i].x - pts[i - 1].x, pts[i].y - pts[i - 1].y, pts[i].z - pts[i - 1].z);
  const touching = (plan.plumbing?.pipes ?? []).filter((p) => ('node' in p.a && p.a.node === n.id) || ('node' in p.b && p.b.node === n.id));
  const big = touching.reduce<PlumbPipe | null>((m, p) => (!m || p.dn > m.dn ? p : m), null);
  return { metres: len / 1000, material: big?.material ?? 'pvc-waste', dn: big?.dn ?? 110 };
}

/** The routed pipes of a plan as things with a thickness, for the crossings: where one goes over another. */
export function pipeSolids(plan: FloorPlan, project: Pick<Project, 'floorPlans'>): Solid[] {
  const out: Solid[] = [];
  for (const p of plan.plumbing?.pipes ?? []) {
    if (p.routed === false || p.route) continue; // a route inside the walls does not go over or under other pipes
    const pts = pipeRoute3D(plan, project, p);
    if (pts && pts.length > 1) out.push({ id: p.id, pts, r: p.dn / 2, waste: p.service === 'waste' });
  }
  return out;
}

/** The middle of the plan in 3D (the side of a wall the room is on). */
export function planMid(plan: FloorPlan): Vec3 {
  const b = planBounds(plan);
  return { x: (b.x0 + b.x1) / 2, y: 0, z: (b.z0 + b.z1) / 2 };
}

/** The route of a pipe with its arches over the pipes it crosses (a drain keeps its line; the others go over it). */
export function hoppedPipeRoute(plan: FloorPlan, solids: Solid[], id: string): Vec3[] | null {
  const me = solids.find((x) => x.id === id);
  return me ? hopOver(me, solids, ceilingHeight(plan), planMid(plan)) : null;
}
