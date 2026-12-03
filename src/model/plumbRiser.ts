// One plumbing panel for a whole building: like the electrical panels, a plumbing panel can be placed on several floor plans. The
// marker on the lowest floor is the panel itself, the others are risers: the pipes of that floor run on, down or up, to it.
import { toWorld } from './floor3d';
import type { FloorPlan, PlumbMarker } from './types';

export function mainPlumbMarker(plans: FloorPlan[], plan: FloorPlan, marker: PlumbMarker): { plan: FloorPlan; marker: PlumbMarker } | null {
  let best: { plan: FloorPlan; marker: PlumbMarker } = { plan, marker };
  for (const q of plans) {
    for (const m of q.plumbing?.markers ?? []) {
      if (m.panelId !== marker.panelId || m === marker) continue;
      if ((q.elevationMm ?? 0) < (best.plan.elevationMm ?? 0)) best = { plan: q, marker: m };
    }
  }
  return best.marker === marker ? null : best;
}

/** Length in mm from a riser to the panel itself: the height between the floors, and across between the two markers. */
export function riserMm(plan: FloorPlan, marker: PlumbMarker, main: { plan: FloorPlan; marker: PlumbMarker }): number {
  const a = toWorld(plan, marker);
  const b = toWorld(main.plan, main.marker);
  const dx = b.x + (main.plan.offsetMm?.x ?? 0) - (a.x + (plan.offsetMm?.x ?? 0));
  const dz = b.z + (main.plan.offsetMm?.z ?? 0) - (a.z + (plan.offsetMm?.z ?? 0));
  const dy = (plan.elevationMm ?? 0) + (marker.heightMm ?? 1000) - ((main.plan.elevationMm ?? 0) + (main.marker.heightMm ?? 1000));
  return Math.abs(dy) + Math.abs(dx) + Math.abs(dz);
}
