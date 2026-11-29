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
  /** Largest number of voxels (default 6 000 000): bigger solids are sampled more coarsely. */
  maxVoxels?: number;
  /** Smallest voxel in mm (default 0.5). */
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
  const max = input.maxVoxels ?? 6_000_000;
  // half a millimetre per voxel, coarser when the solid is large
  const step = Math.max(input.minStep ?? 0.5, Math.cbrt((w * h * d) / max));
  const nx = Math.max(1, Math.round(w / step));
  const ny = Math.max(1, Math.round(h / step));
  const nz = Math.max(1, Math.round(d / step));
  const sx = w / nx;
  const sy = h / ny;
  const sz = d / nz;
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
        const x = v === 'front' || v === 'back' || v === 'top' || v === 'bottom' ? (a + 0.5) * sx : 0;
        const y = v === 'front' || v === 'back' || v === 'left' || v === 'right' ? (b + 0.5) * sy : 0;
        const z = v === 'left' || v === 'right' ? (a + 0.5) * sz : v === 'top' || v === 'bottom' ? (b + 0.5) * sz : 0;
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
  const sizes = [sx, sy, sz];
  const sdfViews = VIEW_ORDER.filter((v) => input.sdfs?.[v]);
  const tol = Math.max(sx, sy, sz);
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
  for (const { view, a, sign, b, c } of dirs) {
    const start = idx.length;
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
              ctr[a] = (sign === 1 ? s + 1 : s) * sizes[a];
              ctr[b] = (p + 0.5) * sizes[b];
              ctr[c] = (q + 0.5) * sizes[c];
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
          const plane = (sign === 1 ? s + 1 : s) * sizes[a];
          const corners: [number, number][] = [[p, q], [p + pw, q], [p + pw, q + qh], [p, q + qh]];
          const base = pos.length / 3;
          const pts: number[][] = [];
          const flat = [0, 0, 0];
          flat[a] = sign;
          for (const [cb, cc] of corners) {
            const v = [0, 0, 0];
            v[a] = plane;
            v[b] = cb * sizes[b];
            v[c] = cc * sizes[c];
            pts.push([...v]);
            let nv = flat;
            const sf = sdfViews.length ? surface(v[0], v[1], v[2]) : null;
            if (sf && sf.n[0] * flat[0] + sf.n[1] * flat[1] + sf.n[2] * flat[2] > 0.2) {
              nv = sf.n;
              for (let t = 0; t < 3; t++) v[t] -= sf.d * sf.n[t];
            }
            pos.push(v[0], v[1], v[2]);
            nrm.push(nv[0], nv[1], nv[2]);
            const [u, vv0] = viewCoords(view, v[0], v[1], v[2], w, h, d);
            const vv = view === 'front' && input.frontV ? input.frontV(vv0) : vv0;
            const vs = viewSize(view, w, h, d);
            uv.push(u / vs.u, 1 - vv / vs.v);
          }
          // wind counter-clockwise seen from outside: flip when the first triangle's normal points inwards
          const e1 = [pts[1][0] - pts[0][0], pts[1][1] - pts[0][1], pts[1][2] - pts[0][2]];
          const e2 = [pts[2][0] - pts[0][0], pts[2][1] - pts[0][1], pts[2][2] - pts[0][2]];
          const cross = [e1[1] * e2[2] - e1[2] * e2[1], e1[2] * e2[0] - e1[0] * e2[2], e1[0] * e2[1] - e1[1] * e2[0]];
          if (cross[a] * sign > 0) idx.push(base, base + 1, base + 2, base, base + 2, base + 3);
          else idx.push(base, base + 2, base + 1, base, base + 3, base + 2);
        }
      }
    }
    if (idx.length > start) groups.push({ view, start, count: idx.length - start });
  }
  return { positions: new Float32Array(pos), uvs: new Float32Array(uv), normals: new Float32Array(nrm), indices: new Uint32Array(idx), groups };
}
