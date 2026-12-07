// The suggested devices of a floor plan: the planner's outlines on the walls, to suggest, accept, clear and bring back. The electrical
// stage works on the electrical ones, the plumbing stage on the water and drain ones (no domain: all).
import { acceptAllSuggestions, clearSuggestions, KINDS_OF, placeDevices, restoreRejected, SUGGESTION_COLORS, SUGGESTION_LABELS, type Domain } from '../../model/placement';
import type { FloorPlan, NeedKind } from '../../model/types';
import { useStore } from '../../store/store';
import { Icon } from '../Icon';
import { objVisibility, useFloorUI } from './floorState';
import { VisCycle } from './FloorVisibility';

export function SuggestionsGroup({ plan, domain }: { plan: FloorPlan; domain?: Domain }) {
  const ui = useFloorUI();
  const mine = (k: NeedKind) => !domain || KINDS_OF[domain].includes(k);
  return (
              <div className="group">
                <div className="group-head static">
                  <Icon name="addPoint" size={16} /> Suggested {domain === 'hvac' ? 'HVAC' : (domain ?? '')} devices <span className="meta count">{plan.suggestions?.filter((s) => s.status === 'suggested' && mine(s.kind)).length || ''}</span>
                  <VisCycle label="Suggestions" value={objVisibility(ui, plan.id, 'suggestions')} onChange={(v) => ui.setObjVis(plan.id, 'suggestions', v)} />
                </div>
                <p className="meta" style={{ margin: '2px 8px' }}>
                  {domain === 'hvac' ? 'The planner looks at the heating and ventilation equipment and outlines where its duct and heating pipe connections belong.' : domain === 'plumbing' ? 'The planner looks at the appliances and outlines on the walls where their water and drain connections belong.' : domain === 'electrical' ? 'The planner looks at the furniture and the rooms and outlines on the walls where sockets, switches, lights and network outlets belong.' : 'The planner looks at the furniture and the rooms and outlines on the walls where sockets, switches, lights and water and drain connections belong.'} Nothing is built until you accept.
                </p>
                {domain === 'electrical' && <label className="check" style={{ margin: '2px 8px' }} title="A ceiling light in every room, a switch at each door and sockets along the walls">
                  <input type="checkbox" checked={ui.suggestRooms} onChange={(e) => ui.setSuggestRooms(e.target.checked)} /> Also the usual things of each room
                </label>}
                <div className="row gap-s" style={{ margin: '4px 8px', flexWrap: 'wrap' }}>
                  <button
                    className="small primary"
                    onClick={() => {
                      let r = { added: 0, moved: 0, removed: 0 };
                      useStore.getState().mutate((d) => {
                        const p = d.floorPlans.find((q) => q.id === plan.id);
                        if (p) r = placeDevices(d, p, { rooms: ui.suggestRooms, domain });
                      });
                      useStore.getState().notify(r.added || r.moved || r.removed ? `${r.added} new, ${r.moved} moved, ${r.removed} taken away.` : 'Everything is already suggested.', 'info');
                    }}
                  >
                    <Icon name="optimize" size={14} /> Suggest devices
                  </button>
                  <button
                    className="small"
                    disabled={!plan.suggestions?.some((s) => s.status === 'suggested' && mine(s.kind))}
                    onClick={() =>
                      useStore.getState().mutate((d) => {
                        const p = d.floorPlans.find((q) => q.id === plan.id);
                        if (p) acceptAllSuggestions(d, p, domain ? KINDS_OF[domain] : undefined);
                      })
                    }
                  >
                    Accept all ({plan.suggestions?.filter((s) => s.status === 'suggested' && mine(s.kind)).length ?? 0})
                  </button>
                  <button className="small" disabled={!plan.suggestions?.some((s) => s.status !== 'accepted' && mine(s.kind))} onClick={() => useStore.getState().mutate((d) => { const p = d.floorPlans.find((q) => q.id === plan.id); if (p) clearSuggestions(p, domain); })}>
                    Clear
                  </button>
                  <button className="small" disabled={!plan.suggestions?.some((s) => s.status === 'rejected' && mine(s.kind))} onClick={() => useStore.getState().mutate((d) => { const p = d.floorPlans.find((q) => q.id === plan.id); if (p) restoreRejected(p, domain); })}>
                    Bring back the rejected
                  </button>
                </div>
                <ul className="meta" style={{ margin: '0 8px 4px 24px' }}>
                  {(['power', 'light', 'switch', 'network', 'coax', 'fiber', 'cold', 'hot', 'waste'] as const).filter(mine).map((k) => {
                    const n = (plan.suggestions ?? []).filter((s) => s.kind === k && s.status === 'suggested').length;
                    return n ? (
                      <li key={k}>
                        <span className="swatch" style={{ background: SUGGESTION_COLORS[k] }} aria-hidden /> {SUGGESTION_LABELS[k]}: {n}
                      </li>
                    ) : null;
                  })}
                </ul>
              </div>
  );
}
