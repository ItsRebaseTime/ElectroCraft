// Pictures of a floor plan or one room from several sides, for the wall layout PDF: an offscreen WebGL render of the same scene the 3D mode shows.
import type { FloorPlan, Project } from '../model/types';
import { planBounds, toWorld } from '../model/floor3d';
import { ceilingHeight, type Room } from '../model/walls';

export interface ViewSpec {
  id: string;
  label: string;
  /** Degrees: 0 = looking from the south (towards the top of the plan), 90 = from the west ... */
  azimuth: number;
  /** Degrees above the horizon: 90 = straight down. */
  elevation: number;
}

/** The views of a render page: two corners, the plan from above and a side view. */
export const RENDER_VIEWS: ViewSpec[] = [
  { id: 'iso-sw', label: 'From the south-west', azimuth: -35, elevation: 35 },
  { id: 'iso-ne', label: 'From the north-east', azimuth: 145, elevation: 35 },
  { id: 'top', label: 'From above', azimuth: 0, elevation: 89 },
  { id: 'front', label: 'From the south', azimuth: 0, elevation: 12 },
];

/** Render the views of the whole plan (no room) or of one room; the pictures are JPEG data URLs. */
export async function renderFloorViews(project: Project, plan: FloorPlan, room: Room | null, size = { w: 1500, h: 1000 }): Promise<string[]> {
  const THREE = await import('three');
  const { buildFloorScene } = await import('./floorScene');
  const scene = new THREE.Scene();
  scene.background = new THREE.Color(0xffffff);
  scene.add(new THREE.AmbientLight(0xffffff, 2.6));
  const sun = new THREE.DirectionalLight(0xffffff, 0.5);
  sun.position.set(-300, 500, 800);
  scene.add(sun);
  const cut = Math.min(1500, ceilingHeight(plan) - 200);
  const built = buildFloorScene({
    project,
    plans: [plan],
    ceilings: false,
    floors: true,
    image: false,
    imageOpacity: 0,
    roomLabels: true,
    spread: 0,
    cutAt: cut,
    outlets: true,
    cables: true,
    panelDetail: false,
    pointVis: () => 'show',
    circuitVis: () => 'show',
    layerVis: () => 'show',
    objVis: () => 'show',
    selected: { walls: [], openings: [], markers: [], points: [], circuits: [] },
  });
  scene.add(built);
  // the area to look at: the room (with its walls) or the whole plan
  let x0: number, x1: number, z0: number, z1: number;
  if (room) {
    const pts = room.polygon.map((p) => toWorld(plan, p));
    x0 = Math.min(...pts.map((p) => p.x)) - 250;
    x1 = Math.max(...pts.map((p) => p.x)) + 250;
    z0 = Math.min(...pts.map((p) => p.z)) - 250;
    z1 = Math.max(...pts.map((p) => p.z)) + 250;
  } else {
    const b = planBounds(plan);
    [x0, x1, z0, z1] = [b.x0 - 200, b.x1 + 200, b.z0 - 200, b.z1 + 200];
  }
  const base = plan.elevationMm ?? 0;
  const centre = new THREE.Vector3((x0 + x1) / 2, base + cut / 2, (z0 + z1) / 2);
  const radius = Math.hypot(x1 - x0, z1 - z0, cut) / 2;
  const canvas = document.createElement('canvas');
  const renderer = new THREE.WebGLRenderer({ canvas, antialias: true, preserveDrawingBuffer: true });
  renderer.setSize(size.w, size.h, false);
  renderer.setPixelRatio(1);
  if (room) {
    // only this room: everything outside its box is clipped away
    renderer.clippingPlanes = [
      new THREE.Plane(new THREE.Vector3(1, 0, 0), -x0),
      new THREE.Plane(new THREE.Vector3(-1, 0, 0), x1),
      new THREE.Plane(new THREE.Vector3(0, 0, 1), -z0),
      new THREE.Plane(new THREE.Vector3(0, 0, -1), z1),
    ];
  }
  const camera = new THREE.PerspectiveCamera(30, size.w / size.h, 10, 1e7);
  const out: string[] = [];
  try {
    for (const v of RENDER_VIEWS) {
      const az = (v.azimuth * Math.PI) / 180;
      const el = (v.elevation * Math.PI) / 180;
      // fit the bounding sphere in the narrower field of view
      const fov = (camera.fov * Math.PI) / 180;
      const dist = (radius * 0.78) / Math.sin(Math.min(fov, fov * camera.aspect) / 2);
      camera.position.set(centre.x + dist * Math.cos(el) * Math.sin(az), centre.y + dist * Math.sin(el), centre.z + dist * Math.cos(el) * Math.cos(az));
      camera.up.set(0, 1, 0);
      if (v.elevation > 80) camera.up.set(0, 0, -1);
      camera.lookAt(centre);
      camera.updateProjectionMatrix();
      renderer.render(scene, camera);
      out.push(canvas.toDataURL('image/jpeg', 0.88));
    }
  } finally {
    renderer.dispose();
    scene.traverse((o) => {
      const m = o as { geometry?: { dispose(): void }; material?: { dispose(): void } | { dispose(): void }[] };
      m.geometry?.dispose();
      if (Array.isArray(m.material)) m.material.forEach((x) => x.dispose());
      else m.material?.dispose();
    });
  }
  return out;
}
