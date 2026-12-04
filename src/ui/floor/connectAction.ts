import { arrangeConnections, clearAutoConnections } from '../../model/connections';
import { useStore } from '../../store/store';

/** Draw the links between the placed devices and the panels, the waste exit and the plumbing panel. One undo step. */
export function arrangePlanConnections(planId: string) {
  const st = useStore.getState();
  let r = { circuits: 0, pipes: 0, warnings: [] as string[] };
  st.mutate((d) => {
    const plan = d.floorPlans.find((p) => p.id === planId);
    if (plan) r = arrangeConnections(d, plan);
  });
  st.notify(r.circuits || r.pipes ? `${r.circuits} cable${r.circuits === 1 ? '' : 's'} and ${r.pipes} pipe${r.pipes === 1 ? '' : 's'} linked (dashed lines). Check them: select a wrong one and press Delete, then connect the two with the cable or pipe tool.` : 'Nothing to connect: place devices first (suggest and accept them), or everything is connected already.', 'info');
  for (const w of r.warnings.slice(0, 3)) st.notify(w, 'error');
}

export function clearPlanConnections(planId: string) {
  const st = useStore.getState();
  let n = { circuits: 0, pipes: 0 };
  st.mutate((d) => {
    const plan = d.floorPlans.find((p) => p.id === planId);
    if (plan) n = clearAutoConnections(plan);
  });
  st.notify(`${n.circuits} cable${n.circuits === 1 ? '' : 's'} and ${n.pipes} pipe${n.pipes === 1 ? '' : 's'} of the automatic links removed (routed ones and ones you changed stay).`, 'info');
}
