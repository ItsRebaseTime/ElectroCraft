// The cabling of the example projects: nothing floats, nothing goes through a door, window or opening, no wild zigzags.
import { readFileSync, readdirSync } from 'node:fs';
import { describe, expect, it } from 'vitest';
import { circuitPaths, circuitPoints } from './floor';
import { parseProject } from './project';
import { CLEARANCE, blockedSpans, circuitRoutes3D, faceFrame } from './route3d';
import { ceilingHeight, wallLengthMm, wallsOf } from './walls';

const DIR = 'src/assets/examples';
const examples = readdirSync(DIR).filter((f) => f.endsWith('.ec') && parseProject(readFileSync(`${DIR}/${f}`, 'utf8')).project.floorPlans.length > 0);

describe.each(examples)('cables of %s', (f) => {
  const { project } = parseProject(readFileSync(`${DIR}/${f}`, 'utf8'));
  for (const plan of project.floorPlans) {
    const ceil = ceilingHeight(plan);
    it(`${plan.name}: no cable goes through a door, window or opening`, () => {
      const bad: string[] = [];
      for (const c of plan.circuits.filter((q) => !q.legs))
        circuitPaths(plan, c).forEach((path, pi) => {
          for (let i = 1; i < path.length; i++) {
            const [a, b] = [path[i - 1], path[i]];
            for (const w of wallsOf(plan)) {
              const d1x = b.x - a.x, d1y = b.y - a.y, d2x = w.x2 - w.x1, d2y = w.y2 - w.y1;
              const den = d1x * d2y - d1y * d2x;
              if (Math.abs(den) < 1e-9) continue;
              const t = ((w.x1 - a.x) * d2y - (w.y1 - a.y) * d2x) / den;
              const u = ((w.x1 - a.x) * d1y - (w.y1 - a.y) * d1x) / den;
              if (t <= 0.001 || t >= 0.999 || u < 0 || u > 1) continue;
              const s = u * wallLengthMm(plan, w);
              if (blockedSpans(plan, w).some(([lo, hi]) => s > lo + 60 && s < hi - 60)) bad.push(`${c.name}[${pi}] through ${w.id} at ${Math.round(s)}`);
            }
          }
        });
      expect(bad).toEqual([]);
    });
    it(`${plan.name}: no cable floats in the air in 3D`, () => {
      const bad: string[] = [];
      for (const c of plan.circuits.filter((q) => !q.legs))
        circuitRoutes3D(plan, project, c).forEach((r, ri) => {
          for (let i = 1; i < r.pts.length; i++) {
            const [a, b] = [r.pts[i - 1], r.pts[i]];
            if (Math.abs(a.x - b.x) < 1 && Math.abs(a.z - b.z) < 1) continue; // a drop or a rise
            const on = (p: { x: number; y: number; z: number }) => {
              if (Math.abs(p.y - CLEARANCE) < 2 || Math.abs(p.y - (ceil - CLEARANCE)) < 2) return true;
              // on the face of some wall
              return wallsOf(plan).some((w) => {
                const f = faceFrame(plan, w, 1);
                const sAlong = Math.min(f.len, Math.max(0, (p.x - f.a.x) * f.u.x + (p.z - f.a.z) * f.u.z));
                const d = Math.hypot(p.x - (f.a.x + f.u.x * sAlong), p.z - (f.a.z + f.u.z * sAlong));
                return Math.abs(d - w.thicknessMm / 2 - CLEARANCE) < 3;
              });
            };
            if (!on(a) || !on(b)) bad.push(`${c.name}[${ri}] segment ${i}: ${JSON.stringify([a, b].map((p) => [p.x, p.y, p.z].map(Math.round)))}`);
          }
        });
      expect(bad).toEqual([]);
    });
    it(`${plan.name}: no cable hangs in the middle of a room (a long rise or drop is on a wall)`, () => {
      const bad: string[] = [];
      for (const c of plan.circuits.filter((q) => !q.legs))
        circuitRoutes3D(plan, project, c).forEach((r, ri) => {
          for (let i = 1; i < r.pts.length; i++) {
            const [a, b] = [r.pts[i - 1], r.pts[i]];
            if (Math.abs(a.x - b.x) > 1 || Math.abs(a.z - b.z) > 1 || Math.abs(a.y - b.y) < 300) continue;
            const onWall = wallsOf(plan).some((w) => {
              const f = faceFrame(plan, w, 1);
              const sAlong = Math.min(f.len, Math.max(0, (a.x - f.a.x) * f.u.x + (a.z - f.a.z) * f.u.z));
              const d = Math.hypot(a.x - (f.a.x + f.u.x * sAlong), a.z - (f.a.z + f.u.z * sAlong));
              return Math.abs(d - w.thicknessMm / 2 - CLEARANCE) < 3;
            });
            if (!onWall) bad.push(`${c.name}[${ri}] segment ${i}: ${JSON.stringify([a, b].map((p) => [p.x, p.y, p.z].map(Math.round)))}`);
          }
        });
      expect(bad).toEqual([]);
    });
    it(`${plan.name}: a bend does not make a cable climb a wall and come down again`, () => {
      // a peak or a dip of more than 300 mm in the middle of a route is the stop at an outlet (it is at an outlet's own height) or the way over a door (the neighbour then is above the lintel)
      const bad: string[] = [];
      for (const c of plan.circuits.filter((q) => !q.legs)) {
        const stops = new Set(circuitPoints(plan, c).map((p) => Math.round(Math.max(CLEARANCE, p.heightMm ?? 0))));
        circuitRoutes3D(plan, project, c).forEach((r, ri) => {
          for (let i = 1; i < r.pts.length - 1; i++) {
            const up = r.pts[i].y - r.pts[i - 1].y;
            const down = r.pts[i].y - r.pts[i + 1].y;
            if ((up > 300 && down > 300) || (up < -300 && down < -300)) if (!stops.has(Math.round(r.pts[i].y)) && r.pts[i].y < ceil - 400 && Math.max(r.pts[i - 1].y, r.pts[i + 1].y) < 2000) bad.push(`${c.name}[${ri}] at ${i}: ${Math.round(r.pts[i - 1].y)}/${Math.round(r.pts[i].y)}/${Math.round(r.pts[i + 1].y)}`);
          }
        });
      }
      expect(bad).toEqual([]);
    });
    it(`${plan.name}: no zigzags`, () => {
      const bad: string[] = [];
      for (const c of plan.circuits.filter((q) => !q.legs))
        circuitPaths(plan, c).forEach((path, pi) => {
          // bends are changes of direction (a point in the middle of a straight stretch is none)
          const turns = path.filter((q, i) => i > 0 && i < path.length - 1 && (q.x - path[i - 1].x) * (path[i + 1].y - q.y) - (q.y - path[i - 1].y) * (path[i + 1].x - q.x) !== 0).length;
          if (turns > 2 * circuitPoints(plan, c).length + 2) bad.push(`${c.name}[${pi}] has ${turns} bends`);
          for (let i = 2; i < path.length; i++) {
            // a jog: two short stretches in a row
            const l1 = Math.hypot(path[i - 1].x - path[i - 2].x, path[i - 1].y - path[i - 2].y);
            const l2 = Math.hypot(path[i].x - path[i - 1].x, path[i].y - path[i - 1].y);
            if (l1 < 20 && l2 < 20 && i < path.length - 1 && i > 2) bad.push(`${c.name}[${pi}] jogs`);
          }
        });
      expect(bad).toEqual([]);
    });
  }
});
