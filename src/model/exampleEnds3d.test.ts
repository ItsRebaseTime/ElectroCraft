import { describe, expect, it } from 'vitest';
import { readFileSync } from 'node:fs';
import { endPlace } from './plumbEndPlace';
import { pipeRoute3D } from './plumbRoute3d';

// in 3D the pipe goes on to the fitting where it comes out of the wall: no end of a device is left off its pipe
describe('pipe ends in 3D', () => {
  for (const n of ['apartment', 'old-house', 'modern-house']) {
    it(`${n}: every pipe reaches the fitting of its device`, () => {
      const pr = JSON.parse(readFileSync(`src/assets/examples/${n}.ec`, 'utf8'));
      const off: string[] = [];
      for (const pl of pr.floorPlans) {
        for (const p of pl.plumbing?.pipes ?? []) {
          const pts = pipeRoute3D(pl, pr, p);
          if (!pts || !p.route?.length) continue;
          for (const [e, q] of [[p.a, pts[0]], [p.b, pts[pts.length - 1]]] as const) {
            if (!('fixture' in e)) continue;
            const f = pl.plumbing.fixtures.find((x: { id: string }) => x.id === e.fixture);
            const w = endPlace(pl, f, e.service).world;
            const d = Math.hypot(q.x - w.x, q.z - w.z);
            if (d > 1 || Math.abs(q.y - w.y) > 60) off.push(`${pl.name} ${f.label} ${e.service} ${Math.round(d)}/${Math.round(q.y - w.y)}`);
          }
        }
      }
      expect(off).toEqual([]);
    });
  }
});
