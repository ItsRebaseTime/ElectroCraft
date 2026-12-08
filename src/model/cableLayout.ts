// Hops of routes seen from above: where a pipe crosses another it goes over in an arch (see plumbHops.ts). Cables are drawn on the plan
// exactly as routed, one over the other, without lanes and without hops; the lengths are measured on the real routes.
import type { Vec } from './types';

export interface Hop {
  /** Index of the stretch (between vertex `seg` and `seg + 1`) of the shifted route. */
  seg: number;
  x: number;
  y: number;
  /** The way it goes along the stretch: +1 towards larger x (or larger y on a vertical stretch). */
  dir: 1 | -1;
  /** A hop on a vertical stretch (over a horizontal pipe that cannot move): the arch bulges to the right. */
  vertical?: boolean;
}

export interface LaidCable {
  pts: Vec[];
  hops: Hop[];
}

/** Radius of the arch of a hop, in plan pixels. */
export const HOP_RADIUS = 5;

const EPS = 0.01;

/** Same route without repeated points and without points in the middle of a straight stretch. */
export function simplify(pts: Vec[]): Vec[] {
  const out: Vec[] = [];
  for (const p of pts) {
    const l = out[out.length - 1];
    if (l && Math.abs(l.x - p.x) < EPS && Math.abs(l.y - p.y) < EPS) continue;
    out.push({ x: p.x, y: p.y });
  }
  for (let i = out.length - 2; i > 0; i--) {
    const [a, b, c] = [out[i - 1], out[i], out[i + 1]];
    const straightH = Math.abs(a.y - b.y) < EPS && Math.abs(b.y - c.y) < EPS && (b.x - a.x) * (c.x - b.x) > 0;
    const straightV = Math.abs(a.x - b.x) < EPS && Math.abs(b.x - c.x) < EPS && (b.y - a.y) * (c.y - b.y) > 0;
    if (straightH || straightV) out.splice(i, 1);
  }
  return out;
}

/**
 * The route as SVG path data with a gap at every hop, and the arches of the hops as separate path data (they are drawn on top of
 * all the cables, so each arch goes over the cable it crosses).
 */
export function hopPaths(laid: LaidCable, hopRadius = HOP_RADIUS): { base: string; arches: string[] } {
  const { pts, hops } = laid;
  if (!pts.length) return { base: '', arches: [] };
  const f = (n: number) => Math.round(n * 100) / 100;
  let base = `M${f(pts[0].x)},${f(pts[0].y)}`;
  const arches: string[] = [];
  for (let i = 1; i < pts.length; i++) {
    const here = hops.filter((h) => h.seg === i - 1).sort((a, b) => a.dir * ((a.vertical ? a.y : a.x) - (b.vertical ? b.y : b.x)));
    for (const h of here) {
      if (h.vertical) {
        // on a vertical stretch the arch bulges to the right
        const a = h.y - h.dir * hopRadius;
        const b = h.y + h.dir * hopRadius;
        base += ` L${f(h.x)},${f(a)} M${f(h.x)},${f(b)}`;
        arches.push(`M${f(h.x)},${f(a)} A${hopRadius},${hopRadius} 0 0 ${h.dir === 1 ? 1 : 0} ${f(h.x)},${f(b)}`);
        continue;
      }
      const a = h.x - h.dir * hopRadius;
      const b = h.x + h.dir * hopRadius;
      base += ` L${f(a)},${f(h.y)} M${f(b)},${f(h.y)}`;
      // the arch bulges up (towards smaller y) whichever way the cable goes
      arches.push(`M${f(a)},${f(h.y)} A${hopRadius},${hopRadius} 0 0 ${h.dir === 1 ? 1 : 0} ${f(b)},${f(h.y)}`);
    }
    base += ` L${f(pts[i].x)},${f(pts[i].y)}`;
  }
  return { base, arches };
}
