// Stage 5: route everything that is only linked, inside the building. The stages follow what can least bend to what can most: the drains
// first (they only fall), then the water pipes, then the cables from the thickest to the thinnest. What is routed already stays
// (and is in the way of the next ones), like in a PCB router; "unroute" takes a route back to a link.
import { circuitEntry, circuitPoints, circuitTopology, markerPort, floorKind } from '../floor';
import { markerBottomMm, markerTopMm, pointHeightMm, type Vec3 } from '../route3d';
import { endPosition, fixtureHeight, isAir } from '../plumbing';
import { endHeight, RUN_HEIGHT } from '../plumbRoute3d';
import { wallNormalAt, wallPointAt } from '../wallGeom';
import { ceilingHeight, flatWalls, mmToPx, pxToMm } from '../walls';
import { buildLattice, ceilingTerminal, decode, floorTerminal, GRID, nodePos, wallTerminal, type Lattice } from './lattice';
import { fixtureEnd } from '../plumbEnds';
import { wasteFlow } from './flow';
import { findPath, type SearchOptions } from './search';
import type { FloorCircuit, FloorMedium, FloorPlan, FloorPoint, PlumbEnd, PlumbPipe, PlumbService, Project, RouteSeg, Vec } from '../types';

export type RouteType = PlumbService | FloorMedium;
export const ROUTE_TYPE_LABEL: Record<string, string> = { waste: 'Waste pipes', heat: 'Heating pipes', 'air-fresh': 'Fresh air ducts', 'air-supply': 'Supply air ducts', 'air-extract': 'Extract air ducts', 'air-exhaust': 'Exhaust air ducts', cold: 'Cold water pipes', hot: 'Hot water pipes', power: 'Power cables', lighting: 'Lighting cables', network: 'Network cables', coax: 'TV cables', fiber: 'Fibre cables', phone: 'Telephone cables', audio: 'Speaker cables', other: 'Other cables' };
const WATER: RouteType[] = ['cold', 'hot'];
const AIR: RouteType[] = ['air-fresh', 'air-supply', 'air-extract', 'air-exhaust'];

const PIPE_OPT: SearchOptions = { gravity: false, diag: false, noCeiling: true, bend90: 120, bend45: 60, mulF: 1, mulW: 1, mulC: 1 };
const WASTE_OPT: SearchOptions = { gravity: true, underZones: true, diag: true, noCeiling: true, bend90: 700, bend45: 50, mulF: 1, mulW: 1.05, mulC: 1 };
const HEAT_OPT: SearchOptions = { gravity: false, diag: false, noCeiling: true, bend90: 400, bend45: 200, mulF: 0.7, mulW: 1.8, mulC: 1 };
// ducts are big: they lie in the ceiling void, never in a wall or under the floor unless there is no other way
const DUCT_OPT: SearchOptions = { gravity: false, diag: false, noCeiling: false, bend90: 200, bend45: 100, mulF: 8, mulW: 4, mulC: 0.5 };
const CABLE_OPT: SearchOptions = { gravity: false, diag: false, noCeiling: false, bend90: 100, bend45: 50, mulF: 1.4, mulW: 1, mulC: 1 };

/** Where in the thickness of a wall each kind runs (mm from the middle), so routes of different kinds do not lie on each other. */
const LANE: Record<string, number> = { 'air-fresh': 0, 'air-supply': 0, 'air-extract': 0, 'air-exhaust': 0, heat: 0, waste: 0, cold: -30, hot: 30, power: -20, lighting: 20, network: -40, coax: 40, fiber: 0, phone: 10, audio: -10, other: 0 };

/** How thick a cable is, for the order of routing (conductors x cross section). */
export function cableSize(c: Pick<FloorCircuit, 'cable' | 'medium'>): number {
  const m = /^(?:(\d+)\s*x\s*)?(\d+(?:\.\d+)?)\s*mm/.exec(c.cable);
  if (m) return (m[1] ? Number(m[1]) : 1) * Number(m[2]);
  return c.medium === 'coax' ? 0.6 : c.medium === 'network' ? 0.3 : c.medium === 'fiber' ? 0.1 : 0.5;
}

/** The outside size of a pipe or duct in mm (the greater side of a rectangular duct). */
export const pipeSize = (p: Pick<PlumbPipe, 'dn' | 'ductH' | 'service'>): number => (isAir(p.service) && p.ductH ? Math.max(p.dn, p.ductH) : p.dn);
/** The thinnest wall a pipe of that size can lie in without showing on either face. */
export const wallNeeded = (size: number): number => size + 10;

// ---------------------------------------------------------------- terminals

const tol = (plan: FloorPlan) => mmToPx(plan, 260);

function pointTerminal(L: Lattice, plan: FloorPlan, p: FloorPoint): number {
  const kind = floorKind(p.kind);
  if (kind.height === 'ceiling' && p.heightMm === undefined) return ceilingTerminal(L, p);
  // an outlet on the ceiling (the supply of a projector or a ceiling unit)
  if (pointHeightMm(plan, p) >= ceilingHeight(plan) - 50) return ceilingTerminal(L, p);
  return wallTerminal(L, p, pointHeightMm(plan, p), tol(plan)) ?? floorTerminal(L, p);
}

function endTerminal(L: Lattice, plan: FloorPlan, e: PlumbEnd, service: PlumbService): number {
  const pl = plan.plumbing!;
  if ('fixture' in e) {
    const f = pl.fixtures.find((x) => x.id === e.fixture)!;
    const pos = endPosition(plan, e, service)!;
    // a duct ends in the ceiling (a diffuser, the spigot of a unit) unless its connection is on a wall
    if (isAir(service) && fixtureHeight(f) >= 2300) return ceilingTerminal(L, { x: f.x, y: f.y });
    // the end of the pipe is where the fitting comes out of the wall: a hot end left of the device, a cold end right of it (150 mm apart)
    const shift = fixtureEnd(f, service)?.dxMm ?? 0;
    return wallTerminal(L, { x: f.x, y: f.y }, Math.max(fixtureHeight(f), service === 'waste' ? RUN_HEIGHT.waste : 0), tol(plan), shift) ?? floorTerminal(L, pos);
  }
  if ('node' in e) {
    const n = pl.nodes.find((x) => x.id === e.node)!;
    // the junctions and the exit of a drain are all on the floor layer, the lowest level: from every fixture the waste can only fall or stay level
    if (n.kind === 'exit' || n.kind === 'port' || service === 'waste') return floorTerminal(L, n);
    if (isAir(service)) return ceilingTerminal(L, n);
    return wallTerminal(L, n, n.heightMm ?? RUN_HEIGHT[service], tol(plan)) ?? floorTerminal(L, n);
  }
  const pos = endPosition(plan, e, service)!;
  const m = pl.markers.find((x) => x.id === e.marker)!;
  return wallTerminal(L, { x: m.x, y: m.y }, endHeight(plan, e, service), tol(plan)) ?? floorTerminal(L, pos);
}

function panelTerminal(L: Lattice, project: Project, plan: FloorPlan, c: FloorCircuit): number | null {
  const m = plan.panels.find((q) => q.id === c.panel);
  if (!m) return null;
  const entry = circuitEntry(plan, c);
  const h = entry === 'top' ? markerTopMm(plan, project, m.id) : markerBottomMm(plan, m.id);
  return wallTerminal(L, markerPort(plan, m, entry), h, tol(plan)) ?? floorTerminal(L, m);
}

// ---------------------------------------------------------------- paths and segments

function pathToSegs(L: Lattice, path: number[]): RouteSeg[] {
  const segs: RouteSeg[] = [];
  const px = (mm: number) => Math.round(mmToPx(L.plan, mm) * 100) / 100;
  for (const id of path) {
    const d = decode(L, id);
    if (d.layer === 'w') {
      const last = segs[segs.length - 1];
      const pt: [number, number] = [px(Math.min(d.col * GRID, d.g.len)), d.g.base + d.row * GRID];
      if (last && last.k === 'w' && last.wall === d.g.wall.id) last.p.push(pt);
      else segs.push({ k: 'w', wall: d.g.wall.id, p: [pt] });
    } else {
      const pt: [number, number] = [px(d.ix * GRID), px(d.iy * GRID)];
      const last = segs[segs.length - 1];
      if (last && last.k === d.layer) last.p.push(pt);
      else segs.push({ k: d.layer, p: [pt] });
    }
  }
  // straight stretches are one piece
  for (const s of segs) {
    const out: [number, number][] = [];
    for (const q of s.p) {
      const a = out[out.length - 2];
      const b = out[out.length - 1];
      if (b && b[0] === q[0] && b[1] === q[1]) continue;
      if (a && b && (b[0] - a[0]) * (q[1] - b[1]) - (b[1] - a[1]) * (q[0] - b[0]) === 0 && Math.sign(b[0] - a[0]) === Math.sign(q[0] - b[0]) && Math.sign(b[1] - a[1]) === Math.sign(q[1] - b[1])) out[out.length - 1] = q;
      else out.push(q);
    }
    s.p = out;
  }
  return segs;
}

const reverseSegs = (segs: RouteSeg[]): RouteSeg[] => [...segs].reverse().map((s) => ({ ...s, p: [...s.p].reverse() }));

/** The route on the plan (px): where it is seen from above. */
export function segsOnPlan(flat: Map<string, import('../types').FloorWall>, segs: RouteSeg[]): Vec[] {
  const out: Vec[] = [];
  for (const s of segs) {
    for (const q of s.p) {
      let v: Vec;
      if (s.k === 'w') {
        const w = flat.get(s.wall!);
        if (!w) continue;
        const len = Math.hypot(w.x2 - w.x1, w.y2 - w.y1) || 1;
        v = wallPointAt(w, Math.min(1, q[0] / len));
      } else v = { x: q[0], y: q[1] };
      const last = out[out.length - 1];
      if (!last || Math.hypot(last.x - v.x, last.y - v.y) > 0.4) out.push(v);
    }
  }
  return out;
}

/** The route between its two ends, with a right-angled corner where an end is not in line with the route (a stub of a pipe is drawn square, not slanted across the room). */
function withElbows(start: Vec, route: Vec[], end: Vec): Vec[] {
  const out = [start, ...route, end];
  const square = (a: Vec, b: Vec): Vec[] => (Math.abs(a.x - b.x) > 1 && Math.abs(a.y - b.y) > 1 ? [{ x: b.x, y: a.y }] : []);
  if (route.length) {
    const tail = square(route[route.length - 1], end);
    out.splice(out.length - 1, 0, ...tail);
    out.splice(1, 0, ...square(start, route[0]));
  }
  return out;
}

/** The corners of a polyline (collinear points dropped). */
function corners(pts: Vec[]): Vec[] {
  const out: Vec[] = [];
  for (const p of pts) {
    const a = out[out.length - 2];
    const b = out[out.length - 1];
    if (a && b && Math.abs((b.x - a.x) * (p.y - b.y) - (b.y - a.y) * (p.x - b.x)) < 0.01 * Math.hypot(b.x - a.x, b.y - a.y) * Math.hypot(p.x - b.x, p.y - b.y)) out[out.length - 1] = p;
    else out.push(p);
  }
  return out;
}

/** The route in 3D (mm, x, height, z): wall pieces lie inside the wall (a lane across its thickness), floor pieces under the floor, ceiling pieces above the ceiling. */
export function segsTo3D(plan: FloorPlan, flat: Map<string, import('../types').FloorWall>, segs: RouteSeg[], type: string, size = 0): Vec3[] {
  const out: Vec3[] = [];
  const ceil = Math.max(1, ...[...flat.values()].map((w) => (w.baseMm ?? 0) + w.heightMm));
  const add = (x: number, y: number, z: number) => {
    const l = out[out.length - 1];
    if (!l || Math.hypot(l.x - x, l.y - y, l.z - z) > 0.5) out.push({ x, y, z });
  };
  // a pipe lies wholly inside what it runs in: its centre is a radius (and a little more) under the floor or above the ceiling, and in a wall its lane is limited so that it does not touch the faces
  const depth = Math.max(40, size / 2 + 10);
  for (const s of segs) {
    for (const q of s.p) {
      if (s.k === 'w') {
        const w = flat.get(s.wall!);
        if (!w) continue;
        const len = Math.hypot(w.x2 - w.x1, w.y2 - w.y1) || 1;
        const t = Math.min(1, q[0] / len);
        const p = wallPointAt(w, t);
        const n = wallNormalAt(w, t);
        const room = Math.max(0, w.thicknessMm / 2 - size / 2 - 4);
        const lane = Math.max(-room, Math.min(room, LANE[type] ?? 0));
        add(pxToMm(plan, p.x) + n.x * lane, q[1], pxToMm(plan, p.y) + n.y * lane);
      } else add(pxToMm(plan, q[0]), s.k === 'f' ? -depth : ceil + depth, pxToMm(plan, q[1]));
    }
  }
  return out;
}

export const routeLengthMm = (plan: FloorPlan, flat: Map<string, import('../types').FloorWall>, segs: RouteSeg[]): number => {
  const pts = segsTo3D(plan, flat, segs, 'other');
  let n = 0;
  for (let i = 1; i < pts.length; i++) n += Math.hypot(pts[i].x - pts[i - 1].x, pts[i].y - pts[i - 1].y, pts[i].z - pts[i - 1].z);
  return n;
};

// ---------------------------------------------------------------- items

interface Link {
  /** A terminal on each end, found when routing. */
  from: () => number | null;
  to: () => number | null;
}

/** The stretches of cable of a circuit: between neighbouring outlets of a chain and from the feeding outlet to the panel; one per outlet for a star. */
function circuitLegs(L: Lattice, project: Project, plan: FloorPlan, c: FloorCircuit): { pts: FloorPoint[]; panel: boolean; links: Link[] } | null {
  const pts = circuitPoints(plan, c);
  if (!pts.length) return null;
  const links: Link[] = [];
  const pt = (p: FloorPoint) => () => pointTerminal(L, plan, p);
  const hub = c.hub ? plan.points.find((p) => p.id === c.hub) : undefined;
  // a speaker circuit ends at its speaker device, the others at a panel
  const panel = hub ? () => pointTerminal(L, plan, hub) : () => panelTerminal(L, project, plan, c);
  if (circuitTopology(c) === 'star') pts.forEach((p) => links.push({ from: pt(p), to: panel }));
  else {
    for (let i = 0; i + 1 < pts.length; i++) links.push({ from: pt(pts[i]), to: pt(pts[i + 1]) });
    const feed = pts.find((p) => p.id === c.feed) ?? pts[pts.length - 1];
    links.push({ from: pt(feed), to: panel });
  }
  return { pts, panel: !!c.panel || !!hub, links };
}

export interface RouteReport {
  routed: number;
  failed: string[];
}

const flatMap = (L: Lattice) => new Map(L.walls.map((g) => [g.wall.id, g.wall]));

/** Raster of the routes that are there: the nodes they use, with their kind, so that new routes keep off them. */
function occupancy(L: Lattice, plan: FloorPlan): Map<number, Set<string>> {
  const occ = new Map<number, Set<string>>();
  const mark = (segs: RouteSeg[], type: string) => {
    for (const s of segs) {
      for (let i = 0; i < s.p.length; i++) {
        const a = s.p[i];
        const b = s.p[Math.min(i + 1, s.p.length - 1)];
        const n = Math.max(1, Math.round(Math.hypot(b[0] - a[0], b[1] - a[1]) / 10));
        for (let k = 0; k <= n; k++) {
          const x = a[0] + ((b[0] - a[0]) * k) / n;
          const y = a[1] + ((b[1] - a[1]) * k) / n;
          let id: number;
          if (s.k === 'w') {
            const g = L.walls.find((q) => q.wall.id === s.wall);
            if (!g) continue;
            id = g.off + Math.round(Math.min(g.len, pxToMm(plan, x)) / GRID) * g.rows + Math.max(0, Math.min(g.rows - 1, Math.round((y - g.base) / GRID)));
          } else {
            const ix = Math.round(pxToMm(plan, x) / GRID);
            const iy = Math.round(pxToMm(plan, y) / GRID);
            id = (s.k === 'c' ? L.W * L.H : 0) + Math.max(0, Math.min(L.H - 1, iy)) * L.W + Math.max(0, Math.min(L.W - 1, ix));
          }
          (occ.get(id) ?? occ.set(id, new Set()).get(id)!).add(type);
        }
      }
    }
  };
  for (const p of plan.plumbing?.pipes ?? []) if (p.route) mark(p.route, p.service);
  for (const c of plan.circuits) for (const leg of c.legs ?? []) mark(leg, c.medium);
  return occ;
}

/** The routes of the types asked for (all when none are named) that are only links, in the order of the stages. */
export function autoRoute(project: Project, plan: FloorPlan, types?: RouteType[]): RouteReport {
  const L = buildLattice(project.floorPlans, plan);
  const flat = flatMap(L);
  const occ = occupancy(L, plan);
  const want = (t: RouteType) => !types || types.includes(t);
  const report: RouteReport = { routed: 0, failed: [] };
  const used = (node: number, type: string) => {
    const set = occ.get(node);
    return set && [...set].some((t) => t !== type) ? 250 : 0;
  };
  const claim = (segs: RouteSeg[], type: string, path: number[]) => {
    void segs;
    for (const n of path) (occ.get(n) ?? occ.set(n, new Set()).get(n)!).add(type);
  };

  const flow = wasteFlow(plan);
  const pipes = (plan.plumbing?.pipes ?? []).filter((p) => p.routed === false && want(p.service));
  const routePipe = (p: PlumbPipe) => {
    // a pipe too thick for a wall (it would show on the faces) keeps out of it: it starts and ends in the floor (a duct: in the ceiling) instead
    const minWall = wallNeeded(pipeSize(p));
    const inside = (id: number, e: PlumbEnd) => {
      const d = decode(L, id);
      if (d.layer !== 'w' || d.g.wall.thicknessMm >= minWall) return id;
      const pos = endPosition(plan, e, p.service) ?? { x: d.g.wall.x1, y: d.g.wall.y1 };
      return isAir(p.service) ? ceilingTerminal(L, pos) : floorTerminal(L, pos);
    };
    const a = inside(endTerminal(L, plan, p.a, p.service), p.a);
    const b = inside(endTerminal(L, plan, p.b, p.service), p.b);
    const opt: SearchOptions = { ...(p.service === 'waste' ? WASTE_OPT : p.service === 'heat' ? HEAT_OPT : isAir(p.service) ? DUCT_OPT : PIPE_OPT), minWall, occupied: (n) => used(n, p.service) };
    // a drain is routed from its upstream end to its downstream end (the way the waste flows to the exit), so that it only falls; a pipe that
    // reaches no exit (the review reports it) goes from its higher end to its lower one
    const aUp = flow.get(p.id);
    const swap = p.service === 'waste' && (aUp !== undefined ? !aUp : nodePos(L, b).h > nodePos(L, a).h);
    const path = swap ? findPath(L, b, a, opt) : findPath(L, a, b, opt);
    if (!path) return report.failed.push(`${p.label || p.service + ' pipe'}: no way found`);
    let segs = pathToSegs(L, path);
    if (swap) segs = reverseSegs(segs);
    claim(segs, p.service, path);
    p.route = segs;
    const start = endPosition(plan, p.a, p.service)!;
    const end = endPosition(plan, p.b, p.service)!;
    const bends = corners(withElbows(start, segsOnPlan(flat, segs), end)).slice(1, -1);
    if (bends.length) p.bends = bends.map((v) => ({ x: Math.round(v.x * 100) / 100, y: Math.round(v.y * 100) / 100 }));
    else delete p.bends;
    delete p.routed;
    delete p.auto;
    report.routed++;
  };
  for (const stage of [['waste'], ['heat'], WATER, AIR] as RouteType[][]) for (const p of pipes.filter((q) => stage.includes(q.service))) routePipe(p);
  snapJunctions(plan, flat);

  const circuits = plan.circuits.filter((c) => c.routed === false && want(c.medium)).sort((x, y) => cableSize(y) - cableSize(x));
  for (const c of circuits) {
    const info = circuitLegs(L, project, plan, c);
    if (!info) {
      report.failed.push(`${c.name}: nothing to route (no outlets)`);
      continue;
    }
    const opt: SearchOptions = { ...CABLE_OPT, occupied: (n) => used(n, c.medium) };
    const legs: RouteSeg[][] = [];
    let ok = true;
    const paths: number[][] = [];
    for (const l of info.links) {
      const a = l.from();
      const b = l.to();
      if (a === null || b === null) continue; // no panel yet: only the stretches between the outlets
      const path = findPath(L, a, b, opt);
      if (!path) {
        ok = false;
        break;
      }
      paths.push(path);
      legs.push(pathToSegs(L, path));
    }
    if (!ok || !legs.length) {
      report.failed.push(`${c.name}: no way found`);
      continue;
    }
    paths.forEach((pth, i) => claim(legs[i], c.medium, pth));
    writeCircuit(plan, flat, c, info, legs);
    report.routed++;
  }
  return report;
}

/** The route of a circuit becomes its drawing on the plan: the bends between its outlets and of its panel cable. */
function writeCircuit(plan: FloorPlan, flat: Map<string, import('../types').FloorWall>, c: FloorCircuit, info: { pts: FloorPoint[]; panel: boolean }, legs: RouteSeg[][]) {
  c.legs = legs;
  const interior = (segs: RouteSeg[], a: Vec, b: Vec): Vec[] =>
    corners([a, ...segsOnPlan(flat, segs), b]).slice(1, -1).map((v) => ({ x: Math.round(v.x * 100) / 100, y: Math.round(v.y * 100) / 100 }));
  const hubPoint = c.hub ? plan.points.find((p) => p.id === c.hub) : undefined;
  const panelPos = hubPoint ? { x: hubPoint.x, y: hubPoint.y } : plan.panels.find((m) => m.id === c.panel) ? markerPort(plan, plan.panels.find((m) => m.id === c.panel)!, circuitEntry(plan, c)) : undefined;
  if (circuitTopology(c) === 'star') {
    c.bends = {};
    info.pts.forEach((p, i) => {
      if (!legs[i] || !panelPos) return;
      const b = interior(legs[i], p, panelPos);
      if (b.length) c.bends![p.id] = b;
    });
    if (!Object.keys(c.bends).length) c.bends = undefined;
  } else {
    const nodes: FloorCircuit['nodes'] = [];
    info.pts.forEach((p, i) => {
      nodes.push({ point: p.id });
      if (i + 1 < info.pts.length && legs[i]) for (const b of interior(legs[i], p, info.pts[i + 1])) nodes.push({ x: b.x, y: b.y });
    });
    c.nodes = nodes;
    const feed = info.pts.find((p) => p.id === c.feed) ?? info.pts[info.pts.length - 1];
    const last = legs[legs.length - 1];
    c.run = info.panel && last && panelPos ? interior(last, feed, panelPos) : undefined;
    if (!c.run?.length) c.run = undefined;
  }
  delete c.routed;
  delete c.auto;
}

/**
 * A junction is where its routed pipes meet: the router brings them to the nearest free node of the lattice, which can be a few decimetres from
 * where the junction was put. Move the junction there (and bring the bends of its pipes along), so no junction is drawn off its pipes.
 */
function snapJunctions(plan: FloorPlan, flat: Map<string, import('../types').FloorWall>) {
  const pl = plan.plumbing;
  if (!pl) return;
  const k = mmToPx(plan, 1);
  for (const nd of pl.nodes) {
    const ends: Vec[] = [];
    const mine: PlumbPipe[] = [];
    for (const q of pl.pipes) {
      const a = 'node' in q.a && q.a.node === nd.id;
      const b = 'node' in q.b && q.b.node === nd.id;
      if ((!a && !b) || !q.route?.length || q.routed === false) continue;
      const pts = segsOnPlan(flat, q.route);
      if (!pts.length) continue;
      ends.push(a ? pts[0] : pts[pts.length - 1]);
      mine.push(q);
    }
    if (!ends.length) continue;
    const c = ends[0];
    // all its pipes meet at one point, and it is not where the junction is drawn
    if (ends.some((e) => Math.hypot(e.x - c.x, e.y - c.y) > 1.5) || Math.hypot(c.x - nd.x, c.y - nd.y) <= 3 * k * 10) continue;
    nd.x = Math.round(c.x * 100) / 100;
    nd.y = Math.round(c.y * 100) / 100;
    for (const q of mine) {
      const start = endPosition(plan, q.a, q.service);
      const end = endPosition(plan, q.b, q.service);
      if (!start || !end) continue;
      const bends = corners(withElbows(start, segsOnPlan(flat, q.route!), end)).slice(1, -1);
      if (bends.length) q.bends = bends.map((v) => ({ x: Math.round(v.x * 100) / 100, y: Math.round(v.y * 100) / 100 }));
      else delete q.bends;
    }
  }
}

const unroutePipe = (p: PlumbPipe) => {
  p.routed = false;
  delete p.route;
  delete p.bends;
};
const unrouteCircuit = (c: FloorCircuit) => {
  c.routed = false;
  delete c.legs;
  c.nodes = c.nodes.filter((x) => 'point' in x);
  c.run = undefined;
  c.bends = undefined;
};

/** Take routes back to links (all of a type, or of every type). Returns how many. */
export function unroute(plan: FloorPlan, types?: RouteType[]): number {
  let n = 0;
  const want = (t: RouteType) => !types || types.includes(t);
  for (const p of plan.plumbing?.pipes ?? []) {
    if (p.routed === false || !want(p.service)) continue;
    unroutePipe(p);
    n++;
  }
  for (const c of plan.circuits) {
    if (c.routed === false || !want(c.medium)) continue;
    unrouteCircuit(c);
    n++;
  }
  return n;
}

/**
 * Routes whose ends are no longer where the outlets, devices or panels are (they were moved, or the wall they ran in is gone) are taken
 * back to links, so that they are drawn dashed and routed again. Returns what was taken back (names).
 */
export function dropStaleRoutes(plan: FloorPlan): string[] {
  const flat = new Map(flatWalls(plan).map((w) => [w.id, w]));
  // a terminal beside a door or window is moved along the wall to the nearest free node (up to 12 cells), so the ends may differ that much
  const tolPx = mmToPx(plan, 1300);
  const near = (a: Vec | undefined, b: Vec | undefined) => !a || !b || Math.hypot(a.x - b.x, a.y - b.y) <= tolPx;
  const stale: string[] = [];
  for (const p of plan.plumbing?.pipes ?? []) {
    if (p.routed === false || !p.route?.length) continue;
    const on = segsOnPlan(flat, p.route);
    const ok = on.length > 0 && near(on[0], endPosition(plan, p.a, p.service) ?? undefined) && near(on[on.length - 1], endPosition(plan, p.b, p.service) ?? undefined);
    if (!ok) (stale.push(p.label || `${p.service} pipe`), unroutePipe(p));
  }
  for (const c of plan.circuits) {
    if (c.routed === false || !c.legs?.length) continue;
    const pts = circuitPoints(plan, c);
    const star = circuitTopology(c) === 'star';
    const feed = pts.find((p) => p.id === c.feed) ?? pts[pts.length - 1];
    let ok = true;
    c.legs.forEach((leg, i) => {
      const on = segsOnPlan(flat, leg);
      if (!on.length) return void (ok = false);
      // where the stretch starts and (between two outlets) where it ends
      const pair = !star && i + 1 < pts.length;
      const from = pair || star ? pts[i] : feed;
      if (!near(on[0], from)) ok = false;
      if (pair && !near(on[on.length - 1], pts[i + 1])) ok = false;
    });
    if (!ok) (stale.push(c.name), unrouteCircuit(c));
  }
  return stale;
}

/** For each kind on a plan: how many links and routes there are. */
export function routeSummary(plan: FloorPlan): { type: RouteType; total: number; routed: number }[] {
  const out = new Map<RouteType, { total: number; routed: number }>();
  const add = (t: RouteType, routed: boolean) => {
    const e = out.get(t) ?? out.set(t, { total: 0, routed: 0 }).get(t)!;
    e.total++;
    if (routed) e.routed++;
  };
  for (const p of plan.plumbing?.pipes ?? []) add(p.service, p.routed !== false);
  for (const c of plan.circuits) add(c.medium, c.routed !== false);
  const order: RouteType[] = ['waste', 'heat', 'cold', 'hot', 'air-fresh', 'air-supply', 'air-extract', 'air-exhaust', 'power', 'lighting', 'network', 'coax', 'fiber', 'phone', 'audio', 'other'];
  return order.filter((t) => out.has(t)).map((type) => ({ type, ...out.get(type)! }));
}

