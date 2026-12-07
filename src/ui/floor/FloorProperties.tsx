import { useRef } from 'react';
import { loadFloorImage } from '../../io/floorImage';
import { removeDimension } from '../../model/dimensions';
import { acceptSuggestion, rejectSuggestion, restoreRejected, SUGGESTION_COLORS, SUGGESTION_LABELS } from '../../model/placement';
import { useFurnitureUI } from '../furniture/furnitureState';
import { furnitureDef, paramValues, removeObject, resolveFurniture } from '../../model/furniture';
import { connectionEdge, defaultPorts, DEFAULT_FILM_CUT, DEFAULT_FILM_WIDTH, ensureThermostat, removeZone, ZONE_KINDS, zoneAreaM2, zoneChildren, zoneKind, zoneLayout } from '../../model/zones';
import { createGroup, groupOf, setGroupLayout, ungroup } from '../../model/floorGroups';
import {
  FLOOR_KINDS, COMBO_MEDIA, DEFAULT_COMBO, comboCount, isPowerMedium, MAX_POINT_COUNT, circuitEntry, circuitPhases, pointPhases, attachHub, attachPanel, circuitHub, circuitCables, circuitFeed, circuitLayer, pointLayer, circuitMetres, circuitOf, circuitPoints, circuitTopology, circuitWatts, floorKind, mediumInfo, movePointInCircuit, planSummary, pointCount, pointWatts, removeFloorCircuit, removeFloorMarker,
  removeFloorPoint, removePointFromCircuit, setCircuitFeed, FLOOR_MEDIA, removeFloorShape, shapeInfo, shapeLayer, normalizeFloorShape,
  mainMarkerOf,
} from '../../model/floor';
import { placeFloorItems } from '../../model/floorSync';
import type { FloorCircuit, FloorPlan, Project } from '../../model/types';
import { useStore } from '../../store/store';
import { Field, NumberField, TextField } from '../fields';
import { Icon } from '../Icon';
import { activePlan, NONE, objVisibility, selectedIds, useFloorUI } from './floorState';
import { copySelectedOutlets, pasteOutlets } from './floorClipboard';
import { HiddenObjects, VisSeg } from './FloorVisibility';
import { circuitMetres3D, pointHeightMm, riserMetres } from '../../model/route3d';
import { OpeningProps, WallPlanSettings, WallProps } from './WallProps';
import { StairProps } from './StairProps';
import { optimizeCables } from './optimizeAction';
import { airFlow } from '../../model/ducts';
import { fixtureDn, fixtureHeight, isAir, removeFixture, serviceInfo } from '../../model/plumbing';

const edit = (planId: string, fn: (p: FloorPlan, d: Project) => void) =>
  useStore.getState().mutate((d) => {
    const p = d.floorPlans.find((x) => x.id === planId);
    if (p) fn(p, d);
  });

const panelLabel = (project: Project, panelId: string) => {
  const p = project.panels.find((x) => x.id === panelId);
  return p ? `${p.code ? p.code + ' ' : ''}${p.name}` : '(missing panel)';
};

function openPanel(panelId: string) {
  useStore.getState().setActivePanel(panelId);
  useFloorUI.getState().setView('panel');
}

/** Show / Fade / Hide of one object on the plan (not saved, like the layers). */
function ObjectVisibility({ plan, id, label }: { plan: FloorPlan; id: string; label: string }) {
  const ui = useFloorUI();
  return (
    <Field label="On the plan" hint="Hiding it also deselects it; bring it back from the plan's properties">
      <VisSeg value={objVisibility(ui, plan.id, `obj:${id}`)} label={label} onChange={(v) => ui.setObjVis(plan.id, `obj:${id}`, v)} />
    </Field>
  );
}

// ---------------------------------------------------------------- a plan

function PlanProps({ plan }: { plan: FloorPlan }) {
  const project = useStore((s) => s.project);
  const ui = useFloorUI();
  const file = useRef<HTMLInputElement>(null);
  const summary = planSummary(plan);
  const draft = ui.scaleDraft;
  const draftPx = draft?.b ? Math.hypot(draft.b.x - draft.a.x, draft.b.y - draft.a.y) : 0;
  return (
    <div className="props">
      <h3>
        <Icon name="floor" /> Floor plan
      </h3>
      <Field label="Name">
        <TextField value={plan.name} onCommit={(v) => edit(plan.id, (p) => void (p.name = v || p.name))} />
      </Field>
      <div className="row gap-s">
        <button onClick={() => file.current?.click()}>
          <Icon name="addImage" size={16} /> {plan.image ? 'Replace picture...' : 'Load picture...'}
        </button>
        {plan.image && (
          <button onClick={() => edit(plan.id, (p) => void delete p.image)}>
            <Icon name="removeImage" size={16} /> Remove
          </button>
        )}
        <input
          ref={file}
          type="file"
          hidden
          accept="image/png,image/jpeg,image/webp"
          aria-label="Floor plan picture"
          onChange={async (e) => {
            const f = e.target.files?.[0];
            e.target.value = '';
            if (!f) return;
            try {
              const image = await loadFloorImage(f);
              edit(plan.id, (p) => {
                // points keep their place when the new picture has another size
                if (p.image && (p.image.w !== image.w || p.image.h !== image.h)) {
                  const fx = image.w / p.image.w;
                  const fy = image.h / p.image.h;
                  for (const q of p.points) [q.x, q.y] = [Math.round(q.x * fx), Math.round(q.y * fy)];
                  for (const m of p.panels) [m.x, m.y] = [Math.round(m.x * fx), Math.round(m.y * fy)];
                  for (const c of p.circuits) c.nodes = c.nodes.map((n) => ('point' in n ? n : { x: Math.round(n.x * fx), y: Math.round(n.y * fy) }));
                  p.pxPerM = p.pxPerM * fx;
                }
                p.image = image;
              });
              ui.setViewport(plan.id, { x: 0, y: 0, z: 1 });
              window.setTimeout(() => window.dispatchEvent(new Event('ec-fit')), 50);
            } catch (err) {
              useStore.getState().notify((err as Error).message, 'error');
            }
          }}
        />
      </div>
      {plan.image && (
        <Field label="Picture" hint="Fade or hide the picture to see your own drawing and the outlets better">
          <VisSeg value={objVisibility(ui, plan.id, 'image')} label="the picture" onChange={(v) => ui.setObjVis(plan.id, 'image', v)} />
        </Field>
      )}
      {!plan.image && <p className="meta">The plan is an empty sheet. Load a picture of your floor plan (PNG, JPEG or WebP) to trace over it.</p>}

      {ui.clipboard && ui.clipboard.points.length > 0 && (
        <button title="Paste the copied outlets into this plan (Ctrl+V pastes at the pointer)" onClick={() => pasteOutlets(plan.id)}>
          <Icon name="copy" size={16} /> Paste {ui.clipboard.points.length} copied outlet{ui.clipboard.points.length === 1 ? '' : 's'}
        </button>
      )}

      <h4>Scale</h4>
      <p className="meta">{plan.pxPerM > 0 ? `1 m = ${plan.pxPerM.toFixed(1)} px on the drawing.` : 'Not set: cable lengths are not shown.'}</p>
      {draft?.b ? (
        <div className="scale-form">
          <p className="meta">The line you drew is {Math.round(draftPx)} px long. How long is it in reality?</p>
          <ScaleApply plan={plan} px={draftPx} />
        </div>
      ) : (
        <button onClick={() => ui.setTool('scale')} className={ui.tool === 'scale' ? 'on' : ''}>
          <Icon name="ruler" size={16} /> Set the scale by measuring...
        </button>
      )}
      <Field label="px per metre" hint="Or type it if you know it">
        <NumberField value={Math.round(plan.pxPerM * 10) / 10} min={0} max={5000} step={1} onCommit={(v) => edit(plan.id, (p) => void (p.pxPerM = v))} />
      </Field>

      <WallPlanSettings plan={plan} />

      <h4>Cables</h4>
      {FLOOR_MEDIA.filter((m) => summary[m.id]).map((m) => (
        <div key={m.id} className="sum-row">
          <span className="swatch" style={{ background: m.color }} aria-hidden />
          <span>{m.label}</span>
          <span className="meta">
            {summary[m.id].wired}/{summary[m.id].points} outlets wired{summary[m.id].metres !== null ? `, about ${summary[m.id].metres!.toFixed(1)} m` : ''}
          </span>
        </div>
      ))}
      {!Object.keys(summary).length && <p className="meta">No outlets yet: pick a kind of outlet on the left and click the plan.</p>}
      {plan.circuits.map((c) => (
        <button key={c.id} className="link sum-link" onClick={() => ui.select({ kind: 'circuit', id: c.id })}>
          <span className="swatch" style={{ background: c.color }} aria-hidden /> {c.name}
          <span className="meta"> {circuitPoints(plan, c).reduce((a, p) => a + pointCount(p), 0)} outlets{c.panel ? '' : ', no panel'}</span>
        </button>
      ))}

      <HiddenObjects plan={plan} />

      <h4>Panels on this plan</h4>
      {plan.panels.map((m) => (
        <div key={m.id} className="sum-row">
          <Icon name="grid" size={16} />
          <button className="link" onClick={() => ui.select({ kind: 'marker', id: m.id })}>
            {panelLabel(project, m.panelId)}
          </button>
        </div>
      ))}
      {!plan.panels.length && <p className="meta">Place a panel with the panel tool, then bring circuits to it.</p>}
    </div>
  );
}

function ScaleApply({ plan, px }: { plan: FloorPlan; px: number }) {
  const ui = useFloorUI();
  const ref = useRef<HTMLInputElement>(null);
  return (
    <div className="row gap-s">
      <input ref={ref} type="number" min={0.05} step={0.1} defaultValue={1} aria-label="Real distance in metres" style={{ width: 90 }} />
      <span className="unit">m</span>
      <button
        className="primary"
        onClick={() => {
          const m = Number(ref.current?.value);
          if (!(m > 0) || px <= 0) return;
          edit(plan.id, (p) => void (p.pxPerM = px / m));
          ui.setScaleDraft(null);
          ui.setTool('select');
        }}
      >
        Apply
      </button>
      <button onClick={() => ui.setScaleDraft(null)}>Cancel</button>
    </div>
  );
}

// ---------------------------------------------------------------- an outlet

/** The number of a wall in the plan, for naming it in a list. */
const wallNumber = (plan: FloorPlan, id: string) => (plan.walls ?? []).findIndex((w) => w.id === id) + 1;

function PointProps({ plan, pointId }: { plan: FloorPlan; pointId: string }) {
  const ui = useFloorUI();
  const p = plan.points.find((x) => x.id === pointId);
  if (!p) return null;
  const kind = floorKind(p.kind);
  const circuit = circuitOf(plan, p.id);
  const notify = useStore.getState().notify;
  return (
    <div className="props">
      <h3>{kind.label}</h3>
      <Field label="Label">
        <TextField value={p.label} onCommit={(v) => edit(plan.id, (pl) => void (pl.points.find((x) => x.id === p.id)!.label = v.slice(0, 16) || p.label))} />
      </Field>
      <Field label="Height" hint="mm above the floor in 3D; the cable climbs the wall to it">
        <NumberField value={pointHeightMm(plan, p)} min={-5000} max={20000} step={50} onCommit={(v) => edit(plan.id, (pl) => void (pl.points.find((x) => x.id === p.id)!.heightMm = v))} />
      </Field>
      <Field label="Distances to walls" hint="A dimension keeps the distance from the wall face when the wall or the device moves; a device slides along the wall.">
        <span className="col gap-s">
          {(plan.dimensions ?? [])
            .filter((d) => d.point === p.id)
            .map((d) => (
              <span key={d.id} className="row gap-s">
                <span className="meta">Wall {wallNumber(plan, d.wall)}</span>
                <NumberField value={d.mm} min={0} max={100000} step={10} unit="mm" onCommit={(v) => edit(plan.id, (pl) => void (pl.dimensions!.find((x) => x.id === d.id)!.mm = v))} />
                <button className="icon-btn" aria-label="Remove the dimension" onClick={() => edit(plan.id, (pl) => removeDimension(pl, d.id))}>
                  <Icon name="trash" size={15} />
                </button>
              </span>
            ))}
          <button className={`small ${ui.dimFor === p.id ? 'on' : ''}`} aria-pressed={ui.dimFor === p.id} onClick={() => ui.setDimFor(ui.dimFor === p.id ? null : p.id)}>
            {ui.dimFor === p.id ? 'Click a wall...' : 'Add a dimension to a wall'}
          </button>
        </span>
      </Field>
      <Field label="Kind">
        <select
          value={p.kind}
          onChange={(e) => {
            const next = floorKind(e.target.value);
            if (circuit && next.medium !== circuit.medium) {
              notify(`${p.label} is in "${circuit.name}", which carries ${mediumInfo(circuit.medium).label.toLowerCase()}. Take it out of the circuit first.`, 'error');
              return;
            }
            edit(plan.id, (pl) => {
              const q = pl.points.find((x) => x.id === p.id)!;
              q.kind = next.id;
              if (isPowerMedium(next.medium)) q.watts = q.watts ?? next.watts ?? 0;
              else delete q.watts;
            });
          }}
        >
          {FLOOR_KINDS.map((k) => (
            <option key={k.id} value={k.id}>
              {k.label}
            </option>
          ))}
        </select>
      </Field>
      {p.kind === 'combo' && (
        <Field label="Connections" hint="how many of each are in this one unit; each kind is wired with its own cable">
          <div className="row gap">
            {COMBO_MEDIA.map((m) => (
              <label key={m} className="check" title={mediumInfo(m).label}>
                {mediumInfo(m).label}
                <NumberField value={comboCount(p, m)} min={0} max={MAX_POINT_COUNT} step={1} onCommit={(v) => edit(plan.id, (pl) => {
                  const q = pl.points.find((x) => x.id === p.id)!;
                  const next = { ...(q.combo ?? DEFAULT_COMBO), [m]: Math.round(v) };
                  // a kind that is wired cannot be taken away
                  if (!next[m] && circuitOf(pl, p.id, m)) return;
                  q.combo = next;
                })} />
              </label>
            ))}
          </div>
        </Field>
      )}
      {p.kind !== 'combo' && <Field label="Count" hint={mediumInfo(kind.medium).chainable ? `How many ${kind.unit}s are at this place; drawn as that many symbols` : `How many ${kind.unit}s: each one gets its own cable to the panel`}>
        <NumberField value={pointCount(p)} min={1} max={MAX_POINT_COUNT} step={1} onCommit={(v) => edit(plan.id, (pl) => {
          const q = pl.points.find((x) => x.id === p.id)!;
          if (Math.round(v) > 1) q.count = Math.round(v);
          else delete q.count;
        })} />
      </Field>}
      {kind.phases && (
        <Field label="Phases" hint="1, 2 or 3 phases: a hob can be single-phase, two-phase or three-phase">
          <select value={pointPhases(p)} onChange={(e) => edit(plan.id, (pl) => {
            const q = pl.points.find((x) => x.id === p.id)!;
            if (Number(e.target.value) > 1) q.phases = Number(e.target.value) as 2 | 3;
            else delete q.phases;
          })}>
            <option value={1}>1 phase</option>
            <option value={2}>2 phases</option>
            <option value={3}>3 phases</option>
          </select>
        </Field>
      )}
      {isPowerMedium(kind.medium) && (
        <Field label={`Load per ${kind.unit}`} hint={`${pointWatts(p)} W in total at this place`}>
          <NumberField value={p.watts ?? 0} min={0} max={100000} step={10} unit="W" onCommit={(v) => edit(plan.id, (pl) => void (pl.points.find((x) => x.id === p.id)!.watts = v))} />
        </Field>
      )}
      {kind.medium === 'network' && (
        <Field label={`PoE power per ${kind.unit}`} hint="What it draws from the PoE switch port it is connected to (0 = not powered over the cable)">
          <NumberField
            value={p.poeWatts ?? 0}
            min={0}
            max={100}
            step={1}
            unit="W"
            onCommit={(v) =>
              edit(plan.id, (pl) => {
                const q = pl.points.find((x) => x.id === p.id)!;
                if (v > 0) q.poeWatts = v;
                else delete q.poeWatts;
              })
            }
          />
        </Field>
      )}
      <Field label="Layer">
        <select value={pointLayer(plan, p)} onChange={(e) => edit(plan.id, (pl) => void (pl.points.find((x) => x.id === p.id)!.layer = e.target.value))}>
          {plan.layers.map((l) => (
            <option key={l.id} value={l.id}>
              {l.name}
            </option>
          ))}
        </select>
      </Field>
      <ObjectVisibility plan={plan} id={p.id} label={p.label} />
      <Field label="Note">
        <TextField multiline value={p.note ?? ''} onCommit={(v) => edit(plan.id, (pl) => void (pl.points.find((x) => x.id === p.id)!.note = v || undefined))} />
      </Field>
      {circuit ? (
        <button className="link" onClick={() => ui.select({ kind: 'circuit', id: circuit.id })}>
          In circuit: {circuit.name}
        </button>
      ) : (
        <p className="meta">Not in a circuit yet. Use the cable tool to connect it.</p>
      )}
      {groupOf(plan, p.id) && <GroupControls plan={plan} ids={[p.id]} />}
      <div className="row gap">
        {p.zone ? (
          <span className="meta">Thermostat of a heating zone: move it along the walls; it goes when the zone is deleted.</span>
        ) : (
          <>
        <button
          className="danger"
          onClick={() => {
            edit(plan.id, (pl) => removeFloorPoint(pl, p.id));
            ui.select(NONE);
          }}
        >
          <Icon name="trash" size={16} /> Delete
        </button>
          </>
        )}
      </div>
    </div>
  );
}

// ---------------------------------------------------------------- a circuit

function CircuitProps({ plan, circuitId }: { plan: FloorPlan; circuitId: string }) {
  const project = useStore((s) => s.project);
  const ui = useFloorUI();
  const c = plan.circuits.find((x) => x.id === circuitId);
  if (!c) return null;
  const info = mediumInfo(c.medium);
  const set = (patch: Partial<FloorCircuit>) => edit(plan.id, (pl) => void Object.assign(pl.circuits.find((x) => x.id === c.id)!, patch));
  const riser = riserMetres(plan, project, c);
  const metres = circuitMetres(plan, c);
  const points = circuitPoints(plan, c);
  const marker = plan.panels.find((m) => m.id === c.panel);
  const cables = Array.from(new Set([...info.cables, c.cable]));
  const total = circuitWatts(plan, c);
  return (
    <div className="props">
      <h3 style={{ color: c.color }}>{c.name}</h3>
      <Field label="Name">
        <TextField value={c.name} onCommit={(v) => set({ name: v.slice(0, 60) || c.name })} />
      </Field>
      <Field label="Carries">
        <span className="badge">{info.label}</span>
      </Field>
      <Field label="Cable">
        <select value={c.cable} onChange={(e) => set({ cable: e.target.value })}>
          {cables.map((x) => (
            <option key={x}>{x}</option>
          ))}
        </select>
      </Field>
      {(plan.walls?.length ?? 0) > 0 && (
        <p className="meta" title="Along the walls, up to the height of each outlet and around doors and windows (see the 3D view)">
          In 3D: {circuitMetres3D(plan, project, c).toFixed(1)} m of cable
        </p>
      )}
      {riser > 0 && (
        <p className="meta" title="The panel is on another floor: the cable runs on from this plan's marker of the panel, up or down to it">
          Plus {riser.toFixed(1)} m from this floor to the panel on another floor
        </p>
      )}
      <button className="small" title="Re-route this cable for the least cable, keeping its outlets in order" onClick={() => optimizeCables(plan.id, [c.id])}>
        <Icon name="optimize" size={16} /> Optimize this cable
      </button>
      {info.chainable ? (
        <Field label="Wired" hint={c.topology === 'chain' ? 'One cable from outlet to outlet, in order' : 'One cable from every outlet to the panel'}>
          <select value={c.topology} onChange={(e) => set({ topology: e.target.value as FloorCircuit['topology'] })}>
            <option value="chain">Chain (outlet to outlet)</option>
            <option value="star">Star (each outlet to the panel)</option>
          </select>
        </Field>
      ) : (
        <Field label="Wired" hint={`${info.label} ports cannot share a cable like power can`}>
          <span className="badge">One cable per port</span>
        </Field>
      )}
      <Field label="Layer" hint="Where the cable runs: in the walls, the floor, the ceiling ...">
        <select value={circuitLayer(plan, c)} onChange={(e) => set({ layer: e.target.value })}>
          {plan.layers.map((l) => (
            <option key={l.id} value={l.id}>
              {l.name}
            </option>
          ))}
        </select>
      </Field>
      <ObjectVisibility plan={plan} id={c.id} label={c.name} />
      <Field label="Colour">
        <input type="color" value={/^#[0-9a-fA-F]{6}$/.test(c.color) ? c.color : info.color} aria-label="Colour on the plan" onChange={(e) => set({ color: e.target.value })} />
      </Field>
      <Field label={c.medium === 'audio' ? 'Ends at' : 'Panel'} hint={c.medium === 'audio' ? 'The speaker device at the other end of the cable, or a panel where each speaker cable appears' : 'The cable ends here and appears in that panel'}>
        <select
          value={circuitHub(plan, c) ? `hub:${c.hub}` : (c.panel ?? '')}
          onChange={(e) =>
            edit(plan.id, (pl) => {
              const v = e.target.value;
              if (v.startsWith('hub:')) void attachHub(pl, c.id, v.slice(4));
              else {
                attachHub(pl, c.id, undefined);
                attachPanel(pl, c.id, v || undefined);
              }
            })
          }
        >
          <option value="">Not connected</option>
          {plan.panels.map((m) => (
            <option key={m.id} value={m.id}>
              {panelLabel(project, m.panelId)}
            </option>
          ))}
          {c.medium === 'audio' &&
            plan.points
              .filter((q) => q.kind === 'speaker' && !c.nodes.some((n) => 'point' in n && n.point === q.id))
              .map((q) => (
                <option key={q.id} value={`hub:${q.id}`}>
                  Speaker device {q.label}
                </option>
              ))}
        </select>
      </Field>
      {c.panel && !circuitHub(plan, c) && (
        <Field label="Enters the panel at" hint="The panel has a top and a bottom connection point; where cables enter spreads them, and puts the device on that side in the panel view">
          <select
            value={c.entryAuto ? '' : (c.entry ?? '')}
            aria-label="Panel entry"
            onChange={(e) =>
              edit(plan.id, (pl, d) => {
                const cc = pl.circuits.find((x) => x.id === c.id);
                if (!cc) return;
                cc.entry = e.target.value === 'top' || e.target.value === 'bottom' ? e.target.value : undefined;
                cc.entryAuto = undefined;
                const mk = pl.panels.find((m) => m.id === cc.panel);
                const panel = mk && d.panels.find((q) => q.id === mk.panelId);
                if (panel) placeFloorItems(d, panel);
              })
            }
          >
            <option value="">Automatic (the nearest, now {circuitEntry(plan, c) === 'top' ? 'top' : 'bottom'}; the optimizer chooses)</option>
            <option value="top">Top connection point</option>
            <option value="bottom">Bottom connection point</option>
          </select>
        </Field>
      )}
      {!plan.panels.length && <p className="meta">Place a panel on the plan first (panel tool).</p>}
      {c.panel && circuitTopology(c) === 'chain' && points.length > 1 && (
        <Field label="Connected at" hint="The outlet the cable from the panel arrives at; the chain continues from there">
          <select value={circuitFeed(c) ?? ''} onChange={(e) => edit(plan.id, (pl) => void setCircuitFeed(pl, c.id, e.target.value))}>
            {points.map((p) => (
              <option key={p.id} value={p.id}>
                {p.label}
              </option>
            ))}
          </select>
        </Field>
      )}
      {isPowerMedium(c.medium) && (
        <>
          <Field label="Phases">
            <select value={c.phases ?? ''} onChange={(e) => set({ phases: e.target.value ? (Number(e.target.value) as 1 | 2 | 3) : undefined })}>
            <option value="">Automatic: {circuitPhases(plan, c)} phase{circuitPhases(plan, c) === 1 ? '' : 's'} (from the outlets)</option>
            <option value={1}>1 phase</option>
            <option value={2}>2 phases</option>
              <option value={1}>1 phase</option>
              <option value={3}>3 phases</option>
            </select>
          </Field>
          <Field label="Load" hint={typeof c.watts === 'number' ? 'Set by hand' : 'Sum of the outlets'}>
            <NumberField value={total} min={0} max={1000000} step={50} unit="W" onCommit={(v) => set({ watts: v })} />
          </Field>
          {typeof c.watts === 'number' && (
            <button className="small" onClick={() => set({ watts: undefined })}>
              Use the sum of the outlets
            </button>
          )}
        </>
      )}
      <p className="meta">Select the circuit to drag its bends; drag the + on a run to add a bend, double-click a bend to remove it.</p>
      <p className="meta">
        {points.reduce((a, p) => a + pointCount(p), 0)} outlet{points.reduce((a, p) => a + pointCount(p), 0) === 1 ? '' : 's'}, {circuitCables(plan, c)} cable{circuitCables(plan, c) === 1 ? '' : 's'}
        {metres !== null ? `, about ${metres.toFixed(1)} m of cable on the plan (add the drops)` : ', set the scale to see the length'}
      </p>
      {points.map((p, i) => (
        <div key={p.id} className="sum-row">
          <button className="link" onClick={() => ui.select({ kind: 'point', id: p.id })}>
            {p.label}
          </button>
          <span className="meta">
            {floorKind(p.kind).label}
            {pointCount(p) > 1 ? ` ×${pointCount(p)}` : ''}
          </span>
          <span className="spacer" />
          {circuitTopology(c) === 'chain' && (
            <>
              <button className="icon-btn" aria-label={`Move ${p.label} up`} disabled={i === 0} onClick={() => edit(plan.id, (pl) => movePointInCircuit(pl, c.id, p.id, -1))}>
                <Icon name="up2" size={16} />
              </button>
              <button className="icon-btn" aria-label={`Move ${p.label} down`} disabled={i === points.length - 1} onClick={() => edit(plan.id, (pl) => movePointInCircuit(pl, c.id, p.id, 1))}>
                <Icon name="down2" size={16} />
              </button>
            </>
          )}
          <button className="icon-btn" aria-label={`Take ${p.label} out of the circuit`} onClick={() => edit(plan.id, (pl) => removePointFromCircuit(pl, c.id, p.id))}>
            <Icon name="close" size={16} />
          </button>
        </div>
      ))}
      <div className="row gap">
        <button
          onClick={() => {
            ui.setTool('circuit');
            ui.setCircuit(c.id);
          }}
        >
          <Icon name="cable" size={16} /> Add outlets
        </button>
        {(c.nodes.some((n) => !('point' in n)) || c.run?.length || c.bends) && (
          <button title="Remove all the bends of this cable" onClick={() => set({ nodes: c.nodes.filter((n) => 'point' in n), run: undefined, bends: undefined })}>
            Straighten
          </button>
        )}
      </div>
      {marker && (
        <button className="link" onClick={() => openPanel(marker.panelId)}>
          Shown in the panel planner of {panelLabel(project, marker.panelId)}: open it
        </button>
      )}
      <div className="row gap">
        <button
          className="danger"
          onClick={() => {
            edit(plan.id, (pl) => removeFloorCircuit(pl, c.id));
            ui.select(NONE);
          }}
        >
          <Icon name="trash" size={16} /> Delete circuit
        </button>
      </div>
    </div>
  );
}

// ---------------------------------------------------------------- a panel on the plan

function MarkerProps({ plan, markerId }: { plan: FloorPlan; markerId: string }) {
  const project = useStore((s) => s.project);
  const ui = useFloorUI();
  const m = plan.panels.find((x) => x.id === markerId);
  if (!m) return null;
  const circuits = plan.circuits.filter((c) => c.panel === m.id);
  const main = mainMarkerOf(project.floorPlans, plan, m);
  return (
    <div className="props">
      <h3>
        <Icon name="grid" /> {panelLabel(project, m.panelId)}
      </h3>
      <ObjectVisibility plan={plan} id={m.id} label={panelLabel(project, m.panelId)} />
      <Field label="Layer" hint="The 3D height of the panel follows the height of its layer">
        <select
          aria-label="Layer of the panel"
          value={m.layer && plan.layers.some((l) => l.id === m.layer) ? m.layer : ''}
          onChange={(e) => edit(plan.id, (pl) => void (e.target.value ? (pl.panels.find((x) => x.id === m.id)!.layer = e.target.value) : delete pl.panels.find((x) => x.id === m.id)!.layer))}
        >
          <option value="">Walls (usual)</option>
          {plan.layers.map((l) => (
            <option key={l.id} value={l.id}>
              {l.name}
            </option>
          ))}
        </select>
      </Field>
      <Field label="Height" hint="mm from the layer to the bottom of the enclosure (3D)">
        <NumberField value={m.heightMm ?? 1000} min={-5000} max={20000} step={50} onCommit={(v) => edit(plan.id, (pl) => void (pl.panels.find((x) => x.id === m.id)!.heightMm = v))} />
      </Field>
      <Field label="Turn" hint="degrees: 0 = the front faces the bottom of the plan, 90 = to the left (3D)">
        <NumberField value={m.rot ?? 0} min={0} max={359} step={90} onCommit={(v) => edit(plan.id, (pl) => void (v ? (pl.panels.find((x) => x.id === m.id)!.rot = v) : delete pl.panels.find((x) => x.id === m.id)!.rot))} />
      </Field>
      {main && (
        <p className="meta">
          This is a riser: the panel itself is on {main.plan.name}. The cables of this floor end here and run on, down or up, to it.
        </p>
      )}
      <p className="meta">
        {circuits.length} circuit{circuits.length === 1 ? '' : 's'} end here; each appears in the panel planner as an item to wire to the panel's modules.
      </p>
      {circuits.map((c) => (
        <button key={c.id} className="link sum-link" onClick={() => ui.select({ kind: 'circuit', id: c.id })}>
          <span className="swatch" style={{ background: c.color }} aria-hidden /> {c.name}
        </button>
      ))}
      <div className="row gap">
        <button onClick={() => openPanel(m.panelId)}>
          <Icon name="grid" size={16} /> Open in the panel planner
        </button>
        <button
          className="danger"
          onClick={() => {
            edit(plan.id, (pl) => removeFloorMarker(pl, m.id));
            ui.select(NONE);
          }}
        >
          <Icon name="trash" size={16} /> Remove from plan
        </button>
      </div>
    </div>
  );
}

// ---------------------------------------------------------------- a shape

const hex6 = (v: string, fb = '#1f2937') => (/^#[0-9a-fA-F]{6}$/.test(v) ? v : fb);

function ShapeProps({ plan, shapeId }: { plan: FloorPlan; shapeId: string }) {
  const ui = useFloorUI();
  const s = plan.shapes.find((x) => x.id === shapeId);
  if (!s) return null;
  const set = (patch: Partial<typeof s>) =>
    edit(plan.id, (pl) => {
      const q = pl.shapes.find((x) => x.id === s.id);
      if (!q) return;
      Object.assign(q, patch);
      normalizeFloorShape(q);
    });
  const sized = s.type === 'rect' || s.type === 'ellipse';
  return (
    <div className="props">
      <h3>
        <Icon name={shapeInfo(s.type).icon} /> {shapeInfo(s.type).label.split(' ')[0]}
      </h3>
      {s.type === 'text' && (
        <>
          <Field label="Text">
            <TextField multiline value={s.text ?? ''} onCommit={(v) => set({ text: v.slice(0, 200) })} />
          </Field>
          <Field label="Font size">
            <NumberField value={s.fontSize ?? 28} min={4} max={400} step={2} onCommit={(v) => set({ fontSize: v })} />
          </Field>
        </>
      )}
      <Field label={s.type === 'text' ? 'Colour' : 'Outline'}>
        <input type="color" aria-label="Outline colour" value={hex6(s.stroke)} onChange={(e) => set({ stroke: e.target.value })} />
      </Field>
      {s.type !== 'text' && (
        <Field label="Outline width">
          <NumberField value={s.strokeWidth} min={0} max={100} step={1} onCommit={(v) => set({ strokeWidth: v })} />
        </Field>
      )}
      {sized && (
        <>
          <Field label="Fill">
            <span className="row gap-s">
              <input type="color" aria-label="Fill colour" value={hex6(s.fill, '#cccccc')} disabled={s.fill === 'none'} onChange={(e) => set({ fill: e.target.value })} />
              <label className="check">
                <input type="checkbox" checked={s.fill === 'none'} onChange={(e) => set({ fill: e.target.checked ? 'none' : '#cccccc' })} /> none
              </label>
            </span>
          </Field>
          {s.fill !== 'none' && (
            <Field label="Fill opacity">
              <NumberField value={s.fillOpacity} min={0} max={1} step={0.05} onCommit={(v) => set({ fillOpacity: v })} />
            </Field>
          )}
        </>
      )}
      <Field label="Position" hint={s.type === 'line' ? 'Start of the line' : undefined}>
        <span className="row gap-s">
          <NumberField value={s.x} step={1} unit="x" onCommit={(v) => set({ x: v })} />
          <NumberField value={s.y} step={1} unit="y" onCommit={(v) => set({ y: v })} />
        </span>
      </Field>
      {s.type !== 'text' && (
        <Field label={s.type === 'line' ? 'To the end' : 'Size'} hint={plan.pxPerM > 0 ? `${(Math.abs(s.w) / plan.pxPerM).toFixed(2)} x ${(Math.abs(s.h) / plan.pxPerM).toFixed(2)} m` : undefined}>
          <span className="row gap-s">
            <NumberField value={s.w} step={1} unit={s.type === 'line' ? 'dx' : 'w'} onCommit={(v) => set({ w: v })} />
            <NumberField value={s.h} step={1} unit={s.type === 'line' ? 'dy' : 'h'} onCommit={(v) => set({ h: v })} />
          </span>
        </Field>
      )}
      <Field label="Layer">
        <select value={shapeLayer(plan, s)} onChange={(e) => set({ layer: e.target.value })}>
          {plan.layers.map((l) => (
            <option key={l.id} value={l.id}>
              {l.name}
            </option>
          ))}
        </select>
      </Field>
      <ObjectVisibility plan={plan} id={s.id} label="shape" />
      <div className="row gap">
        <button onClick={() => copySelectedOutlets(plan)}>
          <Icon name="copy" size={16} /> Copy (Ctrl+C)
        </button>
        <button
          className="danger"
          onClick={() => {
            edit(plan.id, (pl) => removeFloorShape(pl, s.id));
            ui.select(NONE);
          }}
        >
          <Icon name="trash" size={16} /> Delete
        </button>
      </div>
    </div>
  );
}

function MultiShapeProps({ plan, ids }: { plan: FloorPlan; ids: string[] }) {
  const ui = useFloorUI();
  return (
    <div className="props">
      <h3>
        <Icon name="shapes" /> {ids.length} shapes selected
      </h3>
      <p className="meta">Ctrl+click adds or removes a shape. Drag one of them to move them all.</p>
      <Field label="Layer" hint="Move them all to a layer">
        <select value="" aria-label="Move the selected shapes to a layer" onChange={(e) => e.target.value && edit(plan.id, (pl) => pl.shapes.forEach((q) => ids.includes(q.id) && (q.layer = e.target.value)))}>
          <option value="">(keep)</option>
          {plan.layers.map((l) => (
            <option key={l.id} value={l.id}>
              {l.name}
            </option>
          ))}
        </select>
      </Field>
      <div className="row gap">
        <button onClick={() => copySelectedOutlets(plan)}>
          <Icon name="copy" size={16} /> Copy (Ctrl+C)
        </button>
        <button
          className="danger"
          onClick={() => {
            edit(plan.id, (pl) => ids.forEach((id) => removeFloorShape(pl, id)));
            ui.select(NONE);
          }}
        >
          <Icon name="trash" size={16} /> Delete
        </button>
      </div>
    </div>
  );
}

/** The connection of a piece of heating or ventilation equipment (a duct spigot, a heating flow or return): its size and, for air, its airflow. */
function HvacConnectionProps({ plan, id }: { plan: FloorPlan; id: string }) {
  const ui = useFloorUI();
  const f = plan.plumbing?.fixtures.find((q) => q.id === id);
  if (!f || !f.service) return null;
  const set = (patch: Partial<typeof f>) => edit(plan.id, (p) => void Object.assign(p.plumbing!.fixtures.find((q) => q.id === id)!, patch));
  const air = isAir(f.service);
  const info = serviceInfo(f.service);
  const piped = (plan.plumbing?.pipes ?? []).filter((p) => [p.a, p.b].some((e) => 'fixture' in e && e.fixture === id));
  return (
    <div className="props">
      <h3 style={{ color: info.color }}>
        <Icon name="cable" /> {info.label}
      </h3>
      <Field label="Label">
        <TextField value={f.label} onCommit={(v) => set({ label: v.slice(0, 20) || f.label })} />
      </Field>
      <Field label={air ? 'Duct diameter' : 'Pipe diameter'} hint="the size of the connection: the pipe or duct that ends here is at least this wide">
        <NumberField value={fixtureDn(f)} min={10} max={400} step={5} unit="mm" onCommit={(v) => set({ dn: Math.round(v) })} />
      </Field>
      {air && (
        <Field label="Airflow" hint="the air through this connection; the ducts are sized for the sum beyond them">
          <NumberField value={airFlow(f)} min={0} max={2000} step={5} unit="m³/h" onCommit={(v) => set({ airM3h: Math.round(v) })} />
        </Field>
      )}
      <Field label="Height" hint="mm above the floor (3D)">
        <NumberField value={fixtureHeight(f)} min={0} max={6000} step={50} unit="mm" onCommit={(v) => set({ heightMm: Math.round(v) })} />
      </Field>
      <p className="meta">{piped.length ? `${piped.length} ${air ? 'duct' : 'pipe'}${piped.length === 1 ? '' : 's'} end${piped.length === 1 ? 's' : ''} here.` : 'Nothing is connected yet: arrange the connections in the Connections stage.'}</p>
      <button className="danger" onClick={() => { edit(plan.id, (p) => removeFixture(p, id)); ui.select({ kind: null, id: null }); }}>
        <Icon name="trash" size={16} /> Remove
      </button>
    </div>
  );
}

/** A suggested device: what it is for, where it goes; accept it (it is built) or reject it. */
function SuggestionProps({ plan, id }: { plan: FloorPlan; id: string }) {
  const ui = useFloorUI();
  const notify = useStore((s) => s.notify);
  const s = plan.suggestions?.find((q) => q.id === id);
  if (!s) return null;
  const set = (patch: Partial<typeof s>) => edit(plan.id, (p) => void Object.assign(p.suggestions!.find((q) => q.id === id)!, patch));
  const obj = plan.objects?.find((o) => o.id === s.object);
  return (
    <div className="props">
      <h3 style={{ color: SUGGESTION_COLORS[s.kind] }}>
        <Icon name="addPoint" /> {SUGGESTION_LABELS[s.kind]} <span className="badge">{s.status === 'suggested' ? 'suggestion' : s.status}</span>
      </h3>
      <p className="meta">
        {s.label}
        {s.note ? `: ${s.note}` : ''}.{obj ? ` For ${obj.label}.` : ' For the room.'}
      </p>
      {s.status === 'suggested' && typeof s.heightMm === 'number' && (
        <Field label="Height" hint="mm above the floor">
          <NumberField value={s.heightMm} min={0} max={3500} step={50} unit="mm" onCommit={(v) => set({ heightMm: v })} />
        </Field>
      )}
      {s.status === 'suggested' && ['power', 'network', 'coax', 'fiber'].includes(s.kind) && (
        <Field label="How many" hint="in a row">
          <NumberField value={s.count} min={1} max={12} step={1} onCommit={(v) => set({ count: v })} />
        </Field>
      )}
      <div className="row gap">
        {s.status === 'suggested' && (
          <>
            <button
              className="primary"
              onClick={() =>
                edit(plan.id, (p) => {
                  const msg = acceptSuggestion(useStore.getState().project, p, id);
                  if (msg) notify(msg, 'error');
                })
              }
            >
              <Icon name="check" size={16} /> Accept
            </button>
            <button onClick={() => { edit(plan.id, (p) => rejectSuggestion(p, id)); ui.select(NONE); }}>Reject</button>
          </>
        )}
        {s.status === 'rejected' && <button onClick={() => edit(plan.id, (p) => restoreRejected(p))}>Bring back the rejected</button>}
      </div>
      {s.status === 'accepted' && <p className="meta">Built: it is on the plan as {s.kind === 'cold' || s.kind === 'hot' || s.kind === 'waste' ? 'a plumbing device' : 'an outlet'}; it moves with its furniture.</p>}
    </div>
  );
}

/** A piece of furniture or an appliance: its settings (the size and the counts that make its shape), turn, height and what it stands against. */
function ObjectProps({ plan, id }: { plan: FloorPlan; id: string }) {
  const ui = useFloorUI();
  const project = useStore((s) => s.project);
  const o = plan.objects?.find((q) => q.id === id);
  const def = o ? furnitureDef(project, o.def) : undefined;
  if (!o || !def) return null;
  const r = resolveFurniture(def, o.params);
  const set = (fn: (q: NonNullable<typeof o>) => void) => edit(plan.id, (p) => void fn(p.objects!.find((q) => q.id === id)!));
  const setParam = (key: string, value: number | boolean | string | undefined) =>
    set((q) => {
      q.params = { ...(q.params ?? {}) };
      if (value === undefined) delete q.params[key];
      else q.params[key] = value;
      if (!Object.keys(q.params).length) delete q.params;
    });
  const values = paramValues(def, o.params);
  return (
    <div className="props">
      <h3>
        <Icon name="furniture" /> {o.label} <span className="badge">{def.name}</span>
      </h3>
      <Field label="Label">
        <TextField value={o.label} onCommit={(v) => set((q) => void (q.label = v.slice(0, 30) || q.label))} />
      </Field>
      {(!def.mount || def.mount === 'floor') && (
        <label className="check" title="Floor heating is not laid under it">
          <input type="checkbox" checked={o.fixed ?? !!def.fixed} onChange={(e) => set((q) => void (q.fixed = e.target.checked))} /> Built in: no floor heating under it
        </label>
      )}
      {def.params.map((p) => {
        const set1 = o.params?.[p.key] !== undefined;
        if (p.type === 'boolean') {
          return (
            <Field key={p.key} label={p.label}>
              <input type="checkbox" checked={Boolean(o.params?.[p.key] ?? p.default)} onChange={(e) => setParam(p.key, e.target.checked)} />
            </Field>
          );
        }
        if (p.type === 'select') {
          return (
            <Field key={p.key} label={p.label}>
              <select value={String(o.params?.[p.key] ?? p.default)} onChange={(e) => setParam(p.key, isNaN(Number(e.target.value)) ? e.target.value : Number(e.target.value))}>
                {(p.options ?? []).map((op) => (
                  <option key={String(typeof op === 'object' ? op.value : op)} value={String(typeof op === 'object' ? op.value : op)}>
                    {typeof op === 'object' ? op.label ?? String(op.value) : String(op)}
                  </option>
                ))}
              </select>
            </Field>
          );
        }
        return (
          <Field key={p.key} label={p.label} hint={p.auto ? (set1 ? 'set by you; the button goes back to the usual number' : 'follows the size: change it to set your own') : undefined}>
            <div className="row gap">
              <NumberField value={Math.round(values[p.key] * 10) / 10} min={p.min ?? 0} max={p.max ?? 100000} step={p.step ?? 10} unit={p.unit} onCommit={(v) => setParam(p.key, v)} />
              {p.auto && set1 && (
                <button className="small" title="Back to the number that follows the size" onClick={() => setParam(p.key, undefined)}>
                  Auto
                </button>
              )}
            </div>
          </Field>
        );
      })}
      <Field label="Turn" hint="degrees clockwise on the plan; 0 has the back to the top. Dragging the handle in front of it turns it too (Alt: any angle).">
        <NumberField value={Math.round(o.rot)} min={0} max={359} step={15} unit="°" onCommit={(v) => set((q) => void ((q.rot = v), delete q.attach))} />
      </Field>
      {def.mount !== 'ceiling' && (
        <Field label={def.mount === 'wall' ? 'Height of its bottom' : 'Raised'} hint="mm above the floor">
          <NumberField value={o.elevationMm ?? (def.mount === 'wall' ? r.mountY : 0)} min={0} max={5000} step={50} unit="mm" onCommit={(v) => set((q) => void (q.elevationMm = v || undefined))} />
        </Field>
      )}
      <p className="meta">
        {Math.round(r.width)} × {Math.round(r.depth)} × {Math.round(r.height)} mm.{' '}
        {o.attach ? 'Stands against a wall (it moves with the wall).' : 'Not against a wall: drag it near one to stand it against it.'}
        {r.needs.length ? ` Needs ${Array.from(new Set(r.needs.map((n) => n.kind))).join(', ')}.` : ''}
      </p>
      {r.errors.length > 0 && <p className="meta" style={{ color: '#b45309' }}>{r.errors[0]}</p>}
      <div className="row gap">
        <button title="Open this piece in the furniture designer (the ones that come with the program are copied)" onClick={() => useFurnitureUI.getState().openEditor(def.id)}>
          <Icon name="furniture" size={16} /> Edit the design
        </button>
        <button
          className="danger"
          onClick={() => {
            edit(plan.id, (p) => removeObject(p, id));
            ui.select(NONE);
          }}
        >
          <Icon name="trash" size={16} /> Delete
        </button>
      </div>
    </div>
  );
}

/** A heating zone or a no-go area: its kind, power or pipe spacing, the zone around it, thermostat or supply and return. */
function ZoneProps({ plan, id }: { plan: FloorPlan; id: string }) {
  const ui = useFloorUI();
  const project = useStore((st) => st.project);
  const z = plan.zones?.find((q) => q.id === id);
  if (!z) return null;
  const info = zoneKind(z.kind);
  const parent = plan.zones?.find((q) => q.id === z.parent);
  const children = zoneChildren(plan, z.id);
  const area = zoneAreaM2(plan, z);
  const set = (patch: Partial<typeof z>) => edit(plan.id, (p) => void Object.assign(p.zones!.find((q) => q.id === id)!, patch));
  const th = z.thermostat ? plan.points.find((p) => p.id === z.thermostat) : undefined;
  return (
    <div className="props">
      <h3 style={{ color: info.color }}>
        <Icon name="zone" /> {z.name}
      </h3>
      <Field label="Name">
        <TextField value={z.name} onCommit={(v) => set({ name: v.slice(0, 60) || z.name })} />
      </Field>
      <Field label="Kind">
        <select
          value={z.kind}
          onChange={(e) =>
            edit(plan.id, (p) => {
              const q = p.zones!.find((x) => x.id === id)!;
              const next = zoneKind(e.target.value);
              q.kind = next.id;
              if (next.watts) q.wattsPerM2 = q.wattsPerM2 ?? next.watts;
              else delete q.wattsPerM2;
              if (next.pitch) q.pitchMm = q.pitchMm ?? next.pitch;
              else delete q.pitchMm;
              if (next.water) q.ports = q.ports ?? defaultPorts(q.nodes);
              else delete q.ports;
              if (!next.thermostat && q.thermostat) {
                removeFloorPoint(p, q.thermostat, true);
                delete q.thermostat;
              }
              ensureThermostat(p, q);
            })
          }
        >
          {ZONE_KINDS.map((k) => (
            <option key={k.id} value={k.id}>
              {k.label}
            </option>
          ))}
        </select>
      </Field>
      <p className="meta">
        {area.toFixed(2)} m² {info.heated ? 'heated' : 'kept free'}
        {children.length ? `, with ${children.length} zone${children.length === 1 ? '' : 's'} inside it taken out` : ''}
        {parent ? `. Inside "${parent.name}".` : '.'}
        {info.crossable ? ' Pipes and cables may run under it.' : z.kind === 'nogo' || info.heated ? ' Pipes and cables are not routed through it.' : ''}
      </p>
      {z.kind === 'heat-wire' || z.kind === 'heat-film' ? (
        <Field label="Heating power" hint={`${Math.round((z.wattsPerM2 ?? 0) * area)} W in all`}>
          <NumberField value={z.wattsPerM2 ?? 0} min={0} max={1000} step={10} unit="W/m²" onCommit={(v) => set({ wattsPerM2: v })} />
        </Field>
      ) : null}
      {z.kind === 'heat-wire' && (
        <>
          <Field label="Cable spacing" hint="mm between the runs of the cable">
            <NumberField value={z.pitchMm ?? 100} min={50} max={300} step={10} unit="mm" onCommit={(v) => set({ pitchMm: v })} />
          </Field>
          <p className="meta">The cable is laid in one loop that does not cross itself, round what is inside the zone, and starts and ends at the thermostat. {zoneLayout(plan, z, project).lengthM.toFixed(1)} m of cable.</p>
        </>
      )}
      {z.kind === 'heat-film' && (
        <>
          <Field label="Roll width" hint="the strips lie side by side, this wide">
            <NumberField value={z.filmWidthMm ?? DEFAULT_FILM_WIDTH} min={100} max={2000} step={50} unit="mm" onCommit={(v) => set({ filmWidthMm: v })} />
          </Field>
          <Field label="Cut every" hint="film is cut only at the marked lines: strips are multiples of this">
            <NumberField value={z.filmCutMm ?? DEFAULT_FILM_CUT} min={50} max={2000} step={50} unit="mm" onCommit={(v) => set({ filmCutMm: v })} />
          </Field>
          <button className="small" title="The film is connected at, and unrolled from, one side of the zone" onClick={() => set({ filmEdge: (((z.filmEdge ?? connectionEdge(plan, z)) + 1) % z.nodes.length) })}>
            Connect on the next side
          </button>
          <p className="meta">{zoneLayout(plan, z, project).rolls.length} strips, {zoneLayout(plan, z, project).lengthM.toFixed(1)} m of film, unrolled from the thick line (the connection side).</p>
        </>
      )}
      {z.kind === 'heat-water' && (
        <>
          <Field label="Pipe spacing" hint="mm between the pipes in the floor">
            <NumberField value={z.pitchMm ?? 150} min={50} max={500} step={25} unit="mm" onCommit={(v) => set({ pitchMm: v })} />
          </Field>
          <p className="meta">The red S (supply) and blue R (return) on the edge are where the pipes to the plumbing panel come in: select the zone and drag them anywhere along its edge, best next to each other. The pipe is laid in one loop that does not cross itself and keeps out of what is inside the zone: {zoneLayout(plan, z, project).lengthM.toFixed(1)} m{zoneLayout(plan, z, project).crossing ? ' (the way to the return pipe crosses the loop: move the return next to the supply)' : ''}.</p>
        </>
      )}
      {info.thermostat && <p className="meta">Thermostat: {th ? `${th.label}, on a wall near the zone (select it to move it along the walls; it is removed with the zone)` : 'none yet'}.</p>}
      <p className="meta">Drag a corner to move it, the small dot between two corners to add one, the zone itself to move it. Delete removes the zone.</p>
      <button
        className="danger"
        onClick={() => {
          edit(plan.id, (p) => removeZone(p, id));
          ui.select(NONE);
        }}
      >
        <Icon name="trash" size={16} /> Delete zone
      </button>
    </div>
  );
}

/** Put the selected sockets and switches in one frame (a row, a column or a grid), or change or take apart the frame they are in. */
function GroupControls({ plan, ids }: { plan: FloorPlan; ids: string[] }) {
  const notify = useStore((s) => s.notify);
  const frames = Array.from(new Set(ids.map((id) => groupOf(plan, id)?.id).filter((x): x is string => !!x)));
  const frame = frames.length === 1 ? plan.groups?.find((g) => g.id === frames[0]) : undefined;
  const make = (layout: 'h' | 'v' | 'grid') =>
    edit(plan.id, (pl) => {
      const res = createGroup(pl, ids, layout, 2);
      if (typeof res === 'string') notify(res, 'error');
    });
  return (
    <Field label="Frame" hint="Outlets built into one plate, 71 mm apart; each is still wired on its own">
      {frame ? (
        <div className="row gap">
          <select value={frame.layout} aria-label="Layout of the frame" onChange={(e) => edit(plan.id, (pl) => setGroupLayout(pl, pl.groups!.find((g) => g.id === frame.id)!, e.target.value as 'h' | 'v' | 'grid'))}>
            <option value="h">Row (side by side)</option>
            <option value="v">Column (stacked)</option>
            <option value="grid">Grid</option>
          </select>
          {frame.layout === 'grid' && <NumberField value={frame.cols} min={2} max={12} step={1} unit="per row" onCommit={(v) => edit(plan.id, (pl) => setGroupLayout(pl, pl.groups!.find((g) => g.id === frame.id)!, 'grid', v))} />}
          <button onClick={() => edit(plan.id, (pl) => ungroup(pl, frame.id))}>Take apart</button>
        </div>
      ) : (
        <div className="row gap">
          <button disabled={ids.length < 2} onClick={() => make('h')} title="Side by side along the wall">
            Row
          </button>
          <button disabled={ids.length < 2} onClick={() => make('v')} title="One above the other">
            Column
          </button>
          <button disabled={ids.length < 2} onClick={() => make('grid')} title="Rows and columns">
            Grid
          </button>
        </div>
      )}
    </Field>
  );
}

/** Several outlets selected at once. */
function MultiPointProps({ plan, ids }: { plan: FloorPlan; ids: string[] }) {
  const ui = useFloorUI();
  const points = plan.points.filter((p) => ids.includes(p.id));
  const byKind = FLOOR_KINDS.map((k) => ({ k, n: points.filter((p) => p.kind === k.id).reduce((a, p) => a + pointCount(p), 0) })).filter((x) => x.n);
  return (
    <div className="props">
      <h3>
        <Icon name="addPoint" /> {points.length} outlets selected
      </h3>
      <p className="meta">{byKind.map((x) => `${x.n} ${x.k.unit}${x.n === 1 ? '' : 's'}`).join(', ')}</p>
      <p className="meta">Ctrl+click adds or removes an outlet, Ctrl+drag selects the outlets in a box, Ctrl+A selects all. Drag one of them to move them all.</p>
      <Field label="Layer" hint="Move them all to a layer">
        <select value="" aria-label="Move the selected outlets to a layer" onChange={(e) => e.target.value && edit(plan.id, (pl) => pl.points.forEach((q) => ids.includes(q.id) && (q.layer = e.target.value)))}>
          <option value="">(keep)</option>
          {plan.layers.map((l) => (
            <option key={l.id} value={l.id}>
              {l.name}
            </option>
          ))}
        </select>
      </Field>
      <GroupControls plan={plan} ids={ids} />
      <div className="row gap">
        <button onClick={() => copySelectedOutlets(plan)}>
          <Icon name="copy" size={16} /> Copy (Ctrl+C)
        </button>
        <button
          className="danger"
          onClick={() => {
            edit(plan.id, (pl) => ids.forEach((id) => removeFloorPoint(pl, id)));
            ui.select(NONE);
          }}
        >
          <Icon name="trash" size={16} /> Delete
        </button>
      </div>
      <p className="meta">Copies start without cables; connect them with the cable tool.</p>
    </div>
  );
}

export function FloorProperties() {
  const project = useStore((s) => s.project);
  const ui = useFloorUI();
  const plan = activePlan(project, ui.planId);
  if (!plan) return <div className="props"><p className="meta">Add a floor plan to start.</p></div>;
  const s = ui.selection;
  if (s.kind === 'shape' && selectedIds(s).length > 1) return <MultiShapeProps plan={plan} ids={selectedIds(s)} />;
  if (s.kind === 'shape' && s.id && plan.shapes.some((x) => x.id === s.id)) return <ShapeProps plan={plan} shapeId={s.id} />;
  if (s.kind === 'point' && selectedIds(s).length > 1) return <MultiPointProps plan={plan} ids={selectedIds(s)} />;
  if (s.kind === 'point' && s.id && plan.points.some((p) => p.id === s.id)) return <PointProps plan={plan} pointId={s.id} />;
  if (s.kind === 'circuit' && s.id && plan.circuits.some((c) => c.id === s.id)) return <CircuitProps plan={plan} circuitId={s.id} />;
  if (s.kind === 'marker' && s.id && plan.panels.some((m) => m.id === s.id)) return <MarkerProps plan={plan} markerId={s.id} />;
  if (s.kind === 'wall' && selectedIds(s).some((id) => (plan.walls ?? []).some((w) => w.id === id))) return <WallProps plan={plan} ids={selectedIds(s)} />;
  if (s.kind === 'suggestion' && s.id && (plan.suggestions ?? []).some((q) => q.id === s.id)) return <SuggestionProps plan={plan} id={s.id} />;
  if (s.kind === 'object' && s.id && (plan.objects ?? []).some((q) => q.id === s.id)) return <ObjectProps plan={plan} id={s.id} />;
  if (s.kind === 'hvac' && s.id && (plan.plumbing?.fixtures ?? []).some((q) => q.id === s.id)) return <HvacConnectionProps plan={plan} id={s.id} />;
  if (s.kind === 'zone' && s.id && (plan.zones ?? []).some((q) => q.id === s.id)) return <ZoneProps plan={plan} id={s.id} />;
  if (s.kind === 'stair' && s.id && (plan.stairs ?? []).some((q) => q.id === s.id)) return <StairProps plan={plan} id={s.id} />;
  if (s.kind === 'opening' && s.id && (plan.openings ?? []).some((o) => o.id === s.id)) return <OpeningProps plan={plan} id={s.id} />;
  return <PlanProps plan={plan} />;
}
