import type { RouteSeg } from '../types';

const num = (v: unknown) => typeof v === 'number' && Number.isFinite(v);

/** A route read from a file: pieces in a wall, under the floor or above the ceiling, with numbers in range. */
export function sanitizeSegs(raw: unknown, wallIds?: Set<string>): RouteSeg[] | null {
  if (!Array.isArray(raw) || !raw.length || raw.length > 400) return null;
  const out: RouteSeg[] = [];
  for (const s of raw) {
    if (!s || typeof s !== 'object' || !['w', 'f', 'c'].includes((s as RouteSeg).k) || !Array.isArray((s as RouteSeg).p)) return null;
    const k = (s as RouteSeg).k;
    const wall = typeof (s as RouteSeg).wall === 'string' ? (s as RouteSeg).wall!.slice(0, 60) : undefined;
    if (k === 'w' && (!wall || (wallIds && !wallIds.has(wall.split('~')[0])))) return null; // a wall that is gone: the route is not valid
    const p: [number, number][] = [];
    for (const q of (s as RouteSeg).p.slice(0, 2000)) {
      if (!Array.isArray(q) || !num(q[0]) || !num(q[1]) || Math.abs(q[0]) > 1e6 || Math.abs(q[1]) > 1e6) return null;
      p.push([Math.round(q[0] * 100) / 100, Math.round(q[1] * 100) / 100]);
    }
    if (!p.length) return null;
    out.push(k === 'w' ? { k, wall, p } : { k, p });
  }
  return out;
}
