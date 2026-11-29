// Turns a placed device into a three.js solid: carved from the outlines of its art (left, top and front with their mirror
// images), with every face coloured and decorated with the shapes the device's art has on it. Geometry is cached per outline,
// textures per drawing.
import * as THREE from 'three';
import { carve, VIEW_ORDER, type CarveMesh, type SignedDistance, type Silhouette, type ViewName } from '../model/carve';
import { configFor, drawShapes, faceBackground, facesOf, primsToSvg, sdfOf, silhouetteOf, type Prim } from '../model/deviceArt';
import type { Placed } from '../model/geometry';
import { configKeyOf, deviceContexts } from '../render/deviceView';
import { FACE_NAMES, type ConfigOutlines, type FaceName } from '../model/types';

const PX_PER_MM = 10;
const MAX_TEX = 1024;
const geometryCache = new Map<string, THREE.BufferGeometry>();

/** A short fingerprint of a text, to key caches by what a drawing contains (so editing it in the designer shows at once). */
export function fingerprint(text: string): string {
  let h = 5381;
  for (let i = 0; i < text.length; i++) h = ((h << 5) + h + text.charCodeAt(i)) | 0;
  return `${text.length}:${(h >>> 0).toString(36)}`;
}

/** The outlines and size of a placed device in the configuration it has. */
export function deviceConfig(p: Placed): ConfigOutlines {
  return configFor(p.asset.art, configKeyOf(p.item, p.def), p.w0 ?? p.w);
}

function toGeometry(m: CarveMesh, w: number, h: number): THREE.BufferGeometry {
  const g = new THREE.BufferGeometry();
  g.setAttribute('position', new THREE.BufferAttribute(m.positions, 3));
  g.setAttribute('uv', new THREE.BufferAttribute(m.uvs, 2));
  g.setIndex(new THREE.BufferAttribute(m.indices, 1));
  for (const grp of m.groups) g.addGroup(grp.start, grp.count, VIEW_ORDER.indexOf(grp.view));
  g.translate(-w / 2, -h / 2, 0);
  g.setAttribute('normal', new THREE.BufferAttribute(m.normals, 3));
  return g;
}

/** The solid of a device: carved from the silhouettes of its six outlines, centred in x and y, back at z = 0 and front at z = depth. */
export function deviceGeometry(p: Placed): THREE.BufferGeometry {
  const cfg = deviceConfig(p);
  const faces = facesOf(cfg);
  const key = `${p.def.id}|${cfg.w}|${cfg.h}|${cfg.d}|${fingerprint(JSON.stringify([cfg.left, cfg.top, cfg.front]))}`;
  let g = geometryCache.get(key);
  if (!g) {
    const views: Partial<Record<ViewName, Silhouette>> = {};
    const sdfs: Partial<Record<ViewName, SignedDistance>> = {};
    const cuts: Partial<Record<ViewName, { u: number[]; v: number[] }>> = {};
    for (const name of FACE_NAMES) {
      views[name] = silhouetteOf(faces[name].outline);
      sdfs[name] = sdfOf(faces[name].outline);
      cuts[name] = { u: faces[name].outline.points.map((p) => p.x), v: faces[name].outline.points.map((p) => p.y) };
    }
    g = toGeometry(carve({ w: cfg.w, h: cfg.h, d: cfg.d, views, sdfs, cuts }), cfg.w, cfg.h);
    geometryCache.set(key, g);
  }
  return g;
}

// ---------------------------------------------------------------- the drawings of the faces

function rasterize(svg: string, wMm: number, hMm: number): Promise<HTMLCanvasElement> {
  const k = Math.min(PX_PER_MM, MAX_TEX / Math.max(wMm, hMm));
  const canvas = document.createElement('canvas');
  canvas.width = Math.max(1, Math.round(wMm * k));
  canvas.height = Math.max(1, Math.round(hMm * k));
  return new Promise((resolve, reject) => {
    const img = new Image();
    img.onload = () => {
      canvas.getContext('2d')!.drawImage(img, 0, 0, canvas.width, canvas.height);
      resolve(canvas);
    };
    img.onerror = () => reject(new Error('The drawing could not be rendered.'));
    img.src = `data:image/svg+xml;charset=utf-8,${encodeURIComponent(svg)}`;
  });
}

/** The drawing of one face as SVG text: its colour, the outline, the shapes in the state of the item. */
export function faceSvg(p: Placed, face: FaceName, marking: string): { svg: string; w: number; h: number } {
  const cfg = deviceConfig(p);
  const view = facesOf(cfg)[face];
  const art = p.asset.art;
  const { base, forPole } = deviceContexts({ placed: p, marking });
  const tiles = p.def.poleMode === 'none' ? 0 : p.kinds.length;
  const fa = art.faces[face];
  // no outline stroke in 3D and the colour right up to the edge of the drawing, so the surfaces along arcs and slopes, which sample the
  // texture next to the outline, do not show lines
  const bg = faceBackground(fa, view.outline, base);
  if (bg.tag === 'path') bg.stroke = 'none';
  const prims: Prim[] = [
    { tag: 'rect', x: 0, y: 0, w: view.w, h: view.h, rx: 0, fill: bg.tag === 'path' ? bg.fill : '#e5e7eb', stroke: 'none', strokeWidth: 0, opacity: 1 },
    bg,
    ...drawShapes(fa.shapes, { ctx: base, tiles, axis: p.def.tileAxis === 'y' ? 'y' : 'x', tile: art.tile, poleCtx: forPole }),
  ];
  return { svg: `<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 ${view.w} ${view.h}" width="${view.w}" height="${view.h}">${primsToSvg(prims)}</svg>`, w: view.w, h: view.h };
}

const textureCache = new Map<string, Promise<THREE.Texture>>();
function textureOf(key: string, make: () => Promise<HTMLCanvasElement>): Promise<THREE.Texture> {
  let t = textureCache.get(key);
  if (!t) {
    t = make().then((c) => {
      const tex = new THREE.CanvasTexture(c);
      tex.colorSpace = THREE.SRGBColorSpace;
      tex.anisotropy = 4;
      return tex;
    });
    textureCache.set(key, t);
  }
  return t;
}

const bodyMaterial = (color: string) => new THREE.MeshStandardMaterial({ color: /^#[0-9a-f]{3,8}$/i.test(color) ? color : '#e5e7eb', roughness: 0.55 });

/**
 * A mesh of the device with the colour of each face at once; the drawings (shapes, labels, terminals) arrive asynchronously
 * (`onChange` is called each time something was updated, so the caller can redraw).
 */
export function buildDeviceMesh(p: Placed, marking: string, onChange: () => void): THREE.Mesh {
  const art = p.asset.art;
  const mats = FACE_NAMES.map((n) => bodyMaterial(art.faces[n].fill));
  // VIEW_ORDER is front, back, left, right, top, bottom
  const mesh = new THREE.Mesh(deviceGeometry(p), VIEW_ORDER.map((v) => mats[FACE_NAMES.indexOf(v)]));
  for (const name of FACE_NAMES) {
    const { svg, w, h } = faceSvg(p, name, marking);
    void textureOf(`${p.def.id}|${name}|${fingerprint(svg)}`, () => rasterize(svg, w, h)).then((tex) => {
      const m = mats[FACE_NAMES.indexOf(name)];
      m.map = tex;
      m.color.set(0xffffff);
      m.needsUpdate = true;
      onChange();
    }, () => {});
  }
  return mesh;
}
