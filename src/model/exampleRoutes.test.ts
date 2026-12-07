// The routes inside the building of the example projects: every item is routed, the routes stay in their walls and out of doors and
// windows, drains only fall, heating pipes end at their zone, and nothing needs fixing in the review.
import { readFileSync, readdirSync } from 'node:fs';
import { describe, expect, it } from 'vitest';
import { parseProject } from './project';
import { reviewProject } from './review';
import { flatWalls, flatOpenings } from './walls';
import { pipeRoute3D } from './plumbRoute3d';
import { floorBlockedAt } from './zones';
import { pipePath } from './plumbing';
import { autoRoute, dropStaleRoutes, pipeSize, routeSummary, segsTo3D, unroute } from './routing/autoroute';
import { serializeProject } from './project';
import { writeFileSync } from 'node:fs';

const DIR = 'src/assets/examples/';
const files = readdirSync(DIR).filter((f) => f.endsWith('.ec') && parseProject(readFileSync(DIR + f, 'utf8')).project.floorPlans.some((p) => p.circuits.some((c) => c.legs) || p.plumbing?.pipes.some((q) => q.route)));

// WRITE_EXAMPLES=1: route the apartment and the house again (the routes follow the rules of the router as they are now)
describe.skipIf(!process.env.WRITE_EXAMPLES)('the routes of the examples are written', () => {
  it.each(['apartment.ec', 'house-floorplan.ec'])('%s', (f) => {
    const { project } = parseProject(readFileSync(DIR + f, 'utf8'));
    for (const plan of project.floorPlans) {
      unroute(plan);
      const r = autoRoute(project, plan);
      expect(r.failed, f).toEqual([]);
    }
    writeFileSync(DIR + f, serializeProject(project) + '\n');
  });
});

describe('the examples made with the stages', () => {
  it('include the modern house', () => expect(files).toContain('modern-house.ec'));
  describe.each(files)('%s', (f) => {
    const { project } = parseProject(readFileSync(DIR + f, 'utf8'));
    for (const plan of project.floorPlans) {
      it(`${plan.name}: everything is routed and the review has no problems`, () => {
        for (const t of routeSummary(plan)) expect(t.routed, t.type).toBe(t.total);
        expect(reviewProject(project).filter((c) => c.level === 'error')).toEqual([]);
      });
      it(`${plan.name}: no route is out of date, and every pipe lies wholly inside its wall, the floor or the ceiling`, () => {
        expect(dropStaleRoutes(structuredClone(plan))).toEqual([]);
        const flat = new Map(flatWalls(plan).map((w) => [w.id, w]));
        const ceil = Math.max(...[...flat.values()].map((w) => (w.baseMm ?? 0) + w.heightMm));
        const bad: string[] = [];
        for (const p of (plan.plumbing?.pipes ?? []).filter((q) => q.route)) {
          const size = pipeSize(p);
          for (const s of p.route!) if (s.k === 'w' && flat.get(s.wall!)!.thicknessMm < size + 10) bad.push(`${p.id} (${size} mm) in a wall of ${flat.get(s.wall!)!.thicknessMm} mm`);
          for (const q of segsTo3D(plan, flat, p.route!, p.service, size)) {
            if (q.y > -size / 2 + 0.5 && p.route!.some((s) => s.k === 'f') && q.y < 0) bad.push(`${p.id} breaks the floor`);
            if (q.y > ceil && q.y - size / 2 < ceil) bad.push(`${p.id} breaks the ceiling`);
          }
        }
        expect(bad).toEqual([]);
      });
      it(`${plan.name}: pipes are drawn on the plan along their routes (no straight shortcuts across rooms)`, () => {
        const flat = flatWalls(plan);
        const slanted = flat.some((w) => Math.abs(w.x2 - w.x1) > 1 && Math.abs(w.y2 - w.y1) > 1 || w.bulge);
        if (slanted) return;
        const bad: string[] = [];
        for (const p of (plan.plumbing?.pipes ?? []).filter((q) => q.route)) {
          const path = pipePath(plan, p) ?? [];
          for (let i = 1; i < path.length; i++) {
            const dx = Math.abs(path[i].x - path[i - 1].x);
            const dy = Math.abs(path[i].y - path[i - 1].y);
            const len = Math.hypot(dx, dy);
            // straight along an axis, or 45 degrees (a drain), or a short step (under 60 px) from a junction to the wall node of its route
            if (len > 60 && dx > 3 && dy > 3 && Math.abs(dx - dy) > 3) bad.push(`${p.service} ${p.id}`);
          }
        }
        expect(bad).toEqual([]);
      });
      it(`${plan.name}: routes stay in existing walls, inside their length and height, clear of doors and windows`, () => {
        const walls = new Map(flatWalls(plan).map((w) => [w.id, w]));
        const segs = [...plan.circuits.flatMap((c) => (c.legs ?? []).flat()), ...(plan.plumbing?.pipes ?? []).flatMap((p) => p.route ?? [])];
        expect(segs.length).toBeGreaterThan(0);
        const bad: string[] = [];
        for (const s of segs) {
          if (s.k !== 'w') continue;
          const w = walls.get(s.wall!);
          if (!w) {
            bad.push(`no wall ${s.wall}`);
            continue;
          }
          const len = Math.hypot(w.x2 - w.x1, w.y2 - w.y1);
          for (const [x, y] of s.p) {
            if (x < -0.5 || x > len + 0.5 || y < (w.baseMm ?? 0) - 1 || y > (w.baseMm ?? 0) + w.heightMm + 1) bad.push(`${s.wall} ${x},${y}`);
            for (const o of flatOpenings(plan).filter((q) => q.wallId === w.id)) {
              const c = o.t * len;
              const half = (o.widthMm / 1000) * plan.pxPerM / 2;
              if (Math.abs(x - c) < half - 1 && y > o.sillMm + 1 && y < o.sillMm + o.heightMm - 1) bad.push(`${s.wall} in an opening ${x},${y}`);
            }
          }
        }
        expect(bad).toEqual([]);
      });
      it(`${plan.name}: pipes of the heat pump and radiators stay out of the floor heating and no-go zones`, () => {
        const inside: string[] = [];
        for (const p of (plan.plumbing?.pipes ?? []).filter((q) => q.service === 'heat' && [q.a, q.b].some((e) => 'fixture' in e))) {
          for (const sg of (p.route ?? []).filter((r) => r.k === 'f')) {
            for (let i = 1; i < sg.p.length; i++) {
              const [a, b] = [sg.p[i - 1], sg.p[i]];
              for (let t = 0; t <= 1; t += 0.1) if (floorBlockedAt(plan, { x: a[0] + (b[0] - a[0]) * t, y: a[1] + (b[1] - a[1]) * t })) inside.push(p.id);
            }
          }
        }
        expect(inside).toEqual([]);
      });
      it(`${plan.name}: drains only fall, heating pipes end at a zone`, () => {
        for (const p of (plan.plumbing?.pipes ?? []).filter((q) => q.service === 'waste' && q.route)) {
          const ys = (pipeRoute3D(plan, project, p) ?? []).map((q) => q.y);
          // it only falls from its higher end; the only rise allowed is the last bit up out of the floor into a wall at floor level (200 mm)
          const rise = (dir: 1 | -1) => ys.reduce((a, y, i) => (i && (y - ys[i - 1]) * dir > 1 ? a + (y - ys[i - 1]) * dir : a), 0);
          expect(Math.min(rise(1), rise(-1)), p.id).toBeLessThanOrEqual(200);
        }
        for (const p of (plan.plumbing?.pipes ?? []).filter((q) => q.service === 'heat')) {
          const ports = [p.a, p.b].map((e) => ('node' in e ? plan.plumbing!.nodes.find((n) => n.id === e.node) : undefined));
          // a heating pipe ends at a floor heating zone, or at the connection of a heat pump or radiator
          expect(ports.some((n) => n?.kind === 'port' && plan.zones?.some((z) => z.id === n.zone)) || [p.a, p.b].some((e) => 'fixture' in e)).toBe(true);
        }
      });
    }
  });
});
