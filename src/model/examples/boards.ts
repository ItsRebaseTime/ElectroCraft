// Fills the electrical panels of an example from the circuits of the floor plans: the supply, a main switch, residual current devices with
// a breaker for every circuit, the neutral and earth bars, all wired. Run after the floor plan items are synced into the panel.
import { connect, createItem } from '../project';
import { syncFloorLinks } from '../floorSync';
import type { Item, Panel, Project, Rail } from '../types';

export interface BoardOptions {
  phases: 1 | 3;
  /** The main switch and the supply, A. */
  mainA: number;
  /** Surge protection after the main switch. */
  spd?: boolean;
  /** The size of one residual current group (breakers behind one RCD). */
  group?: number;
}

const RAIL_MODULES = 24;
const widthOf = (cfg: string): number => ({ '1P': 1, '2P': 2, '3P': 3, '4P': 4, '1P+N': 2, '3P+N': 4 } as Record<string, number>)[cfg] ?? 1;

/** The breaker for a load: the current from its power, the curve and the poles. */
function breakerFor(load: Item, phases: 1 | 3): { In: number; curve: 'B' | 'C'; poles: '1P' | '3P'; section: number } {
  const P = Number(load.params.P ?? 0);
  const three = Number(load.params.phases ?? 1) === 3 && phases === 3;
  const kind = String(load.params.kind ?? '');
  const amps = three ? P / (400 * Math.sqrt(3) * 0.9) : P / 230;
  const In = [6, 10, 13, 16, 20, 25, 32, 40].find((a) => a >= amps * 1.25) ?? 40;
  const lamp = kind === 'lamp' || kind === 'switch';
  return { In: lamp ? 10 : Math.max(16, In), curve: kind === 'motor' || kind === 'heater' || P >= 2500 ? 'C' : 'B', poles: three ? '3P' : '1P', section: lamp ? 1.5 : In <= 16 ? 2.5 : In <= 25 ? 4 : 6 };
}

export function wireBoard(project: Project, panel: Panel, o: BoardOptions) {
  syncFloorLinks(project);
  const three = o.phases === 3;
  const loads = panel.items.filter((i) => i.defId === 'load' && i.link);
  // the panel is built again from the loads: everything but the loads and the items of the floor plans goes
  panel.items = panel.items.filter((i) => i.link);
  panel.wires = panel.wires.filter((w) => panel.items.some((i) => i.id === w.from.item) && panel.items.some((i) => i.id === w.to.item));
  // wires of the loads to anything are removed too (this builds them)
  panel.wires = [];
  // the loads in groups, one residual current device each: as many breakers as the rail holds (and at most `group`)
  const groupSize = o.group ?? 8;
  const rcdWidth = widthOf(three ? '4P' : '2P') + 0.5;
  const groups: Item[][] = [];
  let used = RAIL_MODULES + 1;
  for (const load of loads) {
    const w = widthOf(breakerFor(load, o.phases).poles);
    if (used + w > RAIL_MODULES || groups[groups.length - 1].length >= groupSize) {
      groups.push([]);
      used = rcdWidth;
    }
    groups[groups.length - 1].push(load);
    used += w;
  }
  panel.rails = [{ id: 'main', modules: RAIL_MODULES } as Rail, ...groups.map((_, i) => ({ id: `g${i}`, modules: RAIL_MODULES }) as Rail)];

  const supply = createItem('supply', { x: 60, y: -300, description: 'Incoming supply', params: three ? { phases: 3, In: o.mainA, Un: 230, feeder: '5x10 mm²' } : { phases: 1, In: o.mainA, Un: 230, feeder: '3x10 mm²' } });
  const main = createItem('isolator', { railId: 'main', slot: 0, poleConfig: three ? '3P+N' : '1P+N', description: 'Main switch', params: { In: o.mainA, Un: three ? 400 : 230 } });
  panel.items.push(supply, main);
  const feed = three ? ['L1', 'L2', 'L3', 'N'] : ['L1', 'N'];
  feed.forEach((t, i) => connect(panel, [supply, t], [main, `T${i}`], { section: 10 }));
  let spd: Item | null = null;
  if (o.spd) {
    spd = createItem('spd', { railId: 'main', slot: 6, poleConfig: three ? '3P+N' : '1P+N', description: 'Surge protection' });
    panel.items.push(spd);
    feed.forEach((_, i) => connect(panel, [main, `B${i}`], [spd!, `B${i}`], { section: 6 }));
  }
  // the neutral and earth bars: one input each, an output for every load
  // (a bar has at most 24 terminals: B0 takes the feed, B23 the next bar, B1 to B22 the loads)
  const need = loads.length + 2;
  const bars = (role: 'N' | 'PE') => {
    const n = Math.ceil(need / 22);
    return Array.from({ length: n }, (_, i) => {
      const b = createItem('bus', { description: `${role === 'N' ? 'Neutral' : 'Earth'} bar${n > 1 ? ` ${i + 1}` : ''}`, params: { count: n > 1 ? 24 : Math.min(24, Math.max(6, need + 2)), role, In: 100 }, bar: { section: 'main', edge: 'top' } } as Partial<Item>);
      panel.items.push(b);
      return b;
    });
  };
  const nbars = bars('N');
  const pbars = bars('PE');
  connect(panel, [supply, 'PE'], [pbars[0], 'B0'], { section: 10 });
  for (const bs of [nbars, pbars]) bs.slice(1).forEach((b, i) => connect(panel, [bs[i], 'B23'], [b, 'B0'], { section: 10 }));
  let nOut = 0;
  let pOut = 0;
  const outputOf = (bs: Item[], k: number): [Item, string] => [bs[Math.floor(k / 22)], `B${(k % 22) + 1}`];
  let phase = 0;
  groups.forEach((g, gi) => {
    const rail = `g${gi}`;
    const rcd = createItem('rcd', { railId: rail, slot: 0, poleConfig: three ? '4P' : '2P', description: `RCD 30 mA ${gi + 1}`, params: { In: Math.min(63, o.mainA), IdN: 30, type: 'A', Un: three ? 400 : 230 } });
    panel.items.push(rcd);
    feed.forEach((_, i) => connect(panel, [main, `B${i}`], [rcd, `T${i}`], { section: 10 }));
    connect(panel, [rcd, `B${feed.length - 1}`], [nbars[0], 'B0'], { section: 10 });
    let slot = widthOf(three ? '4P' : '2P') + 0.5;
    for (const load of g) {
      const b = breakerFor(load, o.phases);
      const mcb = createItem('mcb', { railId: rail, slot, poleConfig: b.poles, description: load.description, params: { In: b.In, curve: b.curve, Icn: 6000, Un: b.poles === '3P' ? 400 : 230 } });
      slot += widthOf(b.poles);
      panel.items.push(mcb);
      if (b.poles === '3P') {
        for (let i = 0; i < 3; i++) connect(panel, [rcd, `B${i}`], [mcb, `T${i}`], { section: b.section });
        for (let i = 0; i < 3; i++) connect(panel, [mcb, `B${i}`], [load, `L${i + 1}`], { section: b.section });
      } else {
        const ph = three ? phase++ % 3 : 0;
        connect(panel, [rcd, `B${ph}`], [mcb, 'T0'], { section: b.section });
        connect(panel, [mcb, 'B0'], [load, 'L1'], { section: b.section });
        const [nb, nt] = outputOf(nbars, nOut++);
        connect(panel, [nb, nt], [load, 'N'], { section: b.section });
      }
      const [pb, pt] = outputOf(pbars, pOut++);
      connect(panel, [pb, pt], [load, 'PE'], { section: b.section });
    }
  });
  void spd;
}

/** The patch panel of a media panel takes the cable of every network, TV and fibre circuit that ends at it. */
export function wireMedia(project: Project, panel: Panel) {
  syncFloorLinks(project);
  const patch = panel.items.find((i) => i.defId === 'keystone');
  if (!patch) return;
  const cols = Number(patch.params.cols ?? 12);
  const ports = panel.items.filter((i) => i.defId === 'floor_port' && i.link);
  const rows = Math.max(Number(patch.params.rows ?? 2), Math.ceil(ports.length / cols));
  patch.params.rows = rows;
  panel.wires = panel.wires.filter((w) => w.to.item !== patch.id);
  ports.forEach((p, i) => {
    const medium = String(p.params.medium ?? 'network');
    connect(panel, [p, 'port'], [patch, `P${Math.floor(i / cols)}_${i % cols}`], { section: 0.5, color: medium === 'coax' ? 'black' : medium === 'fiber' ? 'green' : 'blue', label: p.description.replace(/^[^:]+: /, '') });
  });
}
