import { placeFloorItems } from '../../model/floorSync';
import { optimizePlan } from '../../model/optimize';
import { useStore } from '../../store/store';

/** Shorten the cables of a plan (or of some circuits of it) and say what it did. One undo step. */
export function optimizeCables(planId: string, ids?: string[]) {
  const st = useStore.getState();
  let result = { circuits: 0, savedM: 0, entries: 0 };
  let have = 0;
  st.mutate((d) => {
    const plan = d.floorPlans.find((p) => p.id === planId);
    if (!plan) return;
    have = plan.circuits.filter((c) => !ids || ids.includes(c.id)).length;
    result = optimizePlan(plan, d, ids);
    // devices of circuits that now enter the other side of their panel move there
    if (result.entries) for (const m of plan.panels) { const panel = d.panels.find((q) => q.id === m.panelId); if (panel) placeFloorItems(d, panel); }
  });
  if (!have) return st.notify('There are no cables to optimize.', 'error');
  st.notify(result.circuits ? `Optimized ${result.circuits} circuit${result.circuits === 1 ? '' : 's'}${result.savedM > 0.05 ? `, ${result.savedM.toFixed(1)} m of cable saved` : ''}. Undo brings the old routes back.` : 'The cables are already as short as they can be.');
}
