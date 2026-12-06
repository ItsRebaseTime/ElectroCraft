import { useRef } from 'react';
import { loadFloorImage } from '../../io/floorImage';
import { ZONE_KINDS } from '../../model/zones';
import { arrangePlanConnections, clearPlanConnections } from './connectAction';
import { autoRouteAll, autoRoutePlan, unrouteAll, unroutePlan } from './routeAction';
import { ROUTE_TYPE_LABEL, routeSummary } from '../../model/routing/autoroute';
import { acceptAllSuggestions, clearSuggestions, KINDS_OF, placeDevices, restoreRejected, SUGGESTION_COLORS, SUGGESTION_LABELS, type Domain } from '../../model/placement';
import type { NeedKind } from '../../model/types';
import { allFurniture, FURNITURE_CATEGORIES } from '../../model/furniture';
import '../../model/furnitureLibrary';
import { FLOOR_KINDS, FLOOR_MEDIA, FLOOR_SHAPES, createFloorPlan, mediumInfo, planSummary } from '../../model/floor';
import { addPanel } from '../../store/actions';
import { selectActivePanel, useStore } from '../../store/store';
import { NumberField } from '../fields';
import { ask } from '../dialogs';
import { Icon } from '../Icon';
import { OPENING_PRESETS, wallsFromShapes } from '../../model/walls';
import { activePlan, objVisibility, selectedIds, useFloorUI, type FloorTool } from './floorState';
import { FloorLayers } from './FloorLayers';
import { VisCycle } from './FloorVisibility';
import { ReviewGroup } from './ReviewGroup';
import { usePlumbUI } from '../plumbing/plumbState';
import { optimizeCables } from './optimizeAction';

/** The tools of the floor plan; shared by the toolbar and the phone layout. */
export function FloorTools({ className = 'tool' }: { className?: string }) {
  const tool = useFloorUI((s) => s.tool);
  const setTool = useFloorUI((s) => s.setTool);
  const btn = (t: FloorTool, icon: string, label: string, key?: string) => (
    <button key={t} className={`${className} ${tool === t ? 'on' : ''}`} title={key ? `${label} (${key})` : label} aria-label={label} aria-pressed={tool === t} onClick={() => setTool(t)}>
      <Icon name={icon} size={className === 'tool' ? undefined : 24} />
    </button>
  );
  return (
    <>
      {btn('select', 'select', 'Select / move', 'V')}
      {btn('pan', 'pan', 'Pan', 'H')}
      {btn('point', 'addPoint', 'Place outlets')}
      {btn('shape', 'shapes', 'Draw shapes (rooms, notes)')}
      {btn('wall', 'wall', 'Draw walls (for the 3D view)')}
      {btn('door', 'door', 'Place a door on a wall')}
      {btn('window', 'window', 'Place a window on a wall')}
      {btn('stair', 'stairs', 'Place a stair that leads up to the next floor')}
      <button className={className} title="Optimize the cables: the least cable, chains kept, around doors, windows and stairs" aria-label="Optimize cables" onClick={() => { const pid = activePlan(useStore.getState().project, useFloorUI.getState().planId)?.id; if (pid) optimizeCables(pid); }}>
        <Icon name="optimize" size={className === 'tool' ? undefined : 24} />
      </button>
      {btn('circuit', 'cable', 'Connect outlets with a cable and bring it to a panel')}
      {btn('panel', 'placePanel', 'Place a panel')}
      {btn('scale', 'ruler', 'Set the scale of the plan')}
    </>
  );
}

/** Add a floor plan with a picture picked from a file. */
export async function addPlanFromFile(file: File | null, name?: string) {
  const st = useStore.getState();
  try {
    const image = file ? await loadFloorImage(file) : undefined;
    let id = '';
    st.mutate((d) => {
      const p = createFloorPlan(name || file?.name.replace(/\.[^.]+$/, '') || d.panels[0]?.floor || 'Ground floor');
      if (image) p.image = image;
      d.floorPlans.push(p);
      id = p.id;
    });
    useFloorUI.getState().setPlan(id);
  } catch (e) {
    st.notify((e as Error).message, 'error');
  }
}

export function FloorPalette({ onPicked }: { onPicked?: () => void }) {
  const project = useStore((s) => s.project);
  const ui = useFloorUI();
  const stage = useStore((s) => s.project.stage);
  const inStage = (...n: number[]) => !stage || n.includes(stage);
  const plan = activePlan(project, ui.planId);
  const file = useRef<HTMLInputElement>(null);
  const { mutate } = useStore.getState();

  const removePlan = async () => {
    if (!plan) return;
    if (!(await ask(`Delete the floor plan "${plan.name}" with its outlets and cables? The panel items made from its circuits are removed too.`, 'Delete'))) return;
    mutate((d) => {
      d.floorPlans = d.floorPlans.filter((f) => f.id !== plan.id);
    });
    ui.setPlan(null);
  };

  const summary = plan ? planSummary(plan) : {};
  // the electrical stage suggests and accepts only electrical devices, the plumbing stage only water and drains (free editing: both)
  const domain: Domain | undefined = stage === 3 ? 'electrical' : stage === 4 ? 'plumbing' : undefined;
  const mine = (k: NeedKind) => !domain || KINDS_OF[domain].includes(k);

  return (
    <section className="palette floor-palette">
      <div className="panel-head">
        <h3>Floor plan</h3>
        <div className="row">
          <button className="icon-btn" title="Add a floor plan from a picture" aria-label="Add a floor plan from a picture" onClick={() => file.current?.click()}>
            <Icon name="addImage" />
          </button>
          <button className="icon-btn" title="Add an empty floor plan" aria-label="Add an empty floor plan" onClick={() => void addPlanFromFile(null)}>
            <Icon name="plus" />
          </button>
          <input ref={file} type="file" hidden accept="image/png,image/jpeg,image/webp" aria-label="Floor plan picture" onChange={(e) => {
            const f = e.target.files?.[0] ?? null;
            e.target.value = '';
            if (f) void addPlanFromFile(f);
          }} />
        </div>
      </div>
      <div className="palette-list">
        <div className="floor-plans">
          {project.floorPlans.length > 0 && (
            <div className="row gap-s">
              <select aria-label="Floor plan" value={plan?.id ?? ''} onChange={(e) => ui.setPlan(e.target.value)}>
                {project.floorPlans.map((f) => (
                  <option key={f.id} value={f.id}>
                    {f.name}
                  </option>
                ))}
              </select>
              <button className="icon-btn" title="Delete this floor plan" aria-label="Delete this floor plan" onClick={removePlan}>
                <Icon name="trash" size={16} />
              </button>
            </div>
          )}
          {!project.floorPlans.length && <p className="meta">Add a floor plan with a picture (the picture button) or an empty one.</p>}
        </div>

        {plan && ui.tool === 'circuit' && plan.points.some((p) => p.kind === 'combo') && (
          <div className="group">
            <div className="group-head static">Combo sockets</div>
            <p className="meta" style={{ margin: '2px 8px' }}>
              A combo socket has several connections: pick the cable the next click on one starts.
            </p>
            <div className="seg small" role="group" aria-label="Cable at a combo socket" style={{ margin: '4px 8px' }}>
              {(['power', 'network', 'fiber', 'coax'] as const).map((m) => (
                <button key={m} className={ui.comboMedium === m ? 'on' : ''} onClick={() => ui.setComboMedium(m)}>
                  {mediumInfo(m).label}
                </button>
              ))}
            </div>
          </div>
        )}

        {plan && (
          <>
            {plan.image && (
              <div className="group">
                <div className="group-head static">
                  <Icon name="picture" size={16} /> Picture
                  <VisCycle label="Floor plan picture" value={objVisibility(ui, plan.id, 'image')} onChange={(v) => ui.setObjVis(plan.id, 'image', v)} />
                </div>
              </div>
            )}
            <div className="group">
              <div className="group-head static">
                <Icon name="layers" size={16} /> Layers
              </div>
              <FloorLayers plan={plan} manage />
            </div>
            {inStage(3) && (
            <div className="place-count">
              <label className="field inline" title="How many sockets, lights or ports the next outlet you place stands for. You can change it later.">
                <span className="field-label">Count per outlet</span>
                <NumberField value={ui.placeCount} min={1} max={12} step={1} onCommit={(v) => ui.setPlaceCount(v)} />
              </label>
              <p className="meta">A socket with a count of 3 is drawn as three circles. Network, coax and fibre ports each get their own cable.</p>
            </div>
            )}
            {inStage(3) && FLOOR_MEDIA.filter((m) => FLOOR_KINDS.some((k) => k.medium === m.id)).map((m) => (
              <div key={m.id} className="group">
                <div className="group-head static">
                  <span className="swatch" style={{ background: m.color }} aria-hidden /> {m.label}
                  {summary[m.id] && (
                    <span className="meta count">
                      {summary[m.id].wired}/{summary[m.id].points}
                    </span>
                  )}
                </div>
                {FLOOR_KINDS.filter((k) => k.medium === m.id).map((k) => (
                  <div key={k.id} className="kind-row">
                    <button
                      className={`entry kind ${ui.tool === 'point' && ui.kind === k.id ? 'sel' : ''}`}
                      onClick={() => {
                        ui.setKind(k.id);
                        onPicked?.();
                      }}
                    >
                      <span className="kind-glyph" style={{ background: mediumInfo(k.medium).color }} aria-hidden>
                        <Icon name={k.icon} size={20} />
                      </span>
                      <span className="entry-text">
                        <span className="entry-name">{k.label}</span>
                      </span>
                      <Icon name="plus" size={16} />
                    </button>
                    <VisCycle label={`${k.label} outlets`} value={objVisibility(ui, plan.id, `kind:${k.id}`)} onChange={(v) => ui.setObjVis(plan.id, `kind:${k.id}`, v)} />
                  </div>
                ))}
              </div>
            ))}

            {inStage(1) && (
              <div className="group">
                <div className="group-head static">
                  <Icon name="shapes" size={16} /> Shapes <span className="meta count">{plan.shapes.length || ''}</span>
                  <VisCycle label="Shapes" value={objVisibility(ui, plan.id, 'shapes')} onChange={(v) => ui.setObjVis(plan.id, 'shapes', v)} />
                </div>
                {FLOOR_SHAPES.map((s) => (
                  <div key={s.id} className="kind-row">
                    <button
                      className={`entry kind ${ui.tool === 'shape' && ui.shapeType === s.id ? 'sel' : ''}`}
                      onClick={() => {
                        ui.setShapeType(s.id);
                        onPicked?.();
                      }}
                    >
                      <span className="kind-glyph shape" aria-hidden>
                        <Icon name={s.icon} size={20} />
                      </span>
                      <span className="entry-text">
                        <span className="entry-name">{s.label}</span>
                      </span>
                      <Icon name="plus" size={16} />
                    </button>
                  </div>
                ))}
                <p className="meta">{plan.shapes.length ? 'Drag on the plan to draw; select a shape to move or resize it.' : 'Draw walls, rooms and notes over the picture, in the layer of your choice.'}</p>
              </div>
            )}

            {inStage(2) && (
              <div className="group">
                <div className="group-head static">
                  <Icon name="furniture" size={16} /> Furniture and appliances <span className="meta count">{(plan.objects?.length ?? 0) || ''}</span>
                  <VisCycle label="Furniture" value={objVisibility(ui, plan.id, 'objects')} onChange={(v) => ui.setObjVis(plan.id, 'objects', v)} />
                </div>
                <p className="meta" style={{ margin: '2px 8px' }}>
                  Click one, then the plan. Near a wall it stands with its back against it. Sizes are changed in the properties.
                </p>
                {FURNITURE_CATEGORIES.map((cat) => {
                  const list = allFurniture(project).filter((d) => d.category === cat);
                  if (!list.length) return null;
                  return (
                    <details key={cat} open={cat === 'Living room' || list.some((d) => d.id === ui.objectDef)}>
                      <summary className="meta" style={{ cursor: 'pointer', margin: '4px 8px' }}>
                        {cat} ({list.length})
                      </summary>
                      {list.map((d) => (
                        <div key={d.id} className="kind-row">
                          <button
                            className={`entry kind ${ui.tool === 'object' && ui.objectDef === d.id ? 'sel' : ''}`}
                            onClick={() => {
                              ui.setObjectDef(d.id);
                              onPicked?.();
                            }}
                          >
                            <span className="kind-glyph shape" aria-hidden>
                              <Icon name="furniture" size={18} />
                            </span>
                            <span className="entry-text">
                              <span className="entry-name">{d.name}</span>
                              <span className="entry-sub">
                                {Math.round(Number(d.params.find((p) => p.key === 'width')?.default ?? 0))} × {Math.round(Number(d.params.find((p) => p.key === 'depth')?.default ?? 0))} mm{d.mount === 'wall' ? ', on the wall' : d.mount === 'ceiling' ? ', on the ceiling' : ''}
                              </span>
                            </span>
                            <Icon name="plus" size={16} />
                          </button>
                        </div>
                      ))}
                    </details>
                  );
                })}
              </div>
            )}

            {inStage(3, 4) && (
              <div className="group">
                <div className="group-head static">
                  <Icon name="addPoint" size={16} /> Suggested {domain ?? ''} devices <span className="meta count">{plan.suggestions?.filter((s) => s.status === 'suggested' && mine(s.kind)).length || ''}</span>
                  <VisCycle label="Suggestions" value={objVisibility(ui, plan.id, 'suggestions')} onChange={(v) => ui.setObjVis(plan.id, 'suggestions', v)} />
                </div>
                <p className="meta" style={{ margin: '2px 8px' }}>
                  The planner looks at the furniture and the rooms and outlines on the walls where sockets, switches, lights and water and drain connections belong. Nothing is built until you accept.
                </p>
                {domain !== 'plumbing' && <label className="check" style={{ margin: '2px 8px' }} title="A ceiling light in every room, a switch at each door and sockets along the walls">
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
                {domain !== 'electrical' && <div className="row gap-s" style={{ margin: '4px 8px', flexWrap: 'wrap' }}>
                  <button
                    className="small"
                    title="Where the waste leaves the building (sewer, septic tank): opens the plumbing view with the Waste exit tool, click the plan to place it"
                    onClick={() => {
                      usePlumbUI.getState().setTool('exit');
                      ui.setView('plumbing');
                      onPicked?.();
                    }}
                  >
                    <Icon name="pipe" size={14} /> Waste exit{(plan.plumbing?.nodes.filter((n) => n.kind === 'exit').length ?? 0) > 0 ? ` (${plan.plumbing!.nodes.filter((n) => n.kind === 'exit').length} placed)` : ''}
                  </button>
                </div>}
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
            )}

            {inStage(5) && (
              <div className="group">
                <div className="group-head static">
                  <Icon name="cable" size={16} /> Connect the devices <span className="meta count">{(plan.circuits.filter((c) => c.auto).length + (plan.plumbing?.pipes.filter((p) => p.auto).length ?? 0)) || ''}</span>
                </div>
                <p className="meta" style={{ margin: '2px 8px' }}>
                  Draws dashed links, nothing routed yet: the lights and switch of each room together, the sockets of each room in a chain, an appliance on a cable of its own, the data outlets to the media cabinet, and the pipes as a tree from the plumbing panel and to the waste exit. Look them over: select a wrong link and press Delete, then connect the two devices by hand.
                </p>
                <div className="row gap-s" style={{ margin: '4px 8px', flexWrap: 'wrap' }}>
                  <button className="small primary" onClick={() => arrangePlanConnections(plan.id)}>
                    <Icon name="optimize" size={14} /> Arrange connections
                  </button>
                  <button className="small" title="Remove the links made by Arrange connections that are still only links" onClick={() => clearPlanConnections(plan.id)}>
                    Clear automatic links
                  </button>
                </div>
              </div>
            )}

            {inStage(6) && (
              <div className="group">
                <div className="group-head static">
                  <Icon name="cable" size={16} /> Route inside the building
                </div>
                <p className="meta" style={{ margin: '2px 8px' }}>
                  Auto-route puts the linked cables and pipes inside the walls, under the floor and above the ceiling (a drain only falls and bends at 45°, water pipes bend as little as they can, cables thick to thin). What is routed stays; only the links are routed. Unroute takes a route back to a link.
                </p>
                {routeSummary(plan).map((t) => (
                  <div key={t.type} className="row gap-s" style={{ margin: '2px 8px', alignItems: 'center' }}>
                    <span style={{ flex: 1 }}>
                      {ROUTE_TYPE_LABEL[t.type]} <span className="meta">{t.routed}/{t.total} routed</span>
                    </span>
                    <button className="small" disabled={t.routed === t.total} onClick={() => autoRoutePlan(plan.id, [t.type])}>
                      Auto-route
                    </button>
                    <button className="small" disabled={!t.routed} onClick={() => unroutePlan(plan.id, [t.type])}>
                      Unroute
                    </button>
                  </div>
                ))}
                <div className="row gap-s" style={{ margin: '6px 8px', flexWrap: 'wrap' }}>
                  <button className="small primary" onClick={() => void autoRouteAll(plan.id)}>
                    <Icon name="optimize" size={14} /> Auto-route all
                  </button>
                  <button className="small" onClick={() => void unrouteAll(plan.id)}>
                    Unroute all
                  </button>
                </div>
              </div>
            )}

            {inStage(1) && (
              <div className="group">
                <div className="group-head static">
                  <Icon name="zone" size={16} /> Floor heating and no-go areas <span className="meta count">{(plan.zones?.length ?? 0) || ''}</span>
                  <VisCycle label="Zones" value={objVisibility(ui, plan.id, 'zones')} onChange={(v) => ui.setObjVis(plan.id, 'zones', v)} />
                </div>
                {ZONE_KINDS.map((k) => (
                  <div key={k.id} className="kind-row">
                    <button
                      className={`entry kind ${ui.tool === 'zone' && ui.zoneKind === k.id ? 'sel' : ''}`}
                      title="Click the corners of the zone round it; Enter or the first corner closes it. A zone can be drawn inside another (a no-go area in a heated floor)."
                      onClick={() => {
                        ui.setZoneKind(k.id);
                        onPicked?.();
                      }}
                    >
                      <span className="kind-glyph shape" aria-hidden style={{ background: k.color }}>
                        <Icon name="zone" size={18} />
                      </span>
                      <span className="entry-text">
                        <span className="entry-name">{k.label}</span>
                      </span>
                      <Icon name="plus" size={16} />
                    </button>
                  </div>
                ))}
              </div>
            )}

            {inStage(5, 6, 7) && <ReviewGroup plan={plan} />}

            {inStage(1) && (
              <div className="group">
                <div className="group-head static">
                  <Icon name="wall" size={16} /> Walls, doors and windows <span className="meta count">{(plan.walls?.length ?? 0) || ''}</span>
                  <VisCycle label="Walls" value={objVisibility(ui, plan.id, 'walls')} onChange={(v) => ui.setObjVis(plan.id, 'walls', v)} />
                </div>
                <div className="kind-row">
                  <button
                    className={`entry kind ${ui.tool === 'wall' ? 'sel' : ''}`}
                    onClick={() => {
                      ui.setTool('wall');
                      onPicked?.();
                    }}
                  >
                    <span className="kind-glyph shape" aria-hidden>
                      <Icon name="wall" size={20} />
                    </span>
                    <span className="entry-text">
                      <span className="entry-name">Wall</span>
                      <span className="entry-sub">Click the corners, over the picture</span>
                    </span>
                    <Icon name="plus" size={16} />
                  </button>
                </div>
                {OPENING_PRESETS.filter((o) => o.kind !== 'opening').map((o) => (
                  <div key={o.id} className="kind-row">
                    <button
                      className={`entry kind ${ui.tool === o.kind && ui.openingPreset === o.id ? 'sel' : ''}`}
                      onClick={() => {
                        ui.setOpeningPreset(o.id, o.kind as 'door' | 'window');
                        onPicked?.();
                      }}
                    >
                      <span className="kind-glyph shape" aria-hidden>
                        <Icon name={o.kind === 'window' ? 'window' : 'door'} size={20} />
                      </span>
                      <span className="entry-text">
                        <span className="entry-name">{o.label}</span>
                      </span>
                      <Icon name="plus" size={16} />
                    </button>
                  </div>
                ))}
                <button
                  className="small"
                  disabled={!plan.shapes.some((s) => s.type === 'line' || s.type === 'rect')}
                  title="Make walls from the lines and rectangles drawn with the shape tool"
                  onClick={() => {
                    const ids = ui.selection.kind === 'shape' ? selectedIds(ui.selection) : [];
                    mutate((d) => {
                      const pl = d.floorPlans.find((f) => f.id === plan.id);
                      if (!pl) return;
                      const chosen = pl.shapes.filter((s) => (ids.length ? ids.includes(s.id) : true) && (s.type === 'line' || s.type === 'rect'));
                      wallsFromShapes(pl, chosen);
                    });
                  }}
                >
                  Make walls from {ui.selection.kind === 'shape' ? 'the selected shapes' : 'all lines and rectangles'}
                </button>
                <p className="meta">Walls show in the 3D view with their height and thickness; doors and windows are cut into them.</p>
              </div>
            )}

            {inStage(1) && (
              <div className="group">
                <div className="group-head static">
                  <Icon name="stairs" size={16} /> Stairs <span className="meta count">{(plan.stairs?.length ?? 0) || ''}</span>
                </div>
                {(['straight', 'spiral'] as const).map((k) => (
                  <div key={k} className="kind-row">
                    <button
                      className={`entry kind ${ui.tool === 'stair' && ui.stairKind === k ? 'sel' : ''}`}
                      onClick={() => {
                        ui.setStairKind(k);
                        onPicked?.();
                      }}
                    >
                      <span className="kind-glyph shape" aria-hidden>
                        <Icon name="stairs" size={20} />
                      </span>
                      <span className="entry-text">
                        <span className="entry-name">{k === 'straight' ? 'Straight stair' : 'Spiral stair'}</span>
                        <span className="entry-sub">{k === 'straight' ? 'Rectangular opening in the floor above' : 'Round opening in the floor above'}</span>
                      </span>
                      <Icon name="plus" size={16} />
                    </button>
                  </div>
                ))}
                <p className="meta">A stair leads from this floor up to the next one. Cables keep out of its opening.</p>
              </div>
            )}

            {inStage(5, 6) && (
              <div className="group">
                <div className="group-head static">
                  <Icon name="cable" size={16} /> Cables
                </div>
                {FLOOR_MEDIA.filter((m) => plan.circuits.some((c) => c.medium === m.id)).map((m) => (
                  <div key={m.id} className="kind-row cable-row">
                    <span className="swatch" style={{ background: m.color }} aria-hidden />
                    <span className="entry-name">{m.label} cables</span>
                    <span className="meta count">{plan.circuits.filter((c) => c.medium === m.id).length}</span>
                    <VisCycle label={`${m.label} cables`} value={objVisibility(ui, plan.id, `medium:${m.id}`)} onChange={(v) => ui.setObjVis(plan.id, `medium:${m.id}`, v)} />
                  </div>
                ))}
                {!plan.circuits.length && <p className="meta">Cables you draw with the cable tool are listed here.</p>}
                {plan.circuits.length > 0 && (
                  <button className="small" title="Linked outlets (dashed lines) get their route: the best path in 3D. Re-routes all cables for the least cable: the chains stay as they are; where the panel cable joins a chain, the corners and the way round doors, windows and stairs are chosen" onClick={() => (plan.circuits.some((c) => c.routed === false) ? autoRoutePlan(plan.id, ['power', 'lighting', 'network', 'coax', 'fiber', 'phone', 'audio', 'other']) : optimizeCables(plan.id))}>
                    <Icon name="optimize" size={16} /> {plan.circuits.some((c) => c.routed === false) ? `Route ${plan.circuits.filter((c) => c.routed === false).length} linked cable${plan.circuits.filter((c) => c.routed === false).length === 1 ? '' : 's'} inside the walls` : 'Optimize all cables'}
                  </button>
                )}
              </div>
            )}

            {inStage(3, 5, 6) && (
              <div className="group">
                <div className="group-head static">
                  <Icon name="grid" size={16} /> Panels
                  <VisCycle label="Panels" value={objVisibility(ui, plan.id, 'panels')} onChange={(v) => ui.setObjVis(plan.id, 'panels', v)} />
                  <button
                    className="icon-btn count"
                    title="Add a new panel to the project and place it on this plan"
                    aria-label="Add a new panel"
                    onClick={() => {
                      let id = '';
                      useStore.getState().mutate((d) => {
                        id = addPanel(d, { floor: selectActivePanel(useStore.getState()).floor }).id;
                      });
                      ui.setPanelToPlace(id);
                      onPicked?.();
                    }}
                  >
                    <Icon name="plus" size={16} />
                  </button>
                </div>
                {project.panels.map((p) => {
                  const placed = plan.panels.some((m) => m.panelId === p.id);
                  return (
                    <button
                      key={p.id}
                      className={`entry kind ${ui.tool === 'panel' && ui.panelToPlace === p.id ? 'sel' : ''}`}
                      onClick={() => {
                        ui.setPanelToPlace(p.id);
                        onPicked?.();
                      }}
                    >
                      <span className="kind-glyph panel" aria-hidden>
                        {(p.code || p.name).slice(0, 3)}
                      </span>
                      <span className="entry-text">
                        <span className="entry-name">{p.name}</span>
                        <span className="entry-sub">{placed ? 'On this plan (click to move)' : project.floorPlans.some((pl) => pl.panels.some((m) => m.panelId === p.id)) ? 'On another floor: click the plan to add a riser to it' : 'Click, then click the plan'}</span>
                      </span>
                      <Icon name={placed ? 'check' : 'plus'} size={16} />
                    </button>
                  );
                })}
              </div>
            )}
          </>
        )}
      </div>
    </section>
  );
}
