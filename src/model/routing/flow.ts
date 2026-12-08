// The way the waste flows: from the fixtures through the junctions to the waste exit, found from the tree of pipes (not from the heights, which
// say nothing about the direction of a trunk of several pipes). A drain is routed from its upstream end to its downstream end.
import { endKey } from '../plumbing';
import type { FloorPlan } from '../types';

/** For every waste pipe that reaches an exit: true when its end `a` is upstream (the waste flows from a to b), false when `b` is. */
export function wasteFlow(plan: Pick<FloorPlan, 'plumbing'>): Map<string, boolean> {
  const pl = plan.plumbing;
  const out = new Map<string, boolean>();
  if (!pl) return out;
  const pipes = pl.pipes.filter((p) => p.service === 'waste');
  const adj = new Map<string, string[]>();
  for (const p of pipes) {
    const [a, b] = [endKey(p.a), endKey(p.b)];
    (adj.get(a) ?? adj.set(a, []).get(a)!).push(b);
    (adj.get(b) ?? adj.set(b, []).get(b)!).push(a);
  }
  // steps to the nearest exit
  const dist = new Map<string, number>();
  const queue: string[] = [];
  for (const n of pl.nodes.filter((q) => q.kind === 'exit')) {
    dist.set(endKey({ node: n.id }), 0);
    queue.push(endKey({ node: n.id }));
  }
  while (queue.length) {
    const at = queue.shift()!;
    for (const to of adj.get(at) ?? []) if (!dist.has(to)) (dist.set(to, dist.get(at)! + 1), queue.push(to));
  }
  for (const p of pipes) {
    const [da, db] = [dist.get(endKey(p.a)), dist.get(endKey(p.b))];
    if (da === undefined || db === undefined || da === db) continue;
    out.set(p.id, da > db);
  }
  return out;
}
