// A floor plan (or a whole building of them) as a three.js scene in millimetres: x to the right, y up, z towards the viewer
// (the plan's y). Geometry decisions live in model/floor3d.ts; this file turns them into meshes.
import * as THREE from 'three';
import { layerElevation, toWorld, wallPieces, cutPieces } from '../model/floor3d';
import { enclosureRect } from '../model/geometry';
import { isPowerMedium, mediumInfo, floorKind, PORT_MM, circuitRoutes } from '../model/floor';
import { buildPanelScene } from './panelScene';
import { DEFAULT_RENDER_OPTIONS } from '../model/types';
import { circuitRoutes3D, faceFrame, facePoint, nearestFace, pointHeightMm } from '../model/route3d';
import { layoutCables3D } from '../model/cableLayout3d';
import { hopOver } from '../model/crossings3d';
import { fixtureConnections, serviceInfo } from '../model/plumbing';
import { endFlow, fixtureEnd } from '../model/plumbEnds';
import { endPlace } from '../model/plumbEndPlace';
import { nodePoint3D, pipeColor, pipeRoute3D, pipeSolids, planMid, hoppedPipeRoute, stackRoute3D, stackInfo } from '../model/plumbRoute3d';
import type { FloorCircuit, FloorPlan, FloorPoint, Project } from '../model/types';
import { inPolygon, slabOpenings, stairRise, stairSteps } from '../model/stairs';
import { zoneKind, zoneLayout } from '../model/zones';
import { SUGGESTION_COLORS } from '../model/placement';
import { furnitureDef, resolveFurniture } from '../model/furniture';
import { ductDims } from '../model/ducts';
import { THING_STAGE, isGhost, linkStage, suggestionStage } from '../model/stageGhost';
import { isLight, lightWatts } from '../model/lights';
import { buildFurnitureGroup } from './furnitureModel';
import { ceilingHeight, detectRooms, flatWalls, parentWallId } from '../model/walls';

export type Vis = 'show' | 'fade' | 'hide';

export interface FloorSceneOptions {
  project: Project;
  plans: FloorPlan[];
  ceilings: boolean;
  floors: boolean;
  /** The plan's picture on the floor, and how solid. */
  image: boolean;
  imageOpacity: number;
  roomLabels: boolean;
  /** Extra distance between the layers, mm per layer step (an exploded view). */
  spread: number;
  /** Cut the walls at this height (mm above the floor of each plan); null = whole. */
  cutAt: number | null;
  outlets: boolean;
  cables: boolean;
  /** Plumbing: fixtures, pipes and the plumbing panels. */
  pipes?: boolean;
  selectedPipe?: string | null;
  /** The walls are see-through (when something is routed in them). */
  ghostWalls?: boolean;
  /** Lights (outlets of kind light) that are on: they light the room, with shadows. */
  lit?: ReadonlySet<string>;
  /** Draw the real panel (devices, rails) at each marker instead of a box. */
  panelDetail: boolean;
  pointVis: (plan: FloorPlan, p: FloorPoint) => Vis;
  circuitVis: (plan: FloorPlan, c: FloorCircuit) => Vis;
  layerVis: (plan: FloorPlan, layerId: string) => Vis;
  objVis: (plan: FloorPlan, key: string) => Vis;
  selected: { walls: string[]; openings: string[]; markers: string[]; points: string[]; circuits: string[]; objects?: string[]; suggestions?: string[] };
  onChange?: () => void;
}

const WALL_COLOR = 0xe8e4dc;
const SEL = 0x2563eb;

const mat = (color: number, extra: Partial<THREE.MeshStandardMaterialParameters> = {}, fade = false) =>
  new THREE.MeshStandardMaterial({ color, roughness: 0.8, ...extra, ...(fade ? { transparent: true, opacity: Math.min(extra.opacity ?? 1, 0.25) } : {}) });

function label(text: string, sub: string | null, width: number): THREE.Sprite {
  const canvas = document.createElement('canvas');
  canvas.width = 512;
  canvas.height = 128;
  const g = canvas.getContext('2d')!;
  g.fillStyle = 'rgba(255,255,255,0.85)';
  g.roundRect?.(4, 4, 504, 120, 20);
  g.fill();
  g.fillStyle = '#111827';
  g.textAlign = 'center';
  g.font = 'bold 48px sans-serif';
  g.fillText(text.slice(0, 18), 256, sub ? 62 : 80);
  if (sub) {
    g.font = '34px sans-serif';
    g.fillStyle = '#4b5563';
    g.fillText(sub, 256, 108);
  }
  const tex = new THREE.CanvasTexture(canvas);
  tex.colorSpace = THREE.SRGBColorSpace;
  const s = new THREE.Sprite(new THREE.SpriteMaterial({ map: tex, depthTest: false, transparent: true }));
  s.scale.set(width, width / 4, 1);
  s.renderOrder = 10;
  s.raycast = () => {};
  return s;
}

export function buildFloorScene(o: FloorSceneOptions): THREE.Group {
  const root = new THREE.Group();
  for (const plan of o.plans) root.add(buildPlan(plan, o));
  return root;
}

function buildPlan(plan: FloorPlan, o: FloorSceneOptions): THREE.Group {
  const g = new THREE.Group();
  g.position.set(plan.offsetMm?.x ?? 0, plan.elevationMm ?? 0, plan.offsetMm?.z ?? 0);
  const ceil = ceilingHeight(plan);
  const layerIndex = (id: string | undefined) => Math.max(0, plan.layers.findIndex((l) => l.id === id));
  const layerY = (id: string | undefined) => layerElevation(plan, plan.layers.find((l) => l.id === id)) + layerIndex(id) * o.spread;
  const layerOf = (id: string | undefined) => plan.layers.find((l) => l.id === id) ?? plan.layers[Math.min(1, plan.layers.length - 1)];
  const wallsLayer = plan.layers.find((l) => l.id === 'walls') ?? plan.layers[0];

  // the picture on the floor
  if (o.image && plan.image && o.imageOpacity > 0 && o.objVis(plan, 'image') !== 'hide') {
    const w = (plan.image.w / (plan.pxPerM > 0 ? plan.pxPerM : 50)) * 1000;
    const h = (plan.image.h / (plan.pxPerM > 0 ? plan.pxPerM : 50)) * 1000;
    const tex = new THREE.TextureLoader().load(plan.image.data, () => o.onChange?.());
    tex.colorSpace = THREE.SRGBColorSpace;
    const m = new THREE.Mesh(new THREE.PlaneGeometry(w, h), new THREE.MeshBasicMaterial({ map: tex, transparent: true, opacity: o.imageOpacity, depthWrite: false, side: THREE.DoubleSide }));
    m.rotation.x = -Math.PI / 2;
    m.position.set(w / 2, -3 + layerY(plan.layers[0]?.id), h / 2);
    m.raycast = () => {};
    g.add(m);
  }

  // rooms: floor and ceiling slabs and the name
  const rooms = detectRooms(plan);
  if (o.floors || o.ceilings || o.roomLabels) {
    for (const r of rooms) {
      const pts = r.polygon.map((p) => toWorld(plan, p));
      // the floor and the ceiling have holes where stairs go through them
      const holesIn = (through: 'floor' | 'ceiling') =>
        slabOpenings(o.plans, plan)
          .filter((h) => h.through === through && inPolygon(pts, { x: h.outline.reduce((a, q) => a + q.x, 0) / h.outline.length, z: h.outline.reduce((a, q) => a + q.z, 0) / h.outline.length }))
          .map((h) => new THREE.Path(h.outline.map((q) => new THREE.Vector2(q.x, -q.z))));
      const slab = (through: 'floor' | 'ceiling') => {
        const sh = new THREE.Shape(pts.map((p) => new THREE.Vector2(p.x, -p.z)));
        sh.holes = holesIn(through);
        return new THREE.ShapeGeometry(sh);
      };
      const flat = slab('floor');
      if (o.floors) {
        const f = new THREE.Mesh(flat, mat(0xd9d4c8, { side: THREE.DoubleSide }));
        f.rotation.x = -Math.PI / 2;
        f.position.y = layerY(plan.layers[0]?.id) - 1;
        g.add(f);
      }
      if (o.ceilings && o.cutAt === null) {
        const c = new THREE.Mesh(slab('ceiling'), mat(0xffffff, { side: THREE.DoubleSide, opacity: 0.22 }, false));
        (c.material as THREE.MeshStandardMaterial).transparent = true;
        c.rotation.x = -Math.PI / 2;
        c.position.y = ceil + layerIndex(plan.layers.find((l) => l.id === 'ceiling')?.id) * o.spread;
        c.raycast = () => {};
        g.add(c);
      }
      if (o.roomLabels) {
        const c = toWorld(plan, r.centre);
        const s = label(r.name, `${r.areaM2.toFixed(1)} m²`, 1800);
        s.position.set(c.x, 60, c.z);
        g.add(s);
      }
    }
  }

  // stairs: steps from the floor up to the floor above
  const rise = stairRise(o.plans, plan);
  for (const st of plan.stairs ?? []) {
    const sg = new THREE.Group();
    const m = mat(0xb8a98f);
    for (const step of stairSteps(plan, st, rise)) {
      const shape = new THREE.Shape(step.poly.map((q) => new THREE.Vector2(q.x, -q.z)));
      const geo = new THREE.ExtrudeGeometry(shape, { depth: step.thick, bevelEnabled: false });
      const mesh = new THREE.Mesh(geo, m);
      mesh.rotation.x = -Math.PI / 2;
      mesh.position.y = step.top - step.thick;
      sg.add(mesh);
    }
    if (st.kind === 'spiral') {
      const c = toWorld(plan, st);
      const pole = new THREE.Mesh(new THREE.CylinderGeometry(35, 35, rise, 12), mat(0x6b7280));
      pole.position.set(c.x, rise / 2, c.z);
      sg.add(pole);
    }
    g.add(sg);
  }

  // heating zones and no-go areas: a thin coloured slab on the floor, with what lies inside a zone taken out of it
  if (o.objVis(plan, 'zones') !== 'hide') {
    const zs = plan.zones ?? [];
    zs.forEach((z) => {
      const info = zoneKind(z.kind);
      const sh = new THREE.Shape(z.nodes.map((p) => { const w = toWorld(plan, p); return new THREE.Vector2(w.x, -w.z); }));
      sh.holes = zs.filter((c) => c.parent === z.id).map((c) => new THREE.Path(c.nodes.map((p) => { const w = toWorld(plan, p); return new THREE.Vector2(w.x, -w.z); })));
      const mesh = new THREE.Mesh(new THREE.ShapeGeometry(sh), new THREE.MeshBasicMaterial({ color: info.color, transparent: true, opacity: z.kind === 'nogo' ? 0.4 : 0.32, side: THREE.DoubleSide, depthWrite: false }));
      mesh.rotation.x = -Math.PI / 2;
      mesh.position.y = layerY(plan.layers[0]?.id) + 3;
      mesh.raycast = () => {};
      g.add(mesh);
      // what is laid in the floor: the loop of pipe or cable, or the strips of film
      const lay = zoneLayout(plan, z, o.project);
      const yz = layerY(plan.layers[0]?.id) + 6;
      if (lay.kind === 'loop') {
        const r = z.kind === 'heat-water' ? 8 : 3.5;
        const mat = new THREE.MeshBasicMaterial({ color: z.kind === 'heat-water' ? 0x0369a1 : 0xb91c1c });
        const run = (a: { x: number; y: number }, b: { x: number; y: number }) => {
          const p = toWorld(plan, a);
          const q = toWorld(plan, b);
          const len = Math.hypot(q.x - p.x, q.z - p.z);
          if (len < 1) return;
          const cyl = new THREE.Mesh(new THREE.CylinderGeometry(r, r, len + r, 6), mat);
          cyl.position.set((p.x + q.x) / 2, yz, (p.z + q.z) / 2);
          cyl.rotation.set(0, 0, Math.PI / 2);
          cyl.rotation.order = 'YXZ';
          cyl.rotation.y = -Math.atan2(q.z - p.z, q.x - p.x);
          cyl.raycast = () => {};
          g.add(cyl);
        };
        for (let i = 1; i < lay.path.length; i++) run(lay.path[i - 1], lay.path[i]);
        for (const c of lay.connectors) if (c.length > 1) run(c[0], c[1]);
      } else if (lay.kind === 'rolls') {
        for (const roll of lay.rolls) {
          const rs = new THREE.Shape(roll.corners.map((p) => { const w = toWorld(plan, p); return new THREE.Vector2(w.x, -w.z); }));
          const strip = new THREE.Mesh(new THREE.ShapeGeometry(rs), new THREE.MeshBasicMaterial({ color: 0xc2410c, transparent: true, opacity: 0.55, side: THREE.DoubleSide, depthWrite: false }));
          strip.rotation.x = -Math.PI / 2;
          strip.position.y = yz;
          strip.raycast = () => {};
          g.add(strip);
        }
      }
      if (o.roomLabels) {
        const c = toWorld(plan, z.nodes.reduce((a, p) => ({ x: a.x + p.x / z.nodes.length, y: a.y + p.y / z.nodes.length }), { x: 0, y: 0 }));
        const s = label(z.name, null, 1400);
        s.position.set(c.x, layerY(plan.layers[0]?.id) + 120, c.z);
        g.add(s);
      }
    });
  }

  // furniture and appliances
  if (o.objVis(plan, 'objects') !== 'hide') {
    for (const ob of plan.objects ?? []) {
      const d = furnitureDef(o.project, ob.def);
      if (!d || o.objVis(plan, `obj:${ob.id}`) === 'hide') continue;
      const grp = buildFurnitureGroup(d, ob.params, { objectId: ob.id }, (o.selected.objects ?? []).includes(ob.id));
      const r = resolveFurniture(d, ob.params);
      const w = toWorld(plan, { x: ob.x, y: ob.y });
      const y0 = layerY(plan.layers[0]?.id) + (d.mount === 'ceiling' ? ceil - r.height : d.mount === 'wall' ? ob.elevationMm ?? r.mountY : ob.elevationMm ?? 0);
      grp.position.set(w.x, y0, w.z);
      grp.rotation.y = (-ob.rot * Math.PI) / 180;
      // faded: see-through, so what is behind it (cables, pipes) shows; the selected piece stays solid
      if ((o.objVis(plan, 'objects') === 'fade' || o.objVis(plan, `obj:${ob.id}`) === 'fade') && !(o.selected.objects ?? []).includes(ob.id)) fadeGroup(grp, 0.3);
      g.add(grp);
      // a lamp that is on: its light is in the piece (the piece itself throws no shadow, so the light is not shut in by its shade)
      if (r.light && o.lit?.has(ob.id)) {
        const l = pointLight(r.light.watts);
        l.position.set(r.light.x - r.width / 2, r.light.y, r.light.z - r.depth / 2);
        l.userData = { objectId: ob.id, lamp: true };
        grp.add(l);
        const glow = new THREE.Mesh(new THREE.SphereGeometry(45, 12, 8), new THREE.MeshBasicMaterial({ color: 0xfff6d8 }));
        glow.position.copy(l.position);
        glow.raycast = () => {};
        grp.add(glow);
        grp.userData = { ...grp.userData, noShadow: true };
      }
    }
  }

  // suggested devices: a rounded outline on the wall face (a ring on the ceiling) in the colour of what it is
  if (o.objVis(plan, 'suggestions') !== 'hide') {
    for (const s of plan.suggestions ?? []) {
      if (s.status !== 'suggested') continue;
      const w = toWorld(plan, { x: s.x, y: s.y });
      const color = new THREE.Color(SUGGESTION_COLORS[s.kind]);
      const sel = (o.selected.suggestions ?? []).includes(s.id);
      const ceiling = s.heightMm === 'ceiling';
      const shape = new THREE.Shape();
      if (ceiling) shape.absarc(0, 0, 150, 0, Math.PI * 2, false);
      else {
        const hw = (45 + (Math.min(s.count, 4) - 1) * 36) * 1.0;
        const hh = 45;
        const r = 18;
        shape.moveTo(-hw + r, -hh);
        shape.lineTo(hw - r, -hh);
        shape.quadraticCurveTo(hw, -hh, hw, -hh + r);
        shape.lineTo(hw, hh - r);
        shape.quadraticCurveTo(hw, hh, hw - r, hh);
        shape.lineTo(-hw + r, hh);
        shape.quadraticCurveTo(-hw, hh, -hw, hh - r);
        shape.lineTo(-hw, -hh + r);
        shape.quadraticCurveTo(-hw, -hh, -hw + r, -hh);
      }
      const pts = shape.getPoints(24);
      const line = new THREE.LineLoop(new THREE.BufferGeometry().setFromPoints(pts.map((p) => new THREE.Vector3(p.x, p.y, 0))), new THREE.LineBasicMaterial({ color: sel ? 0x1d4ed8 : color, depthTest: false }));
      const fill = new THREE.Mesh(new THREE.ShapeGeometry(shape), new THREE.MeshBasicMaterial({ color, transparent: true, opacity: sel ? 0.45 : 0.25, side: THREE.DoubleSide, depthTest: false }));
      const grp = new THREE.Group();
      grp.add(fill, line);
      grp.renderOrder = 12;
      line.renderOrder = 12;
      fill.renderOrder = 11;
      if (ceiling) {
        grp.rotation.x = Math.PI / 2;
        grp.position.set(w.x, ceil - 6, w.z);
      } else {
        grp.rotation.y = Math.atan2(s.nx, s.ny);
        grp.position.set(w.x + s.nx * 8, layerY(plan.layers[0]?.id) + (s.heightMm as number), w.z + s.ny * 8);
      }
      grp.userData = { suggestionId: s.id };
      fill.userData = { suggestionId: s.id };
      g.add(grp);
    }
  }

  // walls
  const wallVis = o.objVis(plan, 'walls');
  for (const w of flatWalls(plan)) {
    const lv = o.layerVis(plan, layerOf(w.layer).id);
    if (wallVis === 'hide' || lv === 'hide') continue;
    const fade = wallVis === 'fade' || lv === 'fade' || (!!o.ghostWalls && (plan.circuits.some((c) => c.legs) || (plan.plumbing?.pipes.some((p) => p.route) ?? false)));
    const a = toWorld(plan, { x: w.x1, y: w.y1 });
    const b = toWorld(plan, { x: w.x2, y: w.y2 });
    const wg = new THREE.Group();
    wg.position.set(a.x, layerY(w.layer ?? wallsLayer.id) - layerY(wallsLayer.id), a.z);
    wg.rotation.y = -Math.atan2(b.z - a.z, b.x - a.x);
    wg.userData = { wallId: parentWallId(w.id) };
    const selected = o.selected.walls.includes(parentWallId(w.id));
    const base = new THREE.Color(w.color ?? WALL_COLOR);
    for (const p of cutPieces(wallPieces(plan, w), o.cutAt)) {
      const len = p.s1 - p.s0;
      const h = p.y1 - p.y0;
      let depth = w.thicknessMm;
      let m: THREE.Material;
      if (p.kind === 'glass') {
        depth = Math.min(w.thicknessMm * 0.3, 40);
        m = new THREE.MeshStandardMaterial({ color: 0x9ec9f0, transparent: true, opacity: fade ? 0.12 : 0.35, roughness: 0.1, side: THREE.DoubleSide });
      } else if (p.kind === 'door') {
        depth = Math.min(w.thicknessMm * 0.35, 45);
        m = mat(0x8b5e3c, {}, fade);
      } else {
        m = mat(base.getHex(), selected ? { emissive: SEL, emissiveIntensity: 0.25 } : {}, fade);
      }
      // a piece that ends in a mitred corner is a prism with slanted ends; the others are boxes
      const mesh = new THREE.Mesh(p.cut0 || p.cut1 ? mitredPiece(p, depth / 2) : new THREE.BoxGeometry(len, h, depth), m);
      if (p.cut0 || p.cut1) mesh.position.set(0, 0, 0);
      else mesh.position.set((p.s0 + p.s1) / 2, (p.y0 + p.y1) / 2, 0);
      mesh.userData = p.opening ? { openingId: p.opening, wallId: parentWallId(w.id) } : { wallId: parentWallId(w.id) };
      if (p.opening && o.selected.openings.includes(p.opening)) (m as THREE.MeshStandardMaterial).emissive = new THREE.Color(SEL);
      wg.add(mesh);
    }
    g.add(wg);
  }

  // panels
  if (o.objVis(plan, 'panels') !== 'hide') {
    for (const mk of plan.panels) {
      const panel = o.project.panels.find((p) => p.id === mk.panelId);
      if (!panel || o.objVis(plan, `obj:${mk.id}`) === 'hide') continue;
      const enc = enclosureRect(panel);
      const layer = layerOf(mk.layer);
      const lv = o.layerVis(plan, layer.id);
      if (lv === 'hide') continue;
      const depth = 200;
      const c = toWorld(plan, { x: mk.x, y: mk.y });
      const fade = lv === 'fade' || o.objVis(plan, 'panels') === 'fade';
      const sel = o.selected.markers.includes(mk.id);
      const pg = new THREE.Group();
      pg.position.set(c.x, layerY(mk.layer ?? wallsLayer.id) + (mk.heightMm ?? 1000) + enc.h / 2, c.z);
      pg.rotation.y = -((mk.rot ?? 0) * Math.PI) / 180;
      pg.userData = { markerId: mk.id };
      if (o.panelDetail) {
        // the real panel scene (devices, rails, enclosure), centred on the marker with its front forward
        const inner = buildPanelScene(panel, { door: false, wires: false, project: o.project, options: DEFAULT_RENDER_OPTIONS, onChange: o.onChange }).root;
        const box = new THREE.Box3().setFromObject(inner);
        const c = box.getCenter(new THREE.Vector3());
        inner.position.set(-c.x, -c.y, depth / 2 - box.max.z);
        if (fade) inner.traverse((n) => ((n as THREE.Mesh).material && (((n as THREE.Mesh).material as THREE.Material).transparent = true, ((n as THREE.Mesh).material as THREE.Material).opacity = 0.3)));
        pg.add(inner);
        if (sel) {
          const frame = new THREE.Mesh(new THREE.BoxGeometry(enc.w + 30, enc.h + 30, depth + 30), new THREE.MeshBasicMaterial({ color: SEL, wireframe: true }));
          frame.raycast = () => {};
          pg.add(frame);
        }
        // a click anywhere on it picks the marker
        pg.traverse((n) => ((n as THREE.Mesh).isMesh ? (n.userData = { ...n.userData, markerId: mk.id }) : undefined));
      } else {
        const body = new THREE.Mesh(new THREE.BoxGeometry(enc.w, enc.h, depth), mat(0x9ca3af, sel ? { emissive: SEL, emissiveIntensity: 0.35 } : {}, fade));
        const door = new THREE.Mesh(new THREE.BoxGeometry(enc.w - 20, enc.h - 20, 6), mat(0xdbe4ee, {}, fade));
        door.position.z = depth / 2 + 3; // the front faces +z (towards the bottom of the plan)
        pg.add(body, door);
      }
      // the connection points of the cables, at the top and the bottom of the enclosure
      for (const entry of ['top', 'bottom'] as const) {
        const gland = new THREE.Mesh(new THREE.CylinderGeometry(16, 16, 40, 12), mat(0x111827, {}, fade));
        gland.position.set(entry === 'top' ? -PORT_MM : PORT_MM, entry === 'top' ? enc.h / 2 + 20 : -enc.h / 2 - 20, 0);
        gland.raycast = () => {};
        pg.add(gland);
      }
      const tag = label(panel.code || panel.name, panel.code ? panel.name : null, Math.max(900, enc.w * 1.4));
      tag.position.set(0, enc.h / 2 + 180, 0);
      pg.add(tag);
      g.add(pg);
    }
  }
  // outlets: a plate flush on the wall at their height, a disc on the ceiling, a box for an appliance
  if (o.outlets) {
    for (const p of plan.points) {
      const vis = o.pointVis(plan, p);
      if (vis === 'hide') continue;
      g.add(outletMesh(plan, p, vis === 'fade', o.selected.points.includes(p.id), o.spread, layerIndex(p.layer)));
    }
  }

  // cables: tubes along their 3D routes, like in 2D: a black outline, cables of different chains side by side, a hop where they cross
  if (o.cables) {
    const shown = plan.circuits.filter((c) => o.circuitVis(plan, c) !== 'hide');
    const items = shown.flatMap((c) => circuitRoutes3D(plan, o.project, c, true).map((route, i) => ({ c, group: `${c.id}:${i}`, pts: route.pts })));
    // cables routed inside the building are drawn as they run; the others are laid out side by side on their surfaces
    const laid00 = layoutCables3D(plan, items.map((x) => ({ group: x.group, pts: x.pts })));
    const laid0 = laid00.map((pts, n) => (items[n].c.legs && items[n].c.routed !== false ? items[n].pts : pts));
    // a cable never goes through a pipe: it goes over it
    const pipesHere = o.pipes && plan.plumbing?.pipes.length ? pipeSolids(plan, o.project) : [];
    const laid = pipesHere.length ? laid0.map((pts, n) => (items[n].c.routed === false || items[n].c.legs ? pts : hopOver({ id: items[n].group, pts, r: isPowerMedium(items[n].c.medium) ? 6 : 3.5 }, pipesHere, ceilingHeight(plan), planMid(plan)))) : laid0;
    const black = new THREE.MeshBasicMaterial({ color: 0x000000, side: THREE.BackSide });
    shown.forEach((c) => {
      const vis = o.circuitVis(plan, c);
      const selected = o.selected.circuits.includes(c.id);
      const color = new THREE.Color(c.color || mediumInfo(c.medium).color);
      const radius = (isPowerMedium(c.medium) ? 6 : 3.5) * (selected ? 1.6 : 1);
      const fade = vis === 'fade' && !selected;
      const m = new THREE.MeshStandardMaterial({ color, roughness: 0.5, transparent: fade, opacity: fade ? 0.2 : 1, emissive: selected ? SEL : 0x000000, emissiveIntensity: 0.5 });
      const outline = fade ? new THREE.MeshBasicMaterial({ color: 0x000000, side: THREE.BackSide, transparent: true, opacity: 0.2 }) : black;
      const cg = new THREE.Group();
      cg.userData = { circuitId: c.id };
      items.forEach((it, n) => {
        if (it.c.id !== c.id) return;
        const pts = laid[n];
        for (let i = 1; i < pts.length; i++) {
          const a = new THREE.Vector3(pts[i - 1].x, pts[i - 1].y, pts[i - 1].z);
          const b = new THREE.Vector3(pts[i].x, pts[i].y, pts[i].z);
          const len = a.distanceTo(b);
          if (len < 0.5) continue;
          const dir = b.clone().sub(a).normalize();
          if (c.routed === false) {
            // only linked: a dashed line, until the router has run
            const dm = new THREE.MeshBasicMaterial({ color, transparent: fade, opacity: fade ? 0.2 : 1 });
            for (let s0 = 0; s0 < len; s0 += 140) {
              const l = Math.min(70, len - s0);
              const seg = new THREE.Mesh(new THREE.CylinderGeometry(3, 3, l, 6, 1), dm);
              seg.position.copy(a.clone().addScaledVector(dir, s0 + l / 2));
              seg.quaternion.setFromUnitVectors(new THREE.Vector3(0, 1, 0), dir);
              cg.add(seg);
            }
            continue;
          }
          const mid = a.clone().add(b).multiplyScalar(0.5);
          for (const [r, mt] of [[radius, m], [radius * 1.4, outline]] as const) {
            const cyl = new THREE.Mesh(new THREE.CylinderGeometry(r, r, len, 8, 1), mt);
            cyl.position.copy(mid);
            cyl.quaternion.setFromUnitVectors(new THREE.Vector3(0, 1, 0), dir);
            cg.add(cyl);
            const ball = new THREE.Mesh(new THREE.SphereGeometry(r, 8, 6), mt);
            ball.position.copy(b);
            cg.add(ball);
          }
        }
      });
      g.add(cg);
      // the bends of the selected cable can be dragged: a ball on each, at the height the cable passes it
      if (selected && c.routed !== false && !c.legs) {
        const all = items.flatMap((it) => (it.c.id === c.id ? [it.pts] : []));
        circuitRoutes(plan, c).forEach((route, pi) =>
          route.forEach((a, ai) => {
            if (a.kind !== 'bend') return;
            const w = toWorld(plan, a);
            let y = 0;
            for (const pts of all) for (const q of pts) if (Math.hypot(q.x - w.x, q.z - w.z) < 3) y = Math.max(y, q.y);
            const ball = new THREE.Mesh(new THREE.SphereGeometry(30, 14, 10), new THREE.MeshBasicMaterial({ color: 0xffffff, depthTest: false }));
            ball.renderOrder = 10;
            ball.position.set(w.x, y, w.z);
            ball.userData = { handle: { circuit: c.id, list: a.list, key: a.key, index: a.index, plan: plan.id, pi, ai } };
            const ring = new THREE.Mesh(new THREE.SphereGeometry(38, 14, 10), new THREE.MeshBasicMaterial({ color: SEL, depthTest: false, side: THREE.BackSide }));
            ring.renderOrder = 9;
            ball.add(ring);
            g.add(ball);
          }),
        );
      }
    });
  }
  if (o.pipes) addPlumbing(g, plan, o);
  addLitLights(g, plan, o);
  ghostLaterStages(g, plan, o.project);
  return g;
}

/** The lights that are switched on: a point light with a shadow map at the lamp, and a glowing lamp. */
function addLitLights(g: THREE.Group, plan: FloorPlan, o: FloorSceneOptions) {
  if (!o.lit?.size) return;
  const ceil = ceilingHeight(plan);
  const mine = plan.points.filter((p) => isLight(p) && o.lit!.has(p.id));
  for (const p of mine) {
    const w = toWorld(plan, p);
    const onCeiling = floorKind(p.kind).height === 'ceiling' && p.heightMm === undefined;
    const y = onCeiling ? ceil - 70 : Math.min(ceil - 70, pointHeightMm(plan, p));
    const light = pointLight(lightWatts(p));
    light.position.set(w.x, y - (onCeiling ? 40 : 0), w.z);
    light.userData = { pointId: p.id, lamp: true };
    g.add(light);
    const glow = new THREE.Mesh(new THREE.SphereGeometry(onCeiling ? 90 : 50, 16, 10), new THREE.MeshBasicMaterial({ color: 0xfff6d8 }));
    glow.position.set(w.x, y, w.z);
    glow.userData = { pointId: p.id, lamp: true };
    glow.raycast = () => {};
    g.add(glow);
  }
}

/** A point light with a shadow map of the given power in watts. */
function pointLight(watts: number): THREE.PointLight {
  const light = new THREE.PointLight(0xffe6bd, (watts / 60) * LIGHT_CANDELA, 9000, 2);
  light.castShadow = true;
  light.shadow.mapSize.set(512, 512);
  light.shadow.camera.near = 30;
  light.shadow.camera.far = 9000;
  light.shadow.bias = -0.0008;
  light.shadow.normalBias = 6;
  return light;
}

/** Luminous intensity of a 60 W light, in candela (the scene is in millimetres, so it is big). Tuned by eye. */
const LIGHT_CANDELA = 1.1e7;

/** Going back to an earlier stage: what is made in a later stage is not shown and cannot be picked. */
function ghostLaterStages(g: THREE.Group, plan: FloorPlan, project: Project) {
  if (!project.stage) return;
  const stageOf = (u: Record<string, unknown>): number | null => {
    if (u.objectId) return THING_STAGE.object;
    if (u.suggestionId) {
      const sg = plan.suggestions?.find((q) => q.id === u.suggestionId);
      return sg ? suggestionStage(sg) : THING_STAGE.point;
    }
    if (u.pointId || u.markerId) return THING_STAGE.point;
    if (u.fixtureId || u.plumbMarkerId || u.plumbNodeId) return THING_STAGE.plumb;
    if (u.circuitId) return linkStage(plan.circuits.find((c) => c.id === u.circuitId) ?? {});
    if (u.pipeId) return linkStage(plan.plumbing?.pipes.find((p) => p.id === u.pipeId) ?? {});
    const h = u.handle as { circuit?: string; pipe?: string } | undefined;
    if (h?.circuit) return linkStage(plan.circuits.find((c) => c.id === h.circuit) ?? {});
    if (h?.pipe) return linkStage(plan.plumbing?.pipes.find((p) => p.id === h.pipe) ?? {});
    return null;
  };
  const hide = (n: THREE.Object3D) =>
    n.traverse((m) => {
      m.visible = false;
      m.raycast = () => {};
    });
  const done = new Set<THREE.Object3D>();
  g.traverse((n) => {
    if (done.has(n)) return;
    const st = stageOf(n.userData);
    if (st !== null && isGhost(project, st)) {
      hide(n);
      n.traverse((m) => done.add(m));
    }
  });
}

/** Fixtures as boxes, pipes as tubes (the width of their diameter), junctions as balls, plumbing panels as boxes. */
function addPlumbing(g: THREE.Group, plan: FloorPlan, o: FloorSceneOptions) {
  const RUN = -1;
  const pl = plan.plumbing;
  if (!pl) return;
  // the ends of the pipes at the devices: a disc in the colour of the water on the wall face, where the fitting comes out, with an arrow along
  // the way the water goes (into the device for a supply, out of it for a drain or a return), pointing out of the wall
  for (const f of pl.fixtures) {
    let top = 0;
    let cx = 0;
    let cz = 0;
    let n = 0;
    for (const c of fixtureConnections(f)) {
      const e = endPlace(plan, f, c.service);
      // where the pipe that is joined to this end really stops: the disc sits there, so the pipe and its end are one piece
      for (const q of pl.pipes) {
        const side = 'fixture' in q.a && q.a.fixture === f.id && q.a.service === c.service ? 'a' : 'fixture' in q.b && q.b.fixture === f.id && q.b.service === c.service ? 'b' : null;
        if (!side) continue;
        const pts = pipeRoute3D(plan, o.project, q);
        const q0 = pts ? (side === 'a' ? pts[0] : pts[pts.length - 1]) : null;
        if (q0 && Math.hypot(q0.x - e.world.x, q0.z - e.world.z) < 80) e.world = { x: q0.x, y: q0.y, z: q0.z };
        break;
      }
      const dn = fixtureEnd(f, c.service)?.dn ?? 16;
      const col = new THREE.Color(serviceInfo(c.service).color);
      const mat = new THREE.MeshStandardMaterial({ color: col, roughness: 0.5 });
      const grp = new THREE.Group();
      grp.position.set(e.world.x, e.world.y, e.world.z);
      // the group's +Y axis is the way the fitting points: out of the wall
      grp.quaternion.setFromUnitVectors(new THREE.Vector3(0, 1, 0), new THREE.Vector3(e.normal.x, 0, e.normal.y).normalize());
      const rad = Math.max(22, dn * 0.7);
      const disc = new THREE.Mesh(new THREE.CylinderGeometry(rad, rad, 8, 24), mat);
      disc.position.y = 4;
      const ring = new THREE.Mesh(new THREE.TorusGeometry(rad, 4, 6, 24), new THREE.MeshStandardMaterial({ color: 0xffffff, roughness: 0.4 }));
      ring.rotation.x = Math.PI / 2;
      ring.position.y = 8;
      const into = endFlow(f, c.service) === 'in';
      const shaft = new THREE.Mesh(new THREE.CylinderGeometry(5, 5, 70, 8), mat);
      const head = new THREE.Mesh(new THREE.ConeGeometry(14, 28, 12), mat);
      // in: the arrow comes out of the wall towards the device (+Y); out: it goes into the wall (-Y), tip at the disc
      shaft.position.y = 8 + 35;
      head.position.y = into ? 8 + 70 + 14 : 8 + 14;
      head.rotation.x = into ? 0 : Math.PI;
      if (!into) shaft.position.y = 8 + 28 + 35;
      grp.add(disc, ring, shaft, head);
      grp.traverse((o3) => {
        o3.userData = { fixtureId: f.id };
      });
      g.add(grp);
      top = Math.max(top, e.world.y);
      cx += e.world.x;
      cz += e.world.z;
      n++;
    }
    if (!n) continue;
    const tag = label(f.label, null, 500);
    tag.position.set(cx / n, top + 150, cz / n);
    g.add(tag);
  }
  for (const m of pl.markers) {
    const w = toWorld(plan, m);
    const box = new THREE.Mesh(new THREE.BoxGeometry(700, 900, 220), new THREE.MeshStandardMaterial({ color: 0x0f4c81, roughness: 0.5 }));
    box.position.set(w.x, (m.heightMm ?? 1000) + 450, w.z);
    // the board hangs on the wall it stands at
    const wall = nearestFace(plan, w, 250);
    if (wall) {
      const q = facePoint(wall.face, wall.s, 0);
      box.position.set(q.x + wall.face.n.x * 98, (m.heightMm ?? 1000) + 450, q.z + wall.face.n.z * 98);
      box.rotation.y = -Math.atan2(wall.face.u.z, wall.face.u.x);
    }
    box.userData = { plumbMarkerId: m.id };
    g.add(box);
    const name = o.project.plumbingPanels?.find((p) => p.id === m.panelId)?.name ?? 'Plumbing panel';
    const tag = label(name, null, 1000);
    tag.position.set(w.x, (m.heightMm ?? 1000) + 1100, w.z);
    g.add(tag);
  }
  const routes3D = new Map<string, ReturnType<typeof pipeRoute3D>>();
  const memo3D = (q: (typeof pl.pipes)[number]) => {
    if (!routes3D.has(q.id)) routes3D.set(q.id, pipeRoute3D(plan, o.project, q));
    return routes3D.get(q.id) ?? null;
  };
  for (const n of pl.nodes) {
    const col = new THREE.Color(pipeColor(n.service));
    const pipe = pl.pipes.find((p) => ('node' in p.a && p.a.node === n.id) || ('node' in p.b && p.b.node === n.id));
    const r = Math.max(10, (pipe?.dn ?? 20) * (n.kind === 'junction' ? 0.8 : 1.2));
    const mesh = new THREE.Mesh(n.kind === 'junction' ? new THREE.SphereGeometry(r, 12, 8) : new THREE.BoxGeometry(r * 2.4, r * 2.4, r * 2.4), new THREE.MeshStandardMaterial({ color: n.kind === 'junction' ? col : 0xffffff, roughness: 0.5, emissive: col, emissiveIntensity: n.kind === 'junction' ? 0 : 0.35 }));
    // a routed junction sits where its pipes stop (the nearest node of the router's lattice), else where its place on the plan says
    let at = nodePoint3D(plan, n);
    for (const q of pl.pipes) {
      const side = 'node' in q.a && q.a.node === n.id ? 'a' : 'node' in q.b && q.b.node === n.id ? 'b' : null;
      if (!side || !q.route?.length || q.routed === false) continue;
      const pts = memo3D(q);
      const e = pts ? (side === 'a' ? pts[0] : pts[pts.length - 1]) : null;
      if (e) {
        at = e;
        break;
      }
    }
    mesh.position.set(at.x, at.y, at.z);
    mesh.userData = { plumbNodeId: n.id };
    g.add(mesh);
    // a waste exit on an upper floor: the stack goes on down to the exit it is joined to
    const stack = n.kind === 'exit' ? stackRoute3D(o.project, plan, n) : null;
    if (stack) {
      const info = stackInfo(o.project, plan, n);
      const sm = new THREE.MeshStandardMaterial({ color: col, roughness: 0.45 });
      const rad = Math.max(10, (info?.dn ?? 110) / 2);
      for (let i = 1; i < stack.length; i++) {
        const sa = new THREE.Vector3(stack[i - 1].x, stack[i - 1].y, stack[i - 1].z);
        const sb = new THREE.Vector3(stack[i].x, stack[i].y, stack[i].z);
        const len = sa.distanceTo(sb);
        const cyl = new THREE.Mesh(new THREE.CylinderGeometry(rad, rad, len, 12, 1), sm);
        cyl.position.copy(sa.clone().add(sb).multiplyScalar(0.5));
        cyl.quaternion.setFromUnitVectors(new THREE.Vector3(0, 1, 0), sb.clone().sub(sa).normalize());
        cyl.userData = { plumbNodeId: n.id };
        g.add(cyl);
      }
    }
  }
  // where pipes cross they go over each other (a drain never goes over)
  const solids = pipeSolids(plan, o.project);
  for (const p of pl.pipes) {
    const pts = hoppedPipeRoute(plan, solids, p.id) ?? pipeRoute3D(plan, o.project, p);
    if (!pts) continue;
    const selected = o.selectedPipe === p.id;
    const m = new THREE.MeshStandardMaterial({ color: new THREE.Color(pipeColor(p.service)), roughness: 0.45, emissive: selected ? SEL : 0x000000, emissiveIntensity: 0.6 });
    const radius = Math.max(5, p.dn / 2) * (selected ? 1.3 : 1);
    const pg = new THREE.Group();
    pg.userData = { pipeId: p.id };
    for (let i = 1; i < pts.length; i++) {
      const a = new THREE.Vector3(pts[i - 1].x, pts[i - 1].y, pts[i - 1].z);
      const b = new THREE.Vector3(pts[i].x, pts[i].y, pts[i].z);
      const len = a.distanceTo(b);
      if (len < 0.5) continue;
      const dir = b.clone().sub(a).normalize();
      if (p.routed === false) {
        // only linked: a dashed line until the router has run
        const dm = new THREE.MeshBasicMaterial({ color: new THREE.Color(pipeColor(p.service)) });
        for (let s0 = 0; s0 < len; s0 += 140) {
          const l = Math.min(70, len - s0);
          const seg = new THREE.Mesh(new THREE.CylinderGeometry(4, 4, l, 6, 1), dm);
          seg.position.copy(a.clone().addScaledVector(dir, s0 + l / 2));
          seg.quaternion.setFromUnitVectors(new THREE.Vector3(0, 1, 0), dir);
          pg.add(seg);
        }
        continue;
      }
      const dims = ductDims(p);
      // a rectangular duct is a box, as wide and as high as it is
      const cyl = new THREE.Mesh(dims.w !== dims.h ? new THREE.BoxGeometry(dims.w * (selected ? 1.15 : 1), len, dims.h * (selected ? 1.15 : 1)) : new THREE.CylinderGeometry(radius, radius, len, 10, 1), m);
      cyl.position.copy(a.clone().add(b).multiplyScalar(0.5));
      cyl.quaternion.setFromUnitVectors(new THREE.Vector3(0, 1, 0), dir);
      pg.add(cyl);
      const ball = new THREE.Mesh(new THREE.SphereGeometry(radius, 10, 8), m);
      ball.position.copy(b);
      pg.add(ball);
    }
    // the bends of the selected pipe can be dragged
    if (selected && p.routed !== false && !p.route) {
      (p.bends ?? []).forEach((v, index) => {
        const w = toWorld(plan, v);
        let y = RUN;
        for (const q of pts) if (Math.hypot(q.x - w.x, q.z - w.z) < 60) y = Math.max(y === RUN ? 0 : y, q.y);
        const ball = new THREE.Mesh(new THREE.SphereGeometry(Math.max(30, radius * 1.6), 14, 10), new THREE.MeshBasicMaterial({ color: 0xffffff, depthTest: false }));
        ball.renderOrder = 10;
        ball.position.set(w.x, y, w.z);
        ball.userData = { handle: { pipe: p.id, plan: plan.id, index } };
        g.add(ball);
      });
    }
    g.add(pg);
  }
}

/** The symbol of an outlet in 3D, placed at its height on the face of the nearest wall. */
function outletMesh(plan: FloorPlan, p: FloorPoint, fade: boolean, selected: boolean, spread: number, layerIdx: number): THREE.Object3D {
  const kind = floorKind(p.kind);
  const y = pointHeightMm(plan, p) + layerIdx * spread;
  const w = toWorld(plan, p);
  const color = new THREE.Color(mediumInfo(kind.medium).color);
  const m = new THREE.MeshStandardMaterial({ color, roughness: 0.5, transparent: fade, opacity: fade ? 0.25 : 1, emissive: selected ? SEL : 0x000000, emissiveIntensity: 0.6 });
  const near = nearestFace(plan, w, 250);
  const ceil = ceilingHeight(plan);
  let mesh: THREE.Mesh;
  if (y >= ceil - 50) {
    mesh = new THREE.Mesh(new THREE.CylinderGeometry(90, 90, 30, 20), m);
    mesh.position.set(w.x, y - 15, w.z);
  } else if (near) {
    const f = faceFrame(plan, near.face.wall, near.face.side);
    mesh = new THREE.Mesh(new THREE.BoxGeometry(90, 90, 18), m);
    const at = { x: f.a.x + f.u.x * near.s + f.n.x * (f.wall.thicknessMm / 2 + 9), z: f.a.z + f.u.z * near.s + f.n.z * (f.wall.thicknessMm / 2 + 9) };
    mesh.position.set(at.x, y, at.z);
    // the thin side of the plate faces along the wall's normal
    mesh.rotation.y = -Math.atan2(f.u.z, f.u.x);
  } else {
    mesh = new THREE.Mesh(new THREE.CylinderGeometry(45, 45, 90, 16), m);
    mesh.position.set(w.x, y, w.z);
  }
  mesh.userData = { pointId: p.id };
  return mesh;
}

/** A wall piece with slanted ends: the footprint (along the wall s, across it z) extruded between y0 and y1, in the frame of the wall. */
function mitredPiece(p: { s0: number; s1: number; y0: number; y1: number; cut0?: [number, number]; cut1?: [number, number] }, half: number): THREE.BufferGeometry {
  const a = p.cut0 ?? [p.s0, p.s0];
  const b = p.cut1 ?? [p.s1, p.s1];
  // corners in order round the footprint: start -z edge, end -z edge, end +z edge, start +z edge
  const ring: [number, number][] = [[a[0], -half], [b[0], -half], [b[1], half], [a[1], half]];
  const pos: number[] = [];
  const tri = (u: [number, number, number], v: [number, number, number], w: [number, number, number]) => pos.push(...u, ...v, ...w);
  const at = (i: number, y: number): [number, number, number] => [ring[i][0], y, ring[i][1]];
  // top and bottom
  tri(at(0, p.y1), at(2, p.y1), at(1, p.y1));
  tri(at(0, p.y1), at(3, p.y1), at(2, p.y1));
  tri(at(0, p.y0), at(1, p.y0), at(2, p.y0));
  tri(at(0, p.y0), at(2, p.y0), at(3, p.y0));
  // the four sides
  for (let i = 0; i < 4; i++) {
    const j = (i + 1) % 4;
    tri(at(i, p.y0), at(j, p.y1), at(j, p.y0));
    tri(at(i, p.y0), at(i, p.y1), at(j, p.y1));
  }
  const g = new THREE.BufferGeometry();
  g.setAttribute('position', new THREE.Float32BufferAttribute(pos, 3));
  g.computeVertexNormals();
  return g;
}

/** Make every mesh of a group see-through (its materials are copied: they may be shared). */
function fadeGroup(g: THREE.Object3D, opacity: number) {
  g.userData = { ...g.userData, noShadow: true };
  g.traverse((n) => {
    const m = n as THREE.Mesh;
    if (!m.isMesh || !m.material) return;
    const fade = (x: THREE.Material) => {
      const c = x.clone();
      c.transparent = true;
      c.opacity = Math.min(c.opacity, opacity);
      c.depthWrite = false;
      return c;
    };
    m.material = Array.isArray(m.material) ? m.material.map(fade) : fade(m.material);
  });
}
