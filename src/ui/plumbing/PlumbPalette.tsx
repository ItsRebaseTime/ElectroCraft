import { addPlumbPanel } from './plumbActions';
import { fitAdapters } from '../../model/plumbAssembly';
import { autoRoutePlan } from '../floor/routeAction';
import { paletteDevices, DEVICE_GROUPS } from '../../model/plumbDevices';
import { APPLIANCES, PLUMB_DEVICE_KINDS, PLUMB_SERVICES, materialsFor, pipeMaterial } from '../../model/plumbing';
import type { PlumbService } from '../../model/types';
import { useStore } from '../../store/store';
import { arrangePlanConnections } from '../floor/connectAction';
import { activePlan, useFloorUI } from '../floor/floorState';
import { Icon } from '../Icon';
import { usePlumbUI } from './plumbState';
import { SuggestionsGroup } from '../floor/SuggestionsGroup';

/** Material and diameter new pipes of a service get. */
function PipeSpec() {
  const ui = usePlumbUI();
  return (
    <div className="group plumb-spec">
      <div className="group-head static">
        <Icon name="cable" size={16} /> New pipes
      </div>
      <div className="seg small" role="group" aria-label="Kind of pipe">
        {PLUMB_SERVICES.map((s) => (
          <button key={s.id} className={ui.service === s.id ? 'on' : ''} aria-pressed={ui.service === s.id} onClick={() => ui.setService(s.id)} style={{ borderBottom: `3px solid ${s.color}` }}>
            {s.label.split(' ')[0]}
          </button>
        ))}
      </div>
      <SpecFields service={ui.service} />
    </div>
  );
}

function SpecFields({ service }: { service: PlumbService }) {
  const ui = usePlumbUI();
  const spec = ui.spec[service];
  const mats = materialsFor(service);
  const m = pipeMaterial(spec.material);
  return (
    <div className="spec-fields">
      <label className="field">
        <span className="field-label">Material</span>
        <select aria-label="Pipe material" value={spec.material} onChange={(e) => ui.setSpec(service, { material: e.target.value, dn: nearest(e.target.value, spec.dn) })}>
          {mats.map((x) => (
            <option key={x.id} value={x.id}>
              {x.name}
            </option>
          ))}
        </select>
      </label>
      <label className="field">
        <span className="field-label">Outer diameter</span>
        <select aria-label="Pipe diameter" value={spec.dn} onChange={(e) => ui.setSpec(service, { ...spec, dn: Number(e.target.value) })}>
          {m.sizes.map((s) => (
            <option key={s} value={s}>
              Ø {s} mm
            </option>
          ))}
        </select>
      </label>
      <p className="meta">{m.note}</p>
    </div>
  );
}
const nearest = (material: string, dn: number) => pipeMaterial(material).sizes.reduce((b, s) => (Math.abs(s - dn) < Math.abs(b - dn) ? s : b), pipeMaterial(material).sizes[0]);

export function PlumbPalette({ onPicked }: { onPicked?: () => void }) {
  const project = useStore((s) => s.project);
  const ui = usePlumbUI();
  const floorUI = useFloorUI();
  const plan = activePlan(project, floorUI.planId);
  const panels = project.plumbingPanels ?? [];
  const linked = plan?.plumbing?.pipes.filter((p) => p.routed === false).length ?? 0;
  // in a stage the stage says what is edited (plumbing devices on the plan, or the plumbing panel): no tabs, and the links and routes come in their own stages
  const staged = !!project.stage;
  const route = (planId: string) => autoRoutePlan(planId, ['waste', 'cold', 'hot']);
  const pick = <T,>(fn: (v: T) => void) => (v: T) => {
    fn(v);
    onPicked?.();
  };

  return (
    <section className="palette floor-palette plumb-palette">
      <div className="panel-head">
        <h3>Plumbing</h3>
      </div>
      {!staged && <div className="seg small" role="group" aria-label="What to edit" style={{ margin: '0 8px 8px' }}>
        <button className={ui.mode === 'plan' ? 'on' : ''} aria-pressed={ui.mode === 'plan'} onClick={() => ui.setMode('plan')}>
          <Icon name="floor" size={16} /> Plan pipes
        </button>
        <button className={ui.mode === 'panel' ? 'on' : ''} aria-pressed={ui.mode === 'panel'} onClick={() => ui.setMode('panel')}>
          <Icon name="grid" size={16} /> Plumbing panel
        </button>
      </div>}
      <div className="palette-list">
        {ui.mode === 'plan' ? (
          <>
            {project.floorPlans.length > 0 ? (
              <div className="floor-plans">
                <select aria-label="Floor plan" value={plan?.id ?? ''} onChange={(e) => floorUI.setPlan(e.target.value)}>
                  {project.floorPlans.map((f) => (
                    <option key={f.id} value={f.id}>
                      {f.name}
                    </option>
                  ))}
                </select>
              </div>
            ) : (
              <p className="meta">Add a floor plan in the Floor plan view first (a picture of the plan, or an empty one); the walls and rooms drawn there show here too.</p>
            )}
            {plan && staged && <SuggestionsGroup plan={plan} domain="plumbing" />}
            {plan && (
              <>
                <PipeSpec />
                <div className="group">
                  <div className="group-head static">
                    <Icon name="cable" size={16} /> Draw
                  </div>
                  <button className={`entry kind ${ui.tool === 'pipe' ? 'sel' : ''}`} onClick={() => ui.setTool('pipe')} title="Click a fixture connection, a panel or a pipe, add bends, finish on another connection, junction, panel or pipe">
                    <span className="kind-glyph">
                      <Icon name="cable" size={18} />
                    </span>
                    <span className="entry-text">
                      <span className="entry-name">Pipe</span>
                      <span className="entry-sub">From connection to connection; click a pipe to branch</span>
                    </span>
                  </button>
                  {([
                    ['junction', 'Junction', 'Splits a pipe into branches (tee, wye, cross)'],
                    ['valve', 'Valve', 'An isolation valve in the pipe (double-click to open or close)'],
                    ['meter', 'Meter', 'A water meter (cold, hot) or a flow meter in a drain'],
                    ['check', 'Check valve', 'One-way valve in a supply pipe'],
                    ['cleanout', 'Clean-out', 'Inspection point in a drain'],
                    ['exit', 'Waste exit', 'Where the waste leaves the building (sewer, septic tank); pipe the drains to it'],
                  ] as const).map(([id, name, sub]) => (
                    <button key={id} className={`entry kind ${ui.tool === id ? 'sel' : ''}`} onClick={() => ui.setTool(id)}>
                      <span className="kind-glyph">
                        <Icon name={id === 'junction' || id === 'exit' ? 'plus' : id === 'meter' ? 'meter' : 'switch'} size={18} />
                      </span>
                      <span className="entry-text">
                        <span className="entry-name">{name}</span>
                        <span className="entry-sub">{sub}</span>
                      </span>
                    </button>
                  ))}
                  {!staged && <button className="small" title="Link the placed devices: pipes as a tree from the plumbing panel (cold, hot) and to the waste exit, and the cables of the plan" onClick={() => plan && arrangePlanConnections(plan.id)}>
                    <Icon name="optimize" size={16} /> Arrange connections
                  </button>}
                  {!staged && linked > 0 && (
                    <button className="small primary" title="Design the route of the linked (dashed) pipes: right angles, few bends, round walls, along the pipes already there" onClick={() => route(plan.id)}>
                      <Icon name="optimize" size={16} /> Route {linked} linked pipe{linked === 1 ? '' : 's'}
                    </button>
                  )}
                </div>
                <div className="group">
                  <div className="group-head static">
                    <Icon name="home" size={16} /> Devices
                  </div>
                  <p className="meta" style={{ margin: '2px 8px' }}>
                    A device is a point where pipes end. Say what is connected to it: the pipe diameter and valve type follow, and can be changed.
                  </p>
                  <label className="field" style={{ margin: '4px 8px' }}>
                    Connected to
                    <select value={ui.appliance} onChange={(e) => ui.setApplianceKind(e.target.value)}>
                      {APPLIANCES.map((a) => (
                        <option key={a.id} value={a.id}>
                          {a.label}
                        </option>
                      ))}
                    </select>
                  </label>
                  {PLUMB_DEVICE_KINDS.map((k) => (
                    <button key={k.id} className={`entry kind ${ui.tool === 'fixture' && ui.fixtureKind === k.id ? 'sel' : ''}`} title={k.hint} onClick={() => ui.setFixtureKind(k.id)}>
                      <span className="kind-glyph">{k.prefix}</span>
                      <span className="entry-text">
                        <span className="entry-name">{k.label}</span>
                        <span className="entry-sub">{k.hint}</span>
                      </span>
                    </button>
                  ))}
                  {ui.tool === 'fixture' && ui.fixtureKind === 'valve' && (
                    <div className="seg" style={{ margin: '4px 8px' }}>
                      {(['cold', 'hot'] as const).map((s) => (
                        <button key={s} className={ui.valveService === s ? 'on' : ''} onClick={() => ui.setValveService(s)}>
                          {s === 'cold' ? 'Cold' : 'Hot'}
                        </button>
                      ))}
                    </div>
                  )}
                </div>
              </>
            )}
            <PanelList plan={plan?.id} onPicked={onPicked} />
          </>
        ) : (
          <>
            <PanelList onPicked={onPicked} inside />
            {panels.length > 0 && (
              <>
                <button className="small" title="Every pipe that ends on a thread gets a brass to press adapter screwed on" onClick={() => useStore.getState().mutate((d) => { const p = d.plumbingPanels?.find((x) => x.id === (ui.panelId ?? panels[0].id)); if (p && fitAdapters(p) === 0) useStore.getState().notify('No pipe ends on a thread.'); })}>
                  <Icon name="optimize" size={16} /> Fit adapters to the pipes
                </button>
                <PipeSpec />
                {DEVICE_GROUPS.map((g) => (
                  <div className="group" key={g}>
                    <div className="group-head static">{g}</div>
                    {paletteDevices()
                      .filter((d) => d.group === g)
                      .map((d) => (
                        <button key={d.id} className={`entry kind ${ui.tool === 'device' && ui.deviceKind === d.id ? 'sel' : ''}`} title={d.description} onClick={() => pick(ui.setDeviceKind)(d.id)}>
                          <span className="kind-glyph">{d.name.slice(0, 2)}</span>
                          <span className="entry-text">
                            <span className="entry-name">{d.name}</span>
                            <span className="entry-sub">{d.power ? '⚡ ' : ''}{d.description.slice(0, 60)}</span>
                          </span>
                        </button>
                      ))}
                  </div>
                ))}
              </>
            )}
          </>
        )}
      </div>
    </section>
  );
}

/** The plumbing panels of the project: choose one, add one, and (on a plan) place one. */
function PanelList({ plan, onPicked, inside }: { plan?: string; onPicked?: () => void; inside?: boolean }) {
  const project = useStore((s) => s.project);
  const ui = usePlumbUI();
  const panels = project.plumbingPanels ?? [];
  const current = panels.find((p) => p.id === ui.panelId) ?? panels[0];
  return (
    <div className="group">
      <div className="group-head static">
        <Icon name="grid" size={16} /> Plumbing panels
        <button
          className="icon-btn count"
          title="Add a plumbing panel: the board all the pipes of the house come to"
          aria-label="Add a plumbing panel"
          onClick={() => {
            let id = '';
            useStore.getState().mutate((d) => {
              id = addPlumbPanel(d).id;
            });
            ui.setPanel(id);
            if (!inside) ui.setMarkerPanel(id);
            onPicked?.();
          }}
        >
          <Icon name="plus" size={16} />
        </button>
      </div>
      {!panels.length && <p className="meta">A plumbing panel is the board where the supply comes in, the waste goes out and every pipe of the house arrives: valves, manifolds, filters, meters and pumps go on it. Add one, then place it on the plan.</p>}
      {panels.map((p) => {
        const placed = plan ? project.floorPlans.find((f) => f.id === plan)?.plumbing?.markers.some((m) => m.panelId === p.id) : false;
        return (
          <button
            key={p.id}
            className={`entry kind ${(inside ? current?.id === p.id : ui.tool === 'marker' && ui.markerPanel === p.id) ? 'sel' : ''}`}
            onClick={() => {
              if (inside) ui.setPanel(p.id);
              else ui.setMarkerPanel(p.id);
              onPicked?.();
            }}
          >
            <span className="kind-glyph panel">{(p.code || p.name).slice(0, 3)}</span>
            <span className="entry-text">
              <span className="entry-name">{p.name}</span>
              <span className="entry-sub">{inside ? `${p.devices.filter((d) => !d.link).length} devices, ${p.pipes.length} pipes` : placed ? 'On this plan (click to move)' : 'Click, then click the plan'}</span>
            </span>
            {!inside && <Icon name={placed ? 'check' : 'plus'} size={16} />}
          </button>
        );
      })}
    </div>
  );
}


/** Tools shown in the toolbar while plumbing is open: select, pan and the pipe tool. */
export function PlumbTools({ className = 'tool' }: { className?: string }) {
  const ui = usePlumbUI();
  const btn = (t: 'select' | 'pan' | 'pipe', icon: string, label: string, key?: string) => (
    <button key={t} className={`${className} ${ui.tool === t ? 'on' : ''}`} title={key ? `${label} (${key})` : label} aria-label={label} aria-pressed={ui.tool === t} onClick={() => ui.setTool(t)}>
      <Icon name={icon} size={className === 'tool' ? undefined : 24} />
    </button>
  );
  return (
    <>
      {btn('select', 'select', 'Select / move')}
      {btn('pan', 'pan', 'Pan')}
      {ui.mode === 'plan' && btn('pipe', 'pipe', 'Draw a pipe')}
    </>
  );
}
