// Putting a panel together: parts that screw together stay together (a rigid joint, no pipe between them), brass nipples hold them a fixed
// distance apart, and brass to press adapters take the pipes that come from the floor plan.
import { connLabel, FAMILY_MATERIAL, mates, pressFamily, PRESS_SIZES, thread, type Conn, type PressFamily } from './plumbConn';
import { createDevice, deviceSize, devicePorts, portGeometry, portUsed } from './plumbDevices';
import { plumbUid } from './plumbing';
import type { PlumbDevice, PlumbPanel, PlumbPanelPipe, PlumbPortRef, PlumbService, Vec } from './types';

export const portConn = (d: PlumbDevice, portId: string): Conn => devicePorts(d).find((p) => p.id === portId)?.conn ?? { t: 'any' };

/** The devices screwed together with this one (and it), by rigid joints. */
export function clusterOf(panel: PlumbPanel, id: string): Set<string> {
  const seen = new Set([id]);
  const todo = [id];
  while (todo.length) {
    const cur = todo.pop()!;
    for (const p of panel.pipes) {
      if (!p.rigid) continue;
      const other = p.from.device === cur ? p.to.device : p.to.device === cur ? p.from.device : null;
      if (other && !seen.has(other)) {
        seen.add(other);
        todo.push(other);
      }
    }
  }
  return seen;
}

interface FreePort {
  dev: PlumbDevice;
  port: string;
  at: Vec;
  dir: Vec;
  conn: Conn;
}
const freePorts = (panel: PlumbPanel, d: PlumbDevice): FreePort[] =>
  devicePorts(d).flatMap((p) => {
    if (portUsed(panel, d.id, p.id)) return [];
    const g = portGeometry(d, p.id);
    return g ? [{ dev: d, port: p.id, at: g.at, dir: g.dir, conn: p.conn }] : [];
  });
const facing = (a: Vec, b: Vec) => a.x + b.x === 0 && a.y + b.y === 0;

/** The movement that brings a free thread of the group onto a thread it screws into, when one is within `tol` mm. */
export function snapCluster(panel: PlumbPanel, ids: Set<string>, tol = 24): Vec | null {
  let best: { d: number; v: Vec } | null = null;
  const mine = panel.devices.filter((d) => ids.has(d.id)).flatMap((d) => freePorts(panel, d));
  const others = panel.devices.filter((d) => !ids.has(d.id)).flatMap((d) => freePorts(panel, d));
  for (const a of mine) {
    for (const b of others) {
      if (!mates(a.conn, b.conn) || !facing(a.dir, b.dir)) continue;
      const v = { x: b.at.x - a.at.x, y: b.at.y - a.at.y };
      const dist = Math.hypot(v.x, v.y);
      if (dist <= tol && (!best || dist < best.d)) best = { d: dist, v };
    }
  }
  return best?.v ?? null;
}

/** Screws together every pair of threads of the group that now lie on each other. Returns how many joints were made. */
export function joinTouching(panel: PlumbPanel, ids: Set<string>): number {
  let made = 0;
  for (const a of panel.devices.filter((d) => ids.has(d.id)).flatMap((d) => freePorts(panel, d))) {
    if (portUsed(panel, a.dev.id, a.port)) continue;
    for (const b of panel.devices.filter((d) => d.id !== a.dev.id).flatMap((d) => freePorts(panel, d))) {
      if (!mates(a.conn, b.conn) || !facing(a.dir, b.dir) || Math.hypot(a.at.x - b.at.x, a.at.y - b.at.y) > 2 || portUsed(panel, b.dev.id, b.port)) continue;
      const svc = (r: PlumbPortRef): PlumbService | 'any' => devicePorts(panel.devices.find((d) => d.id === r.device)!).find((q) => q.id === r.port)?.service ?? 'any';
      const ra = { device: a.dev.id, port: a.port };
      const rb = { device: b.dev.id, port: b.port };
      const sv = svc(ra) !== 'any' ? svc(ra) : svc(rb) !== 'any' ? svc(rb) : 'cold';
      panel.pipes.push({ id: plumbUid('wq'), service: sv as PlumbService, material: 'pex', dn: 16, from: ra, to: rb, rigid: true });
      made++;
      break;
    }
  }
  return made;
}

/** Takes a device out of the assembly: its joints are opened. */
export function unjoin(panel: PlumbPanel, id: string): number {
  const before = panel.pipes.length;
  panel.pipes = panel.pipes.filter((p) => !(p.rigid && (p.from.device === id || p.to.device === id)));
  return before - panel.pipes.length;
}

/** Turns the device and everything screwed to it a quarter turn, clockwise, about the centre of the device. */
export function rotateCluster(panel: PlumbPanel, id: string) {
  const ids = clusterOf(panel, id);
  const first = panel.devices.find((d) => d.id === id);
  if (!first) return;
  const s0 = deviceSize(first);
  const pivot = { x: first.x + s0.w / 2, y: first.y + s0.h / 2 };
  for (const d of panel.devices.filter((x) => ids.has(x.id))) {
    const s = deviceSize(d);
    const c = { x: d.x + s.w / 2 - pivot.x, y: d.y + s.h / 2 - pivot.y };
    d.rot = (((d.rot ?? 0) + 90) % 360 || undefined) as PlumbDevice['rot'];
    const n = deviceSize(d);
    d.x = Math.round(pivot.x - c.y - n.w / 2);
    d.y = Math.round(pivot.y + c.x - n.h / 2);
  }
}

const FAMILY_NAME: Record<PressFamily, string> = { pex: 'PEX / multilayer', copper: 'Copper', stainless: 'Stainless steel' };

/**
 * Pipes that end on a thread get a brass to press adapter screwed on: the adapter takes the pipe, the pipe size moves to the nearest size the
 * press fitting comes in. Returns how many adapters were fitted.
 */
export function fitAdapters(panel: PlumbPanel): number {
  let n = 0;
  for (const pipe of panel.pipes.filter((q) => !q.rigid)) {
    const fam = pressFamily(pipe.material);
    for (const end of ['from', 'to'] as const) {
      const ref = pipe[end];
      const dev = panel.devices.find((d) => d.id === ref.device);
      if (!dev || dev.link || !fam) continue;
      const conn = portConn(dev, ref.port);
      if (conn.t !== 'thread') continue;
      const g = portGeometry(dev, ref.port);
      if (!g) continue;
      const dn = PRESS_SIZES[fam].reduce((b, s) => (Math.abs(s - pipe.dn) < Math.abs(b - pipe.dn) ? s : b), PRESS_SIZES[fam][0]);
      pipe.dn = dn;
      pipe.material = pipe.material === 'pert' || pipe.material === 'pex' ? pipe.material : FAMILY_MATERIAL[fam];
      const ad = createDevice('adapter', 0, 0, { params: { mat: FAMILY_NAME[fam], dn, thread: thread(conn.size).id, gender: conn.g === 'm' ? 'female' : 'male' } });
      // its thread end faces the port: turn it so
      const want = g.side === 'l' ? 'r' : g.side === 'r' ? 'l' : g.side === 't' ? 'b' : 't';
      const sides = ['t', 'r', 'b', 'l'];
      const rot = (((sides.indexOf(want) - 1 + 4) % 4) * 90) % 360;
      if (rot) ad.rot = rot as PlumbDevice['rot'];
      const at0 = portGeometry(ad, 'b')!.at;
      ad.x = Math.round(g.at.x - at0.x);
      ad.y = Math.round(g.at.y - at0.y);
      panel.devices.push(ad);
      panel.pipes.push({ id: plumbUid('wq'), service: pipe.service, material: 'pex', dn: 16, from: { device: dev.id, port: ref.port }, to: { device: ad.id, port: 'b' }, rigid: true });
      pipe[end] = { device: ad.id, port: 'a' };
      n++;
    }
  }
  return n;
}

/** The material and size of a pipe between two ports: a press end or a drain socket says it, else the chosen one. */
export function pipeSpecFor(a: Conn, b: Conn, chosen: { material: string; dn: number }): { material: string; dn: number } {
  for (const c of [a, b]) {
    if (c.t === 'press') return { material: pressFamily(chosen.material) === c.fam ? chosen.material : FAMILY_MATERIAL[c.fam], dn: c.dn };
    if (c.t === 'socket') return { material: 'pvc-waste', dn: c.dn };
  }
  return chosen;
}

/**
 * Puts `next` against `prev`, in a row: its port `nextPort` on the port `prevPort` of the part before it (which faces right, as a row goes). Two
 * female threads get a brass nipple between them, two male ones a coupling. `next` is added to the panel, with the piece between when there is
 * one; the parts are screwed together. Returns every part added, in order.
 */
export function screwOn(panel: PlumbPanel, prev: PlumbDevice, prevPort: string, next: PlumbDevice, nextPort: string, nippleMm = 50): PlumbDevice[] {
  const pc = portConn(prev, prevPort);
  const nc = portConn(next, nextPort);
  const added: PlumbDevice[] = [];
  const place = (d: PlumbDevice, port: string, at: Vec) => {
    d.x = 0;
    d.y = 0;
    const g = portGeometry(d, port)!;
    d.x = Math.round(at.x - g.at.x);
    d.y = Math.round(at.y - g.at.y);
  };
  let from = prev;
  let fromPort = prevPort;
  if (!mates(pc, nc)) {
    if (pc.t !== 'thread' || nc.t !== 'thread' || pc.size !== nc.size) throw new Error(`${prev.kind}.${prevPort} does not join ${next.kind}.${nextPort}: ${connLabel(pc)} / ${connLabel(nc)}`);
    const mid = createDevice(pc.g === 'f' ? 'nipple' : 'coupling', 0, 0, { params: pc.g === 'f' ? { thread: pc.size, length: nippleMm } : { thread: pc.size } });
    place(mid, 'a', portGeometry(prev, prevPort)!.at);
    panel.devices.push(mid);
    added.push(mid);
    from = mid;
    fromPort = 'b';
  }
  place(next, nextPort, portGeometry(from, fromPort)!.at);
  panel.devices.push(next);
  added.push(next);
  joinTouching(panel, new Set(added.map((d) => d.id)));
  return added;
}

const STUB = 30;
const GRID = 10;

/** The route of a pipe between two ports: out of each port by a stub, then straight across with at most two bends. */
export function routePanelPipe(panel: PlumbPanel, p: PlumbPanelPipe): Vec[] | null {
  const da = panel.devices.find((d) => d.id === p.from.device);
  const db = panel.devices.find((d) => d.id === p.to.device);
  const a = da && portGeometry(da, p.from.port);
  const b = db && portGeometry(db, p.to.port);
  if (!a || !b) return null;
  const sa = { x: a.at.x + a.dir.x * STUB, y: a.at.y + a.dir.y * STUB };
  const sb = { x: b.at.x + b.dir.x * STUB, y: b.at.y + b.dir.y * STUB };
  const mid: Vec[] = [];
  if (p.nodes && p.nodes.length) {
    for (const n of p.nodes) mid.push(n);
  } else if (sa.x !== sb.x && sa.y !== sb.y) {
    // leave horizontally when the port faces sideways, else vertically; meet halfway
    if (a.dir.x !== 0) {
      const mx = Math.round((sa.x + sb.x) / 2 / GRID) * GRID;
      mid.push({ x: mx, y: sa.y }, { x: mx, y: sb.y });
    } else {
      const my = Math.round((sa.y + sb.y) / 2 / GRID) * GRID;
      mid.push({ x: sa.x, y: my }, { x: sb.x, y: my });
    }
  }
  return [a.at, sa, ...mid, sb, b.at];
}


/**
 * Moves a group of screwed together parts by (dx, dy) from where they were (`origin`), in 10 mm steps, the lead part kept on the board; a thread
 * near the thread it screws into pulls the group onto it (`free`: no pulling). Returns whether it snapped.
 */
export function moveGroup(panel: PlumbPanel, origin: Map<string, Vec>, leadId: string, dx: number, dy: number, free = false): boolean {
  const lead = panel.devices.find((d) => d.id === leadId);
  const o = origin.get(leadId);
  if (!lead || !o) return false;
  const size = panel.size ?? { w: 800, h: 1000, d: 200 };
  const ls = deviceSize(lead);
  const mx = Math.min(Math.max(Math.round(dx / GRID) * GRID, -o.x), Math.max(0, size.w - ls.w) - o.x);
  const my = Math.min(Math.max(Math.round(dy / GRID) * GRID, -o.y), Math.max(0, size.h - ls.h) - o.y);
  for (const d of panel.devices) {
    const p = origin.get(d.id);
    if (p) {
      d.x = p.x + mx;
      d.y = p.y + my;
    }
  }
  const v = free ? null : snapCluster(panel, new Set(origin.keys()));
  if (v) for (const d of panel.devices) if (origin.has(d.id)) (d.x += v.x), (d.y += v.y);
  return !!v;
}

/** A free place on the board for a new part (the first that does not touch another), or the top left corner when the board is full. */
export function freeSpot(panel: PlumbPanel, kind: string): Vec {
  const probe = createDevice(kind, 0, 0);
  const s = deviceSize(probe);
  const size = panel.size ?? { w: 800, h: 1000, d: 200 };
  const hit = (x: number, y: number) => panel.devices.some((d) => {
    const q = deviceSize(d);
    return x < d.x + q.w + 20 && d.x < x + s.w + 20 && y < d.y + q.h + 20 && d.y < y + s.h + 20;
  });
  for (let y = 20; y + s.h <= size.h; y += 20) for (let x = 20; x + s.w <= size.w; x += 20) if (!hit(x, y)) return { x, y };
  return { x: 0, y: 0 };
}

// ---------------------------------------------------------------- pipes that cross

const segDist = (p: Vec, q: Vec, r: Vec, s: Vec): number => {
  const cross = (a: Vec, b: Vec, c: Vec) => (b.x - a.x) * (c.y - a.y) - (b.y - a.y) * (c.x - a.x);
  const d1 = cross(r, s, p);
  const d2 = cross(r, s, q);
  const d3 = cross(p, q, r);
  const d4 = cross(p, q, s);
  if (((d1 > 0 && d2 < 0) || (d1 < 0 && d2 > 0)) && ((d3 > 0 && d4 < 0) || (d3 < 0 && d4 > 0))) return 0; // they cross
  const pt = (a: Vec, b: Vec, c: Vec) => {
    const l2 = (b.x - a.x) ** 2 + (b.y - a.y) ** 2;
    const t = l2 ? Math.max(0, Math.min(1, ((c.x - a.x) * (b.x - a.x) + (c.y - a.y) * (b.y - a.y)) / l2)) : 0;
    return Math.hypot(c.x - (a.x + t * (b.x - a.x)), c.y - (a.y + t * (b.y - a.y)));
  };
  return Math.min(pt(p, q, r), pt(p, q, s), pt(r, s, p), pt(r, s, q));
};

/** How close two pipes come on the board, mm between their surfaces (0 or less: they cross or touch). */
function pipeGap(a: Vec[], da: number, b: Vec[], db: number): number {
  let best = Infinity;
  for (let i = 0; i + 1 < a.length; i++) for (let j = 0; j + 1 < b.length; j++) best = Math.min(best, segDist(a[i], a[i + 1], b[j], b[j + 1]));
  return best - (da + db) / 2;
}

export interface PipeLayers {
  /** Layer of each pipe: 0 runs on the pipe axis, a pipe that has to cross another goes over it on the next layer. */
  layer: Record<string, number>;
  /** Height of each layer above the board, mm: far enough apart that pipes of different layers never touch. */
  z: number[];
}

/**
 * Pipes never go through each other. Pipes are laid in one plane; where two would cross (or run into each other) one of them goes on
 * top of the other, on the next layer. The layers are the colours of a greedy colouring of the pipes that meet.
 */
export function pipeLayers(panel: PlumbPanel, axisZ: number): PipeLayers {
  const pipes = panel.pipes.filter((p) => !p.rigid);
  const paths = new Map(pipes.map((p) => [p.id, routePanelPipe(panel, p)] as const));
  const layer: Record<string, number> = {};
  for (const p of pipes) {
    const mine = paths.get(p.id);
    if (!mine) continue;
    const used = new Set<number>();
    for (const q of pipes) {
      const other = paths.get(q.id);
      if (q.id === p.id || !other || layer[q.id] === undefined) continue;
      if (pipeGap(mine, p.dn, other, q.dn) < 2) used.add(layer[q.id]);
    }
    let l = 0;
    while (used.has(l)) l++;
    layer[p.id] = l;
  }
  const levels = Math.max(-1, ...Object.values(layer)) + 1;
  const z = [axisZ];
  for (let l = 1; l < levels; l++) {
    const widest = (k: number) => Math.max(0, ...pipes.filter((p) => layer[p.id] === k).map((p) => p.dn));
    z.push(z[l - 1] + (widest(l - 1) + widest(l)) / 2 + 6);
  }
  return { layer, z };
}

/** Devices a pipe runs through (not the two it ends on): their names. A pipe goes round a device, not through it. */
export function pipeCollisions(panel: PlumbPanel): { pipe: string; device: string }[] {
  const out: { pipe: string; device: string }[] = [];
  for (const p of panel.pipes) {
    if (p.rigid) continue;
    const path = routePanelPipe(panel, p);
    if (!path) continue;
    for (const d of panel.devices) {
      if (d.id === p.from.device || d.id === p.to.device || d.link) continue;
      const s = deviceSize(d);
      const r = { x0: d.x + 2, y0: d.y + 2, x1: d.x + s.w - 2, y1: d.y + s.h - 2 };
      const inside = (v: Vec) => v.x > r.x0 && v.x < r.x1 && v.y > r.y0 && v.y < r.y1;
      const hits = path.some((v, i) => {
        if (i === 0) return false;
        const a = path[i - 1];
        // sample the segment: pipes run along the grid, so a few steps are enough
        const n = Math.max(2, Math.ceil(Math.hypot(v.x - a.x, v.y - a.y) / 10));
        return Array.from({ length: n + 1 }, (_, k) => ({ x: a.x + ((v.x - a.x) * k) / n, y: a.y + ((v.y - a.y) * k) / n })).some(inside);
      });
      if (hits) out.push({ pipe: p.id, device: d.id });
    }
  }
  return out;
}
