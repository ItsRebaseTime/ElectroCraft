import { describe, expect, it } from 'vitest';
import { buildModuleDef, cloneModule, contactLabel, effectiveInputMode, newDevice, parseModules, reidentify, sanitizeModule, serializeModules, showOptionsFor, terminalNames } from './customModule';
import { getAsset, getDef, syncCustomModules } from './defs';
import { newShape, terminalsOf } from './deviceArt';
import { layoutPanel } from './geometry';
import { connect, createItem, createPanel, createProject, parseProject, serializeProject } from './project';
import { emptyRuntime, simulate, type SimRuntime } from './sim';
import type { CustomModule, ModuleInput, ModuleSwitch, Panel } from './types';

const live = { live: true, autoTrip: true, tripped: [] as string[] };

/** A module (role module) with named terminals: `top` ids on the upper edge, `bottom` ids on the lower one, plus its logic. */
function moduleWith(top: string[], bottom: string[], logic: { groups?: string[][]; switches?: ModuleSwitch[]; inputs?: ModuleInput[] } = {}): CustomModule {
  const m = newDevice();
  const art = m.device.art;
  art.faces.front.shapes = [
    ...top.map((n, i) => newShape('terminal', { id: `t-${n}`, name: n, x: 4.5 + i * 9, y: 6, terminal: { name: n, dir: 'up', label: n, net: '' } })),
    ...bottom.map((n, i) => newShape('terminal', { id: `b-${n}`, name: n, x: 4.5 + i * 9, y: 84, terminal: { name: n, dir: 'down', label: n, net: '' } })),
  ];
  m.device.role = 'module';
  m.device.mount = 'din';
  m.device.module = { groups: logic.groups ?? [], ...(logic.switches ? { switches: logic.switches } : {}), ...(logic.inputs ? { inputs: logic.inputs } : {}) };
  return m;
}

/** Supply -> module (terminal `from` to terminal `to`) -> lamp. */
function rig(m: CustomModule, from: string, to: string, watts = 100) {
  syncCustomModules([m]);
  const panel: Panel = createPanel('Test', { rails: [{ id: 'r1', modules: 12 }] });
  const sup = createItem('supply', { x: 0, y: -240 });
  const mod = createItem(m.id, { railId: 'r1', slot: 1 });
  const lamp = createItem('load', { x: 0, y: 500, params: { kind: 'lamp', phases: 1, P: watts, cosphi: 1 } });
  panel.items.push(sup, mod, lamp);
  connect(panel, [sup, 'L1'], [mod, from]);
  connect(panel, [mod, to], [lamp, 'L1']);
  connect(panel, [sup, 'N'], [lamp, 'N']);
  return { panel, sup, mod, lamp };
}
const lit = (c: ReturnType<typeof rig>, runtime?: SimRuntime) => simulate(c.panel, layoutPanel(c.panel), { ...live, runtime }).items[c.lamp.id].powered;

describe('custom modules', () => {
  it('a new device is a box with two terminals and builds a definition', () => {
    const m = newDevice();
    const { def, art } = buildModuleDef(m);
    expect(def.id).toBe(m.id);
    expect(terminalsOf(art).length).toBe(2);
    expect(terminalNames(m).sort()).toEqual(['T1', 'T2']);
  });

  it('terminals come from the shapes of the front face: the registered asset lists them', () => {
    const m = moduleWith(['A1', 'A2'], ['B1']);
    syncCustomModules([m]);
    const a = getAsset(m.id)!;
    expect(a.terminals.map((t) => t.name).sort()).toEqual(['A1', 'A2', 'B1']);
    expect(a.terminals.filter((t) => t.dir === 'up').length).toBe(2);
    expect(getDef(m.id)!.role).toBe('module');
    syncCustomModules([]);
  });

  it('groups join terminals, anything else is isolated', () => {
    const joined = rig(moduleWith(['A'], ['B'], { groups: [['A', 'B']] }), 'A', 'B');
    expect(lit(joined)).toBe(true);
    const apart = rig(moduleWith(['A'], ['B']), 'A', 'B');
    expect(lit(apart)).toBe(false);
  });

  it('a module with a trip rating opens on overload', () => {
    const m = moduleWith(['A'], ['B'], { groups: [['A', 'B']] });
    m.device.stateful = true;
    m.device.tripsOnOverload = true;
    m.device.params = [{ key: 'In', label: 'In', type: 'number', default: 6 }];
    const c = rig(m, 'A', 'B', 3000); // 13 A on a 6 A module
    const r = simulate(c.panel, layoutPanel(c.panel), live);
    expect(r.tripped).toContain(c.mod.id);
    expect(r.items[c.lamp.id].powered).toBe(false);
  });

  it('shapes can be shown by state, switch or input', () => {
    const m = moduleWith(['A'], ['B']);
    m.device.module = { groups: [], switches: [{ id: 'k', name: 'K', no: ['A', 'B'], nc: [] }], inputs: [{ id: 'c', name: 'COIL', terminal: 'A', ref: '', mode: 'momentary', targets: ['k'] }] };
    const values = showOptionsFor(m.device).map((o) => o.value);
    expect(values).toEqual(expect.arrayContaining(['', 'on', '!on', 'tripped', 'sw-k', '!sw-k', 'swc-k', '!swc-k', 'in-c', '!in-c']));
  });

  it('sanitising repairs what a file may contain and rejects what is no device', () => {
    const m = moduleWith(['A'], ['B'], { groups: [['A', 'B']] });
    const copy = JSON.parse(JSON.stringify(m));
    copy.designation = 'TOOLONG';
    copy.device.role = 'nonsense';
    expect(sanitizeModule(copy)).toBeNull();
    copy.device.role = 'module';
    expect(sanitizeModule(copy)!.designation).toBe('TOO');
    expect(sanitizeModule({ id: 'x', name: 'x' })).toBeNull();
  });

  it('survives a file round trip and a project save/load', () => {
    const m = moduleWith(['A'], ['B'], { groups: [['A', 'B']] });
    const file = parseModules(serializeModules([m]));
    expect(file.warnings).toEqual([]);
    expect(file.modules[0]).toEqual(m);
    const project = createProject('T');
    project.modules = [m];
    const back = parseProject(serializeProject(project)).project;
    expect(back.modules[0]).toEqual(m);
  });

  it('refuses module files of an older version', () => {
    const text = JSON.stringify({ format: 'electrocraft-modules', version: 2, modules: [] });
    expect(() => parseModules(text)).toThrow();
  });

  it('cloning gives a fresh id and a unique name without sharing state; importing renames clashes', () => {
    const m = moduleWith(['A'], ['B']);
    const c = cloneModule(m, [m]);
    expect(c.id).not.toBe(m.id);
    expect(c.name).not.toBe(m.name);
    c.device.art.faces.front.fill = '#123456';
    expect(m.device.art.faces.front.fill).not.toBe('#123456');
    const [imp] = reidentify([m], [m]);
    expect(imp.id).not.toBe(m.id);
  });
});

describe('module switches (NO / NC / changeover contacts)', () => {
  const contacts = () =>
    moduleWith(['A', 'C'], ['B', 'D'], {
      switches: [
        { id: 'kno', name: 'START', no: ['A', 'B'], nc: [] },
        { id: 'knc', name: 'STOP', no: [], nc: ['C', 'D'] },
      ],
    });
  const run = (m: CustomModule, states: Record<string, boolean>, from: string, to: string, tripped = false) => {
    const c = rig(m, from, to);
    c.mod.switchStates = states;
    return simulate(c.panel, layoutPanel(c.panel), { ...live, tripped: tripped ? [c.mod.id] : [] }).items[c.lamp.id].powered;
  };

  it('a normally-open contact conducts only while its switch is actuated', () => {
    expect(run(contacts(), {}, 'A', 'B')).toBe(false);
    expect(run(contacts(), { kno: true }, 'A', 'B')).toBe(true);
  });

  it('a normally-closed contact conducts until its switch is actuated', () => {
    expect(run(contacts(), {}, 'C', 'D')).toBe(true);
    expect(run(contacts(), { knc: true }, 'C', 'D')).toBe(false);
  });

  it('one switch can have both contacts: actuating switches the common terminal between them', () => {
    const m = moduleWith(['A'], ['B', 'D'], { switches: [{ id: 'k', no: ['A', 'B'], nc: ['A', 'D'] }] });
    expect(contactLabel(m.device.module!.switches![0])).toBe('CO');
    expect(run(m, {}, 'A', 'D')).toBe(true);
    expect(run(m, {}, 'A', 'B')).toBe(false);
    expect(run(m, { k: true }, 'A', 'B')).toBe(true);
    expect(run(m, { k: true }, 'A', 'D')).toBe(false);
  });

  it('a tripped module opens all of its contacts, NC included', () => {
    expect(run(contacts(), {}, 'C', 'D', true)).toBe(false);
  });
});

describe('module inputs (relay-like actuation of switches)', () => {
  /** A1 (coil in) + A2 (return) on the upper edge; K (NO) joins C-D. */
  function relay(mode: ModuleInput['mode'] = 'momentary', ref = 'A2'): CustomModule {
    return moduleWith(['A1', 'A2', 'C'], ['D'], {
      switches: [{ id: 'k', name: 'K', no: ['C', 'D'], nc: [] }],
      inputs: [{ id: 'coil', name: 'COIL', terminal: 'A1', ref, mode, targets: ['k'] }],
    });
  }
  function circuit(m: CustomModule, coil: boolean, returnWired = true) {
    const c = rig(m, 'C', 'D');
    if (coil) connect(c.panel, [c.sup, 'L1'], [c.mod, 'A1']);
    if (returnWired) connect(c.panel, [c.sup, 'N'], [c.mod, 'A2']);
    return c;
  }

  it('a following input actuates its switch while it is energised', () => {
    expect(lit(circuit(relay(), true))).toBe(true);
    expect(lit(circuit(relay(), false))).toBe(false);
  });

  it('with a return terminal the input needs the neutral there', () => {
    expect(lit(circuit(relay(), true, false))).toBe(false);
    expect(lit(circuit(relay('momentary', ''), true, false))).toBe(true);
  });

  it('toggle: every rising edge flips the switch, and it stays put in between', () => {
    const c = circuit(relay('toggle', ''), false, false);
    let rt = emptyRuntime();
    const step = () => {
      const r = simulate(c.panel, layoutPanel(c.panel), { ...live, runtime: rt });
      rt = r.runtime;
      return r.items[c.lamp.id].powered;
    };
    expect(step()).toBe(false);
    connect(c.panel, [c.sup, 'L1'], [c.mod, 'A1']);
    expect(step()).toBe(true); // rising edge
    expect(step()).toBe(true); // stays
    c.panel.wires = c.panel.wires.filter((w) => !(w.to.item === c.mod.id && w.to.terminal === 'A1'));
    expect(step()).toBe(true); // coil released, state kept
    connect(c.panel, [c.sup, 'L1'], [c.mod, 'A1']);
    expect(step()).toBe(false); // second edge flips back
  });

  it('the mode of an input can be overridden per placed device', () => {
    const inp = relay('toggle').device.module!.inputs![0];
    expect(effectiveInputMode({}, inp)).toBe('toggle');
    expect(effectiveInputMode({ inputModes: { coil: 'set' } }, inp)).toBe('set');
  });
});
