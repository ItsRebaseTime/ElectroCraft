// How the cables of a floor plan are drawn so that they can be told apart: cables of different chains never run on top of one
// another (they take lanes side by side), and where one crosses another it hops over it. This is a drawing only; the lengths of
// the cables are measured on the real routes.
import type { Vec } from './types';

export interface CableLine {
  /** Kept for the caller's own use; every cable is kept apart from every other, those of one chain too. */
  group: string;
  /** The route, at right angles (as drawn by `circuitPaths`). */
  pts: Vec[];
}

/** A place where a cable hops over another: on a horizontal stretch, at x, with the way it goes along. */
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

/** Space between neighbouring cables, in plan pixels. */
export const LANE_GAP = 8;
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

interface Seg {
  line: number;
  i: number;
  horizontal: boolean;
  /** y of a horizontal stretch, x of a vertical one. */
  c: number;
  lo: number;
  hi: number;
}

function segmentsOf(lines: Vec[][]): Seg[] {
  const out: Seg[] = [];
  lines.forEach((pts, line) => {
    for (let i = 0; i + 1 < pts.length; i++) {
      const [a, b] = [pts[i], pts[i + 1]];
      if (Math.abs(a.y - b.y) < EPS) out.push({ line, i, horizontal: true, c: a.y, lo: Math.min(a.x, b.x), hi: Math.max(a.x, b.x) });
      else if (Math.abs(a.x - b.x) < EPS) out.push({ line, i, horizontal: false, c: a.x, lo: Math.min(a.y, b.y), hi: Math.max(a.y, b.y) });
    }
  });
  return out;
}

/** Two stretches are kept apart when they are of different cables, or of one cable but not next to each other (a cable that doubles back). */
const apart = (a: { line: number; i: number }, b: { line: number; i: number }) => a.line !== b.line || Math.abs(a.i - b.i) > 1;

/** Give overlapping stretches of different groups lanes side by side. */
export function layoutCables(cables: CableLine[], gap = LANE_GAP, hopRadius = HOP_RADIUS, fixed: Vec[][] = []): LaidCable[] {
  const lines = cables.map((c) => simplify(c.pts));
  const segs = segmentsOf(lines);
  const shift = lines.map((pts) => pts.slice(0, -1).map(() => 0)); // per stretch: how far it moves across itself

  // overlapping stretches in line with one another form a component; each stretch of it takes a lane
  for (const horizontal of [true, false]) {
    const mine = segs.filter((s) => s.horizontal === horizontal);
    const parent = mine.map((_, i) => i);
    const find = (i: number): number => (parent[i] === i ? i : (parent[i] = find(parent[i])));
    const conflict = (a: Seg, b: Seg) => apart(a, b) && Math.abs(a.c - b.c) < gap * 0.6 && Math.min(a.hi, b.hi) - Math.max(a.lo, b.lo) > 2;
    for (let i = 0; i < mine.length; i++) for (let j = i + 1; j < mine.length; j++) if (conflict(mine[i], mine[j])) parent[find(i)] = find(j);
    const comps = new Map<number, number[]>();
    mine.forEach((_, i) => comps.set(find(i), [...(comps.get(find(i)) ?? []), i]));
    for (const members of comps.values()) {
      if (members.length < 2) continue;
      const ordered = [...members].sort((x, y) => mine[x].lo - mine[y].lo || mine[x].line - mine[y].line);
      const lane = new Map<number, number>();
      for (const m of ordered) {
        const taken = new Set<number>();
        for (const o of ordered) if (lane.has(o) && conflict(mine[m], mine[o])) taken.add(lane.get(o)!);
        // a stretch of the same group as an earlier one that is next to it takes its lane
        let l = 0;
        while (taken.has(l)) l++;
        lane.set(m, l);
      }
      const lanes = Math.max(...lane.values()) + 1;
      if (lanes < 2) continue;
      const mean = members.reduce((a, m) => a + mine[m].c, 0) / members.length;
      for (const m of members) {
        const target = mean + (lane.get(m)! - (lanes - 1) / 2) * gap;
        shift[mine[m].line][mine[m].i] = target - mine[m].c;
      }
    }
  }

  // apply: a vertex between two stretches moves with both; an end of the route stays at its outlet and gets a small jog
  const shifted: Vec[][] = lines.map((pts, li) => {
    if (pts.length < 2) return pts;
    const horiz = (i: number) => Math.abs(pts[i].y - pts[i + 1].y) < EPS;
    const move = (i: number, o: number) => (horiz(i) ? { x: 0, y: o } : { x: o, y: 0 });
    const out: Vec[] = [];
    pts.forEach((p, j) => {
      const prev = j > 0 ? shift[li][j - 1] : 0;
      const next = j < pts.length - 1 ? shift[li][j] : 0;
      if (j === 0) {
        out.push({ ...p });
        if (next) {
          const m = move(0, next);
          out.push({ x: p.x + m.x, y: p.y + m.y });
        }
      } else if (j === pts.length - 1) {
        if (prev) {
          const m = move(j - 1, prev);
          out.push({ x: p.x + m.x, y: p.y + m.y });
        }
        out.push({ ...p });
      } else {
        const a = move(j - 1, prev);
        const b = move(j, next);
        out.push({ x: p.x + a.x + b.x, y: p.y + a.y + b.y });
      }
    });
    return simplify(out);
  });

  // where a horizontal stretch crosses a vertical one of another group, it hops over
  const after = segmentsOf(shifted);
  const hops: Hop[][] = shifted.map(() => []);
  const margin = hopRadius + 2;
  for (const h of after.filter((s) => s.horizontal)) {
    for (const v of after.filter((s) => !s.horizontal)) {
      if (!apart(h, v)) continue;
      if (v.c > h.lo + margin && v.c < h.hi - margin && h.c > v.lo + margin && h.c < v.hi - margin) {
        const pts = shifted[h.line];
        hops[h.line].push({ seg: h.i, x: v.c, y: h.c, dir: pts[h.i + 1].x >= pts[h.i].x ? 1 : -1 });
      }
    }
  }
  // things that cannot move (pipes) are crossed by hopping over them, on a horizontal or a vertical stretch
  if (fixed.length) {
    const solid = segmentsOf(fixed.map((p) => simplify(p)));
    for (const s of after) {
      for (const f of solid) {
        if (s.horizontal === f.horizontal) continue;
        if (f.c > s.lo + margin && f.c < s.hi - margin && s.c > f.lo + margin && s.c < f.hi - margin) {
          const pts = shifted[s.line];
          if (s.horizontal) hops[s.line].push({ seg: s.i, x: f.c, y: s.c, dir: pts[s.i + 1].x >= pts[s.i].x ? 1 : -1 });
          else hops[s.line].push({ seg: s.i, x: s.c, y: f.c, dir: pts[s.i + 1].y >= pts[s.i].y ? 1 : -1, vertical: true });
        }
      }
    }
  }
  // two hops too close together on a stretch would overlap: keep the first
  const along = (h: Hop) => (h.vertical ? h.y : h.x);
  for (const list of hops) {
    list.sort((a, b) => a.seg - b.seg || a.dir * (along(a) - along(b)));
    for (let i = list.length - 1; i > 0; i--) if (list[i].seg === list[i - 1].seg && Math.abs(along(list[i]) - along(list[i - 1])) < 2 * hopRadius + 1) list.splice(i, 1);
  }
  return shifted.map((pts, i) => ({ pts, hops: hops[i] }));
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
