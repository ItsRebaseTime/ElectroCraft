// Builds the solid of a device from orthographic silhouettes ("silhouette carving"): a point belongs to the device when it lies
// inside the outline of every view that was given. The result is voxel-sampled and meshed with greedy quads, each face
// carrying the texture coordinates of the view that looks at it. Pure maths: no three.js, no canvas.

export type ViewName = 'front' | 'back' | 'left' | 'right' | 'top' | 'bottom';
/** Order of the face groups of a carved mesh: the direction each looks at is +z, -z, -x, +x, +y, -y. */
export const VIEW_ORDER: ViewName[] = ['front', 'back', 'left', 'right', 'top', 'bottom'];

/** Is the point (u right, v down, in mm from the top left of the drawing) inside the outline? */
export type Silhouette = (u: number, v: number) => boolean;

export interface CarveInput {
  /** Width (x), height (y, up) and depth (z, the back at 0 and the front at `d`) in mm. */
  w: number;
  h: number;
  d: number;
  /** Outlines per view; a missing view does not cut anything. */
  views: Partial<Record<ViewName, Silhouette>>;
  /**
   * Signed distance to the outline of a view with the outward normal there (negative inside), in the units of the drawing.
   * It smooths the surface: the corners of the voxel staircase on arcs and slopes are moved onto the true outline and get its normal.
   */
  sdfs?: Partial<Record<ViewName, SignedDistance>>;
  /** Coordinates of the corners of every outline (in the units of its drawing): the voxel grid has a line at each, so straight edges are exact. */
  cuts?: Partial<Record<ViewName, { u: number[]; v: number[] }>>;
  /** Largest number of voxels (default 600 000): bigger solids are sampled more coarsely. */
  maxVoxels?: number;
  /** Smallest voxel in mm (default 1). */
  minStep?: number;
  /** Maps a height on the front face (mm from the top) to the height in the front drawing it shows, so the drawing can be fitted to the faceplate. */
  frontV?: (v: number) => number;
}

export type SignedDistance = (u: number, v: number) => { d: number; nu: number; nv: number };

export interface CarveMesh {
  /** Vertex positions in mm: x right, y up, z towards the viewer; the box is 0..w, 0..h, 0..d. */
  positions: Float32Array;
  /** Texture coordinates (0..1 over the drawing of the view the face belongs to, v up). */
  uvs: Float32Array;
  /** One unit normal per vertex: smooth along arcs and slopes, the face normal elsewhere. */
  normals: Float32Array;
  indices: Uint32Array;
  /** One range of `indices` per view that has faces, in VIEW_ORDER. */
  groups: { view: ViewName; start: number; count: number }[];
}

/** Size of the drawing of a view for a device of this size (mm). */
export function viewSize(view: ViewName, w: number, h: number, d: number): { u: number; v: number } {
  if (view === 'front' || view === 'back') return { u: w, v: h };
  if (view === 'left' || view === 'right') return { u: d, v: h };
  return { u: w, v: d };
}

/** Where a point of the solid shows in the drawing of a view (u right, v down). The front is seen from +z, the left from -x ... */
export function viewCoords(view: ViewName, x: number, y: number, z: number, w: number, h: number, d: number): [number, number] {
  switch (view) {
    case 'front':
      return [x, h - y];
    case 'back':
      return [w - x, h - y];
    case 'left':
      return [z, h - y];
    case 'right':
      return [d - z, h - y];
    case 'top':
      return [x, d - z];
    case 'bottom':
      return [x, z];
  }
}

/** A drawing that repeats every `tile` mm along u (one pole tile drawn, a device of several poles). */
export const tiled = (sil: Silhouette, tile: number): Silhouette => (u, v) => sil(tile > 0 ? ((u % tile) + tile) % tile : u, v);

export function carve(input: CarveInput): CarveMesh {
  const { w, h, d, views } = input;
  const max = input.maxVoxels ?? 600_000;
  // about one millimetre per voxel, coarser when the solid is large
  const step = Math.max(input.minStep ?? 1, Math.cbrt((w * h * d) / max));
  // grid lines: the ends, a line at every corner of the outlines (so flat faces are exact), then no cell wider than the step
  const lines: [number[], number[], number[]] = [[], [], []];
  for (const v of VIEW_ORDER) {
    const c = input.cuts?.[v];
    if (!c) continue;
    for (const u of c.u) lines[v === 'left' ? 2 : v === 'right' ? 2 : 0].push(v === 'back' ? w - u : v === 'right' ? d - u : u);
    for (const vv of c.v) {
      if (v === 'top') lines[2].push(d - vv);
      else if (v === 'bottom') lines[2].push(vv);
      else lines[1].push(h - vv);
    }
  }
  const sizes3 = [w, h, d];
  const axes = lines.map((l, k) => {
    const all = [0, sizes3[k], ...l.filter((x) => x > 0.01 && x < sizes3[k] - 0.01)].sort((p, q) => p - q);
    const uniq: number[] = [];
    for (const x of all) if (!uniq.length || x - uniq[uniq.length - 1] > 0.02) uniq.push(x);
    uniq[uniq.length - 1] = sizes3[k];
    const out = [uniq[0]];
    for (let i = 1; i < uniq.length; i++) {
      const parts = Math.max(1, Math.round((uniq[i] - uniq[i - 1]) / step));
      for (let t = 1; t <= parts; t++) out.push(uniq[i - 1] + ((uniq[i] - uniq[i - 1]) * t) / parts);
    }
    return out;
  });
  const [axX, axY, axZ] = axes;
  const nx = axX.length - 1;
  const ny = axY.length - 1;
  const nz = axZ.length - 1;
  const cellMid = (k: number, i: number) => (axes[k][i] + axes[k][i + 1]) / 2;
  const solid = new Uint8Array(nx * ny * nz);
  const at = (i: number, j: number, k: number) => (i < 0 || j < 0 || k < 0 || i >= nx || j >= ny || k >= nz ? 0 : solid[(k * ny + j) * nx + i]);
  const active = VIEW_ORDER.filter((v) => views[v]);
  // every outline only depends on two coordinates: sample each once, then the solid is the intersection of the masks
  const dimOf = (v: ViewName): [number, number] => (v === 'front' || v === 'back' ? [nx, ny] : v === 'left' || v === 'right' ? [nz, ny] : [nx, nz]);
  const masks = new Map<ViewName, Uint8Array>();
  for (const v of active) {
    const [na, nb] = dimOf(v);
    const m = new Uint8Array(na * nb);
    for (let b = 0; b < nb; b++) {
      for (let a = 0; a < na; a++) {
        // the cell centre, in the coordinates of the solid
        const x = v === 'front' || v === 'back' || v === 'top' || v === 'bottom' ? cellMid(0, a) : 0;
        const y = v === 'front' || v === 'back' || v === 'left' || v === 'right' ? cellMid(1, b) : 0;
        const z = v === 'left' || v === 'right' ? cellMid(2, a) : v === 'top' || v === 'bottom' ? cellMid(2, b) : 0;
        const [u, vv] = viewCoords(v, x, y, z, w, h, d);
        m[b * na + a] = views[v]!(u, vv) ? 1 : 0;
      }
    }
    masks.set(v, m);
  }
  const mf = masks.get('front');
  const mb = masks.get('back');
  const ml = masks.get('left');
  const mr = masks.get('right');
  const mt = masks.get('top');
  const mo = masks.get('bottom');
  for (let k = 0; k < nz; k++) {
    for (let j = 0; j < ny; j++) {
      for (let i = 0; i < nx; i++) {
        if (mf && !mf[j * nx + i]) continue;
        if (mb && !mb[j * nx + i]) continue;
        if (ml && !ml[j * nz + k]) continue;
        if (mr && !mr[j * nz + k]) continue;
        if (mt && !mt[k * nx + i]) continue;
        if (mo && !mo[k * nx + i]) continue;
        solid[(k * ny + j) * nx + i] = 1;
      }
    }
  }

  const pos: number[] = [];
  const uv: number[] = [];
  const nrm: number[] = [];
  const idx: number[] = [];
  const groups: CarveMesh['groups'] = [];
  const n = [nx, ny, nz];
  const sdfViews = VIEW_ORDER.filter((v) => input.sdfs?.[v]);
  const tol = Math.max(...axes.map((ax) => Math.max(...ax.slice(1).map((x, i) => x - ax[i]))));
  /** The true surface near a point of the staircase: its outward normal and the distance to it, when exactly one outline is near. */
  const surface = (x: number, y: number, z: number): { n: number[]; d: number } | null => {
    let found: { n: number[]; d: number } | null = null;
    for (const view of sdfViews) {
      const [u, vv] = viewCoords(view, x, y, z, w, h, d);
      const r = input.sdfs![view]!(u, vv);
      if (Math.abs(r.d) > tol) continue;
      const wn = view === 'front' ? [r.nu, -r.nv, 0] : view === 'back' ? [-r.nu, -r.nv, 0] : view === 'left' ? [0, -r.nv, r.nu] : view === 'right' ? [0, -r.nv, -r.nu] : view === 'top' ? [r.nu, 0, -r.nv] : [r.nu, 0, r.nv];
      // the mirror image of an outline is the same surface again; another surface is a crease: keep the voxel corner
      if (found && wn[0] * found.n[0] + wn[1] * found.n[1] + wn[2] * found.n[2] < 0.98) return null;
      if (!found) found = { n: wn, d: r.d };
    }
    return found;
  };
  // direction: the axis its normal is on, the sign, and the two axes of the face
  const dirs: { view: ViewName; a: number; sign: 1 | -1; b: number; c: number }[] = [
    { view: 'front', a: 2, sign: 1, b: 0, c: 1 },
    { view: 'back', a: 2, sign: -1, b: 0, c: 1 },
    { view: 'left', a: 0, sign: -1, b: 2, c: 1 },
    { view: 'right', a: 0, sign: 1, b: 2, c: 1 },
    { view: 'top', a: 1, sign: 1, b: 0, c: 2 },
    { view: 'bottom', a: 1, sign: -1, b: 0, c: 2 },
  ];
  const quads: { view: ViewName; pts: number[][]; ns: number[][]; ccw: boolean; flat: boolean }[] = [];
  const groupsOf: ViewName[] = [];
  const quadEnd: number[] = [];
  for (const { view, a, sign, b, c } of dirs) {
    const mask = new Uint8Array(n[b] * n[c]);
    for (let s = 0; s < n[a]; s++) {
      mask.fill(0);
      for (let q = 0; q < n[c]; q++) {
        for (let p = 0; p < n[b]; p++) {
          const cell = [0, 0, 0];
          cell[a] = s;
          cell[b] = p;
          cell[c] = q;
          const nb = [...cell];
          nb[a] += sign;
          if (at(cell[0], cell[1], cell[2]) && !at(nb[0], nb[1], nb[2])) {
            // 2: a face on an arc or slope, kept as single cells so its corners can follow the true outline
            let kind = 1;
            if (sdfViews.length) {
              const ctr = [0, 0, 0];
              ctr[a] = axes[a][sign === 1 ? s + 1 : s];
              ctr[b] = cellMid(b, p);
              ctr[c] = cellMid(c, q);
              const sf = surface(ctr[0], ctr[1], ctr[2]);
              if (sf) {
                const dot = sf.n[a] * sign;
                if (dot > 0.2 && dot < 0.995) kind = 2;
              }
            }
            mask[q * n[b] + p] = kind;
          }
        }
      }
      // greedy: grow a rectangle along b, then along c, while the cells are faces
      for (let q = 0; q < n[c]; q++) {
        for (let p = 0; p < n[b]; p++) {
          if (!mask[q * n[b] + p]) continue;
          const kind = mask[q * n[b] + p];
          let pw = 1;
          let qh = 1;
          if (kind === 1) {
            while (p + pw < n[b] && mask[q * n[b] + p + pw] === 1) pw++;
            outer: while (q + qh < n[c]) {
              for (let t = 0; t < pw; t++) if (mask[(q + qh) * n[b] + p + t] !== 1) break outer;
              qh++;
            }
          }
          for (let y = 0; y < qh; y++) for (let x = 0; x < pw; x++) mask[(q + y) * n[b] + p + x] = 0;
          const plane = axes[a][sign === 1 ? s + 1 : s];
          const corners: [number, number][] = [[p, q], [p + pw, q], [p + pw, q + qh], [p, q + qh]];
          const pts: number[][] = [];
          const ns: number[][] = [];
          const flat = [0, 0, 0];
          flat[a] = sign;
          for (const [cb, cc] of corners) {
            const v = [0, 0, 0];
            v[a] = plane;
            v[b] = axes[b][cb];
            v[c] = axes[c][cc];
            pts.push([...v]);
            let nv = flat;
            const sf = sdfViews.length ? surface(v[0], v[1], v[2]) : null;
            if (sf && sf.n[0] * flat[0] + sf.n[1] * flat[1] + sf.n[2] * flat[2] > 0.2) {
              nv = sf.n;
              for (let t = 0; t < 3; t++) v[t] -= sf.d * sf.n[t];
            }
            pts[pts.length - 1] = v;
            ns.push(nv);
          }
          // wind counter-clockwise seen from outside: flip when the first triangle's normal points inwards
          const e1 = [pts[1][0] - pts[0][0], pts[1][1] - pts[0][1], pts[1][2] - pts[0][2]];
          const e2 = [pts[2][0] - pts[0][0], pts[2][1] - pts[0][1], pts[2][2] - pts[0][2]];
          const cross = [e1[1] * e2[2] - e1[2] * e2[1], e1[2] * e2[0] - e1[0] * e2[2], e1[0] * e2[1] - e1[1] * e2[0]];
          quads.push({ view, pts, ns, ccw: cross[a] * sign > 0, flat: kind === 1 });
        }
      }
    }
    groupsOf.push(view);
    quadEnd.push(quads.length);
  }

  // vertices on the line of an edge of another quad would leave a hairline crack (a T-junction): put them into the edge
  const key = (axis: number, p: number[]) => `${axis}|${axis === 0 ? '' : Math.round(p[0] * 1000)}|${axis === 1 ? '' : Math.round(p[1] * 1000)}|${axis === 2 ? '' : Math.round(p[2] * 1000)}`;
  const onLine = new Map<string, number[]>();
  for (const q of quads) {
    for (const p of q.pts) {
      for (let ax = 0; ax < 3; ax++) {
        const k = key(ax, p);
        const l = onLine.get(k);
        if (l) l.push(p[ax]);
        else onLine.set(k, [p[ax]]);
      }
    }
  }
  const vs = (view: ViewName) => viewSize(view, w, h, d);
  let qi = 0;
  groupsOf.forEach((view, gi) => {
    const start = idx.length;
    for (; qi < quadEnd[gi]; qi++) {
      const q = quads[qi];
      // the polygon: the corners with the vertices that lie on its (straight, axis-parallel) edges
      const poly: { p: number[]; n: number[] }[] = [];
      for (let i = 0; i < 4; i++) {
        const p0 = q.pts[i];
        const p1 = q.pts[(i + 1) % 4];
        poly.push({ p: p0, n: q.ns[i] });
        if (!q.flat) continue;
        const ax = [0, 1, 2].find((k) => Math.abs(p1[k] - p0[k]) > 1e-6 && [0, 1, 2].every((o) => o === k || Math.abs(p1[o] - p0[o]) < 1e-6));
        if (ax === undefined) continue;
        const lo = Math.min(p0[ax], p1[ax]);
        const hi = Math.max(p0[ax], p1[ax]);
        const extra = Array.from(new Set((onLine.get(key(ax, p0)) ?? []).filter((x) => x > lo + 1e-4 && x < hi - 1e-4).map((x) => Math.round(x * 1000) / 1000))).sort((m, n) => (p1[ax] > p0[ax] ? m - n : n - m));
        for (const x of extra) {
          const p = [...p0];
          p[ax] = x;
          poly.push({ p, n: q.ns[i] });
        }
      }
      const base = pos.length / 3;
      for (const { p, n: nv } of poly) {
        pos.push(p[0], p[1], p[2]);
        nrm.push(nv[0], nv[1], nv[2]);
        const [u, vv0] = viewCoords(view, p[0], p[1], p[2], w, h, d);
        const vv = view === 'front' && input.frontV ? input.frontV(vv0) : vv0;
        uv.push(u / vs(view).u, 1 - vv / vs(view).v);
      }
      for (let i = 1; i < poly.length - 1; i++) {
        if (q.ccw) idx.push(base, base + i, base + i + 1);
        else idx.push(base, base + i + 1, base + i);
      }
    }
    if (idx.length > start) groups.push({ view, start, count: idx.length - start });
  });
  return { positions: new Float32Array(pos), uvs: new Float32Array(uv), normals: new Float32Array(nrm), indices: new Uint32Array(idx), groups };
}
