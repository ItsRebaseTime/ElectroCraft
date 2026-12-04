// The 3D solid of a piece of furniture: its parts as boxes and cylinders, with the cuts (a sink bowl, a bath tub) made by mesh booleans
// (three-bvh-csg). Built once per piece and settings, then reused for every object that has them.
import * as THREE from 'three';
import { Brush, Evaluator, INTERSECTION, SUBTRACTION } from 'three-bvh-csg';
import { resolveFurniture, type ResolvedFurniture, type ResolvedPart } from '../model/furniture';
import type { FurnitureDef, ParamValue } from '../model/types';

export interface FurnitureBody {
  geometry: THREE.BufferGeometry;
  color: string;
}

const cache = new Map<string, { bodies: FurnitureBody[]; resolved: ResolvedFurniture }>();

const partGeometry = (p: ResolvedPart): THREE.BufferGeometry =>
  p.shape === 'cylinder' ? new THREE.CylinderGeometry(p.w / 2, p.w / 2, p.h, 28).translate(p.x + p.w / 2, p.y + p.h / 2, p.z + p.d / 2) : new THREE.BoxGeometry(p.w, p.h, p.d).translate(p.x + p.w / 2, p.y + p.h / 2, p.z + p.d / 2);

const overlaps = (a: ResolvedPart, b: ResolvedPart) => a.x < b.x + b.w && b.x < a.x + a.w && a.y < b.y + b.h && b.y < a.y + a.h && a.z < b.z + b.d && b.z < a.z + a.d;

const brush = (g: THREE.BufferGeometry): Brush => {
  const b = new Brush(g);
  b.updateMatrixWorld();
  return b;
};

/** The solids of a piece (one per part that was added, with the cuts applied), in the frame of the piece (x from the left, y up, z from the back), mm. */
export function furnitureBodies(def: FurnitureDef, params?: Record<string, ParamValue>): { bodies: FurnitureBody[]; resolved: ResolvedFurniture } {
  const key = `${def.id}|${JSON.stringify(def.parts)}|${JSON.stringify(params ?? {})}|${JSON.stringify(def.params.map((p) => p.auto ?? ''))}`;
  const hit = cache.get(key);
  if (hit) return hit;
  const resolved = resolveFurniture(def, params);
  const bodies: { part: ResolvedPart; geometry: THREE.BufferGeometry }[] = [];
  for (const p of resolved.parts) {
    if (p.op === 'add') {
      bodies.push({ part: p, geometry: partGeometry(p) });
      continue;
    }
    for (const b of bodies) {
      if (!overlaps(b.part, p)) continue;
      try {
        const ev = new Evaluator();
        ev.useGroups = false;
        ev.attributes = ['position', 'normal'];
        const g = ev.evaluate(brush(b.geometry), brush(partGeometry(p)), p.op === 'subtract' ? SUBTRACTION : INTERSECTION).geometry;
        if (g.getAttribute('position')?.count) b.geometry = g;
      } catch {
        /* a cut the booleans cannot make: the body stays as it was */
      }
    }
  }
  const out = { bodies: bodies.map((b) => ({ geometry: b.geometry, color: b.part.color })), resolved };
  cache.set(key, out);
  if (cache.size > 200) cache.delete(cache.keys().next().value!);
  return out;
}

/**
 * A group of meshes for an object: centred in x and z (the footprint centre is the origin), the bottom at y = 0, turned so the
 * back is at -z. The caller places it and turns it by the rotation of the object.
 */
export function buildFurnitureGroup(def: FurnitureDef, params: Record<string, ParamValue> | undefined, userData: Record<string, unknown>, selected = false): THREE.Group {
  const { bodies, resolved } = furnitureBodies(def, params);
  const g = new THREE.Group();
  for (const b of bodies) {
    const m = new THREE.Mesh(b.geometry, new THREE.MeshStandardMaterial({ color: b.color, roughness: 0.6, metalness: 0.05, emissive: selected ? 0x2563eb : 0x000000, emissiveIntensity: selected ? 0.3 : 0 }));
    m.position.set(-resolved.width / 2, 0, -resolved.depth / 2);
    m.userData = userData;
    g.add(m);
  }
  g.userData = userData;
  return g;
}
