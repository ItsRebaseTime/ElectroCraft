// Zones on the floor of a plan: floor heating (electric cable, electric film, water pipes) and no-go areas. A zone is a polygon; a zone
// can lie inside another (a no-go area in a heated floor, a film patch in a floor with pipes), and what is inside is taken out of the
// heated area of the zone around it. Electric zones have a thermostat on a wall near them; water zones have a supply and a return
// connection that can sit anywhere along their edge.
import { addFloorPoint, floorUid, removeFloorPoint } from './floor';
import { snapToWalls } from './dimensions';
import { flatWalls, pointInPolygon } from './walls';
import { nearestOnWall } from './wallGeom';
import { plumbingOf, plumbUid, removePipe } from './plumbing';
import type { FloorPlan, FloorZone, ZonePort, Vec } from './types';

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
  const z = zoneAt(plan, p);
  return !!z && !zoneKind(z.kind).crossable;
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
  if (validPolygon(next)) return false;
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

// ---------------------------------------------------------------- the heating loop inside a zone

/**
 * A heating loop through the heated part of a zone: lines `pitchMm` apart, one way and back, with the zones inside left out (holes).
 * A drawing aid and the basis for the length of heating pipe or cable; returns the points in order.
 */
export function zoneLoop(plan: FloorPlan, z: FloorZone, marginMm = 100): Vec[] {
  if (!zoneKind(z.kind).heated || z.kind === 'heat-film' || plan.pxPerM <= 0) return [];
  const pitch = Math.max(5, (plan.pxPerM * (z.pitchMm ?? 150)) / 1000);
  const margin = (plan.pxPerM * marginMm) / 1000;
  const holes = zonesOf(plan).filter((q) => q.parent === z.id).map((q) => q.nodes);
  const ys = z.nodes.map((p) => p.y);
  const spans = (poly: Vec[], y: number): [number, number][] => {
    const xs: number[] = [];
    for (let i = 0; i < poly.length; i++) {
      const a = poly[i];
      const b = poly[(i + 1) % poly.length];
      if ((a.y <= y && b.y > y) || (b.y <= y && a.y > y)) xs.push(a.x + ((y - a.y) / (b.y - a.y)) * (b.x - a.x));
    }
    xs.sort((p, q) => p - q);
    const out: [number, number][] = [];
    for (let i = 0; i + 1 < xs.length; i += 2) out.push([xs[i], xs[i + 1]]);
    return out;
  };
  const pts: Vec[] = [];
  let line = 0;
  for (let y = Math.min(...ys) + margin; y <= Math.max(...ys) - margin; y += pitch) {
    let iv = spans(z.nodes, y).map(([a, b]) => [a + margin, b - margin] as [number, number]).filter(([a, b]) => b > a);
    for (const h of holes) {
      for (const [ha, hb] of spans(h, y)) iv = iv.flatMap(([a, b]) => (hb <= a || ha >= b ? [[a, b] as [number, number]] : [[a, Math.min(b, ha - margin)], [Math.max(a, hb + margin), b]].filter(([p, q]) => q > p) as [number, number][]));
    }
    iv.sort((p, q) => p[0] - q[0]);
    if (line % 2) iv.reverse();
    for (const [a, b] of iv) {
      const [s, e] = line % 2 ? [b, a] : [a, b];
      pts.push({ x: s, y }, { x: e, y });
    }
    line++;
  }
  return pts;
}

/** Length of the heating pipe or cable of a zone in metres (the loop). */
export function zoneLoopMetres(plan: FloorPlan, z: FloorZone): number {
  const l = zoneLoop(plan, z);
  // the straight runs (pairs of points) plus a turn of one pitch between them
  let n = 0;
  for (let i = 0; i + 1 < l.length; i += 2) n += Math.hypot(l[i + 1].x - l[i].x, l[i + 1].y - l[i].y);
  n += Math.max(0, l.length / 2 - 1) * ((plan.pxPerM * (z.pitchMm ?? 150)) / 1000);
  return plan.pxPerM > 0 ? n / plan.pxPerM : 0;
}
