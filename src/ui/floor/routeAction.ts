import { autoRoute, ROUTE_TYPE_LABEL, unroute, type RouteType } from '../../model/routing/autoroute';
import { useStore } from '../../store/store';
import { ask } from '../dialogs';

const names = (types?: RouteType[]) => (types ? types.map((t) => ROUTE_TYPE_LABEL[t].toLowerCase()).join(', ') : 'everything');

/** Route what is only a link, of the kinds given (all kinds when none): the drains first, then the water, then the cables thick to thin. One undo step. */
export function autoRoutePlan(planId: string, types?: RouteType[]) {
  const st = useStore.getState();
  let r = { routed: 0, failed: [] as string[] };
  st.mutate((d) => {
    const plan = d.floorPlans.find((p) => p.id === planId);
    if (plan) r = autoRoute(d, plan, types);
  });
  if (!r.routed && !r.failed.length) return st.notify(`Nothing to route for ${names(types)}: everything is routed already, or nothing is linked yet.`, 'info');
  st.notify(`${r.routed} routed inside the walls, under the floor and above the ceiling.${r.failed.length ? ` ${r.failed.length} could not be routed.` : ''} Undo brings the links back.`, r.failed.length && !r.routed ? 'error' : 'info');
  for (const f of r.failed.slice(0, 3)) st.notify(f, 'error');
}

export function unroutePlan(planId: string, types?: RouteType[]) {
  const st = useStore.getState();
  let n = 0;
  st.mutate((d) => {
    const plan = d.floorPlans.find((p) => p.id === planId);
    if (plan) n = unroute(plan, types);
  });
  st.notify(n ? `${n} route${n === 1 ? '' : 's'} (${names(types)}) taken back to links.` : `Nothing of ${names(types)} is routed.`, 'info');
}

/** The same for everything, after asking. */
export async function autoRouteAll(planId: string) {
  if (await ask('Route all the links on this floor plan? Routes that are there stay; the rest are routed in the order waste, water, cables.', 'Route all')) autoRoutePlan(planId);
}
export async function unrouteAll(planId: string) {
  if (await ask('Take all the routes on this floor plan back to links? The cables and pipes stay linked; undo brings the routes back.', 'Unroute all')) unroutePlan(planId);
}
