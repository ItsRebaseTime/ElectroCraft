// The places a cable or pipe can be put inside a building, as a grid of nodes 100 mm apart: in every wall (along the wall and up it), under the
// floor and above the ceiling (both over the plan). Walls are joined where they meet, a wall to the floor along its base and to the ceiling
// along its top; doors and windows, the stair holes and the zones where nothing may pass are blocked. A route is a path through this grid.
import { planSize } from '../floor';
import { slabOpenings } from '../stairs';
import { nearestOnWall, wallPointAt } from '../wallGeom';
import { ceilingHeight, flatOpenings, flatWalls, mmToPx, pointInPolygon, pxToMm, wallLengthMm, wallOutline } from '../walls';
import { floorBlockReason } from '../zones';
import type { FloorPlan, FloorWall, Vec } from '../types';

export const GRID = 100;
/** Room kept round a door or a window in a wall, mm. */
export const OPENING_MARGIN = 150;

export interface WallGrid {
  wall: FloorWall;
  /** Length in mm, the number of columns (along it) and rows (up it), and the height of the bottom row. */
  len: number;
  cols: number;
  rows: number;
  base: number;
  /** The first node of this wall. */
  off: number;
}

export interface Lattice {
  plan: FloorPlan;
  /** Floor and ceiling: columns and rows over the plan (mm / GRID). */
  W: number;
  H: number;
  ceil: number;
  walls: WallGrid[];
  total: number;
  /** Nodes nobody may use. */
  blocked: Uint8Array;
  /** The floor nodes that only the floor heating of a zone blocks (a drain, below the screed, may use them). */
  heated: Uint8Array;
  /** Floor and ceiling nodes under a wall (crossing a wall that way costs extra). */
  underWall: Uint8Array;
  /** Fixed links between nodes: a wall to the floor and the ceiling, a wall to the wall it meets. */
  links: Map<number, { to: number; cost: number }[]>;
}

const NEAR_PX = 0.75;

export const floorNode = (L: Lattice, ix: number, iy: number): number => Math.max(0, Math.min(L.H - 1, iy)) * L.W + Math.max(0, Math.min(L.W - 1, ix));
export const ceilingNode = (L: Lattice, ix: number, iy: number): number => L.W * L.H + floorNode(L, ix, iy);
export const wallNode = (g: WallGrid, col: number, row: number): number => g.off + Math.max(0, Math.min(g.cols - 1, col)) * g.rows + Math.max(0, Math.min(g.rows - 1, row));

export type Decoded = { layer: 'f'; ix: number; iy: number } | { layer: 'c'; ix: number; iy: number } | { layer: 'w'; g: WallGrid; col: number; row: number };

export function decode(L: Lattice, id: number): Decoded {
  const n = L.W * L.H;
  if (id < n) return { layer: 'f', ix: id % L.W, iy: Math.floor(id / L.W) };
  if (id < 2 * n) return { layer: 'c', ix: (id - n) % L.W, iy: Math.floor((id - n) / L.W) };
  let lo = 0;
  let hi = L.walls.length - 1;
  while (lo < hi) {
    const mid = (lo + hi + 1) >> 1;
    if (L.walls[mid].off <= id) lo = mid;
    else hi = mid - 1;
  }
  const g = L.walls[lo];
  const k = id - g.off;
  return { layer: 'w', g, col: Math.floor(k / g.rows), row: k % g.rows };
}

/** The place of a node in the plan frame (mm) and its height above the floor (mm). */
export function nodePos(L: Lattice, id: number): { x: number; y: number; h: number } {
  const d = decode(L, id);
  if (d.layer === 'f') return { x: d.ix * GRID, y: d.iy * GRID, h: 0 };
  if (d.layer === 'c') return { x: d.ix * GRID, y: d.iy * GRID, h: L.ceil };
  const p = wallPointAt(d.g.wall, Math.min(1, (d.col * GRID) / Math.max(d.g.len, 1)));
  return { x: pxToMm(L.plan, p.x), y: pxToMm(L.plan, p.y), h: d.g.base + d.row * GRID };
}

const toCell = (L: Lattice, p: Vec) => ({ ix: Math.round(pxToMm(L.plan, p.x) / GRID), iy: Math.round(pxToMm(L.plan, p.y) / GRID) });

export function buildLattice(plans: FloorPlan[], plan: FloorPlan): Lattice {
  const size = planSize(plan);
  const W = Math.ceil(pxToMm(plan, size.w) / GRID) + 1;
  const H = Math.ceil(pxToMm(plan, size.h) / GRID) + 1;
  const ceil = ceilingHeight(plan);
  const flat = flatWalls(plan).filter((w) => Math.hypot(w.x2 - w.x1, w.y2 - w.y1) > NEAR_PX);
  let off = 2 * W * H;
  const walls: WallGrid[] = flat.map((wall) => {
    const len = wallLengthMm(plan, wall);
    const base = wall.baseMm ?? 0;
    const g = { wall, len, cols: Math.max(2, Math.ceil(len / GRID) + 1), rows: Math.max(2, Math.ceil(wall.heightMm / GRID) + 1), base, off };
    off += g.cols * g.rows;
    return g;
  });
  const L: Lattice = { plan, W, H, ceil, walls, total: off, blocked: new Uint8Array(off), heated: new Uint8Array(off), underWall: new Uint8Array(W * H), links: new Map() };
  const link = (a: number, b: number, cost: number) => {
    (L.links.get(a) ?? L.links.set(a, []).get(a)!).push({ to: b, cost });
    (L.links.get(b) ?? L.links.set(b, []).get(b)!).push({ to: a, cost });
  };

  // doors, windows and openings block the wall around them; a door and an opening also leave the floor below them free
  const spans: { wall: string; from: number; to: number; door: boolean }[] = [];
  for (const o of flatOpenings(plan)) {
    const g = walls.find((q) => q.wall.id === o.wallId);
    if (!g) continue;
    const c = o.t * g.len;
    const from = c - o.widthMm / 2 - OPENING_MARGIN;
    const to = c + o.widthMm / 2 + OPENING_MARGIN;
    spans.push({ wall: g.wall.id, from, to, door: o.kind !== 'window' });
    for (let col = 0; col < g.cols; col++) {
      const s = col * GRID;
      if (s < from || s > to) continue;
      for (let row = 0; row < g.rows; row++) {
        const y = g.base + row * GRID;
        if (y >= o.sillMm - OPENING_MARGIN + g.base && y <= o.sillMm + o.heightMm + OPENING_MARGIN + g.base) L.blocked[wallNode(g, col, row)] = 1;
      }
    }
  }

  // the floor and the ceiling: stair holes and the zones where nothing may pass (floor)
  for (const h of slabOpenings(plans, plan)) {
    const poly = h.outline.map((q) => ({ x: mmToPx(plan, q.x), y: mmToPx(plan, q.z) }));
    for (let iy = 0; iy < H; iy++) for (let ix = 0; ix < W; ix++) {
      if (!pointInPolygon(poly, { x: mmToPx(plan, ix * GRID), y: mmToPx(plan, iy * GRID) })) continue;
      if (h.through === 'floor') L.blocked[floorNode(L, ix, iy)] = 1;
      else L.blocked[ceilingNode(L, ix, iy)] = 1;
    }
  }
  if (plan.zones?.length) {
    for (let iy = 0; iy < H; iy++) for (let ix = 0; ix < W; ix++) {
      const why = floorBlockReason(plan, { x: mmToPx(plan, ix * GRID), y: mmToPx(plan, iy * GRID) });
      if (why) L.blocked[floorNode(L, ix, iy)] = 1;
      if (why === 'heated') L.heated[floorNode(L, ix, iy)] = 1;
    }
  }

  // the cells under walls (not under a door or an opening)
  for (const g of walls) {
    const poly = wallOutline(plan, g.wall);
    const xs = poly.map((p) => pxToMm(plan, p.x));
    const ys = poly.map((p) => pxToMm(plan, p.y));
    for (let iy = Math.max(0, Math.floor(Math.min(...ys) / GRID)); iy <= Math.min(H - 1, Math.ceil(Math.max(...ys) / GRID)); iy++) {
      for (let ix = Math.max(0, Math.floor(Math.min(...xs) / GRID)); ix <= Math.min(W - 1, Math.ceil(Math.max(...xs) / GRID)); ix++) {
        const c = { x: mmToPx(plan, ix * GRID), y: mmToPx(plan, iy * GRID) };
        if (!pointInPolygon(poly, c)) continue;
        const s = nearestOnWall(g.wall, c).t * g.len;
        if (spans.some((q) => q.wall === g.wall.id && q.door && s >= q.from && s <= q.to)) continue;
        L.underWall[iy * W + ix] = 1;
      }
    }
  }

  // each wall joins the floor along its base and the ceiling along its top
  for (const g of walls) {
    for (let col = 0; col < g.cols; col++) {
      const p = wallPointAt(g.wall, Math.min(1, (col * GRID) / Math.max(g.len, 1)));
      const c = toCell(L, p);
      link(wallNode(g, col, 0), floorNode(L, c.ix, c.iy), 0);
      link(wallNode(g, col, g.rows - 1), ceilingNode(L, c.ix, c.iy), 0);
    }
  }
  // walls meet: at their ends (a corner, a curved wall's chords) and where one ends in the side of another
  const ends = (g: WallGrid, e: 1 | 2): Vec => (e === 1 ? { x: g.wall.x1, y: g.wall.y1 } : { x: g.wall.x2, y: g.wall.y2 });
  for (let i = 0; i < walls.length; i++) {
    for (let j = 0; j < walls.length; j++) {
      if (i === j) continue;
      const a = walls[i];
      const b = walls[j];
      for (const ea of [1, 2] as const) {
        const pa = ends(a, ea);
        const ca = ea === 1 ? 0 : a.cols - 1;
        let joined = false;
        for (const eb of [1, 2] as const) {
          const pb = ends(b, eb);
          if (Math.hypot(pa.x - pb.x, pa.y - pb.y) <= NEAR_PX) {
            joined = true;
            if (j > i) for (let row = 0; row < Math.min(a.rows, b.rows); row++) link(wallNode(a, ca, row), wallNode(b, eb === 1 ? 0 : b.cols - 1, row), 20);
          }
        }
        if (joined) continue;
        const n = nearestOnWall(b.wall, pa);
        if (n.dist <= NEAR_PX * 2 && n.t > 0.001 && n.t < 0.999) for (let row = 0; row < Math.min(a.rows, b.rows); row++) link(wallNode(a, ca, row), wallNode(b, Math.round((n.t * b.len) / GRID), row), 40);
      }
    }
  }
  return L;
}

/** The node of a wall nearest to a place on the wall face, at a height; unblocked when it can be (a device beside a door). */
export function wallTerminal(L: Lattice, p: Vec, heightMm: number, tolPx: number, shiftMm = 0): number | null {
  let best: { g: WallGrid; s: number; d: number; side: 1 | -1 } | null = null;
  for (const g of L.walls) {
    const n = nearestOnWall(g.wall, p);
    const surface = n.dist - mmToPx(L.plan, g.wall.thicknessMm) / 2;
    if (surface <= tolPx && (!best || n.dist < best.d)) {
      // which face: the side the point is on, the one that faces the room is +1 when it is on the normal (-uy, ux) of the wall
      const ux = g.wall.x2 - g.wall.x1;
      const uy = g.wall.y2 - g.wall.y1;
      const side: 1 | -1 = (p.x - n.point.x) * -uy + (p.y - n.point.y) * ux >= 0 ? 1 : -1;
      best = { g, s: n.t * g.len, d: n.dist, side };
    }
  }
  if (!best) return null;
  // a hot end is on the left of its device and a cold end on the right as you face the wall: along the wall that is the other way on the far face
  const col = Math.round((best.s + best.side * shiftMm) / GRID);
  const row = Math.round((heightMm - best.g.base) / GRID);
  return freeNear(L, best.g, col, row);
}

/** A free node of the wall at or near (col, row). */
function freeNear(L: Lattice, g: WallGrid, col: number, row: number): number {
  const c0 = Math.max(0, Math.min(g.cols - 1, col));
  const r0 = Math.max(0, Math.min(g.rows - 1, row));
  for (let r = 0; r < 12; r++) {
    for (let dc = -r; dc <= r; dc++) for (let dr = -r; dr <= r; dr++) {
      if (Math.max(Math.abs(dc), Math.abs(dr)) !== r) continue;
      const c = c0 + dc;
      const w = r0 + dr;
      if (c < 0 || w < 0 || c >= g.cols || w >= g.rows) continue;
      if (!L.blocked[wallNode(g, c, w)]) return wallNode(g, c, w);
    }
  }
  return wallNode(g, c0, r0);
}

export function floorTerminal(L: Lattice, p: Vec): number {
  const c = toCell(L, p);
  return floorNode(L, c.ix, c.iy);
}
export function ceilingTerminal(L: Lattice, p: Vec): number {
  const c = toCell(L, p);
  return ceilingNode(L, c.ix, c.iy);
}
