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
export const LANE_GAP = 10;
/** Radius of the arch of a hop, in plan pixels. */
export const HOP_RADIUS = 5;

const EPS = 0.01;

/** Many cables in one wall are drawn as a bundle, not as a fan: from five lanes on the lanes move closer (they overlap a little, like a ribbon). */
export const bundleGap = (gap: number, lanes: number): number => (lanes <= 5 ? gap : Math.max(gap * 0.44, Math.min(gap, (4 * gap) / (lanes - 1))));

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
/** Stretches that are neither horizontal nor vertical (a slanted or curved wall): parallel ones that lie on each other move to lanes side by side. */
function separateSlanted(lines: Vec[][], fixedLines: Vec[][], gap: number): Vec[][] {
  interface S { line: number; i: number; a: Vec; b: Vec; d: Vec; n: Vec; c: number; lo: number; hi: number; fixed: boolean }
  const all: S[] = [];
  const add = (pts: Vec[], line: number, fixed: boolean) => {
    for (let i = 0; i + 1 < pts.length; i++) {
      const [a, b] = [pts[i], pts[i + 1]];
      const len = Math.hypot(b.x - a.x, b.y - a.y);
      if (len < 3 || Math.abs(a.x - b.x) < EPS || Math.abs(a.y - b.y) < EPS) continue; // axis aligned: done above
      let d = { x: (b.x - a.x) / len, y: (b.y - a.y) / len };
      if (d.x < 0 || (d.x === 0 && d.y < 0)) d = { x: -d.x, y: -d.y }; // one direction for both ways along the line
      const n = { x: -d.y, y: d.x };
      const t = [a.x * d.x + a.y * d.y, b.x * d.x + b.y * d.y];
      all.push({ line, i, a, b, d, n, c: a.x * n.x + a.y * n.y, lo: Math.min(...t), hi: Math.max(...t), fixed });
    }
  };
  lines.forEach((pts, li) => add(pts, li, false));
  fixedLines.forEach((pts, li) => add(pts, lines.length + li, true));
  if (!all.length) return lines;
  const conflict = (x: S, y: S) => !(x.fixed && y.fixed) && apart(x, y) && Math.abs(x.d.x * y.d.y - x.d.y * y.d.x) < 0.03 && Math.abs(x.c - (x.n.x * y.n.x + x.n.y * y.n.y >= 0 ? y.c : -y.c)) < gap * 1.2 && Math.min(x.hi, y.hi) - Math.max(x.lo, y.lo) > 2;
  const offset = new Map<string, number>(); // `${line}:${i}` -> how far along its normal
  const parent = all.map((_, i) => i);
  const find = (i: number): number => (parent[i] === i ? i : (parent[i] = find(parent[i])));
  for (let i = 0; i < all.length; i++) for (let j = i + 1; j < all.length; j++) if (conflict(all[i], all[j])) parent[find(i)] = find(j);
  const comps = new Map<number, number[]>();
  all.forEach((_, i) => comps.set(find(i), [...(comps.get(find(i)) ?? []), i]));
  for (const members of comps.values()) {
    if (members.length < 2) continue;
    const ordered = [...members].sort((x, y) => Number(all[y].fixed) - Number(all[x].fixed) || all[x].lo - all[y].lo || all[x].line - all[y].line);
    const lane = new Map<number, number>();
    for (const m of ordered) {
      if (all[m].fixed) {
        lane.set(m, 0);
        continue;
      }
      const taken = new Set<number>();
      for (const o of ordered) if (lane.has(o) && conflict(all[m], all[o])) taken.add(lane.get(o)!);
      let l = 0;
      while (taken.has(l)) l++;
      lane.set(m, l);
    }
    const lanes = Math.max(...lane.values()) + 1;
    if (lanes < 2) continue;
    const hasFixed = members.some((m) => all[m].fixed);
    const g = bundleGap(gap, lanes);
    for (const m of members) {
      if (all[m].fixed) continue;
      const o = hasFixed ? lane.get(m)! * g : (lane.get(m)! - (lanes - 1) / 2) * g;
      offset.set(`${all[m].line}:${all[m].i}`, o);
    }
  }
  if (!offset.size) return lines;
  // rebuild the routes: each moved stretch is its line moved along its normal; a vertex is where its two stretches meet
  return lines.map((pts, li) => {
    if (pts.length < 2 || !pts.some((_, i) => offset.has(`${li}:${i}`))) return pts;
    const seg = (i: number) => {
      const o = offset.get(`${li}:${i}`) ?? 0;
      const [a, b] = [pts[i], pts[i + 1]];
      const len = Math.hypot(b.x - a.x, b.y - a.y) || 1;
      const d = { x: (b.x - a.x) / len, y: (b.y - a.y) / len };
      const sgn = (() => { const dd = a.x < b.x || (a.x === b.x && a.y < b.y) ? 1 : -1; return dd; })();
      const n = { x: -d.y * sgn, y: d.x * sgn }; // the normal of the line as it was stored (direction made positive)
      return { p: { x: a.x + n.x * o, y: a.y + n.y * o }, d };
    };
    const out: Vec[] = [];
    pts.forEach((p, j) => {
      if (j === 0) {
        out.push({ ...p });
        if (offset.has(`${li}:0`)) out.push(seg(0).p);
      } else if (j === pts.length - 1) {
        if (offset.has(`${li}:${j - 1}`)) {
          const s1 = seg(j - 1);
          out.push({ x: s1.p.x + s1.d.x * Math.hypot(pts[j].x - pts[j - 1].x, pts[j].y - pts[j - 1].y), y: s1.p.y + s1.d.y * Math.hypot(pts[j].x - pts[j - 1].x, pts[j].y - pts[j - 1].y) });
        }
        out.push({ ...p });
      } else {
        const s1 = seg(j - 1);
        const s2 = seg(j);
        const det = s1.d.x * s2.d.y - s1.d.y * s2.d.x;
        if (Math.abs(det) < 1e-6) out.push(offset.has(`${li}:${j}`) ? s2.p : s1.p);
        else {
          const t = ((s2.p.x - s1.p.x) * s2.d.y - (s2.p.y - s1.p.y) * s2.d.x) / det;
          out.push({ x: s1.p.x + s1.d.x * t, y: s1.p.y + s1.d.y * t });
        }
      }
    });
    return simplify(out);
  });
}

export function layoutCables(cables: CableLine[], gap = LANE_GAP, hopRadius = HOP_RADIUS, fixed: Vec[][] = []): LaidCable[] {
  const lines = cables.map((c) => simplify(c.pts));
  // what cannot move (pipes) also takes a lane: a cable that runs along a pipe in the same wall moves aside, it is not drawn over it
  const fixedLines = fixed.map((p) => simplify(p));
  const nMove = lines.length;
  const segs = segmentsOf([...lines, ...fixedLines]);
  const shift = lines.map((pts) => pts.slice(0, -1).map(() => 0)); // per stretch: how far it moves across itself

  // overlapping stretches in line with one another form a component; each stretch of it takes a lane
  for (const horizontal of [true, false]) {
    const mine = segs.filter((s) => s.horizontal === horizontal);
    const parent = mine.map((_, i) => i);
    const find = (i: number): number => (parent[i] === i ? i : (parent[i] = find(parent[i])));
    const conflict = (a: Seg, b: Seg) => !(a.line >= nMove && b.line >= nMove) && apart(a, b) && Math.abs(a.c - b.c) < gap * 1.2 && Math.min(a.hi, b.hi) - Math.max(a.lo, b.lo) > 2;
    for (let i = 0; i < mine.length; i++) for (let j = i + 1; j < mine.length; j++) if (conflict(mine[i], mine[j])) parent[find(i)] = find(j);
    const comps = new Map<number, number[]>();
    mine.forEach((_, i) => comps.set(find(i), [...(comps.get(find(i)) ?? []), i]));
    for (const members of comps.values()) {
      if (members.length < 2) continue;
      // the pipes first: they keep lane 0, the cables take the lanes beside them
      const ordered = [...members].sort((x, y) => Number(mine[y].line >= nMove) - Number(mine[x].line >= nMove) || mine[x].lo - mine[y].lo || mine[x].line - mine[y].line);
      const lane = new Map<number, number>();
      for (const m of ordered) {
        if (mine[m].line >= nMove) {
          lane.set(m, 0);
          continue;
        }
        const taken = new Set<number>();
        for (const o of ordered) if (lane.has(o) && conflict(mine[m], mine[o])) taken.add(lane.get(o)!);
        // a stretch of the same group as an earlier one that is next to it takes its lane
        let l = 0;
        while (taken.has(l)) l++;
        lane.set(m, l);
      }
      const lanes = Math.max(...lane.values()) + 1;
      if (lanes < 2) continue;
      const pipe = members.find((m) => mine[m].line >= nMove);
      const mean = members.reduce((a, m) => a + mine[m].c, 0) / members.length;
      const g = bundleGap(gap, lanes);
      for (const m of members) {
        if (mine[m].line >= nMove) continue;
        const target = pipe !== undefined ? mine[pipe].c + lane.get(m)! * g : mean + (lane.get(m)! - (lanes - 1) / 2) * g;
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

  // stretches along slanted or curved walls: the same, side by side
  const apartSlanted = separateSlanted(shifted, fixedLines, gap);
  for (let i = 0; i < shifted.length; i++) shifted[i] = apartSlanted[i];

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
