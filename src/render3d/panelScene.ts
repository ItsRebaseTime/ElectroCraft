// The panel as a 3D scene (millimetres; x to the right, y up, z towards the viewer). The layout comes from the same
// layoutPanel the flat editor uses, so what stands where is identical in 2D and 3D.
import * as THREE from 'three';
import { wirePotential } from '../model/wirePotential';
import { buildDeviceMesh } from './deviceModel';
import { COVER_FRONT, COVER_T, CUTOUT, RAIL_STANDOFF } from '../model/panelCover';
import { DIN_H, layoutPanel, MODULE, PLATE_H, PLATE_Y0, railPos, sectionGeometry } from '../model/geometry';
import { colorByKey, potentialColorKey } from '../model/colors';
import { computeRoutes, simplify } from '../model/routing';
import { simulate } from '../model/sim';
import type { Panel, Project, RenderOptions } from '../model/types';

export const ENCLOSURE_DEPTH = 200;
const BACK_T = 3;
const WALL_T = 3;


export interface PanelScene {
  root: THREE.Group;
  /** Item id -> the meshes standing for it (for picking). */
  items: Map<string, THREE.Object3D>;
}

export function buildPanelScene(panel: Panel, opts: {
    door: boolean;
    /** The plastic cover with a slot of the faceplate height for every rail row. */
    cover?: boolean;
    wires: boolean;
    project: Project;
    options: RenderOptions;
    /** Selected item and wire ids (outlined). */
    selected?: { items: string[]; wires: string[] };
    /** Called when a texture arrived, so the view can redraw. */
    onChange?: () => void;
  }): PanelScene {
  const root = new THREE.Group();
  const items = new Map<string, THREE.Object3D>();
  const layout = layoutPanel(panel);
  const geoms = panel.region === 'us' ? [] : sectionGeometry(panel);

  // enclosure: back plate and four walls per section, open at the front (the door is optional)
  const shellMat = new THREE.MeshStandardMaterial({ color: 0x9ca3af, roughness: 0.7, metalness: 0.2, side: THREE.DoubleSide });
  const sections = geoms.length ? geoms.map((g) => ({ x: g.x, y: g.y, w: g.w, h: g.h })) : [layout.encl];
  for (const s of sections) {
    const cx = s.x + s.w / 2;
    const cy = -(s.y + s.h / 2);
    const back = new THREE.Mesh(new THREE.BoxGeometry(s.w, s.h, BACK_T), shellMat);
    back.position.set(cx, cy, -ENCLOSURE_DEPTH + BACK_T / 2);
    const top = new THREE.Mesh(new THREE.BoxGeometry(s.w, WALL_T, ENCLOSURE_DEPTH), shellMat);
    top.position.set(cx, -s.y - WALL_T / 2, -ENCLOSURE_DEPTH / 2);
    const bottom = top.clone();
    bottom.position.set(cx, -(s.y + s.h) + WALL_T / 2, -ENCLOSURE_DEPTH / 2);
    const left = new THREE.Mesh(new THREE.BoxGeometry(WALL_T, s.h, ENCLOSURE_DEPTH), shellMat);
    left.position.set(s.x + WALL_T / 2, cy, -ENCLOSURE_DEPTH / 2);
    const right = left.clone();
    right.position.set(s.x + s.w - WALL_T / 2, cy, -ENCLOSURE_DEPTH / 2);
    root.add(back, top, bottom, left, right);
    if (opts.door) {
      const door = new THREE.Mesh(
        new THREE.BoxGeometry(s.w, s.h, WALL_T),
        new THREE.MeshStandardMaterial({ color: 0xbfdbfe, transparent: true, opacity: 0.25, roughness: 0.2 }),
      );
      door.position.set(cx, cy, WALL_T / 2);
      door.raycast = () => {}; // clicks go through the glass to the devices
      root.add(door);
    }
  }

  // rails: a DIN rail along the usable length of each rail row, a thin plate for mounting plates
  const railMat = new THREE.MeshStandardMaterial({ color: 0xb8bcc4, roughness: 0.4, metalness: 0.8 });
  for (const g of geoms) {
    for (const rail of g.rails) {
      const pos = railPos(panel, rail.id, geoms);
      if (!pos) continue;
      const w = rail.modules * MODULE;
      const plate = rail.kind === 'plate';
      const h = plate ? PLATE_H : 35;
      const top = plate ? pos.top + PLATE_Y0 : pos.top + DIN_H / 2 - 17.5;
      const m = new THREE.Mesh(new THREE.BoxGeometry(w, h, plate ? 2 : 7.5), railMat);
      m.position.set(pos.x + w / 2, -(top + h / 2), -ENCLOSURE_DEPTH + BACK_T + (plate ? 1 : RAIL_STANDOFF + 3.75));
      root.add(m);
    }
  }

  // the front cover: a plate with a slot (45 mm, centred on the rail) for the faceplates of every rail row
  if (opts.cover) {
    const coverMat = new THREE.MeshStandardMaterial({ color: 0xf3f4f6, roughness: 0.6 });
    const railFace = -ENCLOSURE_DEPTH + BACK_T + RAIL_STANDOFF + 7.5;
    const zc = railFace + COVER_FRONT + COVER_T / 2;
    const box = (x0: number, x1: number, y0: number, y1: number) => {
      if (x1 - x0 < 0.5 || y1 - y0 < 0.5) return;
      const m = new THREE.Mesh(new THREE.BoxGeometry(x1 - x0, y1 - y0, COVER_T), coverMat);
      m.position.set((x0 + x1) / 2, -(y0 + y1) / 2, zc);
      root.add(m);
    };
    for (const g of geoms) {
      // a slot for every DIN rail (the height of a faceplate) and a wide opening for every mounting plate: the cover does not cover plates
      const slots = g.rails
        .map((r) => {
          const pos = railPos(panel, r.id, geoms);
          if (r.kind === 'plate') {
            const y0 = (pos?.top ?? 0) + PLATE_Y0;
            return { y0, y1: y0 + PLATE_H, x0: g.x + 6, x1: g.x + g.w - 6 };
          }
          const c = (pos?.top ?? 0) + DIN_H / 2;
          return { y0: c - CUTOUT / 2, y1: c + CUTOUT / 2, x0: g.x + 6, x1: g.x + g.w - 6 };
        })
        .sort((a, b) => a.y0 - b.y0);
      let y = g.y + WALL_T;
      for (const sl of slots) {
        box(g.x + WALL_T, g.x + g.w - WALL_T, y, sl.y0);
        box(g.x + WALL_T, sl.x0, sl.y0, sl.y1);
        box(sl.x1, g.x + g.w - WALL_T, sl.y0, sl.y1);
        y = sl.y1;
      }
      box(g.x + WALL_T, g.x + g.w - WALL_T, y, g.y + g.h - WALL_T);
    }
  }

  // devices: carved solids with their artwork; DIN ones stand on the rail, the rest on the back plate
  for (const p of layout.placed.values()) {
    // only what is in the enclosure: the supply, the loads and the floor plan devices stand outside it
    if (p.def.mount === 'free') {
      const e = layout.encl;
      const cx = p.x + p.w / 2;
      const cy = p.y + p.h / 2;
      if (cx < e.x || cx > e.x + e.w || cy < e.y || cy > e.y + e.h) continue;
    }
    const onRail = p.def.mount === 'din' && !p.item.bar;
    const base = onRail ? -ENCLOSURE_DEPTH + BACK_T + RAIL_STANDOFF + 7.5 : -ENCLOSURE_DEPTH + BACK_T;
    const mesh = buildDeviceMesh(p, '', opts.onChange ?? (() => {}));
    const group = new THREE.Group();
    group.add(mesh);
    // the 2D box is the turned one (x, y, w, h); the solid itself is built unturned and turned about its middle (clockwise seen from the front)
    group.position.set(p.x + p.w / 2, -(p.y + p.h / 2), base);
    if (p.rot) group.rotation.z = -(p.rot * Math.PI) / 180;
    if (p.item.bar && p.def.role === 'patch') {
      // a patch panel along the bottom or top edge lies flat, its jacks looking up from the floor or down from the ceiling
      const sec = sections.find((s) => p.x + p.w / 2 >= s.x && p.x + p.w / 2 <= s.x + s.w) ?? sections[0];
      const bottom = p.item.bar.edge === 'bottom';
      group.rotation.set(bottom ? -Math.PI / 2 : Math.PI / 2, 0, 0);
      group.position.set(p.x + p.w / 2, bottom ? -(sec.y + sec.h) + WALL_T : -sec.y - WALL_T, -ENCLOSURE_DEPTH + BACK_T + p.h / 2 + 20);
    }
    group.userData = { itemId: p.item.id };
    root.add(group);
    items.set(p.item.id, group);
  }
  // selection outline of devices
  for (const id of opts.selected?.items ?? []) {
    const g = items.get(id);
    if (!g) continue;
    const box = new THREE.Box3().setFromObject(g);
    const helper = new THREE.Box3Helper(box.expandByScalar(1.5), 0x2563eb);
    root.add(helper);
  }

  // wires: a tube along each route, in front of the devices, coloured as in the flat view
  if (opts.wires) {
    const routes = computeRoutes(panel, layout);
    const sim = simulate(panel, layout, { live: false, autoTrip: false, tripped: [] });
    const region = panel.region === 'us' ? 'us' : 'eu';
    const zWire = -ENCLOSURE_DEPTH + BACK_T + RAIL_STANDOFF + 7.5 + 38;
    let n = 0;
    for (const w of panel.wires) {
      const route = routes.get(w.id);
      if (!route) continue;
      const ws = sim.wires[w.id];
      const pot = wirePotential(panel, w, ws);
      const cls = pot && pot !== 'mixed' ? pot : 'other';
      const picked = (opts.selected?.wires ?? []).includes(w.id);
      const vis = opts.options.wireVisibility?.[cls] ?? 'show';
      if (vis === 'hide' && !picked) continue;
      let key = w.color;
      if (key === 'auto') key = pot === 'mixed' ? 'red' : pot ? potentialColorKey(pot, opts.project.settings, region) : 'black';
      const c = colorByKey(key);
      const mat = new THREE.MeshStandardMaterial({ color: c.hex, roughness: 0.5, transparent: vis === 'fade' && !picked, opacity: vis === 'fade' && !picked ? 0.2 : 1, emissive: picked ? 0x2563eb : 0x000000, emissiveIntensity: 0.6 });
      const z = zWire + (n++ % 5) * 2.6; // wires of neighbouring lanes do not share a plane
      const group = new THREE.Group();
      group.userData = { wireId: w.id };
      const pts = simplify(route.pts).map((p) => new THREE.Vector3(p.x, -p.y, z));
      const r = 1.2;
      for (let i = 0; i + 1 < pts.length; i++) {
        const a = pts[i];
        const b = pts[i + 1];
        const len = a.distanceTo(b);
        if (len < 1e-6) continue;
        const cyl = new THREE.Mesh(new THREE.CylinderGeometry(r, r, len, 8, 1), mat);
        cyl.position.copy(a).add(b).multiplyScalar(0.5);
        cyl.quaternion.setFromUnitVectors(new THREE.Vector3(0, 1, 0), b.clone().sub(a).normalize());
        group.add(cyl);
      }
      for (const p of pts) {
        const ball = new THREE.Mesh(new THREE.SphereGeometry(r, 8, 6), mat);
        ball.position.copy(p);
        group.add(ball);
      }
      root.add(group);
    }
  }
  return { root, items };
}
