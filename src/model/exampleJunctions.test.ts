import { describe, expect, it } from 'vitest';
import { readFileSync } from 'node:fs';
import { flatWalls } from './walls';
import { segsOnPlan } from './routing/autoroute';

// a junction is drawn where its pipes meet: none of the example homes has a junction off its routed pipes
describe('junctions of the examples', () => {
  for (const n of ['apartment', 'old-house', 'modern-house']) {
    it(`${n}: every junction lies on its pipes`, () => {
      const pr = JSON.parse(readFileSync(`src/assets/examples/${n}.ec`, 'utf8'));
      const off: string[] = [];
      for (const pl of pr.floorPlans) {
        const flat = new Map(flatWalls(pl).map((w: { id: string }) => [w.id, w]));
        for (const nd of pl.plumbing?.nodes ?? []) {
          for (const q of pl.plumbing.pipes) {
            if (!(('node' in q.a && q.a.node === nd.id) || ('node' in q.b && q.b.node === nd.id)) || !q.route?.length) continue;
            const pts = segsOnPlan(flat as never, q.route);
            const d = Math.min(...pts.map((v: { x: number; y: number }) => Math.hypot(v.x - nd.x, v.y - nd.y)));
            if (d > 25) off.push(`${pl.name} ${nd.id} ${Math.round(d)}px`);
          }
        }
      }
      expect(off).toEqual([]);
    });
  }
});
