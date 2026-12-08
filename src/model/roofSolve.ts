// The heights of the roof. The corners are where they are on the plan (from the picture); their heights follow from what is known: the
// eaves are at 0, a face has a pitch (or is flat), a drawn edge has a real length, and two corners of different faces may have a distance
// the user measured (a line that cannot be seen from above). Solved in the least squares sense (Levenberg-Marquardt), so a measure that
// does not fit shows up as a residual, not as a wrong roof.
import { faceNodes, facePlane, roofNode } from './roof';
import type { Roof } from './types';

export interface RoofSolveReport {
  converged: boolean;
  /** Root mean square of what is left over, mm. */
  residualMm: number;
  messages: string[];
}

/** Solve a linear system (Gaussian elimination with pivoting); null when singular. */
function solveLinear(a: number[][], b: number[]): number[] | null {
  const n = b.length;
  const m = a.map((r, i) => [...r, b[i]]);
  for (let c = 0; c < n; c++) {
    let p = c;
    for (let r = c + 1; r < n; r++) if (Math.abs(m[r][c]) > Math.abs(m[p][c])) p = r;
    if (Math.abs(m[p][c]) < 1e-12) return null;
    [m[c], m[p]] = [m[p], m[c]];
    for (let r = c + 1; r < n; r++) {
      const f = m[r][c] / m[c][c];
      for (let k = c; k <= n; k++) m[r][k] -= f * m[c][k];
    }
  }
  const x = new Array<number>(n).fill(0);
  for (let r = n - 1; r >= 0; r--) {
    let s = m[r][n];
    for (let k = r + 1; k < n; k++) s -= m[r][k] * x[k];
    x[r] = s / m[r][r];
  }
  return x;
}

export function solveRoof(roof: Roof, maxIter = 80): RoofSolveReport {
  const free = roof.nodes.filter((n) => !n.fixed);
  const idx = new Map(free.map((n, i) => [n.id, i]));
  const messages: string[] = [];
  const faces = roof.faces.filter((f) => f.nodes.length >= 3);
  // a start that is not flat, so that a slope has a direction to grow in
  for (const n of free) if (Math.abs(n.h) < 1) n.h = 500;

  const residuals = (): number[] => {
    const r: number[] = [];
    for (const l of roof.lengths) {
      const a = roofNode(roof, l.a);
      const b = roofNode(roof, l.b);
      if (!a || !b) continue;
      r.push(Math.hypot(a.x - b.x, a.y - b.y, a.h - b.h) - l.mm);
    }
    for (const f of faces) {
      const pts = faceNodes(roof, f);
      const { a, b, c } = facePlane(roof, f);
      const slope = Math.hypot(a, b); // mm per metre (x and y are in metres in the plane)
      if (f.flat) r.push(slope);
      else if (typeof f.pitchDeg === 'number') r.push(slope - Math.tan((f.pitchDeg * Math.PI) / 180) * 1000);
      // the corners lie in one plane
      if (pts.length > 3) for (const p of pts) r.push(p.h - (a * (p.x / 1000) + b * (p.y / 1000) + c));
    }
    return r;
  };
  const cost = (r: number[]) => r.reduce((s, v) => s + v * v, 0);

  if (!free.length) {
    const r = residuals();
    return { converged: true, residualMm: Math.sqrt(cost(r) / Math.max(1, r.length)), messages };
  }
  let r = residuals();
  let c = cost(r);
  let lambda = 1e-2;
  for (let it = 0; it < maxIter && c > 1e-6; it++) {
    // the Jacobian by finite differences
    const J: number[][] = r.map(() => new Array<number>(free.length).fill(0));
    for (let i = 0; i < free.length; i++) {
      const keep = free[i].h;
      free[i].h = keep + 1;
      const r2 = residuals();
      free[i].h = keep;
      for (let k = 0; k < r.length; k++) J[k][i] = r2[k] - r[k];
    }
    const JtJ = free.map((_, i) => free.map((__, j) => J.reduce((s, row) => s + row[i] * row[j], 0)));
    const Jtr = free.map((_, i) => J.reduce((s, row, k) => s + row[i] * r[k], 0));
    let improved = false;
    for (let tries = 0; tries < 12 && !improved; tries++) {
      const A = JtJ.map((row, i) => row.map((v, j) => (i === j ? v + lambda * (v + 1) : v)));
      const d = solveLinear(A, Jtr.map((v) => -v));
      if (!d) {
        lambda *= 10;
        continue;
      }
      const old = free.map((n) => n.h);
      free.forEach((n, i) => (n.h = old[i] + d[i]));
      const r2 = residuals();
      const c2 = cost(r2);
      if (c2 < c) {
        r = r2;
        c = c2;
        lambda = Math.max(1e-9, lambda / 4);
        improved = true;
      } else {
        free.forEach((n, i) => (n.h = old[i]));
        lambda *= 6;
      }
    }
    if (!improved) break;
    if (Math.sqrt(c / Math.max(1, r.length)) < 0.01) break;
  }
  for (const n of free) n.h = Math.round(n.h * 10) / 10;
  r = residuals();
  const rms = Math.sqrt(cost(r) / Math.max(1, r.length));
  const converged = rms < 2;
  if (!converged) messages.push(`The measures do not fit together: they are off by ${rms.toFixed(0)} mm on average (check the pitches and the lengths).`);
  void idx;
  return { converged, residualMm: rms, messages };
}
