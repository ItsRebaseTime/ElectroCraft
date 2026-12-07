// A plumbing panel as a 3D scene (millimetres; x to the right, y up, z out of the board towards the viewer): the board in its enclosure, every
// device as the solid of its model, the pipes between them as tubes. The layout is the one of the flat editor.
import * as THREE from 'three';
import { pipeLayers, routePanelPipe } from '../model/plumbAssembly';
import { AXIS_Z, deviceSize, panelSize } from '../model/plumbDevices';
import { deviceParts, type MPart } from '../model/plumbModels';
import { pipeMaterial, serviceInfo } from '../model/plumbing';
import type { PlumbPanel } from '../model/types';

const unit = {
  box: new THREE.BoxGeometry(1, 1, 1),
  cylinder: new THREE.CylinderGeometry(0.5, 0.5, 1, 28),
  hex: new THREE.CylinderGeometry(0.5, 0.5, 1, 6),
  sphere: new THREE.SphereGeometry(0.5, 24, 16),
};
const along = {
  cylx: new THREE.CylinderGeometry(0.5, 0.5, 1, 28).rotateZ(Math.PI / 2),
  cylz: new THREE.CylinderGeometry(0.5, 0.5, 1, 28).rotateX(Math.PI / 2),
  hexx: new THREE.CylinderGeometry(0.5, 0.5, 1, 6).rotateZ(Math.PI / 2),
};
const geometryOf = (s: MPart['shape']): THREE.BufferGeometry =>
  s === 'box' ? unit.box : s === 'cyly' ? unit.cylinder : s === 'hexy' ? unit.hex : s === 'sphere' ? unit.sphere : s === 'cylx' ? along.cylx : s === 'cylz' ? along.cylz : along.hexx;

const METALS = new Set(['#d4a72c', '#a8821c', '#c4cbd3', '#8f9aa6', '#c8753a']);
const materialCache = new Map<string, THREE.MeshStandardMaterial>();
const material = (color: string, selected: boolean) => {
  const key = `${color}|${selected}`;
  let m = materialCache.get(key);
  if (!m) {
    const metal = METALS.has(color);
    m = new THREE.MeshStandardMaterial({ color, roughness: metal ? 0.32 : 0.6, metalness: metal ? 0.75 : 0.05, emissive: selected ? 0x2563eb : 0x000000, emissiveIntensity: selected ? 0.35 : 0 });
    materialCache.set(key, m);
  }
  return m;
};

/** The solid of one device in the frame of the device: centred, ready to be turned and placed. */
export function deviceMesh(parts: MPart[], w: number, h: number, selected: boolean): THREE.Group {
  const g = new THREE.Group();
  for (const q of parts) {
    const m = new THREE.Mesh(geometryOf(q.shape), material(q.color, selected));
    m.scale.set(q.w, q.h, q.d);
    m.position.set(q.x + q.w / 2 - w / 2, q.y + q.h / 2 - h / 2, q.z + q.d / 2);
    g.add(m);
  }
  return g;
}

export interface PlumbPanelScene {
  root: THREE.Group;
}

export function buildPlumbPanelScene(panel: PlumbPanel, opts: { selected?: { device?: string | null; pipe?: string | null } } = {}): PlumbPanelScene {
  const root = new THREE.Group();
  const size = panelSize(panel);

  // the board with the enclosure drawn as edges, so nothing hides the devices
  const plate = new THREE.Mesh(new THREE.BoxGeometry(size.w, size.h, 4), new THREE.MeshStandardMaterial({ color: 0xcbd5e1, roughness: 0.8 }));
  plate.position.set(size.w / 2, -size.h / 2, -2);
  plate.userData = { plumbBoard: true };
  root.add(plate);
  const edges = new THREE.LineSegments(new THREE.EdgesGeometry(new THREE.BoxGeometry(size.w, size.h, size.d)), new THREE.LineBasicMaterial({ color: 0x475569 }));
  edges.position.set(size.w / 2, -size.h / 2, size.d / 2);
  root.add(edges);

  for (const d of panel.devices) {
    const sz = deviceSize(d);
    const base = { w: d.rot === 90 || d.rot === 270 ? sz.h : sz.w, h: d.rot === 90 || d.rot === 270 ? sz.w : sz.h };
    const selected = opts.selected?.device === d.id;
    const g = deviceMesh(deviceParts(d), base.w, base.h, selected);
    // standing posts from the board to the part
    const zmin = Math.min(...g.children.map((c) => c.position.z - (c as THREE.Mesh).scale.z / 2), AXIS_Z);
    if (zmin > 3) {
      for (const px of [base.w * 0.15, base.w * 0.85]) {
        const post = new THREE.Mesh(unit.cylinder, material('#8f9aa6', false));
        post.rotation.x = Math.PI / 2;
        post.scale.set(8, zmin, 8);
        post.position.set(px - base.w / 2, 0, zmin / 2);
        g.add(post);
      }
    }
    g.rotation.z = (-(d.rot ?? 0) * Math.PI) / 180;
    g.position.set(d.x + sz.w / 2, -(d.y + sz.h / 2), 0);
    g.userData = { plumbDevice: d.id, handle: { plane: 'xy', device: d.id } };
    root.add(g);
  }

  // pipes: tubes at the height of the pipe axis, with a ball at every bend; a pipe that crosses another goes over it on a higher layer
  const layers = pipeLayers(panel, AXIS_Z);
  for (const p of panel.pipes) {
    if (p.rigid) continue;
    const path = routePanelPipe(panel, p);
    if (!path) continue;
    const mat = pipeMaterial(p.material);
    const sel = opts.selected?.pipe === p.id;
    const color = new THREE.Color(mat.tint === '#e8ecef' || mat.tint === '#c7ced6' ? serviceInfo(p.service).color : mat.tint);
    const m = new THREE.MeshStandardMaterial({ color, roughness: 0.5, metalness: p.material === 'copper' || p.material === 'stainless' ? 0.7 : 0.05, emissive: sel ? 0x2563eb : 0x000000, emissiveIntensity: sel ? 0.4 : 0 });
    const r = p.dn / 2;
    // the stubs at the ports stay on the axis; the run between them lies on the layer of the pipe
    const lz = layers.z[layers.layer[p.id] ?? 0] ?? AXIS_Z;
    const flat = path.map((q) => new THREE.Vector3(q.x, -q.y, lz));
    // the rise to the layer is short and right after the stub, so it does not cut across the pipes of the layers below
    let pts = flat;
    if (lz !== AXIS_Z && flat.length >= 4) {
      const rise = (from: THREE.Vector3, toward: THREE.Vector3) => from.clone().add(toward.clone().sub(from).normalize().multiplyScalar(Math.min(25, from.distanceTo(toward) / 2))).setZ(lz);
      const first = flat[1].clone().setZ(AXIS_Z);
      const last = flat[flat.length - 2].clone().setZ(AXIS_Z);
      pts = [flat[0].clone().setZ(AXIS_Z), first, rise(first, flat[2]), ...flat.slice(2, -2), rise(last, flat[flat.length - 3]), last, flat[flat.length - 1].clone().setZ(AXIS_Z)];
    } else pts = flat.map((v) => v.clone().setZ(AXIS_Z));
    const g = new THREE.Group();
    for (let i = 0; i + 1 < pts.length; i++) {
      const a = pts[i];
      const b = pts[i + 1];
      const len = a.distanceTo(b);
      if (len < 0.5) continue;
      const tube = new THREE.Mesh(unit.cylinder, m);
      tube.scale.set(p.dn, len, p.dn);
      tube.position.copy(a).add(b).multiplyScalar(0.5);
      tube.quaternion.setFromUnitVectors(new THREE.Vector3(0, 1, 0), b.clone().sub(a).normalize());
      g.add(tube);
      if (i > 0) {
        const knee = new THREE.Mesh(unit.sphere, m);
        knee.scale.setScalar(r * 2);
        knee.position.copy(a);
        g.add(knee);
      }
    }
    g.userData = { plumbPipe: p.id };
    root.add(g);
  }
  return { root };
}
