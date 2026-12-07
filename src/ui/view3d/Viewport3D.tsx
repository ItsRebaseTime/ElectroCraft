import { useEffect, useRef, useState } from 'react';
import * as THREE from 'three';
import { useStore } from '../../store/store';
import { OrbitControls } from 'three/examples/jsm/controls/OrbitControls.js';

export type ViewPreset = 'front' | 'top' | 'iso';

/** Camera and renderer around a scene that the caller builds; rebuilt whenever `build` changes. */
/** The nearest object of the scene content at a pointer position, as its `userData` (itemId, wireId ...) walking up the parents. */
export type PickHandler = (data: Record<string, unknown> | null) => void;
/** Dragging a handle of the scene (an object with `userData.handle`) along the horizontal plane through it: x and z in scene millimetres. */
export type HandleDrag = (handle: Record<string, unknown>, x: number, z: number, phase: 'start' | 'move' | 'end') => void;

/** First-person mode: stand at `start` with eyes `eye` mm above `base`, move with WASD / arrows, look by dragging; `move` decides where one may go. */
export interface WalkMode {
  start: { x: number; z: number };
  base: number;
  eye: number;
  move: (x: number, z: number, dx: number, dz: number) => { x: number; z: number };
  onExit: () => void;
}

export function Viewport3D({ build, preset, onPick, onHandleDrag, pickKeys = ['itemId', 'wireId'], walk = null, clip = null, measure = false, onMeasured, shotName = '3d view', ambient = 1 }: { build: (redraw: () => void) => THREE.Object3D; preset: ViewPreset; onPick?: PickHandler; onHandleDrag?: HandleDrag; pickKeys?: string[]; walk?: WalkMode | null; /** Planes that cut the scene away (keeps what is on the positive side of each). */ clip?: THREE.Plane[] | null; /** Clicks measure the distance between two points of the scene. */ measure?: boolean; onMeasured?: (mm: number | null) => void; shotName?: string; /** How much of the general light stays, 0 to 1 (low: only the lights that are on light the rooms). */ ambient?: number }) {
  const measuring = useRef({ on: measure, cb: onMeasured });
  measuring.current = { on: measure, cb: onMeasured };
  const points = useRef<THREE.Vector3[]>([]);
  const walkRef = useRef<WalkMode | null>(walk);
  walkRef.current = walk;
  const keys = useRef(pickKeys);
  keys.current = pickKeys;
  const pick = useRef(onPick);
  pick.current = onPick;
  const dragCb = useRef(onHandleDrag);
  dragCb.current = onHandleDrag;
  const host = useRef<HTMLDivElement>(null);
  const ctx = useRef<{ renderer: THREE.WebGLRenderer; overlay: THREE.Group; scene: THREE.Scene; camera: THREE.PerspectiveCamera; controls: OrbitControls; content: THREE.Object3D | null; render: () => void; ambient: THREE.AmbientLight; sun: THREE.DirectionalLight } | null>(null);
  const [failed, setFailed] = useState(false);

  // renderer, camera and controls live as long as the component
  useEffect(() => {
    const el = host.current;
    if (!el) return;
    let renderer: THREE.WebGLRenderer;
    try {
      renderer = new THREE.WebGLRenderer({ antialias: true, alpha: true });
    } catch {
      setFailed(true);
      return;
    }
    renderer.setPixelRatio(Math.min(window.devicePixelRatio, 2));
    // the lights that are on throw shadows
    renderer.shadowMap.enabled = true;
    renderer.shadowMap.type = THREE.PCFSoftShadowMap;
    el.appendChild(renderer.domElement);
    const scene = new THREE.Scene();
    const overlay = new THREE.Group();
    scene.add(overlay);
    // mostly flat light, so no side is dark, plus a weak directional one that only gives the edges a little definition
    const ambientLight = new THREE.AmbientLight(0xffffff, 2.6);
    scene.add(ambientLight);
    const sun = new THREE.DirectionalLight(0xffffff, 0.5);
    sun.position.set(-300, 500, 800);
    scene.add(sun);
    const camera = new THREE.PerspectiveCamera(35, 1, 1, 200000);
    const controls = new OrbitControls(camera, renderer.domElement);
    controls.enableDamping = false;
    // like in 2D: the middle button (the wheel pressed) drags the scene around; the wheel itself zooms
    controls.mouseButtons = { LEFT: THREE.MOUSE.ROTATE, MIDDLE: THREE.MOUSE.PAN, RIGHT: THREE.MOUSE.PAN };
    renderer.domElement.addEventListener('mousedown', (e) => {
      if (e.button === 1) e.preventDefault(); // no autoscroll circle
    });
    const render = () => renderer.render(scene, camera);
    const addMeasurePoint = (p: THREE.Vector3) => {
      const pts = points.current.length >= 2 ? [] : points.current;
      pts.push(p.clone());
      points.current = pts;
      overlay.clear();
      const mat = new THREE.MeshBasicMaterial({ color: 0xdc2626, depthTest: false });
      const size = Math.max(8, camera.position.distanceTo(p) / 120);
      for (const q of pts) {
        const dot = new THREE.Mesh(new THREE.SphereGeometry(size, 12, 8), mat);
        dot.position.copy(q);
        dot.renderOrder = 20;
        overlay.add(dot);
      }
      if (pts.length === 2) {
        const line = new THREE.Line(new THREE.BufferGeometry().setFromPoints(pts), new THREE.LineBasicMaterial({ color: 0xdc2626, depthTest: false }));
        line.renderOrder = 20;
        overlay.add(line);
        measuring.current.cb?.(pts[0].distanceTo(pts[1]));
      } else measuring.current.cb?.(null);
      render();
    };
    // a click (not a drag) picks what is under the pointer
    let down: { x: number; y: number } | null = null;
    const canvas = renderer.domElement;
    // a handle (a bend of the selected cable) is dragged over the horizontal plane through it, the orbit controls stay out of it
    let grabbed: { data: Record<string, unknown>; y: number; z: number; vertical: boolean } | null = null;
    const rayAt = (e: PointerEvent) => {
      const r = canvas.getBoundingClientRect();
      const ray = new THREE.Raycaster();
      ray.setFromCamera(new THREE.Vector2(((e.clientX - r.left) / r.width) * 2 - 1, -((e.clientY - r.top) / r.height) * 2 + 1), camera);
      return ray;
    };
    canvas.addEventListener(
      'pointerdown',
      (e) => {
        if (!dragCb.current || walkRef.current || measuring.current.on || e.button !== 0) return;
        const content = ctx.current?.content;
        // the handles are drawn on top of everything, so they are found even behind a wall
        let o: THREE.Object3D | null = null;
        let hit: THREE.Intersection | undefined;
        for (const h of content ? rayAt(e).intersectObject(content, true) : []) {
          let q: THREE.Object3D | null = h.object;
          while (q && !q.userData.handle) q = q.parent;
          if (q) {
            o = q;
            hit = h;
            break;
          }
        }
        if (!o || !hit) return;
        const data = o.userData.handle as Record<string, unknown>;
        // a handle with plane 'xy' is dragged on the upright plane through it (a board on a wall): the callback gets x and y
        const vertical = data.plane === 'xy';
        grabbed = { data, y: hit!.point.y, z: hit!.point.z, vertical };
        controls.enabled = false;
        dragCb.current(grabbed.data, hit!.point.x, vertical ? hit!.point.y : hit!.point.z, 'start');
        e.stopPropagation();
      },
      true,
    );
    window.addEventListener('pointermove', (e) => {
      if (!grabbed) return;
      const p = new THREE.Vector3();
      const plane = grabbed.vertical ? new THREE.Plane(new THREE.Vector3(0, 0, 1), -grabbed.z) : new THREE.Plane(new THREE.Vector3(0, 1, 0), -grabbed.y);
      if (rayAt(e).ray.intersectPlane(plane, p)) dragCb.current?.(grabbed.data, p.x, grabbed.vertical ? p.y : p.z, 'move');
    });
    window.addEventListener('pointerup', () => {
      if (!grabbed) return;
      dragCb.current?.(grabbed.data, 0, 0, 'end');
      grabbed = null;
      controls.enabled = true;
    });
    canvas.addEventListener('pointerdown', (e) => (down = { x: e.clientX, y: e.clientY }));
    canvas.addEventListener('pointerup', (e) => {
      if (!down || Math.hypot(e.clientX - down.x, e.clientY - down.y) > 4 || !pick.current) return;
      const r = canvas.getBoundingClientRect();
      const ray = new THREE.Raycaster();
      ray.setFromCamera(new THREE.Vector2(((e.clientX - r.left) / r.width) * 2 - 1, -((e.clientY - r.top) / r.height) * 2 + 1), camera);
      const content = ctx.current?.content;
      const hits = content ? ray.intersectObject(content, true) : [];
      // see-through things (faded walls, ceilings, glass) do not block: the first solid thing behind them is what was meant; when there is only
      // see-through things on the line, the first of them
      const seeThrough = (h: THREE.Intersection) => {
        const m = (h.object as THREE.Mesh).material as THREE.Material | THREE.Material[] | undefined;
        const one = Array.isArray(m) ? m[0] : m;
        return !!one && one.transparent && one.opacity < 0.9;
      };
      const ownerOf = (h: THREE.Intersection): THREE.Object3D | null => {
        let q: THREE.Object3D | null = h.object;
        while (q && !keys.current.some((k) => q!.userData[k])) q = q.parent;
        return q;
      };
      // the first solid thing on the line, or what was see-through before it
      let hit: THREE.Intersection | undefined;
      let firstSee: THREE.Intersection | undefined;
      for (const h of hits) {
        if (seeThrough(h)) {
          if (!firstSee && ownerOf(h)) firstSee = h;
          continue;
        }
        if (ownerOf(h)) hit = h;
        break;
      }
      hit = hit ?? firstSee;
      if (walkRef.current) {
        // walking: a click presses a light switch (the owner decides what a click means)
        const w = hit ? ownerOf(hit) : null;
        if (w) pick.current(w.userData);
        return;
      }
      if (measuring.current.on) {
        const m = hits.find((h) => !seeThrough(h)) ?? hits[0];
        if (m) addMeasurePoint(m.point);
        return;
      }
      let o: THREE.Object3D | null = hit?.object ?? null;
      while (o && !keys.current.some((k) => o!.userData[k])) o = o.parent;
      pick.current(o ? o.userData : null);
    });
    controls.addEventListener('change', render);
    const resize = () => {
      const w = el.clientWidth || 1;
      const h = el.clientHeight || 1;
      renderer.setSize(w, h);
      camera.aspect = w / h;
      camera.updateProjectionMatrix();
      render();
    };
    const ro = new ResizeObserver(resize);
    ro.observe(el);
    ctx.current = { renderer, overlay, scene, camera, controls, content: null, render, ambient: ambientLight, sun };
    (renderer.domElement as HTMLCanvasElement & { __ec3d?: unknown }).__ec3d = { scene, camera, controls, render };
    resize();
    return () => {
      ro.disconnect();
      controls.dispose();
      renderer.dispose();
      el.removeChild(renderer.domElement);
      ctx.current = null;
    };
  }, []);

  // content: replace on every change of `build`, keeping the camera where the user left it
  const first = useRef(true);
  useEffect(() => {
    const c = ctx.current;
    if (!c) return;
    if (c.content) disposeObject(c.content);
    const content = build(() => ctx.current?.render());
    c.content = content;
    c.scene.add(content);
    // solid things throw and catch shadows (the see-through ones do not, except walls)
    content.traverse((n) => {
      const m = n as THREE.Mesh;
      if (!m.isMesh) return;
      const mat = Array.isArray(m.material) ? m.material[0] : m.material;
      let inWall = false;
      let lamp = false;
      for (let q: THREE.Object3D | null = n; q; q = q.parent) {
        if (q.userData.wallId) inWall = true;
        if (q.userData.noShadow) lamp = true; // a lamp that is on does not shade its own light
      }
      m.castShadow = !!mat && !lamp && (!mat.transparent || inWall) && mat.type !== 'MeshBasicMaterial';
      m.receiveShadow = !!mat && mat.type !== 'MeshBasicMaterial';
    });
    if (first.current) {
      first.current = false;
      frame(c.camera, c.controls, content, preset);
    }
    c.render();
  }, [build, preset]);

  // the general light (low while walking, to test the lights)
  useEffect(() => {
    const c = ctx.current;
    if (!c) return;
    c.ambient.intensity = 2.6 * ambient;
    c.sun.intensity = 0.5 * ambient;
    c.render();
  }, [ambient, build]);

  // walking: eyes at a person's height, the orbit controls off
  useEffect(() => {
    const c = ctx.current;
    const w = walkRef.current;
    if (!c || !w) return;
    const saved = { pos: c.camera.position.clone(), target: c.controls.target.clone(), fov: c.camera.fov, near: c.camera.near };
    c.controls.enabled = false;
    c.camera.fov = 70;
    c.camera.near = 20;
    c.camera.updateProjectionMatrix();
    let x = w.start.x;
    let z = w.start.z;
    let yaw = 0; // 0 = looking towards -z (the top of the plan)
    let pitch = 0;
    const apply = () => {
      c.camera.position.set(x, w.base + w.eye, z);
      c.camera.rotation.order = 'YXZ';
      c.camera.rotation.set(pitch, yaw, 0);
      c.render();
    };
    apply();
    const keys = new Set<string>();
    let last = 0;
    let raf = 0;
    const tick = (t: number) => {
      const dt = Math.min(0.05, (t - last) / 1000 || 0.016);
      last = t;
      const speed = (keys.has('shift') ? 3200 : 1400) * dt;
      const f = (keys.has('w') || keys.has('arrowup') ? 1 : 0) - (keys.has('s') || keys.has('arrowdown') ? 1 : 0);
      const r = (keys.has('d') ? 1 : 0) - (keys.has('a') ? 1 : 0);
      if (keys.has('arrowleft')) yaw += 1.8 * dt;
      if (keys.has('arrowright')) yaw -= 1.8 * dt;
      if (f || r) {
        const dx = (-Math.sin(yaw) * f + Math.cos(yaw) * r) * speed;
        const dz = (-Math.cos(yaw) * f - Math.sin(yaw) * r) * speed;
        const p = walkRef.current?.move(x, z, dx, dz);
        if (p) ({ x, z } = p);
      }
      apply();
      raf = keys.size ? requestAnimationFrame(tick) : 0;
    };
    const kick = () => {
      if (!raf) {
        last = performance.now();
        raf = requestAnimationFrame(tick);
      }
    };
    const onKeyDown = (e: KeyboardEvent) => {
      if (/^(INPUT|TEXTAREA|SELECT)$/.test((e.target as HTMLElement).tagName)) return;
      const k = e.key.toLowerCase();
      if (k === 'escape') return walkRef.current?.onExit();
      if (['w', 'a', 's', 'd', 'arrowup', 'arrowdown', 'arrowleft', 'arrowright', 'shift'].includes(k)) {
        e.preventDefault();
        keys.add(k);
        kick();
      }
    };
    const onKeyUp = (e: KeyboardEvent) => keys.delete(e.key.toLowerCase());
    let drag: { x: number; y: number } | null = null;
    const el = c.camera && (document.querySelector('.view3d canvas') as HTMLCanvasElement | null);
    const down = (e: PointerEvent) => (drag = { x: e.clientX, y: e.clientY });
    const move = (e: PointerEvent) => {
      if (!drag) return;
      yaw -= (e.clientX - drag.x) * 0.004;
      pitch = Math.max(-1.3, Math.min(1.3, pitch - (e.clientY - drag.y) * 0.004));
      drag = { x: e.clientX, y: e.clientY };
      apply();
    };
    const up = () => (drag = null);
    window.addEventListener('keydown', onKeyDown);
    window.addEventListener('keyup', onKeyUp);
    el?.addEventListener('pointerdown', down);
    window.addEventListener('pointermove', move);
    window.addEventListener('pointerup', up);
    return () => {
      cancelAnimationFrame(raf);
      window.removeEventListener('keydown', onKeyDown);
      window.removeEventListener('keyup', onKeyUp);
      el?.removeEventListener('pointerdown', down);
      window.removeEventListener('pointermove', move);
      window.removeEventListener('pointerup', up);
      c.controls.enabled = true;
      c.camera.fov = saved.fov;
      c.camera.near = saved.near;
      c.camera.rotation.set(0, 0, 0);
      c.camera.position.copy(saved.pos);
      c.controls.target.copy(saved.target);
      c.camera.updateProjectionMatrix();
      c.controls.update();
      c.render();
    };
    // eslint-disable-next-line react-hooks/exhaustive-deps
  }, [!!walk]);

  // section planes
  useEffect(() => {
    const c = ctx.current;
    if (!c) return;
    c.renderer.clippingPlanes = clip ?? [];
    c.render();
  }, [clip]);

  // leaving the measure tool clears the points
  useEffect(() => {
    if (measure) return;
    points.current = [];
    ctx.current?.overlay.clear();
    ctx.current?.render();
  }, [measure]);

  // the screenshot button
  useEffect(() => {
    const onShot = async () => {
      const c = ctx.current;
      if (!c) return;
      c.render();
      const blob: Blob | null = await new Promise((r) => c.renderer.domElement.toBlob(r, 'image/png'));
      if (!blob) return;
      const { saveFile, PNG_FILE } = await import('../../io/files');
      const saved = await saveFile(`${shotName}.png`, new Uint8Array(await blob.arrayBuffer()), PNG_FILE);
      if (saved) useStore.getState().notify(`Saved ${saved}`);
    };
    window.addEventListener('ec-shot', onShot);
    return () => window.removeEventListener('ec-shot', onShot);
  }, [shotName]);

  // presets and the fit button
  useEffect(() => {
    const c = ctx.current;
    if (!c?.content) return;
    frame(c.camera, c.controls, c.content, preset);
    c.render();
  }, [preset]);
  useEffect(() => {
    const onFit = () => {
      const c = ctx.current;
      if (c?.content) (frame(c.camera, c.controls, c.content, preset), c.render());
    };
    const onZoom = (e: Event) => {
      const c = ctx.current;
      if (!c) return;
      const k = (e as CustomEvent<number>).detail || 1;
      c.camera.position.sub(c.controls.target).multiplyScalar(1 / k).add(c.controls.target);
      c.controls.update();
      c.render();
    };
    window.addEventListener('ec-fit', onFit);
    window.addEventListener('ec-zoom', onZoom);
    return () => {
      window.removeEventListener('ec-fit', onFit);
      window.removeEventListener('ec-zoom', onZoom);
    };
  }, [preset]);

  if (failed) return <div className="view3d-fail">3D view needs WebGL, which is not available in this browser.</div>;
  return <div className="view3d" ref={host} />;
}

function disposeObject(o: THREE.Object3D) {
  o.parent?.remove(o);
  o.traverse((n) => {
    const m = n as THREE.Mesh;
    m.geometry?.dispose?.();
    const mat = m.material as THREE.Material | THREE.Material[] | undefined;
    if (Array.isArray(mat)) mat.forEach((x) => x.dispose());
    else mat?.dispose?.();
  });
}

function frame(camera: THREE.PerspectiveCamera, controls: OrbitControls, content: THREE.Object3D, preset: ViewPreset) {
  const box = new THREE.Box3().setFromObject(content);
  if (box.isEmpty()) return;
  const centre = box.getCenter(new THREE.Vector3());
  const size = box.getSize(new THREE.Vector3());
  const radius = Math.max(size.x, size.y, size.z) * 0.5 || 1;
  const dist = (radius / Math.tan((camera.fov * Math.PI) / 360)) * 1.35;
  const dir = preset === 'front' ? new THREE.Vector3(0, 0, 1) : preset === 'top' ? new THREE.Vector3(0, 1, 0.001) : new THREE.Vector3(0.7, 0.6, 1).normalize();
  camera.position.copy(centre).addScaledVector(dir.normalize(), dist);
  camera.near = Math.max(1, dist / 1000);
  camera.far = dist * 40;
  camera.updateProjectionMatrix();
  controls.target.copy(centre);
  controls.update();
}
