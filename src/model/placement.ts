// Stage 3: where the sockets, switches, lights and water and drain connections go. The planner looks at every piece of furniture and
// every room and puts a suggestion on the wall where a device belongs (behind the bed, beside the sofa, at the door, over the sink).
// Nothing is built until the user accepts a suggestion (or all of them). Running it again moves what moved and keeps what was decided.
import { settlePoints } from './mounting';
import { addFloorPoint, floorKind } from './floor';
import { furnitureDef, objectFront, objectsOf, resolveFurniture } from './furniture';
import { heatFlowLpm } from './heating';
import { fixtureEnds, MIXER_CENTRES_MM } from './plumbEnds';
import { addFixture, applianceKind } from './plumbing';
import { nearestOnWall, wallPointAt } from './wallGeom';
import { ceilingHeight, detectRooms, flatOpenings, flatWalls, mmToPx, parentWallId, pointInPolygon, pxToMm, wallLengthMm } from './walls';
import type { DeviceSuggestion, PlumbFixture, FloorObject, FloorPlan, FloorWall, NeedKind, Project, Vec } from './types';

export const SUGGESTION_COLORS: Record<NeedKind, string> = {
  power: '#e8710a',
  light: '#f5c400',
  switch: '#f5c400',
  network: '#2563eb',
  coax: '#9333ea',
  fiber: '#0f9d58',
  cold: '#1d6fd6',
  hot: '#d93025',
  waste: '#8a5a2b',
  heat: '#e8710a',
  'air-fresh': '#0f9d58',
  'air-supply': '#0ea5e9',
  'air-extract': '#a16207',
  'air-exhaust': '#7c3aed',
};
export const SUGGESTION_LABELS: Record<NeedKind, string> = { power: 'Socket', light: 'Light', switch: 'Light switch', network: 'Network outlet', coax: 'TV outlet', fiber: 'Fibre outlet', cold: 'Cold water', hot: 'Hot water', waste: 'Waste', heat: 'Heating water', 'air-fresh': 'Fresh air duct', 'air-supply': 'Supply air duct', 'air-extract': 'Extract air duct', 'air-exhaust': 'Exhaust air duct' };

export interface PlaceOptions {
  /** Also the usual things of every room: a ceiling light, a switch at each door, sockets along the walls. */
  rooms: boolean;
  /** Only the electrical or only the plumbing devices (the others are left as they are); all when missing. */
  domain?: Domain;
}

export type Domain = 'electrical' | 'plumbing' | 'hvac';
const PLUMBING_KINDS: NeedKind[] = ['cold', 'hot', 'waste'];
export const KINDS_OF: Record<Domain, NeedKind[]> = { plumbing: PLUMBING_KINDS, electrical: ['power', 'light', 'switch', 'network', 'coax', 'fiber'], hvac: ['heat', 'air-fresh', 'air-supply', 'air-extract', 'air-exhaust'] };
const inDomain = (k: NeedKind, d?: Domain) => !d || KINDS_OF[d].includes(k);

interface Want {
  key: string;
  kind: NeedKind;
  x: number;
  y: number;
  nx: number;
  ny: number;
  heightMm: number | 'ceiling';
  count: number;
  label: string;
  note?: string;
  object?: string;
  need?: string;
  wall?: string;
}

const REACH_BACK_MM = 1500;
const REACH_SIDE_MM = 900;
const FAR_MM = 6000;
const unit = (v: Vec): Vec => {
  const l = Math.hypot(v.x, v.y) || 1;
  return { x: v.x / l, y: v.y / l };
};

/** Where the ray from p along dir meets a wall (the middle line), within reach px. */
function rayWall(walls: FloorWall[], p: Vec, dir: Vec, reach: number): { point: Vec; wall: FloorWall; dist: number } | null {
  let best: { point: Vec; wall: FloorWall; dist: number } | null = null;
  for (const w of walls) {
    const ex = w.x2 - w.x1;
    const ey = w.y2 - w.y1;
    const den = dir.x * ey - dir.y * ex;
    if (Math.abs(den) < 1e-9) continue;
    const t = ((w.x1 - p.x) * ey - (w.y1 - p.y) * ex) / den;
    const u = ((w.x1 - p.x) * dir.y - (w.y1 - p.y) * dir.x) / den;
    if (t >= -1 && t <= reach && u >= 0 && u <= 1 && (!best || t < best.dist)) best = { point: { x: p.x + dir.x * t, y: p.y + dir.y * t }, wall: w, dist: t };
  }
  return best;
}

/** The face of a wall facing `toward`: the point on the face nearest the middle-line point `n`, and the normal (away from the wall). */
function faceAt(plan: FloorPlan, wall: FloorWall, n: Vec, toward: Vec): { x: number; y: number; nx: number; ny: number } {
  const l = Math.hypot(wall.x2 - wall.x1, wall.y2 - wall.y1) || 1;
  let nx = (wall.y2 - wall.y1) / l;
  let ny = -(wall.x2 - wall.x1) / l;
  if ((toward.x - n.x) * nx + (toward.y - n.y) * ny < 0) (nx = -nx), (ny = -ny);
  const half = mmToPx(plan, wall.thicknessMm) / 2;
  return { x: n.x + nx * half, y: n.y + ny * half, nx, ny };
}

/** Keep a device off a door or window in its wall: moved along the wall to the side of the opening nearest to it. */
function clearOfOpenings(plan: FloorPlan, wall: FloorWall, face: { x: number; y: number; nx: number; ny: number }, heightMm: number | 'ceiling'): { x: number; y: number } {
  if (heightMm === 'ceiling') return face;
  const len = wallLengthMm(plan, wall);
  if (len < 400) return face;
  const along = nearestOnWall(wall, face).t * len;
  const half = mmToPx(plan, wall.thicknessMm) / 2;
  for (const o of flatOpenings(plan).filter((q) => q.wallId === wall.id)) {
    const centre = o.t * len;
    const from = centre - o.widthMm / 2 - 120;
    const to = centre + o.widthMm / 2 + 120;
    // a device is about 90 mm high: does it meet the opening between its sill and its top?
    if (heightMm + 60 < o.sillMm || heightMm - 60 > o.sillMm + o.heightMm) continue;
    if (along < from || along > to) continue;
    const s = Math.max(100, Math.min(len - 100, along - from < to - along ? from - 40 : to + 40));
    const p = wallPointAt(wall, s / len);
    return { x: p.x + face.nx * half, y: p.y + face.ny * half };
  }
  return face;
}

/** The suggestions the pieces of furniture ask for. */
/**
 * The ends of the pipes of a piece the way they are made, so that nobody has to think about them: the hot and the cold of a mixer on the back of
 * the piece are 150 mm apart, hot on the left and cold on the right as you face the wall, around the middle of where the piece wants them; and
 * every water and drain suggestion says which fitting stands out of the wall (thread, diameter).
 */
function standardEnds<N extends { id: string; kind: NeedKind; side: string; x: number; note?: string }>(needs: N[], appliance: string | undefined): N[] {
  const out = needs.map((n) => ({ ...n }));
  const cold = out.find((n) => n.kind === 'cold' && n.side === 'back');
  const hot = out.find((n) => n.kind === 'hot' && n.side === 'back');
  if (cold && hot) {
    const mid = (cold.x + hot.x) / 2;
    hot.x = mid - MIXER_CENTRES_MM / 2;
    cold.x = mid + MIXER_CENTRES_MM / 2;
  }
  for (const n of out) {
    if (n.kind !== 'cold' && n.kind !== 'hot' && n.kind !== 'waste' && n.kind !== 'heat') continue;
    const service = n.kind;
    const f = { id: '', x: 0, y: 0, label: '', appliance, kind: service === 'waste' ? 'siphon' : cold && hot ? 'faucet' : 'valve', ...(service === 'hot' || service === 'heat' ? { service } : {}), source: { need: n.id } } as PlumbFixture;
    const e = fixtureEnds(f).find((q) => q.service === service);
    if (e) n.note = [n.note, `fitting: ${e.fitting.toLowerCase()}${e.thread ? ` ${e.thread}` : ''}, Ø${e.dn}`].filter(Boolean).join(' - ');
  }
  return out;
}

function objectWants(project: Project, plan: FloorPlan): Want[] {
  const out: Want[] = [];
  const walls = flatWalls(plan);
  for (const o of objectsOf(plan)) {
    const def = furnitureDef(project, o.def);
    if (!def) continue;
    const r = resolveFurniture(def, o.params);
    const W = mmToPx(plan, r.width);
    const D = mmToPx(plan, r.depth);
    const a = (o.rot * Math.PI) / 180;
    const right: Vec = { x: Math.cos(a), y: Math.sin(a) };
    const front = objectFront(o);
    const C: Vec = { x: o.x, y: o.y };
    const add = (p: Vec, k: number, q: Vec) => ({ x: p.x + q.x * k, y: p.y + q.y * k });
    for (const n of standardEnds(r.needs, def.appliance)) {
      const along = mmToPx(plan, n.x);
      let P: Vec;
      let dir: Vec;
      let reach = REACH_BACK_MM;
      if (n.side === 'top') {
        const p = add(C, along - W / 2, right);
        out.push({ key: `${o.id}:${n.id}`, kind: n.kind, x: p.x, y: p.y, nx: 0, ny: 0, heightMm: 'ceiling', count: n.count, label: `${o.label}: ${SUGGESTION_LABELS[n.kind].toLowerCase()}`, note: n.note, object: o.id, need: n.id });
        continue;
      }
      if (n.side === 'back') {
        P = add(add(C, -D / 2, front), along - W / 2, right);
        dir = { x: -front.x, y: -front.y };
      } else if (n.side === 'front') {
        P = add(add(C, D / 2, front), along - W / 2, right);
        dir = front;
      } else {
        const sgn = n.side === 'left' ? -1 : 1;
        P = add(add(C, sgn * (W / 2), right), along - D / 2, front);
        dir = { x: right.x * sgn, y: right.y * sgn };
        reach = REACH_SIDE_MM;
      }
      const flush = o.attach && n.side === 'back' ? plan.walls?.find((w) => w.id === o.attach!.wall) : undefined;
      let wall: FloorWall | undefined;
      let centre: Vec | undefined;
      if (flush) {
        const f = flatWalls({ walls: [flush] });
        const near = f.map((w) => ({ w, n: nearestOnWall(w, P) })).sort((x, y) => x.n.dist - y.n.dist)[0];
        wall = near?.w;
        centre = near?.n.point;
      }
      if (!wall) {
        const hit = rayWall(walls, P, dir, mmToPx(plan, reach));
        if (hit) (wall = hit.wall), (centre = hit.point);
      }
      if (!wall) {
        // a lamp in the middle of a room: the nearest wall, wherever it is
        let best: { w: FloorWall; n: ReturnType<typeof nearestOnWall> } | null = null;
        for (const w of walls) {
          const nn = nearestOnWall(w, P);
          if (nn.dist <= mmToPx(plan, FAR_MM) && (!best || nn.dist < best.n.dist)) best = { w, n: nn };
        }
        if (best) (wall = best.w), (centre = best.n.point);
      }
      if (!wall || !centre) continue;
      const f = faceAt(plan, wall, centre, P);
      const p = clearOfOpenings(plan, wall, f, n.y);
      out.push({ key: `${o.id}:${n.id}`, kind: n.kind, x: p.x, y: p.y, nx: f.nx, ny: f.ny, heightMm: n.y, count: n.count, label: `${o.label}: ${SUGGESTION_LABELS[n.kind].toLowerCase()}`, note: n.note, object: o.id, need: n.id, wall: parentWallId(wall.id) });
    }
  }
  return out;
}

const polyBounds = (p: Vec[]) => ({ x0: Math.min(...p.map((q) => q.x)), x1: Math.max(...p.map((q) => q.x)), y0: Math.min(...p.map((q) => q.y)), y1: Math.max(...p.map((q) => q.y)) });

export type RoomType = 'living' | 'kitchen' | 'bedroom' | 'bathroom' | 'office' | 'other';
export const ROOM_TYPE_LABEL: Record<RoomType, string> = { living: 'Living room', kitchen: 'Kitchen', bedroom: 'Bedroom', bathroom: 'Bathroom', office: 'Office', other: 'Room' };
const TYPE_OF: [RoomType, string[]][] = [
  ['bathroom', ['wc', 'bath', 'shower', 'basin']],
  ['kitchen', ['kitchen-sink', 'hob', 'oven', 'dishwasher', 'fridge', 'base-cabinet']],
  ['bedroom', ['bed']],
  ['living', ['sofa', 'tv-unit', 'armchair']],
  ['office', ['desk']],
];
/** What a room is, from the furniture in it (a bed makes a bedroom, a hob a kitchen); the first kind with something in the room wins. */
export function roomTypeOf(plan: FloorPlan, room: { polygon: Vec[] }): RoomType {
  const inside = (plan.objects ?? []).filter((o) => pointInPolygon(room.polygon, o));
  for (const [t, ids] of TYPE_OF) if (inside.some((o) => ids.includes(o.def))) return t;
  return 'other';
}

/** The usual things of every room: a ceiling light, a switch at each door, sockets along the walls (by the kind of room). */
function roomWants(plan: FloorPlan, wants: Want[]): Want[] {
  const out: Want[] = [];
  const rooms = detectRooms(plan);
  const flat = flatWalls(plan);
  const openings = flatOpenings(plan);
  const mm = (px: number) => pxToMm(plan, px);
  const px = (v: number) => mmToPx(plan, v);
  const wallAt = (p: Vec): FloorWall | undefined => flat.map((w) => ({ w, d: nearestOnWall(w, p).dist })).sort((a, b) => a.d - b.d)[0]?.w;
  for (const raw of rooms) {
    const type = roomTypeOf(plan, raw);
    // an unnamed room is called after what it is
    const room = /^Room \d+$/.test(raw.name) && type !== 'other' ? { ...raw, name: ROOM_TYPE_LABEL[type] } : raw;
    const inRoom = (p: Vec) => pointInPolygon(room.polygon, p);
    // lights: unless the furniture brings its own
    const hasLight = wants.some((w) => w.kind === 'light' && inRoom(w)) || plan.points.some((p) => p.kind === 'light' && inRoom(p));
    if (!hasLight) {
      const n = Math.max(1, Math.min(4, Math.ceil(room.areaM2 / 12)));
      const b = polyBounds(room.polygon);
      const horizontal = b.x1 - b.x0 >= b.y1 - b.y0;
      for (let i = 0; i < n; i++) {
        let p: Vec = n === 1 ? room.centre : horizontal ? { x: b.x0 + ((b.x1 - b.x0) * (i + 0.5)) / n, y: (b.y0 + b.y1) / 2 } : { x: (b.x0 + b.x1) / 2, y: b.y0 + ((b.y1 - b.y0) * (i + 0.5)) / n };
        if (!inRoom(p)) p = room.centre;
        out.push({ key: `room:${room.id}:light:${i}`, kind: 'light', x: p.x, y: p.y, nx: 0, ny: 0, heightMm: 'ceiling', count: 1, label: `${room.name}: ceiling light`, note: 'the usual light of the room' });
      }
    }
    // a light switch at each door into the room, on the latch side, 1.1 m up
    {
      for (const o of openings.filter((q) => q.kind === 'door' && room.wallIds.includes(parentWallId(q.wallId)))) {
        const w = flat.find((q) => q.id === o.wallId);
        if (!w) continue;
        const len = wallLengthMm(plan, w);
        const side = o.swing === 'left' ? 1 : -1; // the hinge is at the start for a left swing: the latch side is the end
        const s = Math.max(100, Math.min(len - 100, o.t * len + side * (o.widthMm / 2 + 150)));
        const c = wallPointAt(w, s / len);
        const half = mmToPx(plan, w.thicknessMm) / 2;
        const l = Math.hypot(w.x2 - w.x1, w.y2 - w.y1) || 1;
        for (const sg of [1, -1]) {
          const nx = (sg * (w.y2 - w.y1)) / l;
          const ny = (-sg * (w.x2 - w.x1)) / l;
          if (!inRoom({ x: c.x + nx * (half + px(150)), y: c.y + ny * (half + px(150)) })) continue;
          out.push({ key: `room:${room.id}:switch:${o.id}`, kind: 'switch', x: c.x + nx * half, y: c.y + ny * half, nx, ny, heightMm: 1100, count: 1, label: `${room.name}: light switch`, note: 'at the door, on the latch side', wall: parentWallId(w.id) });
          break;
        }
      }
    }
    // sockets along the walls: about one per 4 m of wall, away from doors and from other sockets
    const poly = room.polygon;
    let perimeter = 0;
    for (let i = 0; i < poly.length; i++) perimeter += Math.hypot(poly[(i + 1) % poly.length].x - poly[i].x, poly[(i + 1) % poly.length].y - poly[i].y);
    // a kitchen needs more sockets (worktops), a bathroom one at most
    const n = type === 'bathroom' ? 1 : Math.max(1, Math.round(mm(perimeter) / (type === 'kitchen' ? 2500 : 4000)));
    const socketHeight = type === 'bathroom' ? 1200 : type === 'kitchen' ? 1100 : 300;
    const near = (p: Vec, list: { x: number; y: number }[], mmd: number) => list.some((q) => Math.hypot(q.x - p.x, q.y - p.y) < px(mmd));
    const power = [...wants, ...out].filter((w) => w.kind === 'power').map((w) => ({ x: w.x, y: w.y }));
    power.push(...plan.points.filter((p) => p.kind === 'socket').map((p) => ({ x: p.x, y: p.y })));
    for (let k = 0; k < n; k++) {
      let at = ((k + 0.5) * perimeter) / n;
      let spot: Vec | null = null;
      let tangent: Vec = { x: 1, y: 0 };
      for (let i = 0; i < poly.length && !spot; i++) {
        const a = poly[i];
        const b = poly[(i + 1) % poly.length];
        const l = Math.hypot(b.x - a.x, b.y - a.y);
        if (at <= l) {
          spot = { x: a.x + ((b.x - a.x) * at) / (l || 1), y: a.y + ((b.y - a.y) * at) / (l || 1) };
          tangent = unit({ x: b.x - a.x, y: b.y - a.y });
        } else at -= l;
      }
      if (!spot) continue;
      let nrm: Vec = { x: tangent.y, y: -tangent.x };
      if (!inRoom({ x: spot.x + nrm.x * px(80), y: spot.y + nrm.y * px(80) })) nrm = { x: -nrm.x, y: -nrm.y };
      const w = wallAt(spot);
      const half = w ? mmToPx(plan, w.thicknessMm) / 2 : px(75);
      const p = { x: spot.x + nrm.x * half, y: spot.y + nrm.y * half };
      const doors = openings.filter((q) => q.kind !== 'window').map((q) => {
        const dw = flat.find((x) => x.id === q.wallId);
        return dw ? wallPointAt(dw, q.t) : null;
      }).filter((x): x is Vec => !!x);
      if (near(p, doors, 1100) || near(p, power, 1500)) continue;
      out.push({ key: `room:${room.id}:socket:${k}`, kind: 'power', x: p.x, y: p.y, nx: nrm.x, ny: nrm.y, heightMm: socketHeight, count: type === 'bathroom' ? 1 : 2, label: `${room.name}: sockets`, note: 'general purpose', wall: w ? parentWallId(w.id) : undefined });
      power.push(p);
    }
  }
  return out;
}

/** Everything the planner would suggest on this plan now. */
export function wantedDevices(project: Project, plan: FloorPlan, opts: PlaceOptions = { rooms: true }): Want[] {
  const wants = objectWants(project, plan);
  return (opts.rooms ? [...wants, ...roomWants(plan, wants)] : wants).filter((w) => inDomain(w.kind, opts.domain));
}

let uid = 0;
const sid = () => `s${Date.now().toString(36)}${(uid++).toString(36)}${Math.random().toString(36).slice(2, 5)}`;

/**
 * Work out the suggestions for a plan. The ones that are still only suggestions follow what changed (moved furniture, a new room); a
 * suggestion that was accepted moves its outlet or pipe connection with it; a rejected one stays rejected. Returns what changed.
 */
export function placeDevices(project: Project, plan: FloorPlan, opts: PlaceOptions = { rooms: true }): { added: number; moved: number; removed: number } {
  const wants = wantedDevices(project, plan, opts);
  const all = plan.suggestions ?? [];
  const have = all.filter((s) => inDomain(s.kind, opts.domain));
  const others = all.filter((s) => !inDomain(s.kind, opts.domain));
  const byKey = new Map(have.map((s) => [s.key, s]));
  let added = 0;
  let moved = 0;
  const keep: DeviceSuggestion[] = [];
  for (const w of wants) {
    const s = byKey.get(w.key);
    if (!s) {
      keep.push({ id: sid(), ...w, status: 'suggested' });
      added++;
      continue;
    }
    const changed = Math.hypot(s.x - w.x, s.y - w.y) > 0.5 || s.heightMm !== w.heightMm || s.count !== w.count;
    // a height the user set on an accepted outlet is kept
    Object.assign(s, { x: w.x, y: w.y, nx: w.nx, ny: w.ny, count: w.count, note: w.note, label: w.label, wall: w.wall, ...(s.status === 'suggested' ? { heightMm: w.heightMm } : {}) });
    if (changed) moved++;
    if (s.status === 'accepted' && s.made && changed) moveMade(plan, s);
    keep.push(s);
  }
  const wanted = new Set(wants.map((w) => w.key));
  let removed = 0;
  for (const s of have) {
    if (wanted.has(s.key)) continue;
    // accepted ones stay (the outlet exists); suggestions nobody asks for any more go, rejected ones too
    if (s.status === 'accepted') keep.push(s);
    else removed++;
  }
  keep.push(...others);
  if (keep.length) plan.suggestions = keep;
  else delete plan.suggestions;
  return { added, moved, removed };
}

function moveMade(plan: FloorPlan, s: DeviceSuggestion) {
  if (s.made?.point) {
    const p = plan.points.find((q) => q.id === s.made!.point);
    if (p) {
      p.x = Math.round(s.x * 100) / 100;
      p.y = Math.round(s.y * 100) / 100;
    }
  }
  for (const id of s.made?.fixtures ?? []) {
    const f = plan.plumbing?.fixtures.find((q) => q.id === id);
    if (f) {
      f.x = Math.round(s.x * 100) / 100;
      f.y = Math.round(s.y * 100) / 100;
    }
  }
}

const POINT_KIND: Partial<Record<NeedKind, string>> = { power: 'socket', light: 'light', switch: 'switch', network: 'network', coax: 'tv', fiber: 'fiber' };

/** Build what a suggestion stands for: an outlet, a light, a switch, or a water or drain device. Cold and hot of one piece become one faucet. */
export function acceptSuggestion(project: Project, plan: FloorPlan, id: string): string | null {
  const s = plan.suggestions?.find((q) => q.id === id);
  if (!s) return 'No such suggestion.';
  if (s.status === 'accepted') return null;
  const obj: FloorObject | undefined = s.object ? objectsOf(plan).find((o) => o.id === s.object) : undefined;
  const def = obj ? furnitureDef(project, obj.def) : undefined;
  const source = s.object ? { object: s.object, need: s.need } : undefined;
  const height = typeof s.heightMm === 'number' ? s.heightMm : undefined;
  const kind = POINT_KIND[s.kind];
  if (kind) {
    const p = addFloorPoint(plan, kind, s.x, s.y, s.count);
    if (height !== undefined) p.heightMm = height;
    // a supply on the ceiling (a projector, a ceiling unit): the outlet is there
    else if (s.heightMm === 'ceiling' && floorKind(kind).height !== 'ceiling') p.heightMm = ceilingHeight(plan);
    if (source) p.source = source;
    p.note = s.note;
    s.status = 'accepted';
    s.made = { point: p.id };
    // by the rules: off the edge of the wall, the frame of a door or window, and the plates and pipe ends there
    settlePoints(plan, new Set([p.id]));
    return null;
  }
  // water and drain: the appliance of the piece sizes the pipes
  const appliance = applianceKind(def?.appliance).id;
  const mate = (s.kind === 'cold' || s.kind === 'hot') && s.object ? plan.suggestions!.find((q) => q.id !== s.id && q.object === s.object && q.status === 'suggested' && (s.kind === 'cold' ? q.kind === 'hot' : q.kind === 'cold')) : undefined;
  if (mate) {
    const f = addFixture(plan, 'faucet', (s.x + mate.x) / 2, (s.y + mate.y) / 2, appliance);
    if (height !== undefined) f.heightMm = height;
    if (source) f.source = source;
    for (const q of [s, mate]) (q.status = 'accepted'), (q.made = { fixtures: [f.id] });
    return null;
  }
  const f = addFixture(plan, s.kind === 'waste' ? 'siphon' : 'valve', s.x, s.y, appliance);
  if (s.kind !== 'cold' && s.kind !== 'waste') f.service = s.kind as Exclude<typeof s.kind, 'cold' | 'waste'> as NonNullable<typeof f.service>;
  if (height !== undefined) f.heightMm = height;
  if (source) f.source = source;
  // heating: the pipes are sized by the heat of the radiator or the furnace
  if (s.kind === 'heat' && obj) f.flowLpm = heatFlowLpm(project, obj);
  s.status = 'accepted';
  s.made = { fixtures: [f.id] };
  return null;
}

export function acceptAllSuggestions(project: Project, plan: FloorPlan, kinds?: NeedKind[]): number {
  const before = (plan.suggestions ?? []).filter((s) => s.status === 'accepted').length;
  for (const s of [...(plan.suggestions ?? [])]) {
    if (s.status !== 'suggested' || (kinds && !kinds.includes(s.kind))) continue;
    acceptSuggestion(project, plan, s.id);
  }
  // the points are placed one by one; the pipe ends of the devices accepted after them are in the way of some: settle them all again
  settlePoints(plan, new Set((plan.suggestions ?? []).flatMap((s) => (s.status === 'accepted' && s.made?.point ? [s.made.point] : []))));
  return (plan.suggestions ?? []).filter((s) => s.status === 'accepted').length - before;
}

export function rejectSuggestion(plan: FloorPlan, id: string) {
  const s = plan.suggestions?.find((q) => q.id === id);
  if (s && s.status === 'suggested') s.status = 'rejected';
}

export function restoreRejected(plan: FloorPlan, domain?: Domain) {
  for (const s of plan.suggestions ?? []) if (s.status === 'rejected' && inDomain(s.kind, domain)) s.status = 'suggested';
}

/** Take the suggestions that were not accepted away (accepted ones stay: their outlets are on the plan). */
export function clearSuggestions(plan: FloorPlan, domain?: Domain) {
  plan.suggestions = (plan.suggestions ?? []).filter((s) => s.status === 'accepted' || !inDomain(s.kind, domain));
  if (!plan.suggestions.length) delete plan.suggestions;
}

export function suggestionCounts(plan: FloorPlan): Record<string, number> {
  const out: Record<string, number> = { suggested: 0, accepted: 0, rejected: 0 };
  for (const s of plan.suggestions ?? []) out[s.status]++;
  return out;
}
