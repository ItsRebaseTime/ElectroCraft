// A check for the showroom: nothing stands on top of anything else (the footprints of the objects do not overlap).
import { objectFootprint, objectsOf, furnitureDef, resolveFurniture } from './furniture';
import type { FloorPlan, Project, Vec } from './types';

const bounds = (c: Vec[]) => ({ x1: Math.min(...c.map((p) => p.x)), x2: Math.max(...c.map((p) => p.x)), y1: Math.min(...c.map((p) => p.y)), y2: Math.max(...c.map((p) => p.y)) });

export function solverCheck(project: Project, plan: FloorPlan): string[] {
  const boxes = objectsOf(plan).flatMap((o) => {
    const d = furnitureDef(project, o.def);
    if (!d) return [];
    const r = resolveFurniture(d, o.params);
    return [{ o, b: bounds(objectFootprint(plan, o, r).corners) }];
  });
  const bad: string[] = [];
  for (let i = 0; i < boxes.length; i++) for (let j = i + 1; j < boxes.length; j++) {
    const [a, b] = [boxes[i].b, boxes[j].b];
    if (a.x1 < b.x2 && b.x1 < a.x2 && a.y1 < b.y2 && b.y1 < a.y2) bad.push(`${boxes[i].o.label} overlaps ${boxes[j].o.label}`);
  }
  return bad;
}
