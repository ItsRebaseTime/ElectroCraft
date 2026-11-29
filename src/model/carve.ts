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
  /** Largest number of voxels (default 600 000): bigger solids are sampled more coarsely. */
  maxVoxels?: number;
  /** Maps a height on the front face (mm from the top) to the height in the front drawing it shows, so the drawing can be fitted to the faceplate. */
  frontV?: (v: number) => number;
}

export interface CarveMesh {
  /** Vertex positions in mm: x right, y up, z towards the viewer; the box is 0..w, 0..h, 0..d. */
  positions: Float32Array;
  /** Texture coordinates (0..1 over the drawing of the view the face belongs to, v up). */
  uvs: Float32Array;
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
  const step = Math.max(1, Math.cbrt((w * h * d) / max));
  const nx = Math.max(1, Math.round(w / step));
  const ny = Math.max(1, Math.round(h / step));
  const nz = Math.max(1, Math.round(d / step));
  const sx = w / nx;
  const sy = h / ny;
  const sz = d / nz;
  const solid = new Uint8Array(nx * ny * nz);
  const at = (i: number, j: number, k: number) => (i < 0 || j < 0 || k < 0 || i >= nx || j >= ny || k >= nz ? 0 : solid[(k * ny + j) * nx + i]);
  const active = VIEW_ORDER.filter((v) => views[v]);
  for (let k = 0; k < nz; k++) {
    for (let j = 0; j < ny; j++) {
      for (let i = 0; i < nx; i++) {
        const x = (i + 0.5) * sx;
        const y = (j + 0.5) * sy;
        const z = (k + 0.5) * sz;
        let inside = true;
        for (const v of active) {
          const [u, vv] = viewCoords(v, x, y, z, w, h, d);
          if (!views[v]!(u, vv)) {
            inside = false;
            break;
          }
        }
        if (inside) solid[(k * ny + j) * nx + i] = 1;
      }
    }
  }

  const pos: number[] = [];
  const uv: number[] = [];
  const idx: number[] = [];
  const groups: CarveMesh['groups'] = [];
  const n = [nx, ny, nz];
  const sizes = [sx, sy, sz];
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
          if (at(cell[0], cell[1], cell[2]) && !at(nb[0], nb[1], nb[2])) mask[q * n[b] + p] = 1;
        }
      }
      // greedy: grow a rectangle along b, then along c, while the cells are faces
      for (let q = 0; q < n[c]; q++) {
        for (let p = 0; p < n[b]; p++) {
          if (!mask[q * n[b] + p]) continue;
          let pw = 1;
          while (p + pw < n[b] && mask[q * n[b] + p + pw]) pw++;
          let qh = 1;
          outer: while (q + qh < n[c]) {
            for (let t = 0; t < pw; t++) if (!mask[(q + qh) * n[b] + p + t]) break outer;
            qh++;
          }
          for (let y = 0; y < qh; y++) for (let x = 0; x < pw; x++) mask[(q + y) * n[b] + p + x] = 0;
          const plane = (sign === 1 ? s + 1 : s) * sizes[a];
          const corners: [number, number][] = [[p, q], [p + pw, q], [p + pw, q + qh], [p, q + qh]];
          const base = pos.length / 3;
          const pts: number[][] = [];
          for (const [cb, cc] of corners) {
            const v = [0, 0, 0];
            v[a] = plane;
            v[b] = cb * sizes[b];
            v[c] = cc * sizes[c];
            pts.push(v);
            pos.push(v[0], v[1], v[2]);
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
  return { positions: new Float32Array(pos), uvs: new Float32Array(uv), indices: new Uint32Array(idx), groups };
}
