import { useCallback, useEffect, useRef, useState, type PointerEvent as RPointerEvent } from 'react';
import {
  addBendToCircuit, circuitPoints, markerPort, addFloorPoint, addPointToCircuit, attachHub, attachPanel, circuitLayer, circuitRoutes, insertRouteBend, moveRouteBend, orthogonal, removeRouteBend, type BendRef, circuitMetres, circuitOf, pointPhases, circuitPaths, circuitTopology, layerIndex, pointLayer, createFloorPlan, floorKind, comboText, mediumInfo, placeFloorPanel, mainMarkerOf, planSize, pointCount,
  removeFloorCircuit, removeFloorMarker, removeFloorPoint, startFloorCircuit, addFloorShape, normalizeFloorShape, removeFloorShape, shapeBounds, shapeLayer, DEFAULT_SHAPE_SIZE, shapeInfo, resolveLayer,
} from '../../model/floor';
import type { FloorCircuit, FloorOpening, FloorPanelMarker, FloorPlan, FloorPoint, FloorShape, Project, Vec } from '../../model/types';
import { useStore } from '../../store/store';
import { groupCols, groupOf, groupSlotNear, joinGroup } from '../../model/floorGroups';
import { addDimension, dimensionLine, snapPanelToWall, snapToWalls } from '../../model/dimensions';
import { bulgeThrough } from '../../model/wallGeom';
import { addOpening, clampOpening, addWall, mmToPx, moveOpening, moveWallEnd, moveWalls, OPENING_PRESETS, removeOpenings, removeWalls, snapPoint, nearestWall, wallsOf, openingsOf, flatWalls, flatOpenings } from '../../model/walls';
import { WallsLayer } from './WallsLayer';
import { ZonesLayer } from './ZonesLayer';
import { ObjectsLayer } from './ObjectsLayer';
import { SuggestionsLayer } from './SuggestionsLayer';
import { rejectSuggestion } from '../../model/placement';
import { addObject, furnitureDef, removeObject, resolveFurniture, snapObjectToNeighbour, snapObjectToWall } from '../../model/furniture';
import { addZone, insertZoneNode, moveZone, moveZoneNode, moveZonePort, removeZone, removeZoneNode, zoneKind } from '../../model/zones';
import { hopPaths } from '../../model/cableLayout';
import { layoutPipes } from '../../model/plumbHops';
import { isAir, serviceInfo } from '../../model/plumbing';
import { StairsLayer } from './StairsLayer';
import { addStair, removeStairs } from '../../model/stairs';
import { Icon, iconPath } from '../Icon';
import { copySelectedOutlets, pasteOutlets } from './floorClipboard';
import { GHOST_OPACITY, THING_STAGE, isGhost, linkStage, suggestionStage } from '../../model/stageGhost';
import { activePlan, layerVisibility, objVisibility, circuitVisibility, imageVisibility, markerVisibility, NONE, pointVisibility, selectedIds, shapeVisibility, useFloorUI, type FloorViewport } from './floorState';

const MIN_Z = 0.05;
const MAX_Z = 10;
const CLICK_SLOP = 6;

type Drag =
  | { type: 'pan'; sx: number; sy: number; vx: number; vy: number; moved: boolean }
  | { type: 'move'; kind: 'point' | 'marker'; id: string; sx: number; sy: number; ox: number; oy: number; started: boolean; group?: { id: string; x: number; y: number }[] }
  // shapes: moved (all the selected ones), or resized by a handle (a new shape is 'fresh' until it has a size)
  | { type: 'shapemove'; start: { id: string; x: number; y: number }[]; sx: number; sy: number; started: boolean }
  | { type: 'shaperesize'; id: string; handle: string; orig: { x: number; y: number; w: number; h: number }; sx: number; sy: number; started: boolean; fresh: boolean }
  // a box dragged over empty space (Ctrl or Shift held) to select the outlets inside it
  | { type: 'marquee'; sx: number; sy: number; a: Vec; additive: boolean; moved: boolean }
  // a bend of the selected cable being moved, and a new bend being pulled out of a run (it becomes a 'bend' drag once it exists)
  | { type: 'bend'; cid: string; ref: BendRef; sx: number; sy: number; ox: number; oy: number; started: boolean }
  | { type: 'newbend'; cid: string; pi: number; ai: number; sx: number; sy: number; started: boolean }
  // walls: moved as a whole, one end moved, and an opening slid along its wall
  | { type: 'wallmove'; ids: string[]; from: Map<string, { x1: number; y1: number; x2: number; y2: number }>; sx: number; sy: number; started: boolean }
  | { type: 'wallend'; id: string; end: 1 | 2; sx: number; sy: number; started: boolean }
  | { type: 'wallbulge'; id: string; sx: number; sy: number; started: boolean }
  // zones: a corner moved, a port slid along the edge, the whole zone moved
  | { type: 'zonenode'; id: string; index: number; sx: number; sy: number; started: boolean }
  | { type: 'zoneport'; id: string; which: 'in' | 'out'; sx: number; sy: number; started: boolean }
  | { type: 'zonemove'; id: string; last: Vec; sx: number; sy: number; started: boolean }
  // furniture: moved (with its offset from the grab point), turned by its handle
  | { type: 'objmove'; id: string; dx: number; dy: number; sx: number; sy: number; started: boolean }
  | { type: 'objturn'; id: string; sx: number; sy: number; started: boolean }
  | { type: 'openmove'; id: string; sx: number; sy: number; started: boolean }
  // a stair moved
  | { type: 'stairmove'; id: string; ox: number; oy: number; sx: number; sy: number; started: boolean };

/** What belongs to a later stage than the project's own (`kind:id`): faint, and not hit. Set while drawing. */
let ghostHits = new Set<string>();
/** Faded walls and their doors and windows (`kind:id`): see-through, they do not block what is under them. Set while drawing. */
let seeThroughHits = new Set<string>();

function hitOf(target: EventTarget | null, at?: { clientX: number; clientY: number }): { kind: string; id: string } | null {
  let v = (target as Element | null)?.closest?.('[data-hit]')?.getAttribute('data-hit');
  // a ghost is not there, and a faded wall does not block: the thing under it is what was meant (the wall itself when nothing is)
  if (v && (ghostHits.has(v) || seeThroughHits.has(v)) && at && typeof document.elementsFromPoint === 'function') {
    const own = v;
    v = ghostHits.has(own) ? undefined : own;
    for (const el of document.elementsFromPoint(at.clientX, at.clientY)) {
      const h = el.closest?.('[data-hit]')?.getAttribute('data-hit');
      if (h && !ghostHits.has(h) && !seeThroughHits.has(h)) {
        v = h;
        break;
      }
    }
  }
  if (!v || ghostHits.has(v)) return null;
  const i = v.indexOf(':');
  return { kind: v.slice(0, i), id: v.slice(i + 1) };
}

/** Shape and colour follow the kind of cable; the letters follow the kind of outlet. */
function Glyph({ icon, size, dy = 0 }: { icon: string; size: number; dy?: number }) {
  return <path d={iconPath(icon)} transform={`translate(${-size / 2} ${-size / 2 + dy}) scale(${size / 24})`} fill="#ffffff" pointerEvents="none" />;
}

function OneSymbol({ kind, r, stroke, sw }: { kind: ReturnType<typeof floorKind>; r: number; stroke: string; sw: number }) {
  const color = mediumInfo(kind.medium).color;
  // the pictogram sits inside the shape of the cable: a bit smaller in the pointed shapes
  const glyphSize = kind.medium === 'coax' ? r * 1.3 : kind.medium === 'fiber' ? r * 1.15 : r * 1.55;
  const glyphDy = kind.medium === 'fiber' ? r * 0.22 : 0;
  let shape;
  switch (kind.medium) {
    case 'network':
      shape = <rect x={-r} y={-r} width={2 * r} height={2 * r} rx={r * 0.25} fill={color} stroke={stroke} strokeWidth={sw} />;
      break;
    case 'coax':
      shape = <polygon points={`0,${-r * 1.2} ${r * 1.2},0 0,${r * 1.2} ${-r * 1.2},0`} fill={color} stroke={stroke} strokeWidth={sw} />;
      break;
    case 'audio':
      // hexagon
      shape = <polygon points={[0, 1, 2, 3, 4, 5].map((i) => `${(r * 1.15 * Math.cos((Math.PI / 3) * i + Math.PI / 6)).toFixed(2)},${(r * 1.15 * Math.sin((Math.PI / 3) * i + Math.PI / 6)).toFixed(2)}`).join(' ')} fill={color} stroke={stroke} strokeWidth={sw} />;
      break;
    case 'fiber':
      shape = <polygon points={`0,${-r * 1.15} ${r * 1.1},${r * 0.9} ${-r * 1.1},${r * 0.9}`} fill={color} stroke={stroke} strokeWidth={sw} />;
      break;
    case 'phone':
    case 'other':
      shape = <rect x={-r} y={-r * 0.8} width={2 * r} height={1.6 * r} rx={r * 0.5} fill={color} stroke={stroke} strokeWidth={sw} />;
      break;
    default:
      shape = <circle r={r} fill={color} stroke={stroke} strokeWidth={sw} />;
  }
  return (
    <g>
      {shape}
      <Glyph icon={kind.icon} size={glyphSize} dy={glyphDy} />
    </g>
  );
}

/** Where each of `n` symbols goes: rows of up to four, centred. */
export function symbolSlots(n: number, step: number): { x: number; y: number }[] {
  const rows = Math.ceil(n / 4);
  return Array.from({ length: n }, (_v, i) => {
    const row = Math.floor(i / 4);
    const inRow = row === rows - 1 ? n - row * 4 : 4;
    return { x: ((i % 4) - (inRow - 1) / 2) * step, y: (row - (rows - 1) / 2) * step * 0.95 };
  });
}

/** Radius of each symbol and half the width / height of the group of symbols of an outlet place. */
function symbolBounds(n: number, r: number) {
  const rr = n > 4 ? r * 0.88 : r;
  const slots = symbolSlots(n, rr * 1.75);
  return { rr, slots, halfW: Math.max(...slots.map((s) => Math.abs(s.x))) + rr * 1.1, halfH: Math.max(...slots.map((s) => Math.abs(s.y))) + rr * 1.1 };
}

/** An outlet place: one symbol, or one per socket / port when there are several. */
function Symbol({ point, r, selected, drawing }: { point: FloorPoint; r: number; selected: boolean; drawing: boolean }) {
  const kind = floorKind(point.kind);
  const n = pointCount(point);
  const { rr, slots, halfW: half, halfH } = symbolBounds(n, r);
  const stroke = selected ? '#1d4ed8' : '#ffffff';
  const sw = (selected ? 2.4 : 1.6) * (r / 13);
  return (
    <g>
      {drawing && <rect x={-half - rr * 0.3} y={-halfH - rr * 0.3} width={2 * half + rr * 0.6} height={2 * halfH + rr * 0.6} rx={rr} fill="none" stroke="#1d4ed8" strokeWidth={sw} strokeDasharray={`${rr * 0.5} ${rr * 0.4}`} />}
      {slots.map((s, i) => (
        <g key={i} transform={`translate(${s.x} ${s.y})`}>
          <OneSymbol kind={kind} r={rr} stroke={stroke} sw={sw} />
        </g>
      ))}
    </g>
  );
}

function PanelMarker({ marker, name, r, selected, port, riser }: { marker: FloorPanelMarker; name: string; r: number; selected: boolean; port: Vec; riser?: boolean }) {
  const g = r * 0.28; // a connection point: a small triangle, pointing up for the top one and down for the bottom one
  return (
    <g>
      <rect x={-r * 1.3} y={-r} width={r * 2.6} height={r * 2} rx={r * 0.3} fill={riser ? '#475569' : '#1f2937'} stroke={selected ? '#1d4ed8' : '#ffffff'} strokeWidth={(selected ? 2.4 : 1.6) * (r / 13)} strokeDasharray={riser ? `${r * 0.35} ${r * 0.2}` : undefined} />
      <path d={`M${r * 0.15} ${-r * 0.7} L${-r * 0.5} ${r * 0.1} H${-r * 0.05} L${-r * 0.2} ${r * 0.7} L${r * 0.5} ${-r * 0.15} H${r * 0.05} Z`} fill="#fde047" />
      <path d={`M${-port.x} ${-port.y - g} l${g} ${g * 1.7} h${-2 * g} Z`} fill="#ffffff" stroke="#111827" strokeWidth={r * 0.05} pointerEvents="none" />
      <path d={`M${port.x} ${port.y + g} l${g} ${-g * 1.7} h${-2 * g} Z`} fill="#fde047" stroke="#111827" strokeWidth={r * 0.05} pointerEvents="none" />
      <text y={r * 2.2} fontSize={r * 0.85} textAnchor="middle" fontWeight="bold" fill="#111827" stroke="#ffffff" strokeWidth={r * 0.3} paintOrder="stroke" fontFamily="Helvetica, Arial, sans-serif" pointerEvents="none">
        {riser ? `${name} (riser)` : name}
      </text>
      <title>{riser ? `${marker.panelId}: the cables of this floor run on to the panel on another floor` : marker.panelId}</title>
    </g>
  );
}

/** The new geometry of a shape whose handle is dragged to `pt`. Rectangles and ellipses are kept positive; lines snap to the axes. */
function resizedShape(type: FloorShape['type'], orig: { x: number; y: number; w: number; h: number }, handle: string, pt: Vec, z: number) {
  if (type === 'line') {
    const [ax, ay, bx, by] = handle === 'a' ? [pt.x, pt.y, orig.x + orig.w, orig.y + orig.h] : [orig.x, orig.y, pt.x, pt.y];
    let w = bx - ax;
    let h = by - ay;
    if (Math.abs(h) < 6 / z) h = 0; // a wall that is nearly level or upright becomes level or upright
    if (Math.abs(w) < 6 / z) w = 0;
    return { x: Math.round(ax), y: Math.round(ay), w: Math.round(w), h: Math.round(h) };
  }
  const left = Math.min(orig.x, orig.x + orig.w);
  const top = Math.min(orig.y, orig.y + orig.h);
  const right = left + Math.abs(orig.w);
  const bottom = top + Math.abs(orig.h);
  const fx = handle.includes('w') ? right : left; // the corner opposite to the handle stays
  const fy = handle.includes('n') ? bottom : top;
  return { x: Math.round(Math.min(fx, pt.x)), y: Math.round(Math.min(fy, pt.y)), w: Math.round(Math.abs(pt.x - fx)), h: Math.round(Math.abs(pt.y - fy)) };
}

/** A shape drawn on the plan; a wide invisible copy of its outline (or of its inside, when filled) is what can be clicked. */
function ShapeView({ s, k, selected, faded }: { s: FloorShape; k: number; selected: boolean; faded: boolean }) {
  const filled = s.fill !== 'none' && (s.type === 'rect' || s.type === 'ellipse');
  const hitW = Math.max(s.strokeWidth, 12 * k);
  const paint = { fill: filled ? s.fill : 'none', fillOpacity: s.fillOpacity, stroke: s.stroke, strokeWidth: s.strokeWidth };
  const hit = filled ? { fill: 'transparent', pointerEvents: 'all' as const } : { fill: 'none', stroke: 'transparent', strokeWidth: hitW, pointerEvents: 'stroke' as const };
  const b = shapeBounds(s);
  let body;
  let hitEl;
  if (s.type === 'rect') {
    body = <rect x={s.x} y={s.y} width={Math.abs(s.w)} height={Math.abs(s.h)} {...paint} />;
    hitEl = <rect x={s.x} y={s.y} width={Math.abs(s.w)} height={Math.abs(s.h)} {...hit} />;
  } else if (s.type === 'ellipse') {
    body = <ellipse cx={s.x + s.w / 2} cy={s.y + s.h / 2} rx={Math.abs(s.w) / 2} ry={Math.abs(s.h) / 2} {...paint} />;
    hitEl = <ellipse cx={s.x + s.w / 2} cy={s.y + s.h / 2} rx={Math.abs(s.w) / 2} ry={Math.abs(s.h) / 2} {...hit} />;
  } else if (s.type === 'line') {
    body = <line x1={s.x} y1={s.y} x2={s.x + s.w} y2={s.y + s.h} stroke={s.stroke} strokeWidth={s.strokeWidth} strokeLinecap="round" />;
    hitEl = <line x1={s.x} y1={s.y} x2={s.x + s.w} y2={s.y + s.h} stroke="transparent" strokeWidth={hitW} strokeLinecap="round" pointerEvents="stroke" />;
  } else {
    body = (
      <text x={s.x} y={s.y} fontSize={s.fontSize ?? 28} dominantBaseline="central" fill={s.stroke} fontFamily="Helvetica, Arial, sans-serif" style={{ userSelect: 'none' }}>
        {s.text}
      </text>
    );
    hitEl = <rect x={b.x} y={b.y} width={b.w} height={b.h} fill="transparent" pointerEvents="all" />;
  }
  return (
    <g opacity={faded && !selected ? 0.28 : undefined} {...{ 'data-hit': `sh:${s.id}` }}>
      {body}
      {hitEl}
      {selected && <rect x={b.x - 4 * k} y={b.y - 4 * k} width={b.w + 8 * k} height={b.h + 8 * k} fill="none" stroke="#1d4ed8" strokeWidth={1.4 * k} strokeDasharray={`${5 * k} ${3 * k}`} pointerEvents="none" />}
    </g>
  );
}

const panelName = (project: Project, id: string) => {
  const p = project.panels.find((x) => x.id === id);
  return p ? p.code || p.name : '?';
};

export function FloorEditor() {
  const project = useStore((s) => s.project);
  const ui = useFloorUI();
  const plan = activePlan(project, ui.planId);
  const svgRef = useRef<SVGSVGElement>(null);
  const wrapRef = useRef<HTMLDivElement>(null);
  const dragRef = useRef<Drag | null>(null);
  const pointers = useRef(new Map<number, { x: number; y: number }>());
  const pinch = useRef<{ d0: number; mid0: Vec; vp0: FloorViewport } | null>(null);
  const downAt = useRef<{ x: number; y: number; hit: ReturnType<typeof hitOf> } | null>(null);
  // pointer capture sends the dblclick to the canvas itself, so what was under the pointer when it went down is remembered
  const lastDownHit = useRef<ReturnType<typeof hitOf>>(null);
  const [size, setSize] = useState({ w: 0, h: 0 });
  const [cursor, setCursor] = useState<Vec | null>(null);
  const [marquee, setMarquee] = useState<{ a: Vec; b: Vec } | null>(null);
  // where the pointer is over the plan, so that a paste lands there
  const pointerAt = useRef<Vec | null>(null);

  // Panning moves the drawing's transform directly (no React render of thousands of SVG elements per mouse move); the new view goes
  // into the store when the pan ends. `live` is the view while a pan is going on.
  const gRef = useRef<SVGGElement>(null);
  const live = useRef<FloorViewport | null>(null);
  const commitTimer = useRef<ReturnType<typeof setTimeout> | undefined>(undefined);
  /** Show a view at once without rendering the plan (pan, zoom, pinch); `commitLive` keeps it. */
  const showLive = useCallback((next: FloorViewport) => {
    live.current = next;
    vpRef.current = next;
    gRef.current?.setAttribute('transform', `translate(${next.x} ${next.y}) scale(${next.z})`);
  }, []);
  const commitLive = useCallback(() => {
    clearTimeout(commitTimer.current);
    const done = live.current;
    live.current = null;
    if (done && planRef.current) useFloorUI.getState().setViewport(planRef.current.id, done);
  }, []);
  const vp: FloorViewport = live.current ?? ((plan && ui.viewports[plan.id]) || { x: 0, y: 0, z: 1 });
  const vpRef = useRef(vp);
  vpRef.current = vp;
  const planRef = useRef(plan);
  planRef.current = plan;
  const uiRef = useRef(ui);
  uiRef.current = ui;

  useEffect(() => {
    const el = wrapRef.current;
    if (!el) return;
    const ro = new ResizeObserver(() => setSize({ w: el.clientWidth, h: el.clientHeight }));
    ro.observe(el);
    setSize({ w: el.clientWidth, h: el.clientHeight });
    return () => ro.disconnect();
  }, [plan?.id]);

  const fit = useCallback(() => {
    const p = planRef.current;
    if (!p || !size.w || !size.h) return;
    clearTimeout(commitTimer.current);
    live.current = null;
    const { w, h } = planSize(p);
    const pad = 24;
    const z = Math.min(MAX_Z, Math.max(MIN_Z, Math.min((size.w - 2 * pad) / w, (size.h - 2 * pad) / h)));
    useFloorUI.getState().setViewport(p.id, { z, x: (size.w - w * z) / 2, y: (size.h - h * z) / 2 });
  }, [size]);

  const hasVp = !!(plan && ui.viewports[plan.id]);
  useEffect(() => {
    if (plan && !hasVp && size.w) fit();
  }, [plan, hasVp, size.w, size.h, fit, plan?.image?.data]);

  const zoomAt = useCallback((cx: number, cy: number, factor: number) => {
    const p = planRef.current;
    const r = svgRef.current?.getBoundingClientRect();
    if (!p || !r) return;
    const v = vpRef.current;
    const z = Math.min(MAX_Z, Math.max(MIN_Z, v.z * factor));
    const px = cx - r.left;
    const py = cy - r.top;
    // the picture zooms at once; the plan is drawn again at the new size when the zooming pauses (line widths and symbols follow the zoom)
    showLive({ z, x: px - ((px - v.x) / v.z) * z, y: py - ((py - v.y) / v.z) * z });
    clearTimeout(commitTimer.current);
    commitTimer.current = setTimeout(() => {
      if (dragRef.current) return; // a pan or pinch is going on: it commits when it ends
      commitLive();
    }, 140);
  }, [showLive, commitLive]);

  useEffect(() => {
    const onFit = () => fit();
    const onZoom = (e: Event) => {
      const r = svgRef.current?.getBoundingClientRect();
      if (r) zoomAt(r.left + r.width / 2, r.top + r.height / 2, (e as CustomEvent<number>).detail);
    };
    window.addEventListener('ec-fit', onFit);
    window.addEventListener('ec-zoom', onZoom);
    return () => {
      window.removeEventListener('ec-fit', onFit);
      window.removeEventListener('ec-zoom', onZoom);
    };
  }, [fit, zoomAt]);

  // the wheel listener must be non-passive to stop the page from scrolling
  useEffect(() => {
    const el = svgRef.current;
    if (!el) return;
    const onWheel = (e: WheelEvent) => {
      e.preventDefault();
      zoomAt(e.clientX, e.clientY, Math.exp(-e.deltaY * (e.ctrlKey ? 0.01 : 0.0016)));
    };
    el.addEventListener('wheel', onWheel, { passive: false });
    return () => el.removeEventListener('wheel', onWheel);
  }, [zoomAt, plan?.id]);

  const toPlan = (cx: number, cy: number): Vec => {
    const r = svgRef.current!.getBoundingClientRect();
    const v = vpRef.current;
    return { x: (cx - r.left - v.x) / v.z, y: (cy - r.top - v.y) / v.z };
  };

  const edit = (fn: (p: FloorPlan, d: Project) => void, record = true) => {
    const id = planRef.current?.id;
    useStore.getState().mutate((d) => {
      const p = d.floorPlans.find((x) => x.id === id);
      if (p) fn(p, d);
    }, record);
  };
  const notify = useStore.getState().notify;

  // an object on a layer that gets hidden cannot stay selected
  const selKind = ui.selection.kind;
  const selId = ui.selection.id;
  useEffect(() => {
    if (!plan || !selId) return;
    const u = useFloorUI.getState();
    const p = selKind === 'point' ? plan.points.find((x) => x.id === selId) : undefined;
    const c = selKind === 'circuit' ? plan.circuits.find((x) => x.id === selId) : undefined;
    const m = selKind === 'marker' ? plan.panels.find((x) => x.id === selId) : undefined;
    const sh = selKind === 'shape' ? plan.shapes.find((x) => x.id === selId) : undefined;
    if ((sh && shapeVisibility(u, plan, sh) === 'hide') || (p && pointVisibility(u, plan, p) === 'hide') || (c && circuitVisibility(u, plan, c) === 'hide') || (m && markerVisibility(u, plan, m) === 'hide')) u.select(NONE);
  }, [plan, selKind, selId, ui.layerVis, ui.objVis, ui.visStage]);

  // ---- keyboard
  useEffect(() => {
    const onKey = (e: KeyboardEvent) => {
      if (useFloorUI.getState().view !== 'floor') return;
      const t = e.target as HTMLElement;
      if (/^(INPUT|TEXTAREA|SELECT)$/.test(t.tagName) || t.isContentEditable) return;
      const u = useFloorUI.getState();
      const mod = e.ctrlKey || e.metaKey;
      if (mod && e.key.toLowerCase() === 'a') {
        e.preventDefault();
        selectAll();
      } else if (mod && e.key.toLowerCase() === 'c') {
        if (selectedIds(u.selection).length && (u.selection.kind === 'point' || u.selection.kind === 'shape')) {
          e.preventDefault();
          copySelection();
        }
      } else if (mod && e.key.toLowerCase() === 'v') {
        e.preventDefault();
        pasteClipboard();
      } else if (mod && e.key.toLowerCase() === 'z') {
        e.preventDefault();
        if (e.shiftKey) useStore.getState().redo();
        else useStore.getState().undo();
      } else if (mod && e.key.toLowerCase() === 'y') {
        e.preventDefault();
        useStore.getState().redo();
      } else if ((e.key === 'Escape' || e.key === 'Enter') && u.tool === 'zone' && u.zoneDraft.length) {
        if (e.key === 'Enter') finishZone();
        else u.setZoneDraft([]);
      } else if (e.key === 'Escape' || e.key === 'Enter') {
        if (u.circuitId || u.scaleDraft || u.wallDraft) {
          u.setCircuit(null);
          u.setScaleDraft(null);
          u.setWallDraft(null);
        } else if (e.key === 'Escape') {
          u.setTool('select');
          u.select(NONE);
        }
      } else if ((e.key === 'Delete' || e.key === 'Backspace') && u.selection.id) {
        e.preventDefault();
        removeSelection();
      } else if (!e.ctrlKey && !e.metaKey && !e.altKey) {
        const k = e.key.toLowerCase();
        if (k === 'v') u.setTool('select');
        else if (k === 'h') u.setTool('pan');
        else if (k === 'f') fit();
      }
    };
    window.addEventListener('keydown', onKey);
    return () => window.removeEventListener('keydown', onKey);
  });

  /** Every visible outlet of the plan. */
  const selectAll = () => {
    const p = planRef.current;
    if (!p) return;
    const fl = useFloorUI.getState();
    const ids = p.points.filter((q) => pointVisibility(fl, p, q) !== 'hide').map((q) => q.id);
    fl.select(ids.length ? { kind: 'point', id: ids[ids.length - 1], ids } : NONE);
  };

  const copySelection = () => {
    const p = planRef.current;
    if (p) copySelectedOutlets(p);
  };
  const pasteClipboard = () => {
    const p = planRef.current;
    if (p) pasteOutlets(p.id, pointerAt.current);
  };

  /** Close the zone being drawn (three corners at least). */
  const finishZone = () => {
    const u = uiRef.current;
    const d = u.zoneDraft;
    if (d.length < 3) return void u.setZoneDraft([]);
    let id = '';
    let msg: string | null = null;
    edit((pl) => {
      const r = addZone(pl, u.zoneKind, d);
      if (typeof r === 'string') msg = r;
      else id = r.id;
    });
    if (msg) notify(msg, 'error');
    else {
      u.setZoneDraft([]);
      u.select({ kind: 'zone', id, ids: [id] });
      u.setTool('select');
    }
  };

  const removeSelection = () => {
    const s = uiRef.current.selection;
    if (!s.id) return;
    const ids = selectedIds(s);
    edit((p) => {
      if (s.kind === 'shape') for (const id of ids) removeFloorShape(p, id);
      else if (s.kind === 'point') for (const id of ids) removeFloorPoint(p, id);
      else if (s.kind === 'marker') removeFloorMarker(p, s.id!);
      else if (s.kind === 'circuit') removeFloorCircuit(p, s.id!);
      else if (s.kind === 'wall') removeWalls(p, ids);
      else if (s.kind === 'opening') removeOpenings(p, ids);
      else if (s.kind === 'stair') removeStairs(p, ids);
      else if (s.kind === 'zone') for (const id of ids) removeZone(p, id);
      else if (s.kind === 'object') for (const id of ids) removeObject(p, id);
      else if (s.kind === 'suggestion') for (const id of ids) rejectSuggestion(p, id);
    });
    useFloorUI.getState().select(NONE);
    useFloorUI.getState().setCircuit(null);
  };

  // ---- pointer handling
  const onDown = (e: RPointerEvent<SVGSVGElement>) => {
    if (!plan) return;
    try {
      svgRef.current!.setPointerCapture(e.pointerId);
    } catch {
      /* ignore */
    }
    pointers.current.set(e.pointerId, { x: e.clientX, y: e.clientY });
    if (pointers.current.size === 2) {
      const [a, b] = Array.from(pointers.current.values());
      pinch.current = { d0: Math.hypot(a.x - b.x, a.y - b.y) || 1, mid0: { x: (a.x + b.x) / 2, y: (a.y + b.y) / 2 }, vp0: vpRef.current };
      dragRef.current = null;
      downAt.current = null;
      return;
    }
    const hit = hitOf(e.target, e);
    lastDownHit.current = hit;
    const u = uiRef.current;
    const panning = e.button === 1 || e.button === 2 || u.tool === 'pan';
    const additive = e.ctrlKey || e.metaKey || e.shiftKey;
    downAt.current = { x: e.clientX, y: e.clientY, hit };
    const v = vpRef.current;
    // the handles of the selected cable: a bend to move, or a place on a run to pull a new bend out of
    if (!panning && (hit?.kind === 'n' || hit?.kind === 's') && (u.tool === 'select' || u.tool === 'circuit')) {
      const [cid, pi, ai] = hit.id.split(':');
      const c = plan.circuits.find((x) => x.id === cid);
      const a = c && circuitRoutes(plan, c)[Number(pi)]?.[Number(ai)];
      if (c && a) {
        dragRef.current =
          hit.kind === 'n'
            ? { type: 'bend', cid, ref: { list: a.list, key: a.key, index: a.index }, sx: e.clientX, sy: e.clientY, ox: a.x, oy: a.y, started: false }
            : { type: 'newbend', cid, pi: Number(pi), ai: Number(ai), sx: e.clientX, sy: e.clientY, started: false };
        return;
      }
    }
    // drawing a shape: it is created where the pointer goes down and sized by dragging
    if (!panning && u.tool === 'shape') {
      const at = toPlan(e.clientX, e.clientY);
      let id = '';
      edit((pl) => {
        id = addFloorShape(pl, u.shapeType, at.x, at.y, 0, 0, u.activeLayer[pl.id]).id;
      });
      useFloorUI.getState().select({ kind: 'shape', id, ids: [id] });
      if (u.shapeType === 'text') {
        dragRef.current = null;
        downAt.current = null;
        useFloorUI.getState().setTool('select'); // type the text in the properties
        return;
      }
      dragRef.current = { type: 'shaperesize', id, handle: u.shapeType === 'line' ? 'b' : 'se', orig: { x: Math.round(at.x), y: Math.round(at.y), w: 0, h: 0 }, sx: e.clientX, sy: e.clientY, started: true, fresh: true };
      return;
    }
    // walls: an end handle, the wall (Ctrl / Shift adds to the selection), a door or window to slide along its wall
    if (!panning && u.tool === 'select' && hit?.kind === 'wh') {
      const [wid, end] = hit.id.split(':');
      dragRef.current = { type: 'wallend', id: wid, end: Number(end) === 2 ? 2 : 1, sx: e.clientX, sy: e.clientY, started: false };
      return;
    }
    if (!panning && u.tool === 'select' && hit?.kind === 'or') {
      dragRef.current = { type: 'objturn', id: hit.id, sx: e.clientX, sy: e.clientY, started: false };
      return;
    }
    if (!panning && u.tool === 'select' && hit?.kind === 'ob') {
      const ob = plan.objects?.find((x) => x.id === hit.id);
      if (ob) {
        useFloorUI.getState().select({ kind: 'object', id: ob.id, ids: [ob.id] });
        const at = toPlan(e.clientX, e.clientY);
        dragRef.current = { type: 'objmove', id: ob.id, dx: ob.x - at.x, dy: ob.y - at.y, sx: e.clientX, sy: e.clientY, started: false };
        return;
      }
    }
    if (!panning && u.tool === 'select' && (hit?.kind === 'zn' || hit?.kind === 'zp' || hit?.kind === 'zm')) {
      const [zid, rest] = hit.id.split(':');
      if (hit.kind === 'zn') dragRef.current = { type: 'zonenode', id: zid, index: Number(rest), sx: e.clientX, sy: e.clientY, started: false };
      else if (hit.kind === 'zp') dragRef.current = { type: 'zoneport', id: zid, which: rest === 'out' ? 'out' : 'in', sx: e.clientX, sy: e.clientY, started: false };
      else {
        // pulling the middle of an edge adds a corner there, which is then dragged
        const i = Number(rest);
        const a = plan.zones?.find((x) => x.id === zid);
        if (!a) return;
        const m = { x: (a.nodes[i].x + a.nodes[(i + 1) % a.nodes.length].x) / 2, y: (a.nodes[i].y + a.nodes[(i + 1) % a.nodes.length].y) / 2 };
        useStore.getState().checkpoint();
        edit((pl) => insertZoneNode(pl, zid, i, m), false);
        dragRef.current = { type: 'zonenode', id: zid, index: i + 1, sx: e.clientX, sy: e.clientY, started: true };
      }
      return;
    }
    if (!panning && u.tool === 'select' && hit?.kind === 'z') {
      useFloorUI.getState().select({ kind: 'zone', id: hit.id, ids: [hit.id] });
      dragRef.current = { type: 'zonemove', id: hit.id, last: toPlan(e.clientX, e.clientY), sx: e.clientX, sy: e.clientY, started: false };
      return;
    }
    if (!panning && u.tool === 'select' && hit?.kind === 'wb') {
      dragRef.current = { type: 'wallbulge', id: hit.id, sx: e.clientX, sy: e.clientY, started: false };
      return;
    }
    if (!panning && u.tool === 'select' && hit?.kind === 'w' && u.dimFor) {
      // a dimension from the outlet chosen in its properties to this wall
      const pid = u.dimFor;
      const wid = hit.id;
      edit((pl) => void addDimension(pl, pid, wid));
      useFloorUI.getState().setDimFor(null);
      dragRef.current = null;
      downAt.current = null;
      return;
    }
    if (!panning && u.tool === 'select' && hit?.kind === 'w') {
      const wl = wallsOf(plan).find((x) => x.id === hit.id);
      if (wl) {
        const fl = useFloorUI.getState();
        const current = fl.selection.kind === 'wall' ? selectedIds(fl.selection) : [];
        if (additive) {
          const ids = current.includes(wl.id) ? current.filter((x) => x !== wl.id) : [...current, wl.id];
          fl.select(ids.length ? { kind: 'wall', id: ids[ids.length - 1], ids } : NONE);
          dragRef.current = null;
          downAt.current = null;
          return;
        }
        const group = current.length > 1 && current.includes(wl.id) ? current : [wl.id];
        if (group.length === 1) fl.select({ kind: 'wall', id: wl.id, ids: [wl.id] });
        dragRef.current = { type: 'wallmove', ids: group, from: new Map(wallsOf(plan).filter((q) => group.includes(q.id)).map((q) => [q.id, { x1: q.x1, y1: q.y1, x2: q.x2, y2: q.y2 }])), sx: e.clientX, sy: e.clientY, started: false };
        return;
      }
    }
    if (!panning && u.tool === 'select' && hit?.kind === 'st') {
      const st = (plan.stairs ?? []).find((x) => x.id === hit.id);
      if (st) {
        useFloorUI.getState().select({ kind: 'stair', id: st.id, ids: [st.id] });
        dragRef.current = { type: 'stairmove', id: st.id, ox: st.x, oy: st.y, sx: e.clientX, sy: e.clientY, started: false };
        return;
      }
    }
    if (!panning && u.tool === 'select' && hit?.kind === 'o') {
      useFloorUI.getState().select({ kind: 'opening', id: hit.id, ids: [hit.id] });
      dragRef.current = { type: 'openmove', id: hit.id, sx: e.clientX, sy: e.clientY, started: false };
      return;
    }
    // the handles of the selected shape
    if (!panning && hit?.kind === 'shh' && u.tool === 'select') {
      const [sid, handle] = hit.id.split(':');
      const sh = plan.shapes.find((x) => x.id === sid);
      if (sh) {
        dragRef.current = { type: 'shaperesize', id: sid, handle, orig: { x: sh.x, y: sh.y, w: sh.w, h: sh.h }, sx: e.clientX, sy: e.clientY, started: false, fresh: false };
        return;
      }
    }
    // a shape: select it (Ctrl or Shift adds it to the selection) and drag to move
    if (!panning && hit?.kind === 'sh' && u.tool === 'select') {
      const sh = plan.shapes.find((x) => x.id === hit.id);
      if (sh) {
        const fl = useFloorUI.getState();
        const current = fl.selection.kind === 'shape' ? selectedIds(fl.selection) : [];
        if (additive) {
          const ids = current.includes(sh.id) ? current.filter((x) => x !== sh.id) : [...current, sh.id];
          fl.select(ids.length ? { kind: 'shape', id: ids[ids.length - 1], ids } : NONE);
          dragRef.current = null;
          downAt.current = null;
          return;
        }
        const group = current.length > 1 && current.includes(sh.id) ? current : [sh.id];
        if (group.length === 1) fl.select({ kind: 'shape', id: sh.id, ids: [sh.id] });
        dragRef.current = { type: 'shapemove', start: plan.shapes.filter((q) => group.includes(q.id)).map((q) => ({ id: q.id, x: q.x, y: q.y })), sx: e.clientX, sy: e.clientY, started: false };
        return;
      }
    }
    if (!panning && !hit && additive && u.tool === 'select') {
      const a = toPlan(e.clientX, e.clientY);
      dragRef.current = { type: 'marquee', sx: e.clientX, sy: e.clientY, a, additive: true, moved: false };
      return;
    }
    if (panning || !hit || u.tool !== 'select') {
      // empty space pans in every tool; a tap (no movement) is handled on release
      dragRef.current = { type: 'pan', sx: e.clientX, sy: e.clientY, vx: v.x, vy: v.y, moved: false };
      return;
    }
    if (hit.kind === 'p' || hit.kind === 'm') {
      const item = hit.kind === 'p' ? plan.points.find((p) => p.id === hit.id) : plan.panels.find((m) => m.id === hit.id);
      if (item) {
        const fl = useFloorUI.getState();
        const current = fl.selection.kind === 'point' ? selectedIds(fl.selection) : [];
        if (hit.kind === 'p' && additive) {
          // Ctrl / Shift + click adds the outlet to the selection, or takes it out again
          const ids = current.includes(hit.id) ? current.filter((x) => x !== hit.id) : [...current, hit.id];
          fl.select(ids.length ? { kind: 'point', id: ids[ids.length - 1], ids } : NONE);
          dragRef.current = null;
          downAt.current = null;
          return;
        }
        // pressing one of several selected outlets moves them all
        // (an outlet in a frame moves the whole frame)
        const frame = hit.kind === 'p' && !(current.length > 1 && current.includes(hit.id)) ? groupOf(plan, hit.id) : undefined;
        const group = hit.kind === 'p' && current.length > 1 && current.includes(hit.id) ? plan.points.filter((p) => current.includes(p.id)).map((p) => ({ id: p.id, x: p.x, y: p.y })) : frame ? plan.points.filter((p) => frame.members.includes(p.id)).map((p) => ({ id: p.id, x: p.x, y: p.y })) : undefined;
        if (!group) fl.select({ kind: hit.kind === 'p' ? 'point' : 'marker', id: hit.id, ids: [hit.id] });
        dragRef.current = { type: 'move', kind: hit.kind === 'p' ? 'point' : 'marker', id: hit.id, sx: e.clientX, sy: e.clientY, ox: item.x, oy: item.y, started: false, group };
        return;
      }
    }
    dragRef.current = { type: 'pan', sx: e.clientX, sy: e.clientY, vx: v.x, vy: v.y, moved: false };
  };

  const onMove = (e: RPointerEvent<SVGSVGElement>) => {
    if (!plan) return;
    if (pointers.current.has(e.pointerId)) pointers.current.set(e.pointerId, { x: e.clientX, y: e.clientY });
    if (pinch.current && pointers.current.size >= 2) {
      const [a, b] = Array.from(pointers.current.values());
      const d = Math.hypot(a.x - b.x, a.y - b.y) || 1;
      const mid = { x: (a.x + b.x) / 2, y: (a.y + b.y) / 2 };
      const r = svgRef.current!.getBoundingClientRect();
      const { vp0, mid0, d0 } = pinch.current;
      const z = Math.min(MAX_Z, Math.max(MIN_Z, (vp0.z * d) / d0));
      const px0 = mid0.x - r.left;
      const py0 = mid0.y - r.top;
      const wx = (px0 - vp0.x) / vp0.z;
      const wy = (py0 - vp0.y) / vp0.z;
      showLive({ z, x: mid.x - r.left - wx * z, y: mid.y - r.top - wy * z });
      return;
    }
    const u = uiRef.current;
    pointerAt.current = toPlan(e.clientX, e.clientY);
    if (u.tool === 'circuit' || u.tool === 'scale' || u.tool === 'wall' || u.tool === 'door' || u.tool === 'window' || u.tool === 'stair') setCursor(pointerAt.current);
    const d = dragRef.current;
    if (!d) return;
    if (d.type === 'shapemove') {
      const dx = e.clientX - d.sx;
      const dy = e.clientY - d.sy;
      if (!d.started) {
        if (Math.hypot(dx, dy) < CLICK_SLOP) return;
        d.started = true;
        useStore.getState().checkpoint();
      }
      const z = vpRef.current.z;
      edit((p) => {
        for (const s of d.start) {
          const q = p.shapes.find((x) => x.id === s.id);
          if (q) {
            q.x = Math.round(s.x + dx / z);
            q.y = Math.round(s.y + dy / z);
          }
        }
      }, false);
      return;
    }
    if (d.type === 'stairmove') {
      if (!d.started) {
        if (Math.hypot(e.clientX - d.sx, e.clientY - d.sy) < CLICK_SLOP) return;
        d.started = true;
        useStore.getState().checkpoint();
      }
      const z = vpRef.current.z;
      edit((p) => {
        const q = (p.stairs ?? []).find((x) => x.id === d.id);
        if (q) {
          q.x = Math.round(d.ox + (e.clientX - d.sx) / z);
          q.y = Math.round(d.oy + (e.clientY - d.sy) / z);
        }
      }, false);
      return;
    }
    if (d.type === 'objmove' || d.type === 'objturn') {
      if (!d.started) {
        if (Math.hypot(e.clientX - d.sx, e.clientY - d.sy) < CLICK_SLOP) return;
        d.started = true;
        useStore.getState().checkpoint();
      }
      const at = toPlan(e.clientX, e.clientY);
      const z = vpRef.current.z;
      const proj = useStore.getState().project;
      edit((p) => {
        const ob = p.objects?.find((x) => x.id === d.id);
        const def = ob && furnitureDef(proj, ob.def);
        if (!ob || !def) return;
        const r = resolveFurniture(def, ob.params);
        if (d.type === 'objturn') {
          // the handle is in front of the object: its direction from the centre is the way the front faces
          let deg = (Math.atan2(at.y - ob.y, at.x - ob.x) * 180) / Math.PI - 90;
          if (!e.altKey) deg = Math.round(deg / 15) * 15;
          ob.rot = ((deg % 360) + 360) % 360;
          delete ob.attach;
          return;
        }
        const target = { x: at.x + d.dx, y: at.y + d.dy };
        // flush against a wall it is dragged to (Alt: free)
        const sn = !e.altKey && def.mount !== 'ceiling' ? snapObjectToWall(p, r.depth, target, 14 / z + 6) : null;
        // kitchen pieces snap to the side of the one beside them (Alt: free)
        const pose = sn ?? { x: target.x, y: target.y, rot: ob.rot };
        const nb = !e.altKey ? snapObjectToNeighbour(proj, p, { id: ob.id, def, params: ob.params }, pose, 12 / z + 4) : null;
        if (nb) {
          Object.assign(ob, { x: nb.x, y: nb.y, rot: nb.rot });
          if (nb.attach) ob.attach = nb.attach;
          else delete ob.attach;
        } else if (sn) {
          Object.assign(ob, { x: sn.x, y: sn.y, rot: sn.rot, attach: { wall: sn.wall, side: sn.side } });
        } else {
          ob.x = Math.round(target.x * 100) / 100;
          ob.y = Math.round(target.y * 100) / 100;
          delete ob.attach;
        }
      }, false);
      return;
    }
    if (d.type === 'zonenode' || d.type === 'zoneport' || d.type === 'zonemove') {
      if (!d.started) {
        if (Math.hypot(e.clientX - d.sx, e.clientY - d.sy) < CLICK_SLOP) return;
        d.started = true;
        useStore.getState().checkpoint();
      }
      const at = toPlan(e.clientX, e.clientY);
      edit((p) => {
        if (d.type === 'zonenode') {
          const q = snapPoint(p, at, { tolerance: 8 / vpRef.current.z });
          moveZoneNode(p, d.id, d.index, q);
        } else if (d.type === 'zoneport') {
          const zn = p.zones?.find((x) => x.id === d.id);
          if (zn) moveZonePort(zn, d.which, at);
        } else {
          if (moveZone(p, d.id, at.x - d.last.x, at.y - d.last.y)) d.last = at;
        }
      }, false);
      return;
    }
    if (d.type === 'wallmove' || d.type === 'wallend' || d.type === 'openmove' || d.type === 'wallbulge') {
      if (!d.started) {
        if (Math.hypot(e.clientX - d.sx, e.clientY - d.sy) < CLICK_SLOP) return;
        d.started = true;
        useStore.getState().checkpoint();
      }
      const z = vpRef.current.z;
      const at = toPlan(e.clientX, e.clientY);
      edit((p) => {
        if (d.type === 'wallmove') moveWalls(p, d.ids, (e.clientX - d.sx) / z, (e.clientY - d.sy) / z, d.from);
        else if (d.type === 'wallend') {
          const q = snapPoint(p, at, { tolerance: 8 / z, ignore: [d.id] });
          moveWallEnd(p, d.id, d.end, q.x, q.y, !e.altKey);
        } else if (d.type === 'wallbulge') {
          const wl = p.walls?.find((q) => q.id === d.id);
          if (wl) {
            const b = bulgeThrough(wl, at);
            if (b) wl.bulge = Math.round(b * 1000) / 1000;
            else delete wl.bulge;
            for (const o of p.openings ?? []) clampOpening(p, o);
          }
        } else moveOpening(p, d.id, at, 60 / z);
      }, false);
      return;
    }
    if (d.type === 'shaperesize') {
      if (!d.started) {
        if (Math.hypot(e.clientX - d.sx, e.clientY - d.sy) < CLICK_SLOP) return;
        d.started = true;
        useStore.getState().checkpoint();
      }
      const pt = toPlan(e.clientX, e.clientY);
      edit((p) => {
        const q = p.shapes.find((x) => x.id === d.id);
        if (q) Object.assign(q, resizedShape(q.type, d.orig, d.handle, pt, vpRef.current.z));
      }, false);
      return;
    }
    if (d.type === 'marquee') {
      if (!d.moved && Math.hypot(e.clientX - d.sx, e.clientY - d.sy) < CLICK_SLOP) return;
      d.moved = true;
      setMarquee({ a: d.a, b: pointerAt.current });
      return;
    }
    if (d.type === 'pan') {
      const dx = e.clientX - d.sx;
      const dy = e.clientY - d.sy;
      if (!d.moved && Math.hypot(dx, dy) < CLICK_SLOP) return;
      d.moved = true;
      showLive({ z: vpRef.current.z, x: d.vx + dx, y: d.vy + dy });
    } else if (d.type === 'bend' || d.type === 'newbend') {
      const dx = e.clientX - d.sx;
      const dy = e.clientY - d.sy;
      if (!d.started) {
        if (Math.hypot(dx, dy) < CLICK_SLOP) return;
        d.started = true;
        useStore.getState().checkpoint();
      }
      const at = toPlan(e.clientX, e.clientY);
      if (d.type === 'newbend') {
        // pull a new bend out of the run between two anchors, then keep dragging it
        let made: BendRef | null = null;
        edit((p) => {
          const c = p.circuits.find((x) => x.id === d.cid);
          const route = c && circuitRoutes(p, c)[d.pi];
          if (c && route?.[d.ai] && route[d.ai + 1]) made = insertRouteBend(p, c.id, route[d.ai], route[d.ai + 1], at.x, at.y);
        }, false);
        dragRef.current = made ? { type: 'bend', cid: d.cid, ref: made, sx: e.clientX, sy: e.clientY, ox: at.x, oy: at.y, started: true } : null;
      } else {
        const z = vpRef.current.z;
        edit((p) => moveRouteBend(p, d.cid, d.ref, d.ox + dx / z, d.oy + dy / z), false);
      }
    } else {
      const dx = e.clientX - d.sx;
      const dy = e.clientY - d.sy;
      if (!d.started) {
        if (Math.hypot(dx, dy) < CLICK_SLOP) return;
        d.started = true;
        useStore.getState().checkpoint();
      }
      const z = vpRef.current.z;
      edit((p) => {
        // a device dragged close to a wall lands flush on its face (Alt: no snapping)
        const snapped = (x: number, y: number) => (d.kind === 'point' && !e.altKey ? snapToWalls(p, { x, y }, 12 / z) : null);
        if (d.group) {
          // the whole selection moves by the same amount; the one being dragged snaps and the others follow it
          const lead = d.group.find((g) => g.id === d.id) ?? d.group[0];
          let mx = dx / z;
          let my = dy / z;
          const sn = lead ? snapped(lead.x + mx, lead.y + my) : null;
          if (sn && lead) {
            mx = sn.x - lead.x;
            my = sn.y - lead.y;
          }
          for (const g of d.group) {
            const q = p.points.find((x) => x.id === g.id);
            if (q) {
              q.x = Math.round((g.x + mx) * 100) / 100;
              q.y = Math.round((g.y + my) * 100) / 100;
            }
          }
          return;
        }
        if (d.kind === 'marker') {
          // a panel hangs on the wall it is dragged to (Alt: free)
          const m = p.panels.find((q) => q.id === d.id);
          if (m) {
            const x = d.ox + dx / z;
            const y = d.oy + dy / z;
            const sn = e.altKey ? null : snapPanelToWall(p, { x, y }, 14 / z + 12);
            m.x = sn ? sn.x : Math.round(x);
            m.y = sn ? sn.y : Math.round(y);
            if (sn) m.rot = sn.rot || undefined;
          }
          return;
        }
        const target = d.kind === 'point' ? p.points.find((q) => q.id === d.id) : p.panels.find((q) => q.id === d.id);
        if (target) {
          const sn = snapped(d.ox + dx / z, d.oy + dy / z);
          target.x = sn ? Math.round(sn.x * 100) / 100 : Math.round(d.ox + dx / z);
          target.y = sn ? Math.round(sn.y * 100) / 100 : Math.round(d.oy + dy / z);
        }
      }, false);
    }
  };

  const onUp = (e: RPointerEvent<SVGSVGElement>) => {
    pointers.current.delete(e.pointerId);
    if (pointers.current.size < 2) pinch.current = null;
    const d = dragRef.current;
    const down = downAt.current;
    dragRef.current = null;
    downAt.current = null;
    // the pan or pinch ends: the view it came to is kept
    if (!pinch.current) commitLive();
    if (d?.type === 'move' && d.started && d.kind === 'point' && !d.group) {
      // an outlet dropped next to a frame joins it
      const at = planRef.current?.points.find((q) => q.id === d.id);
      const target = planRef.current && at && !groupOf(planRef.current, at.id) ? groupSlotNear(planRef.current, at, 14 / vpRef.current.z, at.id) : null;
      if (target) {
        edit((pl) => {
          joinGroup(pl, target.id, d.id);
        });
      }
    }
    if (d?.type === 'shapemove' || d?.type === 'wallmove' || d?.type === 'wallend' || d?.type === 'wallbulge' || d?.type === 'objmove' || d?.type === 'objturn' || d?.type === 'zonenode' || d?.type === 'zoneport' || d?.type === 'zonemove' || d?.type === 'openmove' || d?.type === 'stairmove') return;
    if (d?.type === 'shaperesize') {
      // a new shape that was only clicked gets the usual size; the others are turned the right way round
      edit((p) => {
        const q = p.shapes.find((x) => x.id === d.id);
        if (!q) return;
        if (d.fresh && Math.abs(q.w) < 8 && Math.abs(q.h) < 8) Object.assign(q, DEFAULT_SHAPE_SIZE[q.type]);
        normalizeFloorShape(q);
      }, false);
      return;
    }
    if (d?.type === 'marquee') {
      setMarquee(null);
      if (plan && d.moved) {
        const b = toPlan(e.clientX, e.clientY);
        const [x1, x2] = [Math.min(d.a.x, b.x), Math.max(d.a.x, b.x)];
        const [y1, y2] = [Math.min(d.a.y, b.y), Math.max(d.a.y, b.y)];
        const fl = useFloorUI.getState();
        const inside = plan.points.filter((p) => pointVisibility(fl, plan, p) !== 'hide' && p.x >= x1 && p.x <= x2 && p.y >= y1 && p.y <= y2).map((p) => p.id);
        const ids = Array.from(new Set([...(fl.selection.kind === 'point' ? selectedIds(fl.selection) : []), ...inside]));
        fl.select(ids.length ? { kind: 'point', id: ids[ids.length - 1], ids } : NONE);
      }
      return;
    }
    if (!plan || !down || !d || e.type === 'pointercancel') return;
    const wasClick = d.type === 'pan' ? !d.moved : !d.started;
    if (down.hit?.kind === 'n' || down.hit?.kind === 's') return; // a handle: moving it is not a click on the plan
    if (!wasClick || e.button === 1 || e.button === 2) return;
    click(toPlan(e.clientX, e.clientY), down.hit);
  };

  /** A tap or click (no drag) at a place on the plan, on an object or on empty space. */
  const click = (at: Vec, hit: ReturnType<typeof hitOf>) => {
    const p = planRef.current;
    if (!p) return;
    const u = uiRef.current;
    const err = (m: string | null) => m && notify(m, 'error');
    if (u.tool === 'select') {
      if (hit?.kind === 'c') u.select({ kind: 'circuit', id: hit.id });
      else if (hit?.kind === 'p') u.select({ kind: 'point', id: hit.id, ids: [hit.id] });
      else if (hit?.kind === 'm') u.select({ kind: 'marker', id: hit.id });
      else if (hit?.kind === 'st') u.select({ kind: 'stair', id: hit.id, ids: [hit.id] });
      else if (hit?.kind === 'sg') u.select({ kind: 'suggestion', id: hit.id, ids: [hit.id] });
      else if (hit?.kind === 'ob') u.select({ kind: 'object', id: hit.id, ids: [hit.id] });
      else if (hit?.kind === 'hv') u.select({ kind: 'hvac', id: hit.id });
      else if (hit?.kind === 'z') u.select({ kind: 'zone', id: hit.id, ids: [hit.id] });
      else u.select(NONE);
    } else if (u.tool === 'object') {
      const def = furnitureDef(useStore.getState().project, u.objectDef);
      if (!def) return;
      let id = '';
      edit((pl) => {
        const r = resolveFurniture(def);
        const sn = def.mount !== 'ceiling' ? snapObjectToWall(pl, r.depth, at, 20 / vpRef.current.z + 6) : null;
        const ob = addObject(pl, def, sn?.x ?? at.x, sn?.y ?? at.y);
        if (sn) Object.assign(ob, { rot: sn.rot, attach: { wall: sn.wall, side: sn.side } });
        // a kitchen piece snaps to the side of the one beside it
        const nb = snapObjectToNeighbour(useStore.getState().project, pl, { id: ob.id, def }, { x: ob.x, y: ob.y, rot: ob.rot }, 12 / vpRef.current.z + 4);
        if (nb) {
          Object.assign(ob, { x: nb.x, y: nb.y, rot: nb.rot });
          if (nb.attach) ob.attach = nb.attach;
          else delete ob.attach;
        }
        id = ob.id;
      });
      u.select({ kind: 'object', id, ids: [id] });
    } else if (u.tool === 'zone') {
      const z = vpRef.current.z;
      const d = u.zoneDraft;
      const q = snapPoint(p, at, { tolerance: 10 / z, from: d[d.length - 1] });
      if (d.length >= 3 && Math.hypot(q.x - d[0].x, q.y - d[0].y) < 10 / z) return finishZone();
      u.setZoneDraft([...d, q]);
    } else if (u.tool === 'stair') {
      let id = '';
      const kind = u.stairKind;
      edit((pl) => {
        id = addStair(pl, kind, { x: Math.round(at.x), y: Math.round(at.y) }).id;
      });
      u.select({ kind: 'stair', id, ids: [id] });
      u.setTool('select');
    } else if (u.tool === 'wall') {
      const z = vpRef.current.z;
      const q = snapPoint(p, at, { tolerance: 10 / z, from: u.wallDraft ?? undefined });
      if (!u.wallDraft) return u.setWallDraft(q);
      if (Math.hypot(q.x - u.wallDraft.x, q.y - u.wallDraft.y) < 3) return u.setWallDraft(null); // clicking the last point again ends the run
      let id = '';
      const from = u.wallDraft;
      edit((pl) => {
        id = addWall(pl, from.x, from.y, q.x, q.y, u.activeLayer[pl.id]).id;
      });
      u.select({ kind: 'wall', id, ids: [id] });
      u.setWallDraft(q);
    } else if (u.tool === 'door' || u.tool === 'window') {
      const z = vpRef.current.z;
      const preset = OPENING_PRESETS.find((x) => x.id === u.openingPreset) ?? OPENING_PRESETS.find((x) => x.kind === u.tool)!;
      let id = '';
      edit((pl) => {
        id = addOpening(pl, preset.kind, at, Math.max(14 / z, mmToPx(pl, 250)), { widthMm: preset.widthMm, heightMm: preset.heightMm, sillMm: preset.sillMm, ...(preset.swing ? { swing: preset.swing } : {}) })?.id ?? '';
      });
      if (id) u.select({ kind: 'opening', id, ids: [id] });
      else notify(openingsOf(p).length || wallsOf(p).length ? 'There is no room for it there: click on a wall where nothing else is.' : 'Draw a wall first, then click on it.', 'error');
    } else if (u.tool === 'point') {
      if (hit?.kind === 'p') return u.select({ kind: 'point', id: hit.id });
      let id = '';
      edit((pl) => {
        const sn = snapToWalls(pl, at, 12 / vpRef.current.z);
        id = addFloorPoint(pl, u.kind, sn ? sn.x : at.x, sn ? sn.y : at.y, u.placeCount, u.activeLayer[pl.id]).id;
      });
      u.select({ kind: 'point', id });
    } else if (u.tool === 'panel') {
      if (!u.panelToPlace) return;
      let id = '';
      edit((pl) => {
        const sn = snapPanelToWall(pl, at, 14 / vpRef.current.z + 12);
        const m = placeFloorPanel(pl, u.panelToPlace!, sn?.x ?? at.x, sn?.y ?? at.y);
        if (sn) m.rot = sn.rot || undefined;
        id = m.id;
      });
      u.select({ kind: 'marker', id });
      u.setPanelToPlace(null);
    } else if (u.tool === 'circuit') {
      if (hit?.kind === 'p') {
        const drawingNow = u.circuitId ? p.circuits.find((x) => x.id === u.circuitId) : undefined;
        const target = p.points.find((q) => q.id === hit.id);
        if (drawingNow?.medium === 'audio' && target?.kind === 'speaker' && circuitPoints(p, drawingNow).length > 0 && !circuitPoints(p, drawingNow).some((q) => q.id === target.id)) {
          // a speaker cable has a speaker device at each end: the second one clicked is the far end
          let msg: string | null = null;
          edit((pl) => {
            msg = attachHub(pl, drawingNow.id, hit.id);
          });
          err(msg);
          if (!msg) u.setCircuit(null);
          return;
        }
        if (u.circuitId) {
          let msg: string | null = null;
          edit((pl) => {
            msg = addPointToCircuit(pl, u.circuitId!, hit.id);
          });
          err(msg);
          if (!msg) u.setLastPoint(hit.id);
          return;
        }
        // an outlet that already has a circuit continues that one; otherwise start a new circuit
        const comboPoint = p.points.find((q) => q.id === hit.id);
        const wanted = comboPoint?.kind === 'combo' ? u.comboMedium : undefined;
        const have = circuitOf(p, hit.id, wanted);
        if (have) {
          u.select({ kind: 'circuit', id: have.id });
          u.setCircuit(have.id);
          u.setLastPoint(hit.id); // the panel cable will connect at the outlet you clicked
          return;
        }
        let id = '';
        let msg: string | null = null;
        edit((pl) => {
          const r = startFloorCircuit(pl, hit.id, true, wanted);
          if (typeof r === 'string') msg = r;
          else id = r.id;
        });
        err(msg);
        if (id) {
          u.setCircuit(id);
          u.setLastPoint(hit.id);
          u.select({ kind: 'circuit', id });
        }
      } else if (hit?.kind === 'm') {
        if (u.circuitId) {
          // a chain is connected to the panel at the outlet clicked last, not necessarily at the end of the chain
          edit((pl) => attachPanel(pl, u.circuitId!, hit.id, u.lastPoint ?? undefined));
          u.setCircuit(null);
        } else u.select({ kind: 'marker', id: hit.id });
      } else if (hit?.kind === 'c') {
        u.select({ kind: 'circuit', id: hit.id });
      } else if (u.circuitId) {
        const c = p.circuits.find((x) => x.id === u.circuitId);
        if (c && c.routed !== false && circuitTopology(c) === 'chain' && !c.feed) edit((pl) => addBendToCircuit(pl, u.circuitId!, at.x, at.y));
        else notify('Click the outlets to add them, then the panel. Network, coax, fibre and telephone outlets each get their own cable to the panel.');
      } else u.select(NONE);
    } else if (u.tool === 'scale') {
      const dr = u.scaleDraft;
      if (!dr) u.setScaleDraft({ a: at });
      else if (!dr.b) u.setScaleDraft({ a: dr.a, b: at });
      else u.setScaleDraft({ a: at });
    }
  };

  // ---- drawing
  if (!plan) {
    return (
      <div className="floor-empty">
        <Icon name="floor" size={48} />
        <h2>No floor plan yet</h2>
        <p>Add a floor plan, load a picture of it, then mark every socket, light, network, TV and fibre outlet and wire them in groups to your panels.</p>
        <button
          className="primary"
          onClick={() => {
            let id = '';
            useStore.getState().mutate((d) => {
              const p = createFloorPlan(d.panels[0]?.floor || 'Ground floor');
              d.floorPlans.push(p);
              id = p.id;
            });
            useFloorUI.getState().setPlan(id);
          }}
        >
          <Icon name="plus" size={18} /> Add a floor plan
        </button>
      </div>
    );
  }

  const { w, h } = planSize(plan);
  const k = 1 / vp.z;
  const r = (size.w < 600 ? 10 : 13) * k;
  // names and labels only when there is room for them (or for the selected object)
  const showLabels = vp.z >= 0.45;
  // things of later stages: faint and untouchable
  const gOf = (made: number) => (isGhost(project, made) ? { opacity: GHOST_OPACITY, pointerEvents: 'none' as const, 'data-ghost': '1' } : {});
  seeThroughHits = new Set(
    flatWalls(plan).flatMap((w) => {
      const faded = objVisibility(ui, plan.id, 'walls') === 'fade' || layerVisibility(ui, plan.id, resolveLayer(plan, w.layer).id) === 'fade';
      return faded ? [`w:${w.id}`, ...flatOpenings(plan).filter((o) => o.wallId === w.id).map((o) => `o:${o.id}`)] : [];
    }),
  );
  ghostHits = new Set([
    ...(isGhost(project, THING_STAGE.object) ? (plan.objects ?? []).flatMap((o) => [`ob:${o.id}`, `or:${o.id}`]) : []),
    ...(plan.suggestions ?? []).filter((q) => isGhost(project, suggestionStage(q))).map((q) => `sg:${q.id}`),
    ...(isGhost(project, THING_STAGE.point) ? [...plan.points.map((q) => `p:${q.id}`), ...plan.panels.map((m) => `m:${m.id}`)] : []),
    ...plan.circuits.filter((c) => isGhost(project, linkStage(c))).map((c) => `c:${c.id}`),
  ]);
  const sel = ui.selection;
  const selSet = new Set(sel.kind === 'point' ? selectedIds(sel) : []);
  const selShapes = new Set(sel.kind === 'shape' ? selectedIds(sel) : []);
  const shownShapes = plan.shapes.filter((s) => shapeVisibility(ui, plan, s) !== 'hide').sort((a, b) => layerIndex(plan, shapeLayer(plan, a)) - layerIndex(plan, shapeLayer(plan, b)));
  const picture = imageVisibility(ui, plan);
  // layers: hidden ones are not drawn (and cannot be clicked), faded ones are drawn light; the stack is drawn bottom to top
  const shownCircuits = plan.circuits.filter((c) => circuitVisibility(ui, plan, c) !== 'hide').sort((a, b) => layerIndex(plan, circuitLayer(plan, a)) - layerIndex(plan, circuitLayer(plan, b)) || Number(sel.kind === 'circuit' && sel.id === a.id) - Number(sel.kind === 'circuit' && sel.id === b.id)); // the selected cable is drawn last (on top of the other cables)
  const shownPoints = plan.points.filter((p) => pointVisibility(ui, plan, p) !== 'hide').sort((a, b) => layerIndex(plan, pointLayer(plan, a)) - layerIndex(plan, pointLayer(plan, b)));
  const drawing = plan.circuits.find((c) => c.id === ui.circuitId);
  const lastNode = (c: FloorCircuit): Vec | null => {
    for (let i = c.nodes.length - 1; i >= 0; i--) {
      const n = c.nodes[i];
      if ('point' in n) {
        const p = plan.points.find((x) => x.id === n.point);
        if (p) return { x: p.x, y: p.y };
      } else return { x: n.x, y: n.y };
    }
    return null;
  };
  // the door or window the tool would place, shown on the wall under the pointer
  let ghostOpening: FloorOpening | null = null;
  if ((ui.tool === 'door' || ui.tool === 'window') && cursor) {
    const hit = nearestWall(plan, cursor, Math.max(14 / vp.z, mmToPx(plan, 250)));
    const preset = OPENING_PRESETS.find((x) => x.id === ui.openingPreset) ?? OPENING_PRESETS.find((x) => x.kind === ui.tool)!;
    if (hit) ghostOpening = { id: 'ghost', wallId: hit.wall.id, kind: preset.kind, t: hit.t, widthMm: preset.widthMm, heightMm: preset.heightMm, sillMm: preset.sillMm, swing: preset.swing };
  }
  const cursorClass = ui.tool === 'pan' ? 'pan' : ui.tool === 'select' ? '' : 'cross';

  return (
    <div className={`floor-wrap ${cursorClass}`} ref={wrapRef}>
      <svg
        ref={svgRef}
        className="floor-canvas"
        role="img"
        aria-label={`Floor plan ${plan.name}`}
        onPointerDown={onDown}
        onPointerMove={onMove}
        onPointerUp={onUp}
        onPointerCancel={onUp}
        onPointerLeave={() => {
          pointerAt.current = null;
        }}
        onContextMenu={(e) => e.preventDefault()}
        onDoubleClick={(e) => {
          const h = lastDownHit.current ?? hitOf(e.target, e);
          if (h?.kind === 'n') {
            // double-click a bend of the selected cable to remove it
            const [cid, pi, ai] = h.id.split(':');
            const c = plan.circuits.find((x) => x.id === cid);
            const a = c && circuitRoutes(plan, c)[Number(pi)]?.[Number(ai)];
            if (a) edit((p) => removeRouteBend(p, cid, { list: a.list, key: a.key, index: a.index }));
          } else if (h?.kind === 'zn') {
            // double-click a corner of a zone to remove it (a zone keeps at least three corners and may not cross itself or another zone)
            const [zid, idx] = h.id.split(':');
            let removed = true;
            edit((p) => void (removed = removeZoneNode(p, zid, Number(idx))));
            if (!removed) useStore.getState().notify('That corner cannot be removed: a zone needs three corners and may not cross another zone.', 'error');
          } else if (uiRef.current.circuitId) useFloorUI.getState().setCircuit(null);
        }}
      >
        <defs>
          <pattern id="floor-grid" width="40" height="40" patternUnits="userSpaceOnUse">
            <path d="M40 0H0V40" fill="none" stroke="#c9d1d9" strokeWidth={1} />
          </pattern>
        </defs>
        <g ref={gRef} transform={`translate(${vp.x} ${vp.y}) scale(${vp.z})`}>
          <rect x={0} y={0} width={w} height={h} fill="#ffffff" stroke="#9aa4af" strokeWidth={k} />
          {plan.image && picture !== 'hide' ? <image href={plan.image.data} x={0} y={0} width={w} height={h} preserveAspectRatio="none" opacity={picture === 'fade' ? 0.28 : undefined} /> : <rect x={0} y={0} width={w} height={h} fill="url(#floor-grid)" />}

          {/* shapes: walls, rooms and notes, below the cables */}
          {shownShapes.map((s) => (
            <ShapeView key={s.id} s={s} k={k} selected={selShapes.has(s.id)} faded={shapeVisibility(ui, plan, s) === 'fade'} />
          ))}

          {/* heating zones and no-go areas, on the floor under everything else */}
          {objVisibility(ui, plan.id, 'zones') !== 'hide' && (
            <ZonesLayer plan={plan} project={project} k={k} selected={sel.kind === 'zone' ? sel.id : null} handles={ui.tool === 'select'} faded={objVisibility(ui, plan.id, 'zones') === 'fade'} />
          )}
          {ui.tool === 'zone' && ui.zoneDraft.length > 0 && (() => {
            const info = zoneKind(ui.zoneKind);
            const d = ui.zoneDraft;
            const q = cursor ? snapPoint(plan, cursor, { tolerance: 10 / vp.z, from: d[d.length - 1] }) : null;
            const overFirst = !!q && d.length >= 3 && Math.hypot(q.x - d[0].x, q.y - d[0].y) < 10 / vp.z;
            const pts = q && !overFirst ? [...d, q] : d;
            // the corners so far: the first one is the big ring, which closes the zone once there are three
            return (
              <g pointerEvents="none">
                {pts.length >= 3 && <polygon points={pts.map((p) => `${p.x},${p.y}`).join(' ')} fill={info.color} fillOpacity={0.12} stroke="none" />}
                {pts.length >= 2 && <polyline points={(overFirst ? [...d, d[0]] : pts).map((p) => `${p.x},${p.y}`).join(' ')} fill="none" stroke={info.color} strokeWidth={2 * k} strokeLinejoin="round" strokeDasharray={q && !overFirst ? undefined : undefined} />}
                {q && !overFirst && d.length >= 1 && <line x1={d[d.length - 1].x} y1={d[d.length - 1].y} x2={q.x} y2={q.y} stroke={info.color} strokeWidth={2 * k} strokeDasharray={`${6 * k} ${4 * k}`} />}
                {d.map((p, i) =>
                  i === 0 ? (
                    <circle key={i} cx={p.x} cy={p.y} r={(overFirst ? 9 : 7) * k} fill={overFirst ? info.color : '#ffffff'} stroke={info.color} strokeWidth={2.4 * k} />
                  ) : (
                    <circle key={i} cx={p.x} cy={p.y} r={4.5 * k} fill={info.color} stroke="#ffffff" strokeWidth={1.4 * k} />
                  ),
                )}
              </g>
            );
          })()}

          {/* furniture and appliances */}
          {objVisibility(ui, plan.id, 'objects') !== 'hide' && (
            <g {...gOf(THING_STAGE.object)}><ObjectsLayer plan={plan} project={project} k={k} selected={sel.kind === 'object' ? sel.id : null} faded={objVisibility(ui, plan.id, 'objects') === 'fade'} handles={ui.tool === 'select'} hidden={(id) => objVisibility(ui, plan.id, `obj:${id}`) === 'hide'} /></g>
          )}

          {/* walls with their doors and windows */}
          {objVisibility(ui, plan.id, 'walls') !== 'hide' && (
            <WallsLayer
              plan={plan}
              k={k}
              selectedWalls={new Set(sel.kind === 'wall' ? selectedIds(sel) : [])}
              selectedOpening={sel.kind === 'opening' ? sel.id : null}
              faded={objVisibility(ui, plan.id, 'walls') === 'fade'}
              showHandles={ui.tool === 'select'}
              ghost={ghostOpening}
            />
          )}
          {/* stairs, and the openings of the stairs of the floor below */}
          <StairsLayer plan={plan} plans={project.floorPlans} k={k} selected={sel.kind === 'stair' ? sel.id : null} />
          {/* dimensions from devices to walls */}
          {(plan.dimensions ?? []).map((d) => {
            const l = dimensionLine(plan, d);
            if (!l) return null;
            const mid = { x: (l.a.x + l.b.x) / 2, y: (l.a.y + l.b.y) / 2 };
            const len = Math.hypot(l.b.x - l.a.x, l.b.y - l.a.y) || 1;
            const nx = -(l.b.y - l.a.y) / len;
            const ny = (l.b.x - l.a.x) / len;
            const t = 4 / k; // end ticks
            return (
              <g key={d.id} pointerEvents="none" stroke="#7c3aed" strokeWidth={1.2 / k} fill="none">
                <line x1={l.a.x} y1={l.a.y} x2={l.b.x} y2={l.b.y} strokeDasharray={`${3 / k} ${2 / k}`} />
                <line x1={l.b.x - nx * t} y1={l.b.y - ny * t} x2={l.b.x + nx * t} y2={l.b.y + ny * t} />
                <text x={mid.x + nx * 6 / k} y={mid.y + ny * 6 / k} fontSize={10 / k} fill="#7c3aed" stroke="none" textAnchor="middle">
                  {d.mm} mm
                </text>
              </g>
            );
          })}
          {ui.tool === 'wall' && ui.wallDraft && cursor && (() => {
            const q = snapPoint(plan, cursor, { tolerance: 10 / vp.z, from: ui.wallDraft });
            return (
              <g pointerEvents="none">
                <line x1={ui.wallDraft.x} y1={ui.wallDraft.y} x2={q.x} y2={q.y} stroke="#1d4ed8" strokeWidth={Math.max(mmToPx(plan, plan.wallDefaults?.thicknessMm ?? 150), 2 * k)} strokeOpacity={0.45} />
                <circle cx={ui.wallDraft.x} cy={ui.wallDraft.y} r={4 * k} fill="#1d4ed8" />
                <text x={(ui.wallDraft.x + q.x) / 2} y={(ui.wallDraft.y + q.y) / 2 - 8 * k} fontSize={12 * k} textAnchor="middle" fill="#1d4ed8" stroke="#ffffff" strokeWidth={3 * k} paintOrder="stroke" fontFamily="Helvetica, Arial, sans-serif">
                  {(Math.hypot(q.x - ui.wallDraft.x, q.y - ui.wallDraft.y) / (plan.pxPerM > 0 ? plan.pxPerM : 50)).toFixed(2)} m
                </text>
              </g>
            );
          })()}

          {/* cables: black outline; cables of different chains side by side, and a hop where one crosses another */}
          {(() => {
            const items = shownCircuits.flatMap((c) => circuitPaths(plan, c).map((pts, i) => ({ c, i, line: { group: `${c.id}:${i}`, pts } })));
            // cables are drawn as they are routed, seen from above: no lanes, no hops
            const laid = items.map((x) => ({ pts: x.line.pts, hops: [] }));
            // the pipes of the plan keep their own hops over each other, and are drawn faintly
            const pipeLaid = plan.plumbing?.pipes.length ? layoutPipes(plan) : null;
            const laidOf = (c: FloorCircuit) => items.flatMap((x, n) => (x.c.id === c.id ? [{ i: x.i, laid: laid[n] }] : []));
            const body = shownCircuits.map((c) => {
              const info = mediumInfo(c.medium);
              const selected = sel.kind === 'circuit' && sel.id === c.id;
              const paths = laidOf(c);
              const m = circuitMetres(plan, c);
              // the name sits on the middle of the longest straight run of the first cable
              let mid: Vec | null = null;
              let best = 0;
              const first = paths[0]?.laid.pts ?? [];
              for (let i = 1; i < first.length; i++) {
                const len = Math.abs(first[i].x - first[i - 1].x) + Math.abs(first[i].y - first[i - 1].y);
                if (len > best) {
                  best = len;
                  mid = { x: (first[i].x + first[i - 1].x) / 2, y: (first[i].y + first[i - 1].y) / 2 };
                }
              }
              const dash = c.routed === false ? `${4 * k} ${5 * k}` : c.panel || c.hub ? undefined : `${8 * k} ${5 * k}`; // linked only: dashed, until the router runs
              return (
                <g key={c.id} {...{ 'data-hit': `c:${c.id}` }} opacity={isGhost(project, linkStage(c)) ? GHOST_OPACITY : circuitVisibility(ui, plan, c) === 'fade' && !selected ? 0.22 : undefined} pointerEvents={isGhost(project, linkStage(c)) ? 'none' : undefined} data-ghost={isGhost(project, linkStage(c)) ? '1' : undefined}>
                  {paths.map(({ laid: l }, i) => {
                    const d = hopPaths(l).base;
                    const whole = l.pts.map((q) => `${q.x},${q.y}`).join(' ');
                    return (
                      <g key={i}>
                        {selected && <polyline points={whole} fill="none" stroke="#1d4ed8" strokeOpacity={0.35} strokeWidth={10 * k} strokeLinejoin="round" strokeLinecap="round" />}
                        <path d={d} fill="none" stroke="#000000" strokeWidth={5.2 * k} strokeLinejoin="round" strokeLinecap="round" strokeDasharray={dash} />
                        <path d={d} fill="none" stroke={c.color || info.color} strokeWidth={3 * k} strokeLinejoin="round" strokeLinecap="round" strokeDasharray={dash} />
                        <polyline points={whole} fill="none" stroke="transparent" strokeWidth={14 * k} pointerEvents="stroke" />
                      </g>
                    );
                  })}
                  {mid && (vp.z >= 0.9 || selected) && (
                    <text x={mid.x} y={mid.y - 6 * k} fontSize={11 * k} textAnchor="middle" fill={c.color || info.color} stroke="#ffffff" strokeWidth={3 * k} paintOrder="stroke" fontWeight="bold" fontFamily="Helvetica, Arial, sans-serif" pointerEvents="none">
                      {c.name}
                      {m !== null ? ` · ${m.toFixed(1)} m` : ''}
                    </text>
                  )}
                </g>
              );
            });
            // the arches go over everything, so each hops over the cable it crosses
            const arches = shownCircuits.map((c) => {
              const info = mediumInfo(c.medium);
              const selected = sel.kind === 'circuit' && sel.id === c.id;
              const list = laidOf(c).flatMap(({ laid: l }) => hopPaths(l).arches);
              if (!list.length) return null;
              return (
                <g key={`h${c.id}`} {...{ 'data-hit': `c:${c.id}` }} opacity={isGhost(project, linkStage(c)) ? GHOST_OPACITY : circuitVisibility(ui, plan, c) === 'fade' && !selected ? 0.22 : undefined} pointerEvents={isGhost(project, linkStage(c)) ? 'none' : undefined} data-ghost={isGhost(project, linkStage(c)) ? '1' : undefined}>
                  {list.map((d, i) => (
                    <g key={i}>
                      <path d={d} fill="none" stroke="#000000" strokeWidth={5.2 * k} strokeLinecap="round" />
                      <path d={d} fill="none" stroke={c.color || info.color} strokeWidth={3 * k} strokeLinecap="round" />
                    </g>
                  ))}
                </g>
              );
            });
            const pipesFaint = pipeLaid
              ? plan.plumbing!.pipes.map((p) => {
                  const l = pipeLaid.get(p.id);
                  if (!l) return null;
                  const info = serviceInfo(p.service);
                  return (
                    <g key={`pp${p.id}`} pointerEvents="none" opacity={isGhost(project, linkStage(p)) ? GHOST_OPACITY * 0.6 : 0.35}>
                      <path d={hopPaths(l, 6).base} fill="none" stroke={info.color} strokeWidth={Math.max(2, Math.min(6, p.dn / 12)) * k * 1.2} strokeDasharray={p.service === 'waste' ? `${8 * k} ${3 * k}` : undefined} strokeLinejoin="round" />
                      {hopPaths(l, 6).arches.map((d, i) => (
                        <path key={i} d={d} fill="none" stroke={info.color} strokeWidth={Math.max(2, Math.min(6, p.dn / 12)) * k * 1.2} />
                      ))}
                    </g>
                  );
                })
              : null;
            return (
              <>
                {pipesFaint}
                {body}
                {arches}
              </>
            );
          })()}

          {/* the circuit being drawn */}
          {drawing && cursor && lastNode(drawing) && circuitTopology(drawing) === 'chain' && <line x1={lastNode(drawing)!.x} y1={lastNode(drawing)!.y} x2={cursor.x} y2={cursor.y} stroke="#1d4ed8" strokeWidth={2 * k} strokeDasharray={`${6 * k} ${4 * k}`} pointerEvents="none" />}

          {/* scale measuring line */}
          {ui.scaleDraft && (
            <g pointerEvents="none">
              <line x1={ui.scaleDraft.a.x} y1={ui.scaleDraft.a.y} x2={(ui.scaleDraft.b ?? cursor ?? ui.scaleDraft.a).x} y2={(ui.scaleDraft.b ?? cursor ?? ui.scaleDraft.a).y} stroke="#dc2626" strokeWidth={2.5 * k} />
              {[ui.scaleDraft.a, ui.scaleDraft.b].filter((q): q is Vec => !!q).map((q, i) => (
                <circle key={i} cx={q.x} cy={q.y} r={5 * k} fill="#dc2626" />
              ))}
            </g>
          )}

          {/* frames: the plate round outlets that are built in together */}
          {(plan.groups ?? []).map((g) => {
            const pts = g.members.map((m) => plan.points.find((q) => q.id === m)).filter((q): q is FloorPoint => !!q);
            if (pts.length < 2) return null;
            const pad = r * 1.25;
            const x0 = Math.min(...pts.map((q) => q.x)) - pad;
            const x1 = Math.max(...pts.map((q) => q.x)) + pad;
            const y0 = Math.min(...pts.map((q) => q.y)) - pad;
            const y1 = Math.max(...pts.map((q) => q.y)) + pad;
            return (
              <g key={`g${g.id}`} pointerEvents="none">
                <rect x={x0} y={y0} width={x1 - x0} height={y1 - y0} rx={r * 0.5} fill="#ffffff" fillOpacity={0.7} stroke="#6b7280" strokeWidth={1.4 * k} />
                {g.layout !== 'h' && (
                  <text x={(x0 + x1) / 2} y={y0 - 3 * k} fontSize={r * 0.7} textAnchor="middle" fill="#6b7280" fontFamily="Helvetica, Arial, sans-serif">
                    {g.layout === 'v' ? `▮ ×${pts.length} stacked` : `▦ ${groupCols(g)} × ${Math.ceil(pts.length / groupCols(g))}`}
                  </text>
                )}
              </g>
            );
          })}

          {/* outlets */}
          {shownPoints.map((p) => (
            <g key={p.id} transform={`translate(${p.x} ${p.y})`} opacity={isGhost(project, THING_STAGE.point) ? GHOST_OPACITY : pointVisibility(ui, plan, p) === 'fade' && !selSet.has(p.id) ? 0.28 : undefined} pointerEvents={isGhost(project, THING_STAGE.point) ? 'none' : undefined} data-ghost={isGhost(project, THING_STAGE.point) ? '1' : undefined} {...{ 'data-hit': `p:${p.id}` }} style={{ cursor: ui.tool === 'select' ? 'move' : undefined }}>
              <rect x={-symbolBounds(pointCount(p), r).halfW} y={-symbolBounds(pointCount(p), r).halfH} width={2 * symbolBounds(pointCount(p), r).halfW} height={2 * symbolBounds(pointCount(p), r).halfH} fill="transparent" />
              <Symbol point={p} r={r} selected={selSet.has(p.id)} drawing={!!drawing && drawing.nodes.some((n) => 'point' in n && n.point === p.id)} />
              {(showLabels || selSet.has(p.id)) && (
                <text y={symbolBounds(pointCount(p), r).halfH + r * 0.95} fontSize={r * 0.82} textAnchor="middle" fill="#111827" stroke="#ffffff" strokeWidth={r * 0.3} paintOrder="stroke" fontFamily="Helvetica, Arial, sans-serif" pointerEvents="none">
                  {p.label}
                  {pointCount(p) > 1 ? ` ×${pointCount(p)}` : ''}
                  {p.kind === 'combo' ? ` ${comboText(p)}` : ''}
                  {pointPhases(p) > 1 ? ` ${pointPhases(p)}ph` : ''}
                </text>
              )}
            </g>
          ))}

          {/* suggested devices: outlines on the walls */}
          {/* the connections of the heating and ventilation equipment that were accepted (the pipes and ducts leave from them) */}
          {plan.plumbing && (
            <g>
              {plan.plumbing.fixtures.filter((f) => f.kind === 'valve' && f.service && (f.service === 'heat' || isAir(f.service))).map((f) => (
                <g key={`hv${f.id}`} data-hit={`hv:${f.id}`} style={{ cursor: ui.tool === 'select' ? 'pointer' : undefined }}>
                  <circle cx={f.x} cy={f.y} r={11 / vp.z} fill="transparent" />
                  <circle cx={f.x} cy={f.y} r={(sel.kind === 'hvac' && sel.id === f.id ? 9 : 7) / vp.z} fill={serviceInfo(f.service!).color} stroke={sel.kind === 'hvac' && sel.id === f.id ? '#1d4ed8' : '#ffffff'} strokeWidth={(sel.kind === 'hvac' && sel.id === f.id ? 2.5 : 1.5) / vp.z} opacity={0.95} />
                  <title>{`${f.label} (${serviceInfo(f.service!).label})`}</title>
                </g>
              ))}
            </g>
          )}
          {objVisibility(ui, plan.id, 'suggestions') !== 'hide' && <g><SuggestionsLayer plan={project.stage ? { ...plan, suggestions: (plan.suggestions ?? []).filter((q) => !isGhost(project, suggestionStage(q))) } : plan} k={k} selected={sel.kind === 'suggestion' ? sel.id : null} labels={vp.z >= 0.9} /></g>}

          {/* the handles of the selected shape: corners of a rectangle or ellipse, ends of a line */}
          {sel.kind === 'shape' && selShapes.size === 1 && ui.tool === 'select' &&
            (() => {
              const s = plan.shapes.find((x) => x.id === sel.id);
              if (!s || s.type === 'text' || shapeVisibility(ui, plan, s) === 'hide') return null;
              const spots: [string, number, number][] =
                s.type === 'line'
                  ? [['a', s.x, s.y], ['b', s.x + s.w, s.y + s.h]]
                  : [['nw', s.x, s.y], ['ne', s.x + s.w, s.y], ['sw', s.x, s.y + s.h], ['se', s.x + s.w, s.y + s.h]];
              return (
                <g>
                  {spots.map(([hd, hx, hy]) => (
                    <rect key={hd} x={hx - 5 * k} y={hy - 5 * k} width={10 * k} height={10 * k} rx={2 * k} fill="#ffffff" stroke="#1d4ed8" strokeWidth={1.8 * k} style={{ cursor: hd === 'nw' || hd === 'se' ? 'nwse-resize' : hd === 'ne' || hd === 'sw' ? 'nesw-resize' : 'move' }} {...{ 'data-hit': `shh:${s.id}:${hd}` }} />
                  ))}
                </g>
              );
            })()}

          {/* the selected cable: handles on its bends, and a grab point on every run to pull a new bend out of */}
          {sel.kind === 'circuit' && (ui.tool === 'select' || ui.tool === 'circuit') &&
            (() => {
              const c = plan.circuits.find((x) => x.id === sel.id);
              if (!c || circuitVisibility(ui, plan, c) === 'hide') return null;
              return (
                <g>
                  {circuitRoutes(plan, c).map((route, pi) =>
                    route.map((a, ai) => {
                      const next = route[ai + 1];
                      const seg = next ? orthogonal([a, next]) : null;
                      const grab = seg ? (seg.length === 3 ? seg[1] : { x: (a.x + next!.x) / 2, y: (a.y + next!.y) / 2 }) : null;
                      return (
                        <g key={`${pi}-${ai}`}>
                          {a.kind === 'bend' && (
                            <circle cx={a.x} cy={a.y} r={6.5 * k} fill="#ffffff" stroke="#1d4ed8" strokeWidth={2 * k} style={{ cursor: 'move' }} {...{ 'data-hit': `n:${c.id}:${pi}:${ai}` }} />
                          )}
                          {grab && c.routed !== false && (
                            <g transform={`translate(${grab.x} ${grab.y})`} style={{ cursor: 'copy' }} {...{ 'data-hit': `s:${c.id}:${pi}:${ai}` }}>
                              <circle r={7 * k} fill="#ffffff" fillOpacity={0.85} stroke="#1d4ed8" strokeWidth={1.4 * k} strokeDasharray={`${2.5 * k} ${2 * k}`} />
                              <path d={`M${-3.4 * k} 0H${3.4 * k}M0 ${-3.4 * k}V${3.4 * k}`} stroke="#1d4ed8" strokeWidth={1.6 * k} strokeLinecap="round" />
                            </g>
                          )}
                        </g>
                      );
                    }),
                  )}
                </g>
              );
            })()}

          {marquee && (
            <rect x={Math.min(marquee.a.x, marquee.b.x)} y={Math.min(marquee.a.y, marquee.b.y)} width={Math.abs(marquee.b.x - marquee.a.x)} height={Math.abs(marquee.b.y - marquee.a.y)} fill="#1d4ed8" fillOpacity={0.1} stroke="#1d4ed8" strokeWidth={1.4 * k} strokeDasharray={`${5 * k} ${3 * k}`} pointerEvents="none" />
          )}

          {/* panels */}
          {plan.panels.filter((m) => markerVisibility(ui, plan, m) !== 'hide').map((m) => (
            <g key={m.id} transform={`translate(${m.x} ${m.y})`} opacity={isGhost(project, THING_STAGE.marker) ? GHOST_OPACITY : markerVisibility(ui, plan, m) === 'fade' && !(sel.kind === 'marker' && sel.id === m.id) ? 0.3 : undefined} pointerEvents={isGhost(project, THING_STAGE.marker) ? 'none' : undefined} data-ghost={isGhost(project, THING_STAGE.marker) ? '1' : undefined} {...{ 'data-hit': `m:${m.id}` }} style={{ cursor: ui.tool === 'select' ? 'move' : undefined }}>
              <rect x={-r * 1.6} y={-r * 1.2} width={r * 3.2} height={r * 4} fill="transparent" />
              <PanelMarker marker={m} riser={!!mainMarkerOf(project.floorPlans, plan, m)} name={panelName(project, m.panelId)} r={r * 1.1} selected={sel.kind === 'marker' && sel.id === m.id} port={{ x: markerPort(plan, m, 'bottom').x - m.x, y: markerPort(plan, m, 'bottom').y - m.y }} />
            </g>
          ))}
        </g>
      </svg>

      {ui.tool === 'circuit' && (
        <div className="floor-hint" role="status">
          {drawing
            ? drawing.medium === 'audio'
              ? `${drawing.name}: click the speaker device at the other end (or a panel) to finish (Esc).`
              : circuitTopology(drawing) === 'chain'
              ? `${drawing.name}: click the next outlet, click empty space to bend the cable, click a panel to finish (Esc).`
              : `${drawing.name}: click more outlets, then the panel to finish (Esc).`
            : 'Click an outlet to start a circuit, or an outlet of an existing one to continue it.'}
        </div>
      )}
      {ui.tool === 'select' && selSet.size > 1 && (
        <div className="floor-hint" role="status">
          {selSet.size} outlets selected: drag to move them, Ctrl+C to copy, Delete to remove. Ctrl+click adds or removes one.
        </div>
      )}
      {ui.tool === 'shape' && <div className="floor-hint">{ui.shapeType === 'text' ? 'Click the plan to place a text, then type it in the properties.' : `Drag on the plan to draw: ${shapeInfo(ui.shapeType).label}. Click for the usual size.`}</div>}
      {ui.tool === 'point' && <div className="floor-hint">Click the plan to place: {floorKind(ui.kind).label}.</div>}
      {ui.tool === 'object' && <div className="floor-hint">Click the plan to place it. Close to a wall it stands with its back against it. Select it to turn it with the handle, change its size in the properties.</div>}
      {ui.tool === 'zone' && <div className="floor-hint">{ui.zoneDraft.length ? (ui.zoneDraft.length >= 3 ? 'Click the next corner, or click the first corner (the ring) to close the zone. Enter closes it too; Esc cancels.' : 'Click the next corner.') : 'Click to put the first corner of the zone, then the next ones in order round it; click the first corner again to finish. A zone can be drawn inside another one.'}</div>}
      {ui.tool === 'wall' && <div className="floor-hint">{ui.wallDraft ? 'Click to add the next wall; click the last point again, press Enter or Esc to finish.' : 'Click where the wall starts. Walls snap to each other and to straight lines.'}</div>}
      {(ui.tool === 'door' || ui.tool === 'window') && <div className="floor-hint">Click on a wall to place it. Size and height are set in the properties.</div>}
      {ui.tool === 'panel' && <div className="floor-hint">Click the plan to place the panel.</div>}
      {ui.tool === 'stair' && <div className="floor-hint">Click the plan to place the {ui.stairKind} stair. It leads up to the next floor; set its size and direction in the properties.</div>}
      {ui.tool === 'scale' && <div className="floor-hint">{ui.scaleDraft?.b ? 'Enter the real distance in the properties panel.' : ui.scaleDraft ? 'Click the other end of something you know the length of.' : 'Click one end of something you know the length of (a wall, a door).'}</div>}
      <span className="floor-zoom" aria-hidden>
        {Math.round(vp.z * 100)}%
      </span>
    </div>
  );
}
