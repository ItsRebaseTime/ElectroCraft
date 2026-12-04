// Things that are laid in the building (pipes, cables) never pass through each other: where two of them cross, one goes over the other
// in an arch, as the wires do. Who goes over: a drain never does (it is fed by gravity and cannot go up and over, so it is routed
// first and keeps its line), the thinner one does, and of two alike the later one. Drawing only; the lengths are the real routes.
import type { Vec3 } from './route3d';

/** Something with a thickness laid along a 3D line. */
export interface Solid {
  id: string;
  pts: Vec3[];
  /** Radius, mm. */
  r: number;
  /** A drain: never goes over anything. */
  waste?: boolean;
}

const sub = (a: Vec3, b: Vec3): Vec3 => ({ x: a.x - b.x, y: a.y - b.y, z: a.z - b.z });
const add = (a: Vec3, b: Vec3, k = 1): Vec3 => ({ x: a.x + b.x * k, y: a.y + b.y * k, z: a.z + b.z * k });
const dot = (a: Vec3, b: Vec3) => a.x * b.x + a.y * b.y + a.z * b.z;
const len = (a: Vec3) => Math.hypot(a.x, a.y, a.z);
const unit = (a: Vec3): Vec3 => {
  const l = len(a) || 1;
  return { x: a.x / l, y: a.y / l, z: a.z / l };
};
const cross = (a: Vec3, b: Vec3): Vec3 => ({ x: a.y * b.z - a.z * b.y, y: a.z * b.x - a.x * b.z, z: a.x * b.y - a.y * b.x });

/** The closest points of two segments (fractions along each) and the distance between them. */
function closest(p1: Vec3, q1: Vec3, p2: Vec3, q2: Vec3): { s: number; t: number; dist: number } {
  const d1 = sub(q1, p1);
  const d2 = sub(q2, p2);
  const r = sub(p1, p2);
  const a = dot(d1, d1);
  const e = dot(d2, d2);
  const f = dot(d2, r);
  const clamp = (v: number) => Math.max(0, Math.min(1, v));
  let s: number;
  let t: number;
  if (a < 1e-9 && e < 1e-9) return { s: 0, t: 0, dist: len(r) };
  if (a < 1e-9) {
    s = 0;
    t = clamp(f / e);
  } else {
    const c = dot(d1, r);
    if (e < 1e-9) {
      t = 0;
      s = clamp(-c / a);
    } else {
      const b = dot(d1, d2);
      const den = a * e - b * b;
      s = den > 1e-9 ? clamp((b * f - c * e) / den) : 0;
      t = (b * s + f) / e;
      if (t < 0) {
        t = 0;
        s = clamp(-c / a);
      } else if (t > 1) {
        t = 1;
        s = clamp((b - c) / a);
      }
    }
  }
  const pa = add(p1, d1, s);
  const pb = add(p2, d2, t);
  return { s, t, dist: len(sub(pa, pb)) };
}

/** Does `me` go over `other` where they cross? */
export function goesOver(me: Solid, other: Solid): boolean {
  if (me.waste) return false;
  if (other.waste) return true;
  if (me.r !== other.r) return me.r < other.r;
  return me.id > other.id;
}

/** Room kept above what is crossed, mm. */
const GAP = 6;
/** Length of a stretch end where pipes meet (a junction): no crossing is counted there. */
const END = 50;

/**
 * The route of `me` with an arch at every place where it passes through one of `others` that it has to go over. `ceil` tells floor runs
 * (arch up) from ceiling runs (arch down); `mid` is where the room is, for a stretch on a wall (the arch leaves the wall).
 */
export function hopOver(me: Solid, others: Solid[], ceil: number, mid: Vec3): Vec3[] {
  const pts = me.pts;
  if (pts.length < 2) return pts;
  const hops: { seg: number; at: number; n: Vec3; lift: number; hw: number }[] = [];
  for (let i = 0; i + 1 < pts.length; i++) {
    const a = pts[i];
    const b = pts[i + 1];
    const L = len(sub(b, a));
    if (L < 2 * END) continue;
    const d1 = unit(sub(b, a));
    for (const o of others) {
      if (o.id === me.id || !goesOver(me, o)) continue;
      for (let j = 0; j + 1 < o.pts.length; j++) {
        const c = o.pts[j];
        const e = o.pts[j + 1];
        const Lo = len(sub(e, c));
        if (Lo < 1) continue;
        const k = closest(a, b, c, e);
        if (k.dist >= me.r + o.r - 1) continue;
        // where they meet at an end (a junction, a connection) they do not cross
        if (k.s * L < END || (1 - k.s) * L < END || k.t * Lo < END * 0.5 || (1 - k.t) * Lo < END * 0.5) continue;
        const d2 = unit(sub(e, c));
        const cr = cross(d1, d2);
        if (len(cr) < 0.2) continue; // running alongside each other, not crossing
        const horizontal = Math.abs(cr.y) > 0.9 * len(cr);
        let n: Vec3;
        if (horizontal) n = { x: 0, y: a.y < ceil / 2 ? 1 : -1, z: 0 };
        else {
          n = unit(cr);
          const here = add(a, d1, k.s * L);
          if (dot(sub(mid, here), n) < 0) n = { x: -n.x, y: -n.y, z: -n.z };
        }
        const here = add(a, d1, k.s * L);
        const there = add(c, d2, k.t * Lo);
        const lift = me.r + o.r + GAP - dot(sub(here, there), n);
        if (lift < 3) continue;
        hops.push({ seg: i, at: k.s * L, n, lift, hw: o.r + lift + 12 });
      }
    }
  }
  if (!hops.length) return pts;
  const out: Vec3[] = [];
  for (let i = 0; i + 1 < pts.length; i++) {
    const a = pts[i];
    const b = pts[i + 1];
    out.push(a);
    const L = len(sub(b, a));
    const d = unit(sub(b, a));
    let last = -Infinity;
    for (const h of hops.filter((x) => x.seg === i).sort((x, y) => x.at - y.at)) {
      if (h.at - h.hw < Math.max(last + 4, 4) || h.at + h.hw > L - 4) continue; // would overlap the one before or leave the stretch
      last = h.at + h.hw;
      const p = (t: number, up: number) => add(add(a, d, t), h.n, up);
      out.push(p(h.at - h.hw, 0), p(h.at - h.hw * 0.45, h.lift), p(h.at + h.hw * 0.45, h.lift), p(h.at + h.hw, 0));
    }
  }
  out.push(pts[pts.length - 1]);
  return out;
}
