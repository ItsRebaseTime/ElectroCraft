import type { Roof, RoofFace, RoofLength, RoofNode } from './types';

const isObj = (v: unknown): v is Record<string, unknown> => !!v && typeof v === 'object' && !Array.isArray(v);
const fin = (v: unknown, lo: number, hi: number, d: number): number => (typeof v === 'number' && Number.isFinite(v) ? Math.min(hi, Math.max(lo, v)) : d);
const id = (v: unknown, taken: Set<string>, prefix: string): string => {
  let s = typeof v === 'string' && v ? v.slice(0, 40) : '';
  if (!s || taken.has(s)) s = `${prefix}${taken.size + 1}`;
  while (taken.has(s)) s += 'x';
  taken.add(s);
  return s;
};

/** A roof read from a file: numbers in range, faces and lengths that refer to nodes that are there. */
export function sanitizeRoof(raw: unknown): Roof | undefined {
  if (!isObj(raw) || !Array.isArray(raw.nodes) || !Array.isArray(raw.faces)) return undefined;
  const taken = new Set<string>();
  const nodes: RoofNode[] = [];
  for (const n of raw.nodes.slice(0, 500)) {
    if (!isObj(n)) continue;
    const node: RoofNode = { id: id(n.id, taken, 'n'), x: fin(n.x, -1e6, 1e6, 0), y: fin(n.y, -1e6, 1e6, 0), h: fin(n.h, -50_000, 50_000, 0) };
    if (n.fixed === true) node.fixed = true;
    nodes.push(node);
  }
  const have = new Set(nodes.map((n) => n.id));
  const ftaken = new Set<string>();
  const faces: RoofFace[] = [];
  for (const f of raw.faces.slice(0, 200)) {
    if (!isObj(f) || !Array.isArray(f.nodes)) continue;
    const ns = f.nodes.filter((x): x is string => typeof x === 'string' && have.has(x)).slice(0, 60);
    if (ns.length < 3) continue;
    const face: RoofFace = { id: id(f.id, ftaken, 'f'), nodes: ns };
    if (typeof f.name === 'string' && f.name) face.name = f.name.slice(0, 40);
    if (typeof f.pitchDeg === 'number') face.pitchDeg = fin(f.pitchDeg, 0, 89, 0);
    if (f.flat === true) face.flat = true;
    faces.push(face);
  }
  const ltaken = new Set<string>();
  const lengths: RoofLength[] = [];
  for (const l of Array.isArray(raw.lengths) ? raw.lengths.slice(0, 500) : []) {
    if (!isObj(l) || typeof l.a !== 'string' || typeof l.b !== 'string' || !have.has(l.a) || !have.has(l.b) || l.a === l.b) continue;
    const len: RoofLength = { id: id(l.id, ltaken, 'l'), a: l.a, b: l.b, mm: fin(l.mm, 1, 200_000, 1000) };
    if (l.hidden === true) len.hidden = true;
    lengths.push(len);
  }
  const roof: Roof = { nodes, faces, lengths, thicknessMm: fin(raw.thicknessMm, 10, 1000, 250), overhangMm: fin(raw.overhangMm, 0, 3000, 400) };
  if (typeof raw.parapetMm === 'number') roof.parapetMm = fin(raw.parapetMm, 0, 2000, 300);
  const im = raw.image;
  if (isObj(im) && typeof im.data === 'string' && im.data.startsWith('data:image/') && im.data.length < 12_000_000) {
    roof.image = { data: im.data, w: fin(im.w, 1, 20_000, 1), h: fin(im.h, 1, 20_000, 1), pxPerM: fin(im.pxPerM, 0.1, 100_000, 50), x: fin(im.x, -1e6, 1e6, 0), y: fin(im.y, -1e6, 1e6, 0) };
  }
  return roof;
}
