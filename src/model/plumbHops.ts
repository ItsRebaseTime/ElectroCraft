// The pipes of a plan seen from above: where two pipes cross, the one that has to goes over the other in an arch, like the wires do.
// A drain never goes over (it is fed by gravity and cannot go up and over), the thinner pipe does, and of two alike the later one.
import { goesOver } from './crossings3d';
import { hopPaths, HOP_RADIUS, type Hop, type LaidCable } from './cableLayout';
import { pipePath } from './plumbing';
import type { FloorPlan, PlumbPipe, Vec } from './types';

export { hopPaths };

interface Stretch {
  pipe: PlumbPipe;
  i: number;
  horizontal: boolean;
  c: number;
  lo: number;
  hi: number;
}

const EPS = 0.01;

/** The route of every pipe of the plan with the hops over the pipes it crosses (only pipes that are routed; a dashed link is straight and stays so). */
export function layoutPipes(plan: FloorPlan, hopRadius = HOP_RADIUS): Map<string, LaidCable> {
  const pipes = (plan.plumbing?.pipes ?? []).filter((p) => p.routed !== false);
  const paths = new Map<string, Vec[]>();
  const stretches: Stretch[] = [];
  for (const p of pipes) {
    const path = pipePath(plan, p);
    if (!path) continue;
    paths.set(p.id, path);
    for (let i = 0; i + 1 < path.length; i++) {
      const [a, b] = [path[i], path[i + 1]];
      if (Math.abs(a.y - b.y) < EPS) stretches.push({ pipe: p, i, horizontal: true, c: a.y, lo: Math.min(a.x, b.x), hi: Math.max(a.x, b.x) });
      else if (Math.abs(a.x - b.x) < EPS) stretches.push({ pipe: p, i, horizontal: false, c: a.x, lo: Math.min(a.y, b.y), hi: Math.max(a.y, b.y) });
    }
  }
  const margin = hopRadius + 2;
  const hops = new Map<string, Hop[]>();
  const me = (p: PlumbPipe) => ({ id: p.id, r: p.dn / 2, waste: p.service === 'waste', pts: [] });
  for (const s of stretches) {
    for (const o of stretches) {
      if (s.pipe.id === o.pipe.id || s.horizontal === o.horizontal) continue;
      if (!goesOver(me(s.pipe), me(o.pipe))) continue;
      if (!(o.c > s.lo + margin && o.c < s.hi - margin && s.c > o.lo + margin && s.c < o.hi - margin)) continue;
      const pts = paths.get(s.pipe.id)!;
      const list = hops.get(s.pipe.id) ?? [];
      if (s.horizontal) list.push({ seg: s.i, x: o.c, y: s.c, dir: pts[s.i + 1].x >= pts[s.i].x ? 1 : -1 });
      else list.push({ seg: s.i, x: s.c, y: o.c, dir: pts[s.i + 1].y >= pts[s.i].y ? 1 : -1, vertical: true });
      hops.set(s.pipe.id, list);
    }
  }
  const out = new Map<string, LaidCable>();
  for (const [id, pts] of paths) {
    const list = (hops.get(id) ?? []).sort((a, b) => a.seg - b.seg);
    const along = (h: Hop) => (h.vertical ? h.y : h.x);
    for (let i = list.length - 1; i > 0; i--) if (list[i].seg === list[i - 1].seg && Math.abs(along(list[i]) - along(list[i - 1])) < 2 * hopRadius + 1) list.splice(i, 1);
    out.set(id, { pts, hops: list });
  }
  return out;
}
