import { describe, expect, it } from 'vitest';
import * as THREE from 'three';
import { createFloorPlan } from '../model/floor';
import { createProject } from '../model/project';
import { addObject, builtinFurniture } from '../model/furniture';
import '../model/furnitureLibrary';
import { addWall } from '../model/walls';
import { buildFloorScene } from './floorScene';
import { furnitureBodies } from './furnitureModel';

const opts = (project: ReturnType<typeof createProject>) => ({
  project, plans: project.floorPlans, ceilings: false, floors: false, image: false, imageOpacity: 0.5, roomLabels: false, spread: 0, cutAt: null, outlets: false, cables: false, panelDetail: false,
  pointVis: () => 'show' as const, circuitVis: () => 'show' as const, layerVis: () => 'show' as const, objVis: () => 'show' as const,
  selected: { walls: [], openings: [], markers: [], points: [], circuits: [], objects: [] },
});

describe('furniture in 3D', () => {
  it('stands where the object is, as big as its size, with the cuts made', () => {
    const project = createProject('t');
    const plan = createFloorPlan('F');
    plan.pxPerM = 100;
    project.floorPlans.push(plan);
    addWall(plan, 0, 0, 600, 0);
    const sofa = addObject(plan, builtinFurniture().find((d) => d.id === 'sofa')!, 300, 100, { width: 3000 });
    const scene = buildFloorScene(opts(project));
    const picked: THREE.Object3D[] = [];
    scene.traverse((o) => {
      if (o.userData.objectId === sofa.id && (o as THREE.Mesh).isMesh) picked.push(o);
    });
    expect(picked.length).toBeGreaterThan(5);
    const box = new THREE.Box3().setFromObject(scene.children[0].children.find((c) => c.userData.objectId === sofa.id)!);
    expect(box.max.x - box.min.x).toBeCloseTo(3000, -1);
    expect((box.min.x + box.max.x) / 2).toBeCloseTo(3000, -1); // the centre is at x = 300 px = 3000 mm
    expect(box.min.y).toBeCloseTo(0, 0);
    // a sink has its bowl cut out of the counter: more triangles than a plain box
    const sink = furnitureBodies(builtinFurniture().find((d) => d.id === 'kitchen-sink')!);
    const top = sink.bodies.find((b) => b.color === '#6b6f73')!;
    expect(top.geometry.getAttribute('position').count).toBeGreaterThan(36);
  });
});
