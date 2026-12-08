// Stage 4: connect the devices. Once the sockets, switches, lights and water devices are placed, this draws the connections between them
// and to the panels as links (dashed straight lines, nothing routed yet): the lights and switches of each room on one lighting circuit,
// the ordinary sockets of each room in one chain, every appliance on a cable of its own, all the data outlets of one kind to the media
// cabinet; and for the pipes a branching tree from the plumbing panel (cold, hot) or to the waste exit (waste), with the tees where a
// branch leaves the trunk. The user looks at the links, deletes the wrong ones and connects those two by hand; running it again replaces
// only the links it made and that nobody changed.
import { airSpeed, analyseDucts } from './ducts';
import { addPointToCircuit, attachPanel, circuitOf, pointMedia, startFloorCircuit, removeFloorCircuit } from './floor';
import { furnitureDef } from './furniture';
import { AIR_SERVICES, isAir, serviceInfo, addPipe, endPosition, fixtureConnections, fixtureDn, fixtureFlow, fixturesBeyond, nearestOnPipe, nearestSize, pipeMaterial, removePipe, simultaneousFlow, splitPipe, velocity, endKey, endTouches, pipeSpec } from './plumbing';
import { detectRooms, pointInPolygon } from './walls';
import type { FloorCircuit, FloorMedium, FloorPlan, FloorPoint, Panel, PlumbEnd, PlumbFixture, PlumbPipe, PlumbService, Project, Vec } from './types';

export interface ConnectResult {
  circuits: number;
  pipes: number;
  warnings: string[];
}

const dist = (a: Vec, b: Vec) => Math.hypot(a.x - b.x, a.y - b.y);

/** Nearest-neighbour order of points, starting at `first`. */
function chainOrder<T extends Vec>(pts: T[], first?: T): T[] {
  if (pts.length < 3) return [...pts];
  const left = [...pts];
  const out: T[] = [];
  let cur = first && left.includes(first) ? first : left[0];
  left.splice(left.indexOf(cur), 1);
  out.push(cur);
  while (left.length) {
    let bi = 0;
    for (let i = 1; i < left.length; i++) if (dist(left[i], cur) < dist(left[bi], cur)) bi = i;
    cur = left.splice(bi, 1)[0];
    out.push(cur);
  }
  return out;
}

/** A panel that takes power (breakers) or data (jacks)? A panel with neither yet counts as a power panel. */
const isDataPanel = (p: Panel | undefined): boolean => !!p && p.items.some((i) => i.defId === 'keystone' || i.defId === 'floor_port') && !p.items.some((i) => i.defId === 'mcb' || i.defId === 'supply');

function pickMarker(project: Project, plan: FloorPlan, data: boolean, from: Vec) {
  const all = plan.panels.map((m) => ({ m, panel: project.panels.find((p) => p.id === m.panelId) }));
  const fits = all.filter((x) => isDataPanel(x.panel) === data);
  const list = fits.length ? fits : all;
  return list.sort((a, b) => dist(a.m, from) - dist(b.m, from))[0]?.m;
}

/** Remove the links an earlier run made, as long as they are still only links. */
export function clearAutoConnections(plan: FloorPlan): { circuits: number; pipes: number } {
  const circuits = plan.circuits.filter((c) => c.auto && c.routed === false);
  for (const c of circuits) removeFloorCircuit(plan, c.id);
  const pipes = (plan.plumbing?.pipes ?? []).filter((p) => p.auto && p.routed === false);
  for (const p of pipes) removePipe(plan, p.id);
  return { circuits: circuits.length, pipes: pipes.length };
}

function dedicated(project: Project, plan: FloorPlan, p: FloorPoint): boolean {
  if (p.zone) return true;
  const ob = p.source?.object ? plan.objects?.find((o) => o.id === p.source!.object) : undefined;
  const def = ob && furnitureDef(project, ob.def);
  return !!def?.needs.find((n) => n.id === p.source?.need)?.dedicated;
}

// ---------------------------------------------------------------- cables

function arrangeCables(project: Project, plan: FloorPlan, out: ConnectResult) {
  const rooms = detectRooms(plan);
  const roomOf = (p: Vec) => rooms.find((r) => pointInPolygon(r.polygon, p))?.id ?? 'outside';
  const made: FloorCircuit[] = [];
  const connect = (pts: FloorPoint[], medium: FloorMedium, label: string) => {
    if (!pts.length) return;
    const first = startFloorCircuit(plan, pts[0].id, true, medium);
    if (typeof first === 'string') return;
    for (const p of pts.slice(1)) addPointToCircuit(plan, first.id, p.id);
    first.name = label;
    made.push(first);
  };
  const free = (medium: FloorMedium) => plan.points.filter((p) => pointMedia(p).includes(medium) && !circuitOf(plan, p.id, medium));

  // lights and switches: one circuit for each room, the switch first
  const byRoom = new Map<string, FloorPoint[]>();
  for (const p of free('lighting')) (byRoom.get(roomOf(p)) ?? byRoom.set(roomOf(p), []).get(roomOf(p))!).push(p);
  for (const [room, pts] of byRoom) {
    const name = rooms.find((r) => r.id === room)?.name ?? 'Outside';
    connect(chainOrder(pts, pts.find((p) => p.kind === 'switch')), 'lighting', `Lighting: ${name}`);
  }
  // sockets: appliances (and thermostats) each on a cable of their own, the others in one chain for each room
  const power = free('power').filter((p) => p.kind === 'socket' || p.kind === 'combo' || p.kind === 'other');
  const own = power.filter((p) => dedicated(project, plan, p));
  for (const p of own) connect([p], 'power', `${p.zone ? 'Thermostat' : 'Appliance'}: ${p.label}`);
  const rest = new Map<string, FloorPoint[]>();
  for (const p of power.filter((q) => !own.includes(q))) (rest.get(roomOf(p)) ?? rest.set(roomOf(p), []).get(roomOf(p))!).push(p);
  for (const [room, pts] of rest) {
    const name = rooms.find((r) => r.id === room)?.name ?? 'Outside';
    connect(chainOrder(pts), 'power', `Sockets: ${name}`);
  }
  // data: every outlet of a kind has its own cable to the media cabinet, in one circuit of that kind
  for (const medium of ['network', 'coax', 'fiber', 'phone'] as FloorMedium[]) connect(free(medium), medium, `${medium === 'network' ? 'Network' : medium === 'coax' ? 'TV' : medium === 'fiber' ? 'Fibre' : 'Telephone'} cables`);

  // to the panels: the nearest one that takes it
  for (const c of made) {
    const pts = c.nodes.flatMap((n) => ('point' in n ? plan.points.filter((p) => p.id === n.point) : []));
    const centre = pts.reduce((a, p) => ({ x: a.x + p.x / pts.length, y: a.y + p.y / pts.length }), { x: 0, y: 0 });
    const marker = pickMarker(project, plan, !(c.medium === 'power' || c.medium === 'lighting'), centre);
    if (marker) {
      const feed = [...pts].sort((a, b) => dist(a, marker) - dist(b, marker))[0];
      attachPanel(plan, c.id, marker.id, feed?.id);
    }
    c.auto = true;
    out.circuits++;
  }
  if (made.length && !plan.panels.length) out.warnings.push(`${plan.name}: there is no electrical panel on the plan. Place one, then arrange the connections again to bring the cables to it.`);
}

// ---------------------------------------------------------------- pipes

/** The place a device's pipe starts: its connection of this service. */
function deviceEnd(plan: FloorPlan, id: string, service: PlumbService) {
  const end = { fixture: id, service };
  return { end, at: endPosition(plan, end, service)! };
}

/** Floor heating: the supply and the return of every water zone go to the nearest plumbing panel. */
function arrangeHeating(plan: FloorPlan, out: ConnectResult) {
  const pl = plan.plumbing;
  if (!pl) return;
  const ports = pl.nodes.filter((n) => n.kind === 'port' && !pipesAtNode(pl.pipes, n.id));
  if (!ports.length) return;
  if (!pl.markers.length) {
    out.warnings.push(`${plan.name}: no plumbing panel on the plan for the floor heating: place one and arrange again.`);
    return;
  }
  for (const n of ports) {
    const m = pl.markers.map((q) => ({ q, d: dist(endPosition(plan, { marker: q.id }, 'heat')!, n) })).sort((a, b) => a.d - b.d)[0].q;
    const res = addPipe(plan, 'heat', { node: n.id }, { marker: m.id }, [], pipeSpec('heat', undefined, 16), true);
    if (typeof res === 'string') continue;
    res.auto = true;
    res.label = n.port === 'out' ? 'Return' : 'Supply';
    out.pipes++;
  }
}

/** The flow or the return of a heating connection, from the need it was made from. */
const heatSide = (f: PlumbFixture): 'Supply' | 'Return' | null => {
  const n = f.source?.need;
  return !n ? null : /return/.test(n) ? 'Return' : /flow|supply/.test(n) ? 'Supply' : null;
};
/** A furnace or heat pump gives heat to the panel: its pipes go to it, they are not branches of the radiators' trunks. */
const isHeatSource = (f: PlumbFixture) => f.appliance === 'furnace' || f.appliance === 'heat-pump';

const pipesAtNode = (pipes: PlumbPipe[], id: string) => pipes.some((p) => endTouches(p.a, { node: id }) || endTouches(p.b, { node: id }));

function arrangePipes(project: Project, plan: FloorPlan, out: ConnectResult) {
  const pl = plan.plumbing;
  if (!pl) return;
  arrangeHeating(plan, out);
  for (const service of ['waste', 'cold', 'hot', 'heat', ...AIR_SERVICES] as PlumbService[]) {
    const air = isAir(service);
    // a central radiator system (no water floor heating on the plan) is a two-pipe tree
    const central = !(plan.zones ?? []).some((z) => z.kind === 'heat-water');
    // the ports of a ventilation unit are the roots of its ducts; every other fixture of the duct is a leaf
    // a duct fan is two ports: the one towards the unit is a leaf like any other, the one towards the rooms starts a tree of its own
    const isRoot = (f: PlumbFixture) => f.appliance === 'hvac-unit' || (f.appliance === 'duct-fan' && !!f.source?.need?.endsWith('-in'));
    const devices = pl.fixtures.filter((f) => fixtureConnections(f).some((c) => c.service === service) && !pipesAtDevice(pl.pipes, f.id, service) && !(air && isRoot(f)));
    if (!devices.length) continue;
    // the roots of the tree: the waste exits, or the plumbing panels
    const roots: { end: { node: string } | { marker: string } | { fixture: string; service: PlumbService }; at: Vec }[] = air
      ? pl.fixtures.filter((f) => isRoot(f) && fixtureConnections(f).some((c) => c.service === service)).map((f) => deviceEnd(plan, f.id, service))
      : service === 'waste' ? pl.nodes.filter((n) => n.kind === 'exit').map((n) => ({ end: { node: n.id } as const, at: { x: n.x, y: n.y } })) : pl.markers.map((m) => ({ end: { marker: m.id } as const, at: endPosition(plan, { marker: m.id }, service)! }));
    if (!roots.length) {
      if (air || service === 'heat') out.warnings.push(air ? `${plan.name}: ${serviceInfo(service).label.toLowerCase()} duct${devices.length === 1 ? '' : 's'} have no ventilation unit on the plan: place one in the HVAC stage and arrange again.` : `${plan.name}: no plumbing panel on the plan for the heating pipes of the heat pump or radiators: place one and arrange again.`);
      else out.warnings.push(service === 'waste' ? `${plan.name}: no waste exit on the plan: place one (the waste exit tool) and arrange again.` : `${plan.name}: no plumbing panel on the plan for the ${service} water: place one and arrange again.`);
      continue;
    }
    // devices nearest to a root first: the trunk grows outwards, branches leave it where they are nearest
    const rootDist = (p: Vec) => Math.min(...roots.map((r) => dist(r.at, p)));
    const todo = devices.map((f) => ({ f, ...deviceEnd(plan, f.id, service) })).sort((a, b) => rootDist(a.at) - rootDist(b.at));
    // every duct fan gets the nearest end of its side first, so the rooms beyond it hang on it (it is in their duct)
    if (air) {
      for (const r of roots.filter((q) => 'fixture' in q.end && pl.fixtures.find((f) => f.id === (q.end as { fixture: string }).fixture)?.appliance === 'duct-fan')) {
        const idx = todo.findIndex((t) => t.f.appliance !== 'duct-fan');
        if (idx < 0) break;
        const near = todo.reduce((bi, t, i) => (t.f.appliance !== 'duct-fan' && dist(t.at, r.at) < dist(todo[bi].at, r.at) ? i : bi), idx);
        const [d] = todo.splice(near, 1);
        const res = addPipe(plan, service, d.end, r.end, [], pipeSpec(service, undefined, fixtureDn(d.f)), true);
        if (typeof res !== 'string') (res.auto = true), out.pipes++;
      }
    }
    for (const d of todo) {
      const spec = pipeSpec(service, undefined, fixtureDn(d.f));
      let best: { kind: 'root'; root: (typeof roots)[number]; d: number } | { kind: 'pipe'; pipe: PlumbPipe; point: Vec; d: number } | null = null;
      // the out port of a duct fan goes to the unit itself (not to a duct of the rooms beyond the fan)
      const toUnit = d.f.appliance === 'duct-fan';
      const unitRoots = toUnit ? roots.filter((r) => 'fixture' in r.end && pl.fixtures.find((f) => f.id === (r.end as { fixture: string }).fixture)?.appliance === 'hvac-unit') : roots;
      for (const r of unitRoots.length ? unitRoots : roots) {
        const dd = dist(r.at, d.at);
        if (!best || dd < best.d) best = { kind: 'root', root: r, d: dd };
      }
      // heating pipes go to the panel one by one when the floor is heated (a tee in a heated floor would stand in a keep-out area); radiators
      // of a plan without water floor heating branch off a trunk of their own side (flow or return): a two-pipe system
      const side = heatSide(d.f);
      const branch = service === 'heat' ? (central && side && !isHeatSource(d.f) ? pl.pipes.filter((q) => q.service === 'heat' && q.auto && q.routed === false && q.label === side) : []) : toUnit ? [] : pl.pipes.filter((q) => q.service === service && q.auto && q.routed === false);
      for (const p of branch) {
        const n = nearestOnPipe(plan, p, d.at);
        // a branch leaves a trunk only where that is clearly nearer than the root, and not at the very end of the trunk
        if (n && n.dist < (best?.d ?? Infinity) - 0.5) best = { kind: 'pipe', pipe: p, point: n.point, d: n.dist };
      }
      if (!best) continue;
      let to: { node: string } | { marker: string } | { fixture: string; service: PlumbService };
      if (best.kind === 'root') to = best.root.end;
      else {
        const node = splitPipe(plan, best.pipe.id, best.point, 'junction');
        if (!node) continue;
        to = { node: node.id };
      }
      const res = addPipe(plan, service, d.end, to, [], spec, true);
      if (typeof res === 'string') continue;
      res.auto = true;
      if (service === 'heat' && side) res.label = side;
      out.pipes++;
    }
    if (air) sizeDucts(project, plan, service);
    else sizePipes(plan, service, roots.map((r) => r.end));
  }
}

const pipesAtDevice = (pipes: PlumbPipe[], id: string, service: PlumbService) => pipes.some((p) => p.service === service && (endTouches(p.a, { fixture: id }) || endTouches(p.b, { fixture: id })));

/** Ducts: every branch is sized by the air that flows through it, to stay under 3.5 m/s (quiet), and is at least as wide as the connection it ends at. */
function sizeDucts(project: Project, plan: FloorPlan, service: PlumbService) {
  const pl = plan.plumbing!;
  const rep = analyseDucts(project, plan);
  for (const p of pl.pipes.filter((q) => q.service === service && q.auto && q.routed === false)) {
    const flow = rep.pipes[p.id]?.flow ?? 0;
    const sizes = pipeMaterial(p.material).sizes;
    const fit = sizes.find((s) => airSpeed(flow, { material: p.material, dn: s, ductH: p.ductH }) <= 3.5) ?? sizes[sizes.length - 1];
    p.dn = nearestSize(p.material, Math.max(fit, fixtureDnOfEnd(pl, p)));
  }
}
const fixtureDnOfEnd = (pl: NonNullable<FloorPlan['plumbing']>, p: PlumbPipe): number => Math.max(0, ...[p.a, p.b].flatMap((e) => ('fixture' in e ? [fixtureDn(pl.fixtures.find((f) => f.id === e.fixture)!)] : [])));

/** Size the automatic pipes by what they carry: a drain by the biggest drain beyond it, a supply pipe for 1.5 m/s at the flow of everything beyond it. */
function sizePipes(plan: FloorPlan, service: PlumbService, roots: PlumbEnd[]) {
  const pl = plan.plumbing!;
  const mine = pl.pipes.filter((p) => p.service === service && p.auto && p.routed === false);
  // steps from the roots, over the pipes
  const step = new Map<string, number>(roots.map((r) => [endKey(r), 0]));
  for (let again = true, guard = 0; again && guard < 200; guard++) {
    again = false;
    for (const p of mine) {
      const ka = endKey(p.a);
      const kb = endKey(p.b);
      const da = step.get(ka);
      const db = step.get(kb);
      if (da !== undefined && (db === undefined || db > da + 1)) (step.set(kb, da + 1), (again = true));
      else if (db !== undefined && (da === undefined || da > db + 1)) (step.set(ka, db + 1), (again = true));
    }
  }
  for (const p of mine) {
    const near = step.get(endKey(p.a)) ?? 0;
    const far = (step.get(endKey(p.b)) ?? 0) > near ? p.b : p.a;
    const beyond = fixturesBeyond(pl, p, far).filter((f) => fixtureConnections(f).some((c) => c.service === service));
    if (!beyond.length) continue;
    if (service === 'waste') {
      const big = Math.max(...beyond.map((f) => fixtureDn(f)));
      const dn = beyond.length >= 3 ? Math.max(big, 75) : big;
      p.dn = nearestSize(p.material, dn);
    } else {
      // water: not every tap runs at once; heating: every radiator runs, at a speed that is quiet
      const lpm = service === 'heat' ? beyond.reduce((a, f) => a + fixtureFlow(f), 0) : simultaneousFlow(beyond.map((f) => fixtureFlow(f)));
      const sizes = pipeMaterial(p.material).sizes;
      p.dn = sizes.find((s) => velocity(lpm, p.material, s) <= (service === 'heat' ? 0.8 : 1.5)) ?? sizes[sizes.length - 1];
    }
  }
}

/** Connect everything on a plan that is placed and not yet connected. Run again after changes: it replaces its own unchanged links. */
export function arrangeConnections(project: Project, plan: FloorPlan): ConnectResult {
  clearAutoConnections(plan);
  const out: ConnectResult = { circuits: 0, pipes: 0, warnings: [] };
  arrangeCables(project, plan, out);
  arrangePipes(project, plan, out);
  return out;
}
