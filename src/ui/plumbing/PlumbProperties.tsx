import { STAGE } from '../../model/stageNo';
import { goToStage } from '../workflow/StageBar';
import { useState } from 'react';
import { saveFile } from '../../io/files';
import { deviceWatts, isPowered, dropDeadPipes, deviceSize, deviceTitle, devicePorts, DEFAULT_PANEL_SIZE, PANEL_SIZES, panelSize, plumbDef, removeDevice } from '../../model/plumbDevices';
import { clusterOf, rotateCluster, unjoin } from '../../model/plumbAssembly';
import { connLabel, DRAIN_SIZES } from '../../model/plumbConn';
import { deviceDepth } from '../../model/plumbModels';
import { plumbingBom, type BomLine } from '../../model/plumbBom';
import { simulatePlumbing } from '../../model/plumbSim';
import { analyseDucts } from '../../model/ducts';
import { fixtureEnds } from '../../model/plumbEnds';
import { APPLIANCES, PLUMB_SERVICES, isAir, applianceOf, deviceInfo, fixtureConnections, fixtureDn, fixtureHeight, fixtureValve, setAppliance, fixtureFlow, materialsFor, pipeMaterial, JOINTS, nearestSize, pipeMetres, serviceInfo, setPipeMaterial, removeFixture, removeNode, removePipe, removePlumbMarker, pipePath, wasteWithoutExit } from '../../model/plumbing';
import type { FloorPlan, ParamDef, PlumbDevice, PlumbNode, PlumbPanel, PlumbService, Project } from '../../model/types';
import { useStore } from '../../store/store';
import { Field, NumberField, TextField } from '../fields';
import { ask } from '../dialogs';
import { activePlan, useFloorUI } from '../floor/floorState';
import { Icon } from '../Icon';
import { NO_SEL, usePlumbUI } from './plumbState';

function useEditPlan() {
  const floorUI = useFloorUI();
  return (fn: (p: FloorPlan, d: Project) => void, record = true) => {
    const id = activePlan(useStore.getState().project, floorUI.planId)?.id;
    useStore.getState().mutate((d) => {
      const p = d.floorPlans.find((x) => x.id === id);
      if (p) fn(p, d);
    }, record);
  };
}
const editPanel = (id: string, fn: (p: PlumbPanel, d: Project) => void) =>
  useStore.getState().mutate((d) => {
    const p = d.plumbingPanels?.find((x) => x.id === id);
    if (p) fn(p, d);
  });

export function PlumbProperties() {
  const project = useStore((s) => s.project);
  const ui = usePlumbUI();
  const floorUI = useFloorUI();
  const plan = activePlan(project, floorUI.planId);
  const sel = ui.selection;
  const panel = project.plumbingPanels?.find((p) => p.id === ui.panelId) ?? project.plumbingPanels?.[0];
  if (ui.mode === 'plan') {
    if (plan && sel.kind === 'fixture') return <FixtureProps plan={plan} id={sel.id!} />;
    if (plan && sel.kind === 'pipe') return <PipeProps plan={plan} id={sel.id!} />;
    if (plan && sel.kind === 'node') return <NodeProps plan={plan} id={sel.id!} />;
    if (plan && sel.kind === 'marker') return <MarkerProps plan={plan} id={sel.id!} />;
    return <Overview plan={plan} />;
  }
  if (panel && sel.kind === 'device') return <DeviceProps panel={panel} id={sel.id!} />;
  if (panel && sel.kind === 'ppipe') return <PanelPipeProps panel={panel} id={sel.id!} />;
  return panel ? <PanelProps panel={panel} /> : <div className="props"><p className="meta">Add a plumbing panel from the list on the left.</p></div>;
}

// ---------------------------------------------------------------- overview and parts list

function Overview({ plan }: { plan?: FloorPlan }) {
  const project = useStore((s) => s.project);
  const bom = plumbingBom(project);
  const pl = plan?.plumbing;
  const metres = Object.fromEntries(PLUMB_SERVICES.map((s) => [s.id, 0])) as Record<PlumbService, number>;
  const stranded = pl ? (pl.pipes.length > 0 ? wasteWithoutExit(pl) : []) : [];
  for (const p of pl?.pipes ?? []) metres[p.service] += (plan && pipeMetres(plan, p)) || 0;
  return (
    <div className="props">
      <h3>
        <Icon name="cable" /> Plumbing {plan ? `of ${plan.name}` : ''}
      </h3>
      {plan && (
        <>
          <p className="meta">
            {pl?.fixtures.length ?? 0} fixtures, {pl?.pipes.length ?? 0} pipes, {pl?.nodes.length ?? 0} junctions and inline devices.
            {plan.pxPerM > 0 ? '' : ' Set the scale of the plan (floor plan view) to see lengths.'}
          </p>
          {plan.pxPerM > 0 && (
            <ul className="sum-list">
              {(['cold', 'hot', 'waste'] as const).map((s) => (
                <li key={s}>
                  <span className="swatch" style={{ background: serviceInfo(s).color }} aria-hidden /> {serviceInfo(s).label}: about {metres[s].toFixed(1)} m
                </li>
              ))}
            </ul>
          )}
        </>
      )}
      {stranded.length > 0 && (
        <p className="meta" style={{ color: "#b45309" }}>
          The waste of {stranded.map((f) => f.label).join(', ')} goes nowhere yet: pipe it to a waste exit (or to a plumbing panel).
        </p>
      )}
      <PartsList lines={bom} />
    </div>
  );
}

function PartsList({ lines }: { lines: BomLine[] }) {
  const [open, setOpen] = useState(true);
  const csv = () => {
    const q = (v: string) => `"${v.replace(/"/g, '""')}"`;
    const text = ['Group,Part,Quantity,Unit', ...lines.map((l) => [q(l.group), q(l.text), l.qty, l.unit].join(','))].join('\n');
    void saveFile('plumbing-parts.csv', text, { name: 'CSV table', extension: 'csv', mime: 'text/csv' });
  };
  return (
    <div className="parts">
      <h4>
        <button className="link" onClick={() => setOpen(!open)} aria-expanded={open}>
          Parts list ({lines.length})
        </button>
      </h4>
      {open && (
        <>
          {!lines.length && <p className="meta">Draw pipes and place devices to build the list.</p>}
          {lines.length > 0 && (
            <table className="parts-table">
              <tbody>
                {lines.map((l, i) => (
                  <tr key={i} className={i === 0 || lines[i - 1].group !== l.group ? 'first' : ''}>
                    <td className="grp">{i === 0 || lines[i - 1].group !== l.group ? l.group : ''}</td>
                    <td>{l.text}</td>
                    <td className="num">
                      {l.unit === 'm' ? l.qty.toFixed(1) : l.qty} {l.unit}
                    </td>
                  </tr>
                ))}
              </tbody>
            </table>
          )}
          {lines.length > 0 && (
            <button onClick={csv}>
              <Icon name="download" size={16} /> Download as CSV
            </button>
          )}
        </>
      )}
    </div>
  );
}

// ---------------------------------------------------------------- the plan

function FixtureProps({ plan, id }: { plan: FloorPlan; id: string }) {
  const edit = useEditPlan();
  const ui = usePlumbUI();
  const f = plan.plumbing?.fixtures.find((x) => x.id === id);
  if (!f) return null;
  const app = applianceOf(f);
  const set = (patch: Partial<typeof f>) => edit((p) => void Object.assign(p.plumbing!.fixtures.find((x) => x.id === id)!, patch));
  const own = (k: 'valveType' | 'dn' | 'flowLpm' | 'heightMm') => (f[k] !== undefined ? ' (set by hand)' : '');
  return (
    <div className="props">
      <h3>
        {f.label} <span className="badge">{deviceInfo(f.kind).label}</span>
      </h3>
      <Field label="Label">
        <TextField value={f.label} onCommit={(v) => set({ label: v.slice(0, 20) || f.label })} />
      </Field>
      <Field label="Connected to" hint="what the device feeds or drains; choosing one sets the pipe diameter, valve type, flow and height to its usual values (and resizes the pipes that end here)">
        <select value={app.id} onChange={(e) => edit((p) => setAppliance(p, id, e.target.value))}>
          {APPLIANCES.map((a) => (
            <option key={a.id} value={a.id}>
              {a.label}
            </option>
          ))}
        </select>
      </Field>
      {f.kind === 'valve' && (
        <Field label="Supplies">
          <select value={f.service ?? 'cold'} onChange={(e) => set({ service: e.target.value === 'hot' ? 'hot' : undefined })}>
            <option value="cold">Cold water</option>
            <option value="hot">Hot water</option>
          </select>
        </Field>
      )}
      {f.kind === 'faucet' && (
        <Field label="Hot water">
          <input type="checkbox" checked={f.hot !== false} onChange={(e) => set({ hot: e.target.checked ? undefined : false })} />
        </Field>
      )}
      <Field label={f.kind === 'siphon' ? 'Trap type' : 'Valve type'} hint={`usual for ${app.label.toLowerCase()}: ${f.kind === 'siphon' ? app.trap : app.valve || 'none'}${own('valveType')}`}>
        <TextField value={fixtureValve(f)} onCommit={(v) => set({ valveType: v.slice(0, 60) || undefined })} />
      </Field>
      <Field label="Pipe diameter" hint={`outer diameter of the pipe that connects, mm; usual ${f.kind === 'siphon' ? app.wasteDn : app.supplyDn}${own('dn')}. New pipes to this device take it.`}>
        <NumberField
          value={fixtureDn(f)}
          min={6}
          max={400}
          step={1}
          unit="mm"
          onCommit={(v) =>
            edit((p) => {
              const fx = p.plumbing!.fixtures.find((x) => x.id === id)!;
              fx.dn = v;
              for (const pp of p.plumbing!.pipes) if (('fixture' in pp.a && pp.a.fixture === id) || ('fixture' in pp.b && pp.b.fixture === id)) pp.dn = nearestSize(pp.material, v);
            })
          }
        />
      </Field>
      <Field label={f.kind === 'siphon' ? 'Discharge' : 'Peak flow'} hint={`litres per minute${own('flowLpm')}`}>
        <NumberField value={fixtureFlow(f)} min={0} max={1000} step={0.5} unit="L/min" onCommit={(v) => set({ flowLpm: v })} />
      </Field>
      <Field label="Connection height" hint={`mm above the floor (3D)${own('heightMm')}`}>
        <NumberField value={fixtureHeight(f)} min={-5000} max={20000} step={50} unit="mm" onCommit={(v) => set({ heightMm: v })} />
      </Field>
      <Field label="Note">
        <TextField value={f.note ?? ''} onCommit={(v) => set({ note: v.slice(0, 200) || undefined })} />
      </Field>
      <p className="meta">Connections: {fixtureConnections(f).map((c) => c.label.toLowerCase()).join(', ')}. Start a pipe from a coloured dot.</p>
      <div className="group-head static">Pipe ends in the wall</div>
      {fixtureEnds(f).map((e) => (
        <p key={e.service} className="meta" style={{ margin: '2px 0' }} title={e.fitting}>
          {e.text} at {Math.round(e.heightMm)} mm{e.dxMm ? `, ${e.dxMm < 0 ? 'left' : 'right'} of the middle (${Math.abs(e.dxMm) * 2} mm apart)` : ''}
        </p>
      ))}
      <button
        className="danger"
        onClick={() => {
          edit((p) => removeFixture(p, id));
          ui.select(NO_SEL);
        }}
      >
        <Icon name="trash" size={16} /> Remove device
      </button>
    </div>
  );
}

function PipeSpecFields({ service, material, dn, onChange }: { service: PlumbService; material: string; dn: number; onChange: (m: string, d: number) => void }) {
  const m = pipeMaterial(material);
  return (
    <>
      <Field label="Material">
        <select value={material} onChange={(e) => onChange(e.target.value, nearestSize(e.target.value, dn))}>
          {materialsFor(service).map((x) => (
            <option key={x.id} value={x.id}>
              {x.name}
            </option>
          ))}
        </select>
      </Field>
      <Field label="Outer diameter">
        <select value={dn} onChange={(e) => onChange(material, Number(e.target.value))}>
          {m.sizes.map((s) => (
            <option key={s} value={s}>
              Ø {s} mm
            </option>
          ))}
        </select>
      </Field>
      <p className="meta">
        Joints: {m.joints.map((j) => JOINTS[j]).join(', ')}.{m.maxC ? ` Up to ${m.maxC} °C.` : ''} {m.note}
      </p>
    </>
  );
}

function PipeProps({ plan, id }: { plan: FloorPlan; id: string }) {
  const edit = useEditPlan();
  const ui = usePlumbUI();
  const p = plan.plumbing?.pipes.find((x) => x.id === id);
  if (!p) return null;
  const metres = pipeMetres(plan, p);
  const info = serviceInfo(p.service);
  return (
    <div className="props">
      <h3 style={{ color: info.color }}>{info.label} pipe</h3>
      <PipeSpecFields service={p.service} material={p.material} dn={p.dn} onChange={(m, d) =>
          edit((pl) => {
            const q = pl.plumbing!.pipes.find((x) => x.id === id)!;
            setPipeMaterial(q, m);
            q.dn = nearestSize(m, d);
          })
        } />
      {(p.material === 'duct-rect') && (
        <Field label="Height" hint="the duct is as wide as the size above and this high">
          <NumberField value={p.ductH ?? 100} min={30} max={600} step={10} unit="mm" onCommit={(v) => edit((pl) => void (pl.plumbing!.pipes.find((x) => x.id === id)!.ductH = Math.round(v)))} />
        </Field>
      )}
      {isAir(p.service) && (() => {
        const d = analyseDucts(useStore.getState().project, plan).pipes[p.id];
        return d ? <p className="meta">Carries {Math.round(d.flow)} m³/h at {d.speed.toFixed(1)} m/s ({d.speed > 5 ? 'too fast: use a bigger duct' : d.speed > 3.5 ? 'a little noisy' : 'quiet'}); the pressure lost in it is {d.loss.toFixed(1)} Pa.</p> : null;
      })()}
      {p.service === 'waste' && (
        <Field label="Fall" hint="percent: 1 to 5 % keeps the waste moving without leaving the solids behind">
          <NumberField value={p.slopePct ?? 2} min={0} max={20} step={0.5} unit="%" onCommit={(v) => edit((pl) => void (pl.plumbing!.pipes.find((x) => x.id === id)!.slopePct = v))} />
        </Field>
      )}
      <Field label="Label">
        <TextField value={p.label ?? ''} onCommit={(v) => edit((pl) => void (pl.plumbing!.pipes.find((x) => x.id === id)!.label = v.slice(0, 40) || undefined))} />
      </Field>
      <p className="meta">
        {metres !== null ? `About ${metres.toFixed(2)} m on the plan.` : 'Set the plan scale to see the length.'} {pipePath(plan, p)?.length ? `${(p.bends ?? []).length} bends.` : ''} Drag the dots to move bends, drag a middle dot to add one, double-click a bend to remove it. Click a pipe with the Junction tool to branch it.
      </p>
      <button
        className="danger"
        onClick={() => {
          edit((pl) => removePipe(pl, id));
          ui.select(NO_SEL);
        }}
      >
        <Icon name="trash" size={16} /> Remove pipe
      </button>
    </div>
  );
}

function NodeProps({ plan, id }: { plan: FloorPlan; id: string }) {
  const edit = useEditPlan();
  const ui = usePlumbUI();
  const n = plan.plumbing?.nodes.find((x) => x.id === id);
  if (!n) return null;
  const set = (patch: Partial<typeof n>) => edit((p) => void Object.assign(p.plumbing!.nodes.find((x) => x.id === id)!, patch));
  const touching = plan.plumbing!.pipes.filter((p) => ('node' in p.a && p.a.node === id) || ('node' in p.b && p.b.node === id));
  return (
    <div className="props">
      <h3 style={{ color: serviceInfo(n.service).color }}>{{ junction: 'Junction', valve: 'Valve', meter: n.service === 'waste' ? 'Waste flow meter' : 'Water meter', check: 'Check valve', cleanout: 'Clean-out', exit: 'Waste exit', port: n.port === 'out' ? 'Floor heating return' : 'Floor heating supply' }[n.kind]}</h3>
      <Field label="Label">
        <TextField value={n.label ?? ''} onCommit={(v) => set({ label: v.slice(0, 40) || undefined })} />
      </Field>
      {n.kind === 'valve' && (
        <Field label="Open">
          <input type="checkbox" checked={n.open !== false} onChange={(e) => set({ open: e.target.checked ? undefined : false })} />
        </Field>
      )}
      {n.kind === 'exit' && (
        <Field label="Drain pipe" hint="the outer diameter of the drain that leaves the building here: the sewer connection (110 mm is the usual house drain; 160 and 200 for a larger one)">
          <select aria-label="Waste exit diameter" value={String(n.dn ?? 110)} onChange={(e) => set({ dn: Number(e.target.value) })}>
            {DRAIN_SIZES.map((v) => (
              <option key={v} value={v}>
                Ø {v} mm
              </option>
            ))}
          </select>
        </Field>
      )}
      {n.kind === 'exit' && <StackField plan={plan} node={n} set={set} />}
      <Field label="Height" hint="mm above the floor (3D)">
        <NumberField value={n.heightMm ?? 300} min={-5000} max={20000} step={50} unit="mm" onCommit={(v) => set({ heightMm: v })} />
      </Field>
      <p className="meta">
        {touching.length} pipe{touching.length === 1 ? '' : 's'} meet here{n.kind === 'junction' ? `: ${touching.length === 3 ? (n.service === 'waste' ? 'a wye (45° branch)' : 'a tee') : touching.length === 4 ? 'a cross' : touching.length === 2 ? 'a coupling or bend' : ''}` : ''}. {n.kind === 'exit' ? 'Waste from the drains, or from a plumbing panel, ends here: the sewer, a septic tank or a soakaway. It needs no panel.' : 'Start a pipe from here to branch.'}
      </p>
      <button
        className="danger"
        onClick={() => {
          edit((p) => removeNode(p, id));
          ui.select(NO_SEL);
        }}
      >
        <Icon name="trash" size={16} /> Remove
      </button>
    </div>
  );
}

/** A waste exit on an upper floor can hand its waste on, down in a stack, to an exit of another floor plan. */
function StackField({ plan, node, set }: { plan: FloorPlan; node: PlumbNode; set: (patch: Partial<PlumbNode>) => void }) {
  const project = useStore((s) => s.project);
  const options = project.floorPlans.flatMap((f) => (f.id === plan.id ? [] : (f.plumbing?.nodes ?? []).filter((x) => x.kind === 'exit').map((x) => ({ value: `${f.id}|${x.id}`, text: `${f.name}: ${x.label || 'Waste exit'}` }))));
  const cur = node.stack ? `${node.stack.plan}|${node.stack.node}` : '';
  return (
    <Field label="Goes on down to" hint="the waste leaves in a stack that drops along the wall to the exit of another floor; leave empty when it leaves the building here">
      <select value={cur} onChange={(e) => set({ stack: e.target.value ? { plan: e.target.value.split('|')[0], node: e.target.value.split('|')[1] } : undefined })}>
        <option value="">Leaves the building here</option>
        {options.map((o) => (
          <option key={o.value} value={o.value}>
            {o.text}
          </option>
        ))}
      </select>
    </Field>
  );
}

function MarkerProps({ plan, id }: { plan: FloorPlan; id: string }) {
  const project = useStore((s) => s.project);
  const edit = useEditPlan();
  const ui = usePlumbUI();
  const m = plan.plumbing?.markers.find((x) => x.id === id);
  if (!m) return null;
  const panel = project.plumbingPanels?.find((p) => p.id === m.panelId);
  return (
    <div className="props">
      <h3>
        <Icon name="grid" /> {panel?.name ?? 'Plumbing panel'}
      </h3>
      <Field label="Height" hint="mm from the floor to the bottom of the board (3D)">
        <NumberField value={m.heightMm ?? 1000} min={-5000} max={20000} step={50} unit="mm" onCommit={(v) => edit((p) => void (p.plumbing!.markers.find((x) => x.id === id)!.heightMm = v))} />
      </Field>
      <p className="meta">Pipes end at the coloured dots: cold on the left, hot on the right, waste at the bottom. The same panel can stand on several floors: the one on the lowest floor is the panel, the others are risers.</p>
      <div className="row gap">
        <button onClick={() => { if (useStore.getState().project.stage) goToStage(STAGE.plumbingPanel); else ui.setMode('panel'); ui.setPanel(m.panelId); }}>
          <Icon name="grid" size={16} /> Open the panel
        </button>
        <button
          className="danger"
          onClick={() => {
            edit((p) => removePlumbMarker(p, id));
            ui.select(NO_SEL);
          }}
        >
          <Icon name="trash" size={16} /> Remove from plan
        </button>
      </div>
    </div>
  );
}

// ---------------------------------------------------------------- the panel

function PanelProps({ panel }: { panel: PlumbPanel }) {
  const project = useStore((s) => s.project);
  const ui = usePlumbUI();
  const flow = simulatePlumbing(project, panel);
  const set = (patch: Partial<PlumbPanel>) => editPanel(panel.id, (p) => void Object.assign(p, patch));
  return (
    <div className="props">
      <h3>
        <Icon name="grid" /> {panel.name}
      </h3>
      <Field label="Name">
        <TextField value={panel.name} onCommit={(v) => set({ name: v.slice(0, 80) || panel.name })} />
      </Field>
      <Field label="Code">
        <TextField value={panel.code} onCommit={(v) => set({ code: v.slice(0, 12) })} />
      </Field>
      <Field label="Room">
        <TextField value={panel.room} onCommit={(v) => set({ room: v.slice(0, 60) })} />
      </Field>
      <div className="group-head static">Board size (mm)</div>
      <Field label="Standard sizes">
        <select aria-label="Board size" value={PANEL_SIZES.find((q) => q.w === panelSize(panel).w && q.h === panelSize(panel).h && q.d === panelSize(panel).d)?.label ?? ''} onChange={(e) => { const q = PANEL_SIZES.find((x) => x.label === e.target.value); if (q) set({ size: { w: q.w, h: q.h, d: q.d } }); }}>
          <option value="">Own size</option>
          {PANEL_SIZES.map((q) => (
            <option key={q.label} value={q.label}>
              {q.label}
            </option>
          ))}
        </select>
      </Field>
      {(['w', 'h', 'd'] as const).map((k) => (
        <Field key={k} label={{ w: 'Width', h: 'Height', d: 'Depth' }[k]} hint={k === 'd' ? 'how far the devices may stand out of the board' : undefined}>
          <NumberField value={panelSize(panel)[k]} min={k === 'd' ? 40 : 100} max={k === 'd' ? 800 : 4000} step={10} unit="mm" onCommit={(v) => set({ size: { ...DEFAULT_PANEL_SIZE, ...panelSize(panel), [k]: Math.round(v) } })} />
        </Field>
      ))}
      <label className="field inline">
        <span className="field-label">Show the water</span>
        <input type="checkbox" checked={ui.sim} onChange={(e) => ui.setSim(e.target.checked)} />
      </label>
      {ui.sim && flow.issues.length > 0 && (
        <ul className="issue-list">
          {flow.issues.map((i, n) => (
            <li key={n}>
              <Icon name="warn" size={14} /> {i.text}
            </li>
          ))}
        </ul>
      )}
      {ui.sim && !flow.issues.length && panel.devices.some((d) => d.link) && <p className="meta">Every pipe that arrives here is supplied or drained.</p>}
      <Field label="Notes">
        <TextField multiline value={panel.notes} onCommit={(v) => set({ notes: v.slice(0, 5000) })} />
      </Field>
      <button
        className="danger"
        onClick={async () => {
          if (!(await ask(`Delete "${panel.name}" with its devices? Its markers and the pipes ending at them leave the floor plans.`, 'Delete'))) return;
          useStore.getState().mutate((d) => {
            d.plumbingPanels = (d.plumbingPanels ?? []).filter((p) => p.id !== panel.id);
          });
          ui.setPanel(null);
        }}
      >
        <Icon name="trash" size={16} /> Delete this panel
      </button>
      <PartsList lines={plumbingBom(project)} />
    </div>
  );
}

function ParamInput({ def, value, onChange }: { def: ParamDef; value: unknown; onChange: (v: string | number | boolean) => void }) {
  if (def.type === 'select')
    return (
      <select value={String(value)} onChange={(e) => onChange(typeof def.options?.[0] === 'number' || typeof (def.options?.[0] as { value?: unknown })?.value === 'number' ? Number(e.target.value) : e.target.value)}>
        {(def.options ?? []).map((o) => {
          const v = typeof o === 'object' ? o.value : o;
          return (
            <option key={String(v)} value={String(v)}>
              {typeof o === 'object' ? (o.label ?? String(o.value)) : String(o)}
              {def.unit ? ` ${def.unit}` : ''}
            </option>
          );
        })}
      </select>
    );
  if (def.type === 'number') return <NumberField value={Number(value)} min={def.min} max={def.max} step={def.step} unit={def.unit} onCommit={onChange} />;
  if (def.type === 'boolean') return <input type="checkbox" checked={!!value} onChange={(e) => onChange(e.target.checked)} />;
  return <TextField value={String(value ?? '')} onCommit={onChange} />;
}

function DeviceProps({ panel, id }: { panel: PlumbPanel; id: string }) {
  const project = useStore((s) => s.project);
  const ui = usePlumbUI();
  const d = panel.devices.find((x) => x.id === id);
  const def = d && plumbDef(d.kind);
  if (!d || !def) return null;
  const set = (patch: Partial<PlumbDevice>) => editPanel(panel.id, (p) => void Object.assign(p.devices.find((x) => x.id === id)!, patch));
  const setParam = (key: string, v: string | number | boolean) =>
    editPanel(panel.id, (p) => {
      const dev = p.devices.find((x) => x.id === id)!;
      dev.params = { ...dev.params, [key]: v };
      dropDeadPipes(p);
    });
  const flow = ui.sim ? simulatePlumbing(project, panel) : null;
  const lpm = flow?.deviceFlow[id];
  return (
    <div className="props">
      <h3>{deviceTitle(d)}</h3>
      <p className="meta">{def.description}</p>
      {!d.link && (
        <Field label="Label">
          <TextField value={d.label} onCommit={(v) => set({ label: v.slice(0, 80) })} />
        </Field>
      )}
      {def.switchable && (
        <Field label={def.switchable === 'valve' ? 'Open' : def.electric ? 'Powered' : 'Switched on'}>
          <input type="checkbox" checked={d.on} onChange={(e) => set({ on: e.target.checked })} />
        </Field>
      )}
      {def.params
        .filter((q) => q.key !== 'powerPanel' && !(d.kind === 'manifold' && ((q.key === 'closed' && d.params.valves === 'None') || (q.key === 'volts' && d.params.valves !== 'Electric valves'))))
        .map((q) => (
          <Field key={q.key} label={q.label}>
            <ParamInput def={q} value={d.params[q.key]} onChange={(v) => setParam(q.key, v)} />
          </Field>
        ))}
      {isPowered(d) && (
        <Field label="Fed from" hint="The electrical panel that gets a load for this device">
          <select value={String(d.params.powerPanel ?? '')} onChange={(e) => setParam('powerPanel', e.target.value)}>
            <option value="">{project.panels[0]?.name ?? 'First panel'} (usual)</option>
            {project.panels.map((p) => (
              <option key={p.id} value={p.id}>
                {p.code ? `${p.code} ` : ''}
                {p.name}
              </option>
            ))}
          </select>
        </Field>
      )}
      {isPowered(d) && <p className="meta">⚡ It appears as a load of {Math.round(deviceWatts(d))} W in the electrical panel: wire it there.{Number(d.params.volts) < 100 ? ' At low voltage it needs a power supply (add one in that panel).' : ''}</p>}
      {lpm !== undefined && def.group !== 'Linked' && <p className="meta">Flow through it: {lpm.toFixed(1)} L/min.</p>}
      {d.link && <p className="meta">This is where a pipe of the floor plan arrives. Connect its port to the devices of the panel; it goes when that pipe is removed from the plan.</p>}
      {!d.link && (
        <p className="meta">
          Size {deviceSize(d).w} x {deviceSize(d).h} mm, {Math.round(deviceDepth(d))} mm out of the board{deviceDepth(d) > panelSize(panel).d ? ` (the panel is only ${panelSize(panel).d} mm deep: make it deeper)` : ''}.
        </p>
      )}
      <div className="group-head static">Connections</div>
      <ul className="issue-list">
        {devicePorts(d).map((q) => (
          <li key={q.id}>
            {q.label || q.id}: {connLabel(q.conn)}
            {panel.pipes.some((x) => x.rigid && ((x.from.device === id && x.from.port === q.id) || (x.to.device === id && x.to.port === q.id))) ? ' (screwed on)' : ''}
          </li>
        ))}
      </ul>
      {clusterOf(panel, id).size > 1 && <p className="meta">Screwed together with {clusterOf(panel, id).size - 1} other part{clusterOf(panel, id).size === 2 ? '' : 's'}: they move and turn as one.</p>}
      <div className="row gap">
        <button onClick={() => editPanel(panel.id, (p) => rotateCluster(p, id))} title="Turn the device and what is screwed to it (R)">
          <Icon name="reset" size={16} /> Turn
        </button>
        {clusterOf(panel, id).size > 1 && (
          <button onClick={() => editPanel(panel.id, (p) => void unjoin(p, id))} title="Unscrew the device from its neighbours (Alt + drag does the same)">
            Detach
          </button>
        )}
        {!d.link && (
          <button
            className="danger"
            onClick={() => {
              editPanel(panel.id, (p) => removeDevice(p, id));
              ui.select(NO_SEL);
            }}
          >
            <Icon name="trash" size={16} /> Remove
          </button>
        )}
      </div>
    </div>
  );
}

function PanelPipeProps({ panel, id }: { panel: PlumbPanel; id: string }) {
  const ui = usePlumbUI();
  const p = panel.pipes.find((x) => x.id === id);
  if (!p) return null;
  const info = serviceInfo(p.service);
  const patch = (m: string, dn: number) =>
    editPanel(panel.id, (pp) => {
      const q = pp.pipes.find((x) => x.id === id)!;
      q.material = m;
      q.dn = dn;
    });
  return (
    <div className="props">
      <h3 style={{ color: info.color }}>{info.label} pipe</h3>
      <PipeSpecFields service={p.service} material={p.material} dn={p.dn} onChange={patch} />
      <Field label="Label">
        <TextField value={p.label ?? ''} onCommit={(v) => editPanel(panel.id, (pp) => void (pp.pipes.find((x) => x.id === id)!.label = v.slice(0, 40) || undefined))} />
      </Field>
      <button
        className="danger"
        onClick={() => {
          editPanel(panel.id, (pp) => void (pp.pipes = pp.pipes.filter((x) => x.id !== id)));
          ui.select(NO_SEL);
        }}
      >
        <Icon name="trash" size={16} /> Remove pipe
      </button>
    </div>
  );
}

