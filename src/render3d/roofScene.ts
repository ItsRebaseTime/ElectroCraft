// The roof in 3D: its surfaces over the building at the height of the eaves, the corners as small spheres that can be picked, the lines
// measured between corners (dashed), the parapet of a flat roof and the chimneys that go up through it.
import * as THREE from 'three';
import { faceNodes, faceStats, roofBaseMm, roofEdges, roofHeightAt, roofNode, topPlan } from '../model/roof';
import { toWorld } from '../model/floor3d';
import { furnitureDef, objectsOf, paramValues } from '../model/furniture';
import '../model/furnitureLibrary';
import type { Project, Roof } from '../model/types';

export interface RoofSceneOptions {
  project: Project;
  selectedFace: string | null;
  selectedNode: string | null;
  pickedNode: string | null;
  /** Corners as spheres that can be clicked. */
  nodes: boolean;
}

const mat = (color: THREE.ColorRepresentation, extra: Partial<THREE.MeshStandardMaterialParameters> = {}) => new THREE.MeshStandardMaterial({ color, roughness: 0.85, metalness: 0, side: THREE.DoubleSide, ...extra });

export function buildRoofScene(o: RoofSceneOptions): THREE.Group {
  const g = new THREE.Group();
  const roof = o.project.roof;
  if (!roof) return g;
  const base = roofBaseMm(o.project);
  const at = (id: string): THREE.Vector3 => {
    const n = roofNode(roof, id)!;
    return new THREE.Vector3(n.x, base + n.h, n.y);
  };
  const flatRoof = (f: { flat?: boolean }) => !!f.flat;

  for (const f of roof.faces) {
    const pts = faceNodes(roof, f);
    if (pts.length < 3) continue;
    const st = faceStats(roof, f);
    const idx = THREE.ShapeUtils.triangulateShape(pts.map((p) => new THREE.Vector2(p.x, p.y)), []);
    const pos: number[] = [];
    for (const p of pts) pos.push(p.x, base + p.h, p.y);
    const geo = new THREE.BufferGeometry();
    geo.setAttribute('position', new THREE.Float32BufferAttribute(pos, 3));
    geo.setIndex(idx.flat());
    geo.computeVertexNormals();
    const selected = o.selectedFace === f.id;
    const color = selected ? 0x2563eb : flatRoof(f) || st.azimuthDeg === null ? 0x6b7280 : new THREE.Color().setHSL(0.03 + (st.azimuthDeg / 360) * 0.04, 0.35, 0.36 + (selected ? 0.1 : 0));
    const mesh = new THREE.Mesh(geo, mat(color));
    mesh.userData = { roofFaceId: f.id };
    mesh.castShadow = mesh.receiveShadow = true;
    g.add(mesh);
    // the edge of the covering: a skirt as thick as the roof
    const t = roof.thicknessMm;
    const skirt: number[] = [];
    pts.forEach((p, i) => {
      const q = pts[(i + 1) % pts.length];
      skirt.push(p.x, base + p.h, p.y, q.x, base + q.h, q.y, q.x, base + q.h - t, q.y, p.x, base + p.h, p.y, q.x, base + q.h - t, q.y, p.x, base + p.h - t, p.y);
    });
    const sg = new THREE.BufferGeometry();
    sg.setAttribute('position', new THREE.Float32BufferAttribute(skirt, 3));
    sg.computeVertexNormals();
    const sm = new THREE.Mesh(sg, mat(0x4b5563));
    sm.userData = { roofFaceId: f.id };
    g.add(sm);
  }

  // the edges; the ones two faces share (ridge, hip, valley) are drawn darker
  const shared: number[] = [];
  const outer: number[] = [];
  for (const e of roofEdges(roof)) {
    const a = at(e.a);
    const b = at(e.b);
    (e.faces.length > 1 ? shared : outer).push(a.x, a.y + 4, a.z, b.x, b.y + 4, b.z);
  }
  for (const [pts, color] of [[shared, 0x1f2937], [outer, 0x374151]] as const) {
    if (!pts.length) continue;
    const lg = new THREE.BufferGeometry();
    lg.setAttribute('position', new THREE.Float32BufferAttribute(pts, 3));
    const l = new THREE.LineSegments(lg, new THREE.LineBasicMaterial({ color }));
    l.raycast = () => {};
    g.add(l);
  }

  // lines measured between two corners
  for (const l of roof.lengths.filter((q) => q.hidden)) {
    if (!roofNode(roof, l.a) || !roofNode(roof, l.b)) continue;
    const lg = new THREE.BufferGeometry().setFromPoints([at(l.a), at(l.b)]);
    const line = new THREE.Line(lg, new THREE.LineDashedMaterial({ color: 0x2563eb, dashSize: 150, gapSize: 100 }));
    line.computeLineDistances();
    line.raycast = () => {};
    g.add(line);
  }

  // the parapet of a flat roof
  if (roof.parapetMm) {
    for (const f of roof.faces.filter((q) => q.flat)) {
      const pts = faceNodes(roof, f);
      pts.forEach((p, i) => {
        const q = pts[(i + 1) % pts.length];
        const len = Math.hypot(q.x - p.x, q.y - p.y);
        const box = new THREE.Mesh(new THREE.BoxGeometry(len, roof.parapetMm!, 150), mat(0xb8b2a7));
        box.position.set((p.x + q.x) / 2, base + p.h + roof.parapetMm! / 2, (p.y + q.y) / 2);
        box.rotation.y = -Math.atan2(q.y - p.y, q.x - p.x);
        box.raycast = () => {};
        g.add(box);
      });
    }
  }

  // chimneys of the top floor go up through the roof
  const top = topPlan(o.project);
  if (top) {
    for (const ob of objectsOf(top)) {
      const d = furnitureDef(o.project, ob.def);
      if (!d || ob.def !== 'hvac-chimney') continue;
      const v = paramValues(d, ob.params);
      const w = toWorld(top, ob);
      const h = roofHeightAt(roof, w.x, w.z) ?? 0;
      const topY = base + Math.max(0, h) + 600;
      const shaft = new THREE.Mesh(new THREE.BoxGeometry(v.width ?? 400, topY - (top.elevationMm ?? 0), v.depth ?? 400), mat(0xb9a58d));
      shaft.position.set(w.x, (topY + (top.elevationMm ?? 0)) / 2, w.z);
      shaft.rotation.y = (-ob.rot * Math.PI) / 180;
      shaft.raycast = () => {};
      g.add(shaft);
    }
  }

  // the corners
  if (o.nodes) {
    for (const n of roof.nodes) {
      const s = new THREE.Mesh(new THREE.SphereGeometry(o.pickedNode === n.id || o.selectedNode === n.id ? 110 : 75, 14, 10), new THREE.MeshBasicMaterial({ color: o.pickedNode === n.id ? 0xdc2626 : o.selectedNode === n.id ? 0x2563eb : n.fixed ? 0xffffff : 0xfbbf24 }));
      s.position.copy(at(n.id));
      s.userData = { roofNodeId: n.id };
      g.add(s);
    }
  }
  return g;
}

/** Roof of the project; a helper for tests: the number of pickable corners. */
export const roofCorners = (roof: Roof): number => roof.nodes.length;
