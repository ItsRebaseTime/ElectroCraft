// Turns a placed device into a three.js solid: carved from its outlines, with the front artwork (the same drawing the flat
// editor shows) and any side drawings as textures. Geometry is cached per device kind and size, textures per look.
import { createElement } from 'react';
import { renderToStaticMarkup } from 'react-dom/server';
import * as THREE from 'three';
import { carve, tiled, VIEW_ORDER, viewSize, type CarveMesh, type Silhouette, type ViewName } from '../model/carve';
import { deviceDepth } from '../model/deviceDims';
import { caseColorOf, defaultViews, faceBounds, frontMapper, profileOf, sideArt, zonesOf } from '../model/deviceViews';
import type { Placed } from '../model/geometry';
import { DeviceView } from '../render/svgAsset';
import { DEVICE_SIDE_VIEWS, type DeviceSideView } from '../model/types';

const PX_PER_MM = 5;
const MAX_TEX = 1024;

/** The outlines read from a module's own side drawings (alpha > 0 is solid), by defId; filled in by loadSideOutlines. */
const sideOutlines = new Map<string, Partial<Record<DeviceSideView, Silhouette>>>();
const geometryCache = new Map<string, THREE.BufferGeometry>();

/** A short fingerprint of a text, to key caches by what a drawing contains (so editing it in the designer shows at once). */
function fingerprint(text: string): string {
  let h = 5381;
  for (let i = 0; i < text.length; i++) h = ((h << 5) + h + text.charCodeAt(i)) | 0;
  return `${text.length}:${(h >>> 0).toString(36)}`;
}
const viewsKey = (p: Placed) => (p.def.views ? fingerprint(JSON.stringify(p.def.views)) : '');

function toGeometry(m: CarveMesh, w: number, h: number): THREE.BufferGeometry {
  const g = new THREE.BufferGeometry();
  g.setAttribute('position', new THREE.BufferAttribute(m.positions, 3));
  g.setAttribute('uv', new THREE.BufferAttribute(m.uvs, 2));
  g.setIndex(new THREE.BufferAttribute(m.indices, 1));
  for (const grp of m.groups) g.addGroup(grp.start, grp.count, VIEW_ORDER.indexOf(grp.view));
  g.translate(-w / 2, -h / 2, 0);
  g.computeVertexNormals();
  return g;
}

/** Width of one pole tile (the whole width for a fixed device): families are decided by this, so a 3P+N meter is the same as a 1P one. */
export const tileWidth = (p: Placed): number => {
  const w = p.w0 ?? p.w;
  return p.poleW > 0 ? Math.min(p.poleW, w) : w;
};

/** Where the terminals of a device are, as distances from its top edge (distinct rows), or undefined when it has none or is turned. */
function terminalRows(p: Placed, h: number): number[] | undefined {
  if (p.rot || !p.terminals.length) return undefined;
  const ys = p.terminals.map((t) => t.y - p.y).filter((y) => y >= -1 && y <= h + 1);
  return ys.length ? Array.from(new Set(ys.map((y) => Math.round(y * 2) / 2))).sort((a, b) => a - b) : undefined;
}

/** The solid of a device `w` x `h` mm (unrotated) standing on its back, centred in x and y, back at z = 0 and front at z = depth. */
export function deviceGeometry(p: Placed): THREE.BufferGeometry {
  const w = p.w0 ?? p.w;
  const h = p.h0 ?? p.h;
  const d = deviceDepth(p.def);
  const own = sideOutlines.get(`${p.def.id}|${viewsKey(p)}`);
  const terms = terminalRows(p, h);
  const profile = profileOf(p.def, tileWidth(p), h, d);
  // a stepped device: its drawing is fitted to the faceplate, the standard slot of the panel's cover
  let frontV: ((v: number) => number) | undefined;
  let fitKey = '';
  if (profile === 'modular' || profile === 'cased') {
    const bounds = faceBounds(frontSvg(p, '').svg, h, terms);
    frontV = frontMapper(h, zonesOf(p.def, profile, h, d), bounds);
    fitKey = `${bounds.a0.toFixed(1)},${bounds.a1.toFixed(1)}`;
  }
  const key = `${p.def.id}|${w}|${h}|${d}|${viewsKey(p)}|${own ? Object.keys(own).join(',') : ''}|${fitKey}`;
  let g = geometryCache.get(key);
  if (!g) {
    const views: Partial<Record<ViewName, Silhouette>> = { ...defaultViews(p.def, w, h, terms, tileWidth(p)) };
    for (const side of DEVICE_SIDE_VIEWS) if (own?.[side]) views[side] = tiled(own[side]!, side === 'left' || side === 'right' ? 0 : p.poleW);
    g = toGeometry(carve({ w, h, d, views, frontV }), w, h);
    geometryCache.set(key, g);
  }
  return g;
}

// ---------------------------------------------------------------- images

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

/** SVG text of the front of a placed device: the editor's own drawing of it. */
export function frontSvg(p: Placed, marking: string): { svg: string; w: number; h: number } {
  const w = p.w0 ?? p.w;
  const h = p.h0 ?? p.h;
  const flat: Placed = { ...p, x: 0, y: 0, w, h, rot: 0, w0: w, h0: h };
  const body = renderToStaticMarkup(createElement('svg', { xmlns: 'http://www.w3.org/2000/svg', viewBox: `0 0 ${w} ${h}`, width: w, height: h }, createElement(DeviceView, { placed: flat, marking })));
  return { svg: body, w, h };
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

export interface DeviceMesh {
  mesh: THREE.Mesh;
}

/** Plain colour of the case where there is no drawing. */
const caseMaterial = (color: number) => new THREE.MeshStandardMaterial({ color, roughness: 0.55 });

/**
 * A mesh of the device with its case colour at once; the artwork and any side drawings arrive asynchronously (`onChange` is called
 * each time something was updated, so the caller can redraw).
 */
export function buildDeviceMesh(p: Placed, marking: string, color: number, onChange: () => void): THREE.Mesh {
  const w = p.w0 ?? p.w;
  const h = p.h0 ?? p.h;
  const d = deviceDepth(p.def);
  const front = frontSvg(p, marking);
  // the case takes the colour of the front's biggest rectangle; the sides get the drawings of the device's family (or its own)
  const sampled = caseColorOf(front.svg);
  const bodyColor = sampled ? new THREE.Color(sampled) : new THREE.Color(color);
  const mats = VIEW_ORDER.map(() => caseMaterial(bodyColor.getHex()));
  const mesh = new THREE.Mesh(deviceGeometry(p), mats);
  const frontKey = `${p.def.id}|${p.item.id}|${p.item.on}|${JSON.stringify(p.item.params)}|${p.item.poleConfig}|${w}x${h}|${fingerprint(front.svg)}`;
  void textureOf(frontKey, () => rasterize(front.svg, w, h)).then((tex) => {
    mats[VIEW_ORDER.indexOf('front')].map = tex;
    mats[VIEW_ORDER.indexOf('front')].color.set(0xffffff);
    mats[VIEW_ORDER.indexOf('front')].needsUpdate = true;
    onChange();
  }, () => {});
  const tile = p.poleW > 0 ? Math.min(p.poleW, w) : w;
  const profile = profileOf(p.def, tileWidth(p), h, d);
  const art = { ...sideArt({ profile, w, h, d, tile, color: sampled ?? '', vendor: p.def.vendor, ports: p.def.network?.ports.map((q) => ({ x: q.x, back: q.side === 'back', sfp: q.kind === 'sfp' })) }), ...p.def.views };
  if (p.def.views) {
    void loadSideOutlines(p, w, h, d).then((changed) => {
      if (changed) {
        mesh.geometry = deviceGeometry(p);
        onChange();
      }
    });
  }
  for (const side of DEVICE_SIDE_VIEWS) {
    const drawing = art[side];
    if (!drawing) continue;
    const vs = viewSize(side, w, h, d);
    const tiledSide = side === 'back' || side === 'top' || side === 'bottom';
    const wMm = tiledSide ? tile : vs.u;
    void textureOf(`${p.def.id}|${side}|${w}|${h}|${d}|${fingerprint(drawing)}`, () => rasterize(drawing, wMm, vs.v)).then((tex) => {
      const m = mats[VIEW_ORDER.indexOf(side)];
      let t = tex;
      if (tiledSide && w / tile > 1.01) {
        // one pole wide: repeat it along the device
        t = tex.clone();
        t.wrapS = THREE.RepeatWrapping;
        t.repeat.set(w / tile, 1);
        t.needsUpdate = true;
      }
      m.map = t;
      m.color.set(0xffffff);
      m.needsUpdate = true;
      onChange();
    }, () => {});
  }
  return mesh;
}

/** Read the module's side drawings into outlines (once per device kind). True when new outlines were added. */
async function loadSideOutlines(p: Placed, w: number, h: number, d: number): Promise<boolean> {
  const okey = `${p.def.id}|${viewsKey(p)}`;
  if (sideOutlines.has(okey)) return false;
  const found: Partial<Record<DeviceSideView, Silhouette>> = {};
  sideOutlines.set(okey, found);
  for (const side of DEVICE_SIDE_VIEWS) {
    const svg = p.def.views?.[side];
    if (!svg) continue;
    const vs = viewSize(side, side === 'left' || side === 'right' ? w : p.poleW, h, d);
    try {
      const c = await rasterize(svg, side === 'top' || side === 'bottom' || side === 'back' ? p.poleW : vs.u, vs.v);
      const px = c.getContext('2d')!.getImageData(0, 0, c.width, c.height);
      const tileW = side === 'left' || side === 'right' ? d : p.poleW;
      found[side] = (u, v) => {
        const x = Math.min(c.width - 1, Math.max(0, Math.floor((u / tileW) * c.width)));
        const y = Math.min(c.height - 1, Math.max(0, Math.floor((v / (side === 'top' || side === 'bottom' ? d : h)) * c.height)));
        return px.data[(y * c.width + x) * 4 + 3] > 16;
      };
    } catch {
      /* an unreadable drawing does not cut */
    }
  }
  return Object.keys(found).length > 0;
}
