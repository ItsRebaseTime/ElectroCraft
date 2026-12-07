import { describe, expect, it } from 'vitest';
import { mates, pipeFits, thread } from './plumbConn';
import { clusterOf, fitAdapters, joinTouching, rotateCluster, snapCluster, unjoin } from './plumbAssembly';
import { connectPorts, createDevice, createPlumbPanel, deviceSize, portGeometry } from './plumbDevices';
import { parseProject, serializeProject, createProject } from './project';

const dev = (panel: ReturnType<typeof createPlumbPanel>, kind: string, x: number, y: number, params: Record<string, string | number> = {}) => {
  const d = createDevice(kind, x, y);
  Object.assign(d.params, params);
  panel.devices.push(d);
  return d;
};

describe('threads and press ends', () => {
  it('screw together only the same size, male into female', () => {
    expect(mates({ t: 'thread', size: 'G 3/4"', g: 'm' }, { t: 'thread', size: 'G 3/4"', g: 'f' })).toBe(true);
    expect(mates({ t: 'thread', size: 'G 3/4"', g: 'm' }, { t: 'thread', size: 'G 3/4"', g: 'm' })).toBe(false);
    expect(mates({ t: 'thread', size: 'G 1"', g: 'm' }, { t: 'thread', size: 'G 3/4"', g: 'f' })).toBe(false);
  });
  it('take a pipe only on a press end of its material and size', () => {
    expect(pipeFits({ t: 'press', fam: 'pex', dn: 20 }, { material: 'pex-al', dn: 20 })).toBeNull();
    expect(pipeFits({ t: 'press', fam: 'pex', dn: 20 }, { material: 'pex-al', dn: 25 })).toMatch(/20/);
    expect(pipeFits({ t: 'press', fam: 'copper', dn: 22 }, { material: 'pex', dn: 22 })).toMatch(/Copper/);
    expect(pipeFits({ t: 'thread', size: 'G 1/2"', g: 'f' }, { material: 'pex', dn: 16 })).toMatch(/adapter/);
    expect(pipeFits({ t: 'socket', dn: 110 }, { material: 'pvc-waste', dn: 110 })).toBeNull();
  });
});

describe('putting a panel together', () => {
  it('a valve snaps onto a nipple and the two stay together', () => {
    const panel = createPlumbPanel('P');
    const valve = dev(panel, 'ball', 100, 100);
    const nipple = dev(panel, 'nipple', 300, 130, { length: 60 });
    // the nipple is dragged near the right port of the valve
    const v = snapCluster(panel, new Set([nipple.id]), 200)!;
    expect(v).not.toBeNull();
    nipple.x += v.x;
    nipple.y += v.y;
    expect(joinTouching(panel, new Set([nipple.id]))).toBe(1);
    const a = portGeometry(valve, 'b')!.at;
    const b = portGeometry(nipple, 'a')!.at;
    expect(Math.hypot(a.x - b.x, a.y - b.y)).toBeLessThan(0.5);
    expect(clusterOf(panel, valve.id).size).toBe(2);
    expect(unjoin(panel, nipple.id)).toBe(1);
    expect(clusterOf(panel, valve.id).size).toBe(1);
  });
  it('a nipple of a size that does not fit does not snap', () => {
    const panel = createPlumbPanel('P');
    dev(panel, 'ball', 100, 100); // G 3/4"
    const n = dev(panel, 'nipple', 300, 130, { thread: 'G 1"' });
    expect(snapCluster(panel, new Set([n.id]), 500)).toBeNull();
  });
  it('the nipple length sets the distance: the visible part is the length less the two threads', () => {
    const d = createDevice('nipple', 0, 0);
    d.params.length = 80;
    d.params.thread = 'G 3/4"';
    expect(deviceSize(d).w).toBe(Math.round(80 - 2 * thread('G 3/4"').engage));
  });
  it('turns the whole group a quarter turn and keeps it joined', () => {
    const panel = createPlumbPanel('P');
    const valve = dev(panel, 'ball', 100, 100);
    const nip = dev(panel, 'nipple', 300, 130);
    nip.x += snapCluster(panel, new Set([nip.id]), 300)!.x;
    nip.y = valve.y + (deviceSize(valve).h - deviceSize(nip).h) / 2;
    joinTouching(panel, new Set([nip.id]));
    rotateCluster(panel, valve.id);
    const a = portGeometry(valve, 'b')!.at;
    const b = portGeometry(nip, 'a')!.at;
    expect(valve.rot).toBe(90);
    expect(nip.rot).toBe(90);
    expect(Math.hypot(a.x - b.x, a.y - b.y)).toBeLessThan(1);
  });
  it('a pipe needs a press end: a threaded valve takes an adapter, which fitAdapters screws on', () => {
    const panel = createPlumbPanel('P');
    const v1 = dev(panel, 'ball', 100, 100);
    const v2 = dev(panel, 'ball', 500, 100);
    const spec = { service: 'cold' as const, material: 'pex-al', dn: 20 };
    expect(connectPorts(panel, { device: v1.id, port: 'b' }, { device: v2.id, port: 'a' }, spec, { strict: true })).toMatch(/adapter/);
    expect(connectPorts(panel, { device: v1.id, port: 'b' }, { device: v2.id, port: 'a' }, spec)).toBeNull();
    expect(fitAdapters(panel)).toBe(2);
    const pipe = panel.pipes.find((p) => !p.rigid)!;
    for (const end of [pipe.from, pipe.to]) expect(panel.devices.find((d) => d.id === end.device)!.kind).toBe('adapter');
    expect(panel.pipes.filter((p) => p.rigid).length).toBe(2);
    const adapter = panel.devices.find((d) => d.kind === 'adapter')!;
    expect(clusterOf(panel, v1.id).size).toBe(2);
    expect(adapter.params.thread).toBe('G 3/4"');
  });
});

describe('the board', () => {
  it('has real dimensions that are saved', () => {
    const p = createProject();
    const panel = createPlumbPanel('P', { size: { w: 1200, h: 900, d: 180 } });
    (p.plumbingPanels ??= []).push(panel);
    const r = parseProject(serializeProject(p));
    const back = (r as { project: typeof p }).project;
    expect(back.plumbingPanels![0].size).toEqual({ w: 1200, h: 900, d: 180 });
  });
});

import { PLUMB_DEVICES, defaultDeviceParams } from './plumbDevices';
import { deviceDepth, deviceParts } from './plumbModels';

describe('the solids of the devices', () => {
  it('every device has a model of real, finite size inside its box', () => {
    for (const def of PLUMB_DEVICES) {
      const d = createDevice(def.id, 0, 0);
      const parts = deviceParts(d);
      expect(parts.length, def.id).toBeGreaterThan(0);
      for (const q of parts) {
        for (const v of [q.x, q.y, q.z, q.w, q.h, q.d]) expect(Number.isFinite(v), `${def.id} ${q.shape}`).toBe(true);
        expect(q.w, def.id).toBeGreaterThan(0);
        expect(q.h, def.id).toBeGreaterThan(0);
        expect(q.d, def.id).toBeGreaterThan(0);
      }
      expect(deviceDepth(d), def.id).toBeGreaterThan(0);
      expect(Object.keys(defaultDeviceParams(def)).length).toBeGreaterThanOrEqual(0);
    }
  });
  it('a closed ball valve turns its lever across the pipe', () => {
    const open = createDevice('ball', 0, 0);
    const closed = createDevice('ball', 0, 0, { on: false });
    expect(deviceDepth(closed)).toBeGreaterThan(deviceDepth(open));
  });
});

import { paletteDevices } from './plumbDevices';
import { allFurniture } from './furniture';
import './furnitureLibrary';

describe('big equipment stands on the floor plan', () => {
  it('is not offered for a panel but as plan objects with their connections', () => {
    const inPanel = paletteDevices().map((d) => d.id);
    for (const id of ['heater', 'tank', 'softener', 'grease', 'lift-pump']) expect(inPanel).not.toContain(id);
    const water = allFurniture(createProject()).find((f) => f.id === 'water-heater')!;
    expect(water.needs.map((n) => n.kind).sort()).toEqual(['cold', 'hot', 'power']);
    expect(allFurniture(createProject()).some((f) => f.id === 'hvac-heat-pump-outdoor')).toBe(true);
  });
});

import { pipeCollisions, pipeLayers } from './plumbAssembly';
import { AXIS_Z } from './plumbDevices';

describe('pipes that cross', () => {
  it('lie on separate layers, far enough apart that they never touch', () => {
    const panel = createPlumbPanel('P');
    // two pipes that must cross: a on top left to bottom right, b the other way
    const a1 = dev(panel, 'cap', 100, 100);
    const a2 = dev(panel, 'cap', 500, 500);
    const b1 = dev(panel, 'cap', 500, 100);
    const b2 = dev(panel, 'cap', 100, 500);
    const spec = { service: 'cold' as const, material: 'pex-al', dn: 20 };
    expect(connectPorts(panel, { device: a1.id, port: 'a' }, { device: a2.id, port: 'a' }, spec)).toBeNull();
    expect(connectPorts(panel, { device: b1.id, port: 'a' }, { device: b2.id, port: 'a' }, spec)).toBeNull();
    const l = pipeLayers(panel, AXIS_Z);
    const layers = Object.values(l.layer).sort();
    expect(layers).toEqual([0, 1]);
    expect(l.z[1] - l.z[0]).toBeGreaterThanOrEqual(20 + 4); // two pipes of 20 mm: their surfaces clear each other
  });
  it('pipes that do not meet all stay on the first layer', () => {
    const panel = createPlumbPanel('P');
    const a1 = dev(panel, 'cap', 100, 100);
    const a2 = dev(panel, 'cap', 500, 100);
    const b1 = dev(panel, 'cap', 100, 400);
    const b2 = dev(panel, 'cap', 500, 400);
    const spec = { service: 'cold' as const, material: 'pex-al', dn: 20 };
    connectPorts(panel, { device: a1.id, port: 'a' }, { device: a2.id, port: 'a' }, spec);
    connectPorts(panel, { device: b1.id, port: 'a' }, { device: b2.id, port: 'a' }, spec);
    expect(Object.values(pipeLayers(panel, AXIS_Z).layer)).toEqual([0, 0]);
  });
  it('names the device a pipe runs through', () => {
    const panel = createPlumbPanel('P');
    const a = dev(panel, 'cap', 100, 300);
    const b = dev(panel, 'cap', 700, 300);
    const wall = dev(panel, 'filter-sediment', 350, 150);
    connectPorts(panel, { device: a.id, port: 'a' }, { device: b.id, port: 'a' }, { service: 'cold', material: 'pex-al', dn: 20 });
    expect(pipeCollisions(panel).map((c) => c.device)).toContain(wall.id);
  });
});

import { deviceWatts, isPowered } from './plumbDevices';
import { devicePassages } from './plumbDevices';

describe('manifold valves', () => {
  it('a shut outlet passes no water and electric valves are a load', () => {
    const m = createDevice('manifold', 0, 0, { params: { outlets: 4, valves: 'Manual valves', closed: '2, 3' } as never });
    m.params = { ...createDevice('manifold', 0, 0).params, outlets: 4, valves: 'Manual valves', closed: '2, 3' };
    expect(devicePassages(m).map((p) => p[1])).toEqual(['o1', 'o4']);
    expect(isPowered(m)).toBe(false);
    m.params.valves = 'Electric valves';
    expect(isPowered(m)).toBe(true);
    expect(deviceWatts(m)).toBe(10);
    expect(deviceParts(m).length).toBeGreaterThan(deviceParts(createDevice('manifold', 0, 0)).length);
  });
});
