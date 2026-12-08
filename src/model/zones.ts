// Zones on the floor of a plan: floor heating (electric cable, electric film, water pipes) and no-go areas. A zone is a polygon; a zone
// can lie inside another (a no-go area in a heated floor, a film patch in a floor with pipes), and what is inside is taken out of the
// heated area of the zone around it. Electric zones have a thermostat on a wall near them; water zones have a supply and a return
// connection that can sit anywhere along their edge.
import { addFloorPoint, floorUid, removeFloorPoint } from './floor';
import { snapToWalls } from './dimensions';
import { flatWalls, mmToPx, pointInPolygon } from './walls';
import { furnitureDef, objectFootprint, resolveFurniture } from './furniture';
import { openingOutline, slabOpenings } from './stairs';
import { nearestOnWall } from './wallGeom';
import { plumbingOf, plumbUid, removePipe } from './plumbing';
import type { FloorPlan, FloorZone, Project, ZonePort, Vec } from './types';

export type ZoneKind = FloorZone['kind'];

export interface ZoneKindInfo {
  id: ZoneKind;
  label: string;
  /** Plan drawing: colour of the zone. */
  color: string;
  heated: boolean;
  /** Pipes and cables may be routed through the floor under it (film is only a thin foil on top). */
  crossable: boolean;
  /** Has a thermostat on a wall. */
  thermostat: boolean;
  /** Has a supply and a return pipe to a plumbing panel. */
  water: boolean;
  /** Usual heating power (W/m², electric) or pipe spacing (mm, water). */
  watts?: number;
  pitch?: number;
}

export const ZONE_KINDS: ZoneKindInfo[] = [
  { id: 'heat-wire', label: 'Electric floor heating (cable)', color: '#dc2626', heated: true, crossable: false, thermostat: true, water: false, watts: 100 },
  { id: 'heat-film', label: 'Electric floor heating (film)', color: '#f97316', heated: true, crossable: true, thermostat: true, water: false, watts: 150 },
  { id: 'heat-water', label: 'Water floor heating (pipes)', color: '#0ea5e9', heated: true, crossable: false, thermostat: false, water: true, pitch: 150 },
  { id: 'nogo', label: 'No-go area (nothing heats or is routed here)', color: '#6b7280', heated: false, crossable: false, thermostat: false, water: false },
];
export const zoneKind = (id: string): ZoneKindInfo => ZONE_KINDS.find((k) => k.id === id) ?? ZONE_KINDS[ZONE_KINDS.length - 1];

export const zonesOf = (plan: Pick<FloorPlan, 'zones'>): FloorZone[] => plan.zones ?? [];

// ---------------------------------------------------------------- polygons

export const polygonArea = (p: Vec[]): number => Math.abs(p.reduce((s, a, i) => s + (a.x * p[(i + 1) % p.length].y - p[(i + 1) % p.length].x * a.y), 0) / 2);

function segCross(a: Vec, b: Vec, c: Vec, d: Vec): boolean {
  const o = (p: Vec, q: Vec, r: Vec) => Math.sign((q.x - p.x) * (r.y - p.y) - (q.y - p.y) * (r.x - p.x));
  return o(a, b, c) * o(a, b, d) < 0 && o(c, d, a) * o(c, d, b) < 0;
}

/** Do the outlines of two polygons cross? (One inside the other does not count.) */
export function outlinesCross(a: Vec[], b: Vec[]): boolean {
  for (let i = 0; i < a.length; i++) for (let j = 0; j < b.length; j++) if (segCross(a[i], a[(i + 1) % a.length], b[j], b[(j + 1) % b.length])) return true;
  return false;
}

/** Is every corner of `inner` inside `outer`, with no edges crossing? */
export function polygonInside(inner: Vec[], outer: Vec[]): boolean {
  return inner.every((p) => pointInPolygon(outer, p)) && !outlinesCross(inner, outer);
}

/** A simple polygon: three corners at least, an area, and no edge crossing another. */
export function validPolygon(p: Vec[]): string | null {
  if (p.length < 3) return 'A zone needs at least three corners.';
  for (let i = 0; i < p.length; i++) for (let j = i + 2; j < p.length; j++) {
    if (i === 0 && j === p.length - 1) continue;
    if (segCross(p[i], p[(i + 1) % p.length], p[j], p[(j + 1) % p.length])) return 'The edges of the zone cross each other.';
  }
  if (polygonArea(p) < 4) return 'The zone has no area.';
  return null;
}

// ---------------------------------------------------------------- nesting

/** The zone a polygon lies in: the smallest one that holds it all. */
export function enclosingZone(plan: FloorPlan, nodes: Vec[], ignore?: string): FloorZone | undefined {
  return zonesOf(plan)
    .filter((z) => z.id !== ignore && polygonInside(nodes, z.nodes))
    .sort((a, b) => polygonArea(a.nodes) - polygonArea(b.nodes))[0];
}

/** Work out which zone lies in which (called after anything changed): the smallest one that holds it. */
export function reparentZones(plan: FloorPlan) {
  for (const z of zonesOf(plan)) {
    const p = enclosingZone(plan, z.nodes, z.id);
    if (p && p.id !== z.id) z.parent = p.id;
    else delete z.parent;
  }
}

export const zoneChildren = (plan: FloorPlan, id: string): FloorZone[] => zonesOf(plan).filter((z) => z.parent === id);
export function zoneDepth(plan: FloorPlan, z: FloorZone): number {
  let n = 0;
  for (let p = z.parent ? zonesOf(plan).find((q) => q.id === z.parent) : undefined; p && n < 20; p = p.parent ? zonesOf(plan).find((q) => q.id === p!.parent) : undefined) n++;
  return n;
}

/** Area of a zone in square metres without what lies inside it (the zones that are directly in it). */
export function zoneAreaM2(plan: FloorPlan, z: FloorZone): number {
  const px = plan.pxPerM > 0 ? plan.pxPerM : 50;
  const holes = zoneChildren(plan, z.id).reduce((a, c) => a + polygonArea(c.nodes), 0);
  return Math.max(0, polygonArea(z.nodes) - holes) / (px * px);
}

/** The zone at a point: the deepest one that holds it. */
export function zoneAt(plan: FloorPlan, p: Vec): FloorZone | undefined {
  return zonesOf(plan)
    .filter((z) => pointInPolygon(z.nodes, p))
    .sort((a, b) => zoneDepth(plan, b) - zoneDepth(plan, a))[0];
}

/**
 * May a pipe or cable be routed under a place of the floor? Not through a no-go area, nor through the floor heating of a zone (cable,
 * water); a film heated floor can be crossed. Inside a zone it is the zone at that place that counts (a no-go hole in a heated floor).
 */
export function floorBlockedAt(plan: FloorPlan, p: Vec): boolean {
  return floorBlockReason(plan, p) !== null;
}

/**
 * Why a place of the floor is blocked: a no-go area (nothing passes), or the floor heating of a zone (which a drain, deeper than the screed
 * the heating lies in, does pass). `null` = free.
 */
export function floorBlockReason(plan: FloorPlan, p: Vec): 'nogo' | 'heated' | null {
  const z = zoneAt(plan, p);
  if (!z || zoneKind(z.kind).crossable) return null;
  return z.kind === 'nogo' ? 'nogo' : 'heated';
}

// ---------------------------------------------------------------- ports on the edge (water zones)

export function portPosition(z: FloorZone, port: ZonePort): Vec {
  const n = z.nodes.length;
  const a = z.nodes[((port.edge % n) + n) % n];
  const b = z.nodes[(((port.edge % n) + n) % n + 1) % n];
  return { x: a.x + (b.x - a.x) * port.t, y: a.y + (b.y - a.y) * port.t };
}

/** The place on the edge of the zone nearest to a point. */
export function nearestOnZoneEdge(z: FloorZone, p: Vec): ZonePort {
  let best: { port: ZonePort; d: number } | null = null;
  z.nodes.forEach((a, i) => {
    const b = z.nodes[(i + 1) % z.nodes.length];
    const n = nearestOnWall({ x1: a.x, y1: a.y, x2: b.x, y2: b.y }, p);
    if (!best || n.dist < best.d) best = { port: { edge: i, t: Math.round(n.t * 1000) / 1000 }, d: n.dist };
  });
  return best!.port;
}

/** Where the supply and return of a new water zone come in: on the longest edge, a quarter and three quarters along it. */
export function defaultPorts(nodes: Vec[]): { in: ZonePort; out: ZonePort } {
  let edge = 0;
  let best = -1;
  nodes.forEach((a, i) => {
    const b = nodes[(i + 1) % nodes.length];
    const l = Math.hypot(b.x - a.x, b.y - a.y);
    if (l > best) (best = l), (edge = i);
  });
  return { in: { edge, t: 0.25 }, out: { edge, t: 0.75 } };
}

export function moveZonePort(z: FloorZone, which: 'in' | 'out', p: Vec) {
  if (!z.ports) return;
  z.ports[which] = nearestOnZoneEdge(z, p);
}

// ---------------------------------------------------------------- thermostat

/** The place on a wall face nearest to the zone, where its thermostat goes (nearest corner or edge point of the zone to a wall). */
function thermostatSpot(plan: FloorPlan, z: FloorZone, reach: number): Vec | null {
  let best: { p: Vec; d: number } | null = null;
  const samples: Vec[] = [];
  z.nodes.forEach((a, i) => {
    const b = z.nodes[(i + 1) % z.nodes.length];
    for (let k = 0; k < 8; k++) samples.push({ x: a.x + ((b.x - a.x) * k) / 8, y: a.y + ((b.y - a.y) * k) / 8 });
  });
  for (const s of samples) for (const w of flatWalls(plan)) {
    const n = nearestOnWall(w, s);
    if (n.dist < reach && (!best || n.dist < best.d)) best = { p: n.point, d: n.dist };
  }
  if (!best) return null;
  // a point of the zone's edge nearest the wall, then the face of the wall on the zone's side
  const sn = snapToWalls(plan, best.p, reach);
  return sn ? { x: sn.x, y: sn.y } : best.p;
}

/** The thermostat of an electric zone: an outlet on a wall near it, at 1.5 m. Made when missing. */
export function ensureThermostat(plan: FloorPlan, z: FloorZone): string | null {
  if (!zoneKind(z.kind).thermostat) return null;
  if (z.thermostat && plan.points.some((p) => p.id === z.thermostat)) return z.thermostat;
  const reach = (plan.pxPerM > 0 ? plan.pxPerM : 50) * 8;
  const spot = thermostatSpot(plan, z, reach) ?? z.nodes[0];
  const p = addFloorPoint(plan, 'combo', spot.x, spot.y);
  p.combo = { power: 1, network: 0 };
  p.watts = 5;
  p.heightMm = 1500;
  p.zone = z.id;
  p.label = `TH${zonesOf(plan).filter((q) => q.thermostat).length + 1}`;
  z.thermostat = p.id;
  return p.id;
}

// ---------------------------------------------------------------- adding and removing

/** Add a zone (corners in plan px, in order round it). Returns the zone, or what is wrong. */
export function addZone(plan: FloorPlan, kind: ZoneKind, nodes: Vec[], name?: string): FloorZone | string {
  const bad = validPolygon(nodes);
  if (bad) return bad;
  // a zone lies inside another or beside it, it does not cross its edge
  for (const z of zonesOf(plan)) {
    if (outlinesCross(nodes, z.nodes)) return `The zone crosses the edge of "${z.name}": draw it inside it or beside it.`;
  }
  const info = zoneKind(kind);
  const z: FloorZone = {
    id: floorUid('z'),
    kind,
    name: name ?? `${info.label.split(' (')[0]} ${zonesOf(plan).filter((q) => q.kind === kind).length + 1}`,
    nodes: nodes.map((p) => ({ x: Math.round(p.x * 100) / 100, y: Math.round(p.y * 100) / 100 })),
  };
  if (info.watts) z.wattsPerM2 = info.watts;
  if (info.pitch) z.pitchMm = info.pitch;
  if (info.water) z.ports = defaultPorts(z.nodes);
  (plan.zones ??= []).push(z);
  reparentZones(plan);
  ensureThermostat(plan, z);
  return z;
}

/** Remove a zone; what was inside it moves up to the zone around it. Its thermostat goes with it. */
export function removeZone(plan: FloorPlan, id: string) {
  const z = zonesOf(plan).find((q) => q.id === id);
  if (!z) return;
  if (z.thermostat) removeFloorPoint(plan, z.thermostat, true);
  plan.zones = zonesOf(plan).filter((q) => q.id !== id);
  if (!plan.zones.length) delete plan.zones;
  else reparentZones(plan);
}

/** Move a corner of a zone. Refused (false) when the zone would cross another or itself. */
export function moveZoneNode(plan: FloorPlan, id: string, index: number, p: Vec): boolean {
  const z = zonesOf(plan).find((q) => q.id === id);
  if (!z || !z.nodes[index]) return false;
  const next = z.nodes.map((n, i) => (i === index ? { x: Math.round(p.x * 100) / 100, y: Math.round(p.y * 100) / 100 } : n));
  if (validPolygon(next)) return false;
  if (zonesOf(plan).some((o) => o.id !== id && outlinesCross(next, o.nodes))) return false;
  z.nodes = next;
  reparentZones(plan);
  return true;
}

/** Move a whole zone (corners, and with it the places its ports are on); refused when it would cross another zone. */
export function moveZone(plan: FloorPlan, id: string, dx: number, dy: number): boolean {
  const z = zonesOf(plan).find((q) => q.id === id);
  if (!z) return false;
  const next = z.nodes.map((n) => ({ x: n.x + dx, y: n.y + dy }));
  if (zonesOf(plan).some((o) => o.id !== id && o.parent !== id && z.parent !== o.id && outlinesCross(next, o.nodes))) return false;
  z.nodes = next;
  return true;
}

export function insertZoneNode(plan: FloorPlan, id: string, edge: number, p: Vec) {
  const z = zonesOf(plan).find((q) => q.id === id);
  if (!z) return;
  z.nodes.splice(edge + 1, 0, { x: Math.round(p.x * 100) / 100, y: Math.round(p.y * 100) / 100 });
  // ports on later edges keep their place along the edge they are on
  if (z.ports) for (const k of ['in', 'out'] as const) if (z.ports[k].edge > edge) z.ports[k].edge++;
}

export function removeZoneNode(plan: FloorPlan, id: string, index: number): boolean {
  const z = zonesOf(plan).find((q) => q.id === id);
  if (!z || z.nodes.length <= 3) return false;
  const next = z.nodes.filter((_, i) => i !== index);
  if (validPolygon(next) || zonesOf(plan).some((q) => q.id !== id && outlinesCross(next, q.nodes))) return false;
  z.nodes = next;
  if (z.ports) for (const k of ['in', 'out'] as const) z.ports[k] = nearestOnZoneEdge(z, portPosition({ ...z, nodes: z.nodes }, { edge: Math.min(z.ports[k].edge, z.nodes.length - 1), t: z.ports[k].t }));
  reparentZones(plan);
  return true;
}

// ---------------------------------------------------------------- floor heating connections as pipe ends

/**
 * Every water zone has two connections (supply and return) on its edge. They are nodes of the plumbing of the plan (kind port) so that
 * pipes can end there; this keeps them one per port, on the zone's port, and removes those of zones that are gone (with their pipes).
 * Returns true when something changed.
 */
export function syncZonePorts(plan: FloorPlan): boolean {
  const water = zonesOf(plan).filter((z) => z.kind === 'heat-water' && z.ports);
  if (!water.length && !plan.plumbing?.nodes.some((n) => n.kind === 'port')) return false;
  const pl = plumbingOf(plan);
  let changed = false;
  const keep = new Set<string>();
  for (const z of water) {
    for (const which of ['in', 'out'] as const) {
      const at = portPosition(z, z.ports![which]);
      let n = pl.nodes.find((q) => q.kind === 'port' && q.zone === z.id && q.port === which);
      if (!n) {
        n = { id: plumbUid('n'), kind: 'port', service: 'heat', x: at.x, y: at.y, zone: z.id, port: which, label: `${z.name} ${which === 'in' ? 'supply' : 'return'}` };
        pl.nodes.push(n);
        changed = true;
      } else if (Math.hypot(n.x - at.x, n.y - at.y) > 0.01) {
        n.x = at.x;
        n.y = at.y;
        changed = true;
      }
      keep.add(n.id);
    }
  }
  for (const n of pl.nodes.filter((q) => q.kind === 'port' && !keep.has(q.id))) {
    for (const p of pl.pipes.filter((q) => ('node' in q.a && q.a.node === n.id) || ('node' in q.b && q.b.node === n.id))) removePipe(plan, p.id);
    pl.nodes = pl.nodes.filter((q) => q.id !== n.id);
    changed = true;
  }
  return changed;
}

// ---------------------------------------------------------------- what is laid in the floor of a zone

type LayoutProject = Pick<Project, 'floorPlans' | 'furnitureDefs'>;
export interface FilmRoll {
  /** Corners of the strip on the plan (px), the connection side first. */
  corners: Vec[];
  lengthMm: number;
  widthMm: number;
}
export interface ZoneLayout {
  kind: 'loop' | 'rolls' | 'none';
  /** Pipe or cable: one closed loop opened at the connection (it starts and ends side by side), without crossing itself. */
  path: Vec[];
  /** From the connections of the zone (the ports, the thermostat) to the two ends of the loop. */
  connectors: Vec[][];
  rolls: FilmRoll[];
  /** Pipe or cable, or film, in metres of length / of film length. */
  lengthM: number;
  /** A connector crosses the loop (the ports are far apart): move them next to each other. */
  crossing: boolean;
}
const NONE_LAYOUT: ZoneLayout = { kind: 'none', path: [], connectors: [], rolls: [], lengthM: 0, crossing: false };

export const DEFAULT_PITCH: Record<string, number> = { 'heat-water': 150, 'heat-wire': 100 };
export const DEFAULT_FILM_WIDTH = 500;
export const DEFAULT_FILM_CUT = 300;

const distToEdges = (poly: Vec[], p: Vec): number => {
  let best = Infinity;
  for (let i = 0; i < poly.length; i++) {
    const a = poly[i];
    const b = poly[(i + 1) % poly.length];
    const dx = b.x - a.x;
    const dy = b.y - a.y;
    const l2 = dx * dx + dy * dy;
    const t = l2 < 1e-9 ? 0 : Math.max(0, Math.min(1, ((p.x - a.x) * dx + (p.y - a.y) * dy) / l2));
    best = Math.min(best, Math.hypot(p.x - (a.x + t * dx), p.y - (a.y + t * dy)));
  }
  return best;
};

/**
 * Where nothing is laid in the floor of a zone: the zones inside it (no-go areas, a film patch in a pipe heated floor), the stairs and
 * stairwells, and what is built in (kitchen units, a bath, a shower: pieces of furniture that are `fixed`).
 */
export function keepOutsOf(plan: FloorPlan, z: FloorZone, project?: Pick<Project, 'floorPlans' | 'furnitureDefs'>): Vec[][] {
  const out: Vec[][] = zonesOf(plan).filter((q) => q.parent === z.id).map((q) => q.nodes);
  const px = (pts: { x: number; z: number }[]): Vec[] => pts.map((q) => ({ x: mmToPx(plan, q.x), y: mmToPx(plan, q.z) }));
  for (const s of plan.stairs ?? []) out.push(px(openingOutline(plan, s)));
  if (project) for (const o of slabOpenings(project.floorPlans, plan)) if (o.through === 'floor') out.push(px(o.outline));
  for (const o of plan.objects ?? []) {
    const d = furnitureDef(project ?? {}, o.def);
    if (!d || !(o.fixed ?? d.fixed) || (d.mount && d.mount !== 'floor')) continue;
    const r = resolveFurniture(d, o.params);
    out.push(objectFootprint(plan, o, r).corners);
  }
  // only what touches the zone matters
  return out.filter((poly) => poly.length >= 3 && (poly.some((q) => pointInPolygon(z.nodes, q)) || z.nodes.some((q) => pointInPolygon(poly, q))));
}

const crossesSeg = (a: Vec, b: Vec, c: Vec, d: Vec): boolean => {
  const o = (p: Vec, q: Vec, r: Vec) => (q.x - p.x) * (r.y - p.y) - (q.y - p.y) * (r.x - p.x);
  const d1 = o(a, b, c);
  const d2 = o(a, b, d);
  const d3 = o(c, d, a);
  const d4 = o(c, d, b);
  return d1 * d2 < -1e-9 && d3 * d4 < -1e-9;
};

/**
 * A pipe or cable laid through the heated part of a zone as one closed loop without crossings (the classic way round a spanning tree of
 * the free places of the floor, two pitches apart), opened at the place nearest to the connection so that the way in and the way out run
 * side by side. The zones inside the zone (no-go areas, patches) are kept free. Straight runs are easier to lay than bends: several trees
 * are tried (long rows or long columns joined along one side, and a winding one) and the loop with the fewest bends wins.
 */
function loopLayout(plan: FloorPlan, z: FloorZone, anchor: Vec, anchor2: Vec, project?: LayoutProject): ZoneLayout {
  const pitchMm = z.pitchMm ?? DEFAULT_PITCH[z.kind] ?? 150;
  const p = (plan.pxPerM * pitchMm) / 1000;
  if (!(p > 1)) return NONE_LAYOUT;
  const holes = keepOutsOf(plan, z, project);
  const xs = z.nodes.map((q) => q.x);
  const ys = z.nodes.map((q) => q.y);
  const x0 = Math.min(...xs);
  const y0 = Math.min(...ys);
  const NX = Math.ceil((Math.max(...xs) - x0) / p) + 1;
  const NY = Math.ceil((Math.max(...ys) - y0) / p) + 1;
  if (NX * NY > 90000) return NONE_LAYOUT;
  const centre = (i: number, j: number): Vec => ({ x: x0 + (i + 0.5) * p, y: y0 + (j + 0.5) * p });
  const freeCache = new Map<number, boolean>();
  const free = (i: number, j: number): boolean => {
    if (i < 0 || j < 0 || i >= NX || j >= NY) return false;
    const k = j * NX + i;
    let v = freeCache.get(k);
    if (v === undefined) {
      const c = centre(i, j);
      v = pointInPolygon(z.nodes, c) && distToEdges(z.nodes, c) >= p * 0.5 && !holes.some((h) => pointInPolygon(h, c) || distToEdges(h, c) < p * 0.5);
      freeCache.set(k, v);
    }
    return v;
  };
  const CX = Math.ceil(NX / 2);
  const CY = Math.ceil(NY / 2);
  const coarse = (I: number, J: number) => I >= 0 && J >= 0 && I < CX && J < CY && free(2 * I, 2 * J) && free(2 * I + 1, 2 * J) && free(2 * I, 2 * J + 1) && free(2 * I + 1, 2 * J + 1);
  // the free coarse cell nearest to the connection is the root of the tree
  let root: [number, number] | null = null;
  let bestD = Infinity;
  for (let J = 0; J < CY; J++) for (let I = 0; I < CX; I++) {
    if (!coarse(I, J)) continue;
    const c = centre(2 * I + 1, 2 * J + 1);
    const d = Math.hypot(c.x - anchor.x, c.y - anchor.y);
    if (d < bestD) (bestD = d, (root = [I, J]));
  }
  if (!root) return NONE_LAYOUT;
  const ck = (I: number, J: number) => J * CX + I;
  // the cells that are joined to the root
  const cells: [number, number][] = [];
  const inComp = new Set<number>([ck(root[0], root[1])]);
  for (const q: [number, number][] = [root]; q.length; ) {
    const [I, J] = q.pop()!;
    cells.push([I, J]);
    for (const [dI, dJ] of [[0, -1], [-1, 0], [0, 1], [1, 0]] as const) {
      if (coarse(I + dI, J + dJ) && !inComp.has(ck(I + dI, J + dJ))) (inComp.add(ck(I + dI, J + dJ)), q.push([I + dI, J + dJ]));
    }
  }
  type Edge = [number, number, number, number];
  const horizontal: Edge[] = [];
  const vertical: Edge[] = [];
  for (const [I, J] of cells) {
    if (inComp.has(ck(I + 1, J)) && coarse(I + 1, J)) horizontal.push([I, J, I + 1, J]);
    if (inComp.has(ck(I, J + 1)) && coarse(I, J + 1)) vertical.push([I, J, I, J + 1]);
  }
  // a tree of long rows (or columns) joined along one side: Kruskal with the joining edges of that side first
  const comb = (rows: boolean, last: boolean): Edge[] => {
    const parent = new Map<number, number>(cells.map(([I, J]) => [ck(I, J), ck(I, J)]));
    const find = (x: number): number => {
      let r = x;
      while (parent.get(r) !== r) r = parent.get(r)!;
      while (parent.get(x) !== r) {
        const n = parent.get(x)!;
        parent.set(x, r);
        x = n;
      }
      return r;
    };
    const along = rows ? horizontal : vertical;
    const across = [...(rows ? vertical : horizontal)].sort((a, b) => (rows ? (last ? b[0] - a[0] : a[0] - b[0]) : last ? b[1] - a[1] : a[1] - b[1]));
    const out: Edge[] = [];
    for (const e of [...along, ...across]) {
      const a = find(ck(e[0], e[1]));
      const b = find(ck(e[2], e[3]));
      if (a === b) continue;
      parent.set(a, b);
      out.push(e);
    }
    return out;
  };
  // a winding tree (depth first): the old way, kept as a candidate
  const winding = (): Edge[] => {
    const seen = new Set<number>([ck(root![0], root![1])]);
    const stack: [number, number, number, number][] = [[root![0], root![1], -1, -1]];
    const out: Edge[] = [];
    while (stack.length) {
      const [I, J, pI, pJ] = stack.pop()!;
      if (pI >= 0) out.push([pI, pJ, I, J]);
      for (const [dI, dJ] of [[0, -1], [-1, 0], [0, 1], [1, 0]] as const) {
        const a = I + dI;
        const b = J + dJ;
        if (!coarse(a, b) || seen.has(ck(a, b))) continue;
        seen.add(ck(a, b));
        stack.push([a, b, I, J]);
      }
    }
    return out;
  };

  const key = (i: number, j: number) => j * NX + i;
  const at = (id: number): Vec => centre(id % NX, Math.floor(id / NX));
  const build = (tree: Edge[]): { path: Vec[]; order: number } | null => {
    const adj = new Map<number, Set<number>>();
    const link = (a: number, b: number) => {
      (adj.get(a) ?? adj.set(a, new Set()).get(a)!).add(b);
      (adj.get(b) ?? adj.set(b, new Set()).get(b)!).add(a);
    };
    const unlink = (a: number, b: number) => {
      adj.get(a)?.delete(b);
      adj.get(b)?.delete(a);
    };
    for (const [I, J] of cells) {
      const a = key(2 * I, 2 * J);
      const b = key(2 * I + 1, 2 * J);
      const c = key(2 * I + 1, 2 * J + 1);
      const d = key(2 * I, 2 * J + 1);
      link(a, b);
      link(b, c);
      link(c, d);
      link(d, a);
    }
    // two cells of the tree are joined by moving the loop across the side they share
    for (const [I1, J1, I2, J2] of tree) {
      if (J1 === J2) {
        const lo = Math.min(I1, I2);
        unlink(key(2 * lo + 1, 2 * J1), key(2 * lo + 1, 2 * J1 + 1));
        unlink(key(2 * lo + 2, 2 * J1), key(2 * lo + 2, 2 * J1 + 1));
        link(key(2 * lo + 1, 2 * J1), key(2 * lo + 2, 2 * J1));
        link(key(2 * lo + 1, 2 * J1 + 1), key(2 * lo + 2, 2 * J1 + 1));
      } else {
        const lo = Math.min(J1, J2);
        unlink(key(2 * I1, 2 * lo + 1), key(2 * I1 + 1, 2 * lo + 1));
        unlink(key(2 * I1, 2 * lo + 2), key(2 * I1 + 1, 2 * lo + 2));
        link(key(2 * I1, 2 * lo + 1), key(2 * I1, 2 * lo + 2));
        link(key(2 * I1 + 1, 2 * lo + 1), key(2 * I1 + 1, 2 * lo + 2));
      }
    }
    const ids = [...adj.keys()];
    // open it at the cell nearest to the connection: start there, end on its other neighbour
    const startId = ids.reduce((best, id) => (Math.hypot(at(id).x - anchor.x, at(id).y - anchor.y) < Math.hypot(at(best).x - anchor.x, at(best).y - anchor.y) ? id : best), ids[0]);
    const nb = [...(adj.get(startId) ?? [])];
    if (nb.length !== 2) return null;
    const first = Math.hypot(at(nb[0]).x - anchor2.x, at(nb[0]).y - anchor2.y) <= Math.hypot(at(nb[1]).x - anchor2.x, at(nb[1]).y - anchor2.y) ? nb[1] : nb[0];
    const order: number[] = [startId];
    let prev = startId;
    let cur = first;
    while (cur !== startId && order.length <= ids.length) {
      order.push(cur);
      const next = [...(adj.get(cur) ?? [])].find((n) => n !== prev);
      if (next === undefined) break;
      prev = cur;
      cur = next;
    }
    if (order.length !== ids.length) return null;
    // straight runs are one piece
    const path: Vec[] = [];
    for (const id of order) {
      const q = at(id);
      const a = path[path.length - 2];
      const b = path[path.length - 1];
      if (a && b && Math.abs((b.x - a.x) * (q.y - b.y) - (b.y - a.y) * (q.x - b.x)) < 1e-6) path[path.length - 1] = q;
      else path.push(q);
    }
    return { path, order: order.length };
  };
  // the fewest bends wins; then the loop that starts nearest to the connection
  let best: Vec[] | null = null;
  for (const tree of [comb(true, false), comb(true, true), comb(false, false), comb(false, true), winding()]) {
    const r = build(tree);
    if (r && (!best || r.path.length < best.length)) best = r.path;
  }
  if (!best) return NONE_LAYOUT;
  const path = best;
  let len = 0;
  for (let i = 1; i < path.length; i++) len += Math.hypot(path[i].x - path[i - 1].x, path[i].y - path[i - 1].y);
  const connectors = [[anchor, path[0]], [anchor2, path[path.length - 1]]];
  let crossing = false;
  for (const [ca, cb] of connectors) for (let i = 1; i < path.length && !crossing; i++) if (crossesSeg(ca, cb, path[i - 1], path[i])) crossing = true;
  return { kind: 'loop', path, connectors, rolls: [], lengthM: plan.pxPerM > 0 ? len / plan.pxPerM : 0, crossing };
}

/**
 * Film heating: strips of the roll width unrolled from the side of the zone where the electrical connection is, each cut to a
 * multiple of the cut length (film is cut only at marked lines), as long as it fits in the zone without touching what is inside it.
 */
function rollLayout(plan: FloorPlan, z: FloorZone, project?: LayoutProject): ZoneLayout {
  if (plan.pxPerM <= 0) return NONE_LAYOUT;
  const mm = (v: number) => (plan.pxPerM * v) / 1000;
  const W = mm(z.filmWidthMm ?? DEFAULT_FILM_WIDTH);
  const cut = mm(z.filmCutMm ?? DEFAULT_FILM_CUT);
  if (!(W > 2) || !(cut > 2)) return NONE_LAYOUT;
  const n = z.nodes.length;
  const edge = ((z.filmEdge ?? connectionEdge(plan, z)) % n + n) % n;
  const a = z.nodes[edge];
  const b = z.nodes[(edge + 1) % n];
  const el = Math.hypot(b.x - a.x, b.y - a.y) || 1;
  const u = { x: (b.x - a.x) / el, y: (b.y - a.y) / el };
  let v = { x: -u.y, y: u.x };
  const c = z.nodes.reduce((m, q) => ({ x: m.x + q.x / n, y: m.y + q.y / n }), { x: 0, y: 0 });
  if ((c.x - a.x) * v.x + (c.y - a.y) * v.y < 0) v = { x: -v.x, y: -v.y };
  const proj = (q: Vec) => ({ u: (q.x - a.x) * u.x + (q.y - a.y) * u.y, v: (q.x - a.x) * v.x + (q.y - a.y) * v.y });
  const pu = z.nodes.map((q) => proj(q).u);
  const pv = z.nodes.map((q) => proj(q).v);
  const uMin = Math.min(...pu);
  const uMax = Math.max(...pu);
  const vMin = Math.min(...pv);
  const vMax = Math.max(...pv);
  const holes = keepOutsOf(plan, z, project);
  const world = (uu: number, vv: number): Vec => ({ x: a.x + u.x * uu + v.x * vv, y: a.y + u.y * uu + v.y * vv });
  const ok = (uu: number, vv: number) => {
    const q = world(uu, vv);
    return pointInPolygon(z.nodes, q) && !holes.some((h) => pointInPolygon(h, q));
  };
  const step = Math.max(1, mm(20));
  const rolls: FilmRoll[] = [];
  for (let u0 = uMin; u0 + W <= uMax + 1e-6; u0 += W) {
    let runStart: number | null = null;
    const close = (end: number) => {
      if (runStart === null) return;
      const length = Math.floor((end - runStart + 1e-6) / cut) * cut;
      if (length >= cut) rolls.push({ corners: [world(u0, runStart), world(u0 + W, runStart), world(u0 + W, runStart + length), world(u0, runStart + length)], lengthMm: Math.round((length / plan.pxPerM) * 1000), widthMm: Math.round((W / plan.pxPerM) * 1000) });
      runStart = null;
    };
    for (let vv = vMin; vv <= vMax + step; vv += step) {
      // the strip fits here when both its sides and its middle are inside (and clear of what is inside the zone)
      const fits = ok(u0 + 1, vv) && ok(u0 + W / 2, vv) && ok(u0 + W - 1, vv);
      if (fits && runStart === null) runStart = vv;
      else if (!fits) close(vv - step);
    }
    close(vMax);
  }
  const total = rolls.reduce((s, r) => s + r.lengthMm, 0) / 1000;
  return { kind: 'rolls', path: [], connectors: [], rolls, lengthM: total, crossing: false };
}

/** The edge of a zone nearest to its thermostat (where the film is connected); the first edge when it has none. */
export function connectionEdge(plan: FloorPlan, z: FloorZone): number {
  const th = z.thermostat ? plan.points.find((q) => q.id === z.thermostat) : undefined;
  if (!th) return 0;
  let best = 0;
  let bestD = Infinity;
  z.nodes.forEach((a, i) => {
    const b = z.nodes[(i + 1) % z.nodes.length];
    const d = distToEdges([a, b, a], th);
    if (d < bestD) (bestD = d, (best = i));
  });
  return best;
}

/** What is laid in the floor of a heated zone: the loop of pipe or cable, or the strips of film. Nothing for a no-go area. */
export function zoneLayout(plan: FloorPlan, z: FloorZone, project?: LayoutProject): ZoneLayout {
  if (plan.pxPerM <= 0 || !zoneKind(z.kind).heated) return NONE_LAYOUT;
  if (z.kind === 'heat-film') return rollLayout(plan, z, project);
  let a: Vec;
  let b: Vec;
  if (z.kind === 'heat-water' && z.ports) {
    a = portPosition(z, z.ports.in);
    b = portPosition(z, z.ports.out);
  } else {
    const th = z.thermostat ? plan.points.find((q) => q.id === z.thermostat) : undefined;
    a = th ? { x: th.x, y: th.y } : z.nodes[0];
    b = a;
  }
  const l = loopLayout(plan, z, a, b, project);
  // the length is the loop and the way in and out
  const conn = l.connectors.reduce((s, c) => s + (c.length > 1 ? Math.hypot(c[1].x - c[0].x, c[1].y - c[0].y) : 0), 0);
  let len = 0;
  for (let i = 1; i < l.path.length; i++) len += Math.hypot(l.path[i].x - l.path[i - 1].x, l.path[i].y - l.path[i - 1].y);
  return { ...l, lengthM: plan.pxPerM > 0 ? (len + conn) / plan.pxPerM : 0 };
}

/** Length of the heating pipe or cable (the loop and its way in and out), or of the film strips, in metres. */
export const zoneLoopMetres = (plan: FloorPlan, z: FloorZone, project?: LayoutProject): number => zoneLayout(plan, z, project).lengthM;
