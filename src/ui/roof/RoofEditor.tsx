import { useCallback, useEffect, useRef, useState, type PointerEvent as RPointerEvent } from 'react';
import { addRoofFace, addRoofNode, buildingRect, faceNodes, faceStats, roofBounds, roofEdges, roofNode, topPlan, removeRoofFace, removeRoofNode } from '../../model/roof';
import { flatWalls, pxToMm } from '../../model/walls';
import { useStore } from '../../store/store';
import { editRoof, useRoofUI, type RoofViewport } from './roofState';
import type { FloorPlan, Roof } from '../../model/types';

/** A colour for the direction a face runs off to (grey when flat). */
export const faceColor = (az: number | null): string => (az === null ? '#9ca3af' : `hsl(${Math.round(az)} 55% 60%)`);

const SNAP_PX = 12;

/** The outer walls of the top plan in mm, as line segments (a faint reference under the roof). */
function wallLines(plan: FloorPlan | null): { a: { x: number; y: number }; b: { x: number; y: number } }[] {
  if (!plan) return [];
  return flatWalls(plan).map((w) => ({ a: { x: pxToMm(plan, w.x1) + (plan.offsetMm?.x ?? 0), y: pxToMm(plan, w.y1) + (plan.offsetMm?.z ?? 0) }, b: { x: pxToMm(plan, w.x2) + (plan.offsetMm?.x ?? 0), y: pxToMm(plan, w.y2) + (plan.offsetMm?.z ?? 0) } }));
}

/** The roof seen from above: the picture, the surfaces with their pitch and area, the corners with their heights. */
export function RoofEditor() {
  const project = useStore((s) => s.project);
  const roof = project.roof;
  const ui = useRoofUI();
  const wrapRef = useRef<HTMLDivElement>(null);
  const svgRef = useRef<SVGSVGElement>(null);
  const [size, setSize] = useState({ w: 0, h: 0 });
  const [cursor, setCursor] = useState<{ x: number; y: number } | null>(null);
  const drag = useRef<{ type: 'pan'; sx: number; sy: number; vx: number; vy: number; moved: boolean } | { type: 'node'; id: string; started: boolean } | null>(null);
  const plan = topPlan(project);

  useEffect(() => {
    const el = wrapRef.current;
    if (!el) return;
    const ro = new ResizeObserver(() => setSize({ w: el.clientWidth, h: el.clientHeight }));
    ro.observe(el);
    setSize({ w: el.clientWidth, h: el.clientHeight });
    return () => ro.disconnect();
  }, []);

  // the first view: the roof, or the building, or the picture, fitted
  const fit = useCallback(() => {
    if (!size.w || !size.h) return;
    const r = roof?.nodes.length ? roofBounds(roof) : buildingRect(project) ? (() => { const b = buildingRect(project)!; return { x1: b.x, y1: b.y, x2: b.x + b.w, y2: b.y + b.h }; })() : { x1: 0, y1: 0, x2: 12000, y2: 8000 };
    const w = Math.max(1000, r.x2 - r.x1);
    const h = Math.max(1000, r.y2 - r.y1);
    const z = Math.min((size.w - 80) / w, (size.h - 80) / h);
    useRoofUI.getState().setVp({ z, x: (size.w - w * z) / 2 - r.x1 * z, y: (size.h - h * z) / 2 - r.y1 * z });
  }, [size, roof, project]);
  useEffect(() => {
    if (!ui.vp && size.w) fit();
  }, [ui.vp, size.w, size.h, fit]);
  const vp: RoofViewport = ui.vp ?? { x: 0, y: 0, z: 0.05 };

  const toMm = (cx: number, cy: number) => {
    const r = svgRef.current!.getBoundingClientRect();
    return { x: (cx - r.left - vp.x) / vp.z, y: (cy - r.top - vp.y) / vp.z };
  };
  /** The corner under a place (within a few pixels), if any. */
  const nodeNear = (p: { x: number; y: number }): string | null => {
    let best: string | null = null;
    let bd = SNAP_PX / vp.z;
    for (const n of roof?.nodes ?? []) {
      const d = Math.hypot(n.x - p.x, n.y - p.y);
      if (d < bd) (bd = d), (best = n.id);
    }
    return best;
  };
  /** A place snapped to the lines through other corners (so that edges come out square), and to the corners themselves. */
  const snap = (p: { x: number; y: number }): { x: number; y: number } => {
    const tol = SNAP_PX / vp.z;
    let x = p.x;
    let y = p.y;
    const near = nodeNear(p);
    if (near) return { x: roofNode(roof!, near)!.x, y: roofNode(roof!, near)!.y };
    for (const n of roof?.nodes ?? []) {
      if (Math.abs(n.x - p.x) < tol) x = n.x;
      if (Math.abs(n.y - p.y) < tol) y = n.y;
    }
    for (const d of ui.draft) {
      const q = 'node' in d ? roofNode(roof!, d.node) : d;
      if (!q) continue;
      if (Math.abs(q.x - p.x) < tol) x = q.x;
      if (Math.abs(q.y - p.y) < tol) y = q.y;
    }
    return { x: Math.round(x), y: Math.round(y) };
  };

  const closeFace = () => {
    const d = useRoofUI.getState().draft;
    if (d.length < 3) return;
    editRoof((r) => {
      const ids = d.map((q) => ('node' in q ? q.node : addRoofNode(r, q.x, q.y, 0, false).id));
      // a face on the eaves: its lowest edge is on the ground of the roof (height 0, kept); the others are solved from the pitch
      addRoofFace(r, ids, { pitchDeg: 30 });
      // the first face has all its corners free: the lowest two (the eave) are fixed at 0
      const f = r.faces[r.faces.length - 1];
      const nodes = faceNodes(r, f);
      if (r.faces.length === 1 || nodes.every((n) => !n.fixed)) {
        const sorted = [...nodes].sort((a, b) => b.y - a.y);
        for (const n of sorted.slice(0, 2)) (n.fixed = true), (n.h = 0);
      }
    });
    useRoofUI.getState().setDraft([]);
  };

  const onDown = (e: RPointerEvent<SVGSVGElement>) => {
    (e.currentTarget as Element).setPointerCapture?.(e.pointerId);
    const u = useRoofUI.getState();
    const p = toMm(e.clientX, e.clientY);
    const target = (e.target as Element).closest('[data-hit]');
    const hit = target?.getAttribute('data-hit') ?? '';
    const panning = e.button === 1 || e.button === 2 || u.tool === 'pan';
    if (!panning && u.tool === 'face') {
      const near = nodeNear(p);
      const first = u.draft[0];
      if (near && first && 'node' in first && first.node === near && u.draft.length >= 3) return closeFace();
      const q = snap(p);
      u.setDraft([...u.draft, near ? { node: near } : q]);
      return;
    }
    if (!panning && u.tool === 'scale') {
      if (!u.scaleDraft) u.setScaleDraft({ a: p });
      else if (!u.scaleDraft.b) u.setScaleDraft({ a: u.scaleDraft.a, b: p });
      return;
    }
    if (!panning && u.tool === 'select' && hit.startsWith('n:')) {
      u.select({ kind: 'node', id: hit.slice(2) });
      drag.current = { type: 'node', id: hit.slice(2), started: false };
      return;
    }
    if (!panning && u.tool === 'select' && hit.startsWith('e:')) {
      const [a, b] = hit.slice(2).split('|');
      u.select({ kind: 'edge', id: a, b });
      return;
    }
    if (!panning && u.tool === 'select' && hit.startsWith('f:')) {
      u.select({ kind: 'face', id: hit.slice(2) });
      return;
    }
    if (!panning && u.tool === 'select' && hit.startsWith('l:')) {
      u.select({ kind: 'length', id: hit.slice(2) });
      return;
    }
    drag.current = { type: 'pan', sx: e.clientX, sy: e.clientY, vx: vp.x, vy: vp.y, moved: false };
  };
  const onMove = (e: RPointerEvent<SVGSVGElement>) => {
    const p = toMm(e.clientX, e.clientY);
    const u = useRoofUI.getState();
    if (u.tool === 'face' || u.tool === 'scale') setCursor(snap(p));
    const d = drag.current;
    if (!d) return;
    if (d.type === 'pan') {
      const dx = e.clientX - d.sx;
      const dy = e.clientY - d.sy;
      if (!d.moved && Math.hypot(dx, dy) < 3) return;
      d.moved = true;
      u.setVp({ z: vp.z, x: d.vx + dx, y: d.vy + dy });
    } else if (d.type === 'node') {
      if (!d.started) {
        d.started = true;
        useStore.getState().checkpoint();
      }
      const q = snap({ x: p.x, y: p.y });
      editRoof((r) => {
        const n = roofNode(r, d.id);
        if (n) (n.x = q.x), (n.y = q.y);
      }, false);
    }
  };
  const onUp = (e: RPointerEvent<SVGSVGElement>) => {
    const d = drag.current;
    drag.current = null;
    if (d?.type === 'pan' && !d.moved && useRoofUI.getState().tool === 'select') useRoofUI.getState().select({ kind: null, id: null });
    void e;
  };

  useEffect(() => {
    const el = wrapRef.current;
    if (!el) return;
    const onWheel = (e: WheelEvent) => {
      e.preventDefault();
      const r = svgRef.current!.getBoundingClientRect();
      const v = useRoofUI.getState().vp ?? vp;
      const z = Math.min(2, Math.max(0.004, v.z * Math.exp(-e.deltaY * 0.0016)));
      const px = e.clientX - r.left;
      const py = e.clientY - r.top;
      useRoofUI.getState().setVp({ z, x: px - ((px - v.x) / v.z) * z, y: py - ((py - v.y) / v.z) * z });
    };
    el.addEventListener('wheel', onWheel, { passive: false });
    return () => el.removeEventListener('wheel', onWheel);
  });
  // the zoom and fit buttons of the toolbar
  useEffect(() => {
    const onZoom = (e: Event) => {
      const r = svgRef.current?.getBoundingClientRect();
      const v = useRoofUI.getState().vp;
      if (!r || !v) return;
      const f = (e as CustomEvent<number>).detail;
      const z = Math.min(2, Math.max(0.004, v.z * f));
      const px = r.width / 2;
      const py = r.height / 2;
      useRoofUI.getState().setVp({ z, x: px - ((px - v.x) / v.z) * z, y: py - ((py - v.y) / v.z) * z });
    };
    const onFit = () => fit();
    window.addEventListener('ec-zoom', onZoom);
    window.addEventListener('ec-fit', onFit);
    return () => {
      window.removeEventListener('ec-zoom', onZoom);
      window.removeEventListener('ec-fit', onFit);
    };
  }, [fit]);
  useEffect(() => {
    const onKey = (e: KeyboardEvent) => {
      const t = e.target as HTMLElement;
      if (t.tagName === 'INPUT' || t.tagName === 'SELECT' || t.tagName === 'TEXTAREA') return;
      const u = useRoofUI.getState();
      if (e.key === 'Escape') (u.setDraft([]), u.setScaleDraft(null));
      else if (e.key === 'Enter') closeFace();
      else if ((e.key === 'Delete' || e.key === 'Backspace') && u.selection.id) {
        const s = u.selection;
        editRoof((r) => {
          if (s.kind === 'node') removeRoofNode(r, s.id!);
          else if (s.kind === 'face') removeRoofFace(r, s.id!);
          else if (s.kind === 'length') r.lengths = r.lengths.filter((l) => l.id !== s.id);
        });
        u.select({ kind: null, id: null });
      }
    };
    window.addEventListener('keydown', onKey);
    return () => window.removeEventListener('keydown', onKey);
  });

  const sel = ui.selection;
  const k = 1 / vp.z; // mm per pixel
  const edges = roof ? roofEdges(roof) : [];
  const im = roof?.image;
  const cls = ui.tool === 'pan' ? 'pan' : ui.tool === 'select' ? '' : 'cross';
  const draftPts = ui.draft.map((d) => ('node' in d ? roofNode(roof ?? { nodes: [] }, d.node) : d)).filter((q): q is { x: number; y: number } => !!q);

  return (
    <div className={`floor-wrap ${cls}`} ref={wrapRef}>
      <svg ref={svgRef} className="floor-canvas roof-canvas" role="img" aria-label="Roof from above" onPointerDown={onDown} onPointerMove={onMove} onPointerUp={onUp} onPointerCancel={onUp} onContextMenu={(e) => e.preventDefault()} onDoubleClick={() => closeFace()}>
        <g transform={`translate(${vp.x} ${vp.y}) scale(${vp.z})`}>
          {im && <image href={im.data} x={im.x} y={im.y} width={(im.w / im.pxPerM) * 1000} height={(im.h / im.pxPerM) * 1000} preserveAspectRatio="none" opacity={0.75} />}
          {/* the walls of the top floor, for reference */}
          {wallLines(plan).map((w, i) => (
            <line key={i} x1={w.a.x} y1={w.a.y} x2={w.b.x} y2={w.b.y} stroke="#64748b" strokeWidth={2 * k} strokeOpacity={0.5} pointerEvents="none" />
          ))}
          {/* the faces */}
          {roof?.faces.map((f) => {
            const st = faceStats(roof, f);
            const pts = faceNodes(roof, f);
            const selected = sel.kind === 'face' && sel.id === f.id;
            const mid = st.centroid;
            return (
              <g key={f.id} data-hit={`f:${f.id}`}>
                <polygon points={pts.map((p) => `${p.x},${p.y}`).join(' ')} fill={faceColor(st.azimuthDeg)} fillOpacity={selected ? 0.7 : 0.45} stroke={selected ? '#1d4ed8' : 'none'} strokeWidth={3 * k} />
                <text x={mid.x} y={mid.y} fontSize={13 * k} textAnchor="middle" fill="#111827" stroke="#ffffff" strokeWidth={3 * k} paintOrder="stroke" pointerEvents="none" fontFamily="Helvetica, Arial, sans-serif">
                  {(f.name ? `${f.name}: ` : '') + (f.flat || st.pitchDeg < 0.05 ? 'flat' : `${st.pitchDeg.toFixed(1)}°`)} · {st.areaM2.toFixed(1)} m²
                </text>
              </g>
            );
          })}
          {/* the edges: the ones two faces share (ridges, hips, valleys) are heavier */}
          {edges.map((e) => {
            const a = roofNode(roof!, e.a)!;
            const b = roofNode(roof!, e.b)!;
            const selected = sel.kind === 'edge' && sel.id === e.a && sel.b === e.b;
            const len = Math.hypot(a.x - b.x, a.y - b.y, a.h - b.h);
            return (
              <g key={`${e.a}|${e.b}`} data-hit={`e:${e.a}|${e.b}`}>
                <line x1={a.x} y1={a.y} x2={b.x} y2={b.y} stroke="transparent" strokeWidth={12 * k} />
                <line x1={a.x} y1={a.y} x2={b.x} y2={b.y} stroke={selected ? '#1d4ed8' : e.faces.length > 1 ? '#7f1d1d' : '#374151'} strokeWidth={(selected ? 3.5 : e.faces.length > 1 ? 2.6 : 1.6) * k} pointerEvents="none" />
                {(selected || vp.z > 0.04) && (
                  <text x={(a.x + b.x) / 2} y={(a.y + b.y) / 2 - 4 * k} fontSize={11 * k} textAnchor="middle" fill="#374151" stroke="#ffffff" strokeWidth={3 * k} paintOrder="stroke" pointerEvents="none" fontFamily="Helvetica, Arial, sans-serif">
                    {(len / 1000).toFixed(2)} m
                  </text>
                )}
              </g>
            );
          })}
          {/* lines measured between two corners (not seen from above): dashed */}
          {roof?.lengths.filter((l) => l.hidden).map((l) => {
            const a = roofNode(roof, l.a);
            const b = roofNode(roof, l.b);
            if (!a || !b) return null;
            return (
              <g key={l.id} data-hit={`l:${l.id}`}>
                <line x1={a.x} y1={a.y} x2={b.x} y2={b.y} stroke="#2563eb" strokeWidth={(sel.kind === 'length' && sel.id === l.id ? 3 : 1.6) * k} strokeDasharray={`${6 * k} ${4 * k}`} />
                <text x={(a.x + b.x) / 2} y={(a.y + b.y) / 2 - 4 * k} fontSize={11 * k} textAnchor="middle" fill="#1d4ed8" stroke="#ffffff" strokeWidth={3 * k} paintOrder="stroke" pointerEvents="none">
                  {(l.mm / 1000).toFixed(2)} m
                </text>
              </g>
            );
          })}
          {/* the corners */}
          {roof?.nodes.map((n) => {
            const selected = sel.kind === 'node' && sel.id === n.id;
            return (
              <g key={n.id} data-hit={`n:${n.id}`} style={{ cursor: ui.tool === 'select' ? 'move' : undefined }}>
                <circle cx={n.x} cy={n.y} r={(selected ? 7 : 5) * k} fill={n.fixed ? '#ffffff' : '#fef3c7'} stroke={selected ? '#1d4ed8' : '#374151'} strokeWidth={1.6 * k} />
                {(selected || vp.z > 0.06) && (
                  <text x={n.x + 8 * k} y={n.y - 8 * k} fontSize={10 * k} fill="#6b7280" stroke="#ffffff" strokeWidth={3 * k} paintOrder="stroke" pointerEvents="none">
                    {(n.h / 1000).toFixed(2)} m
                  </text>
                )}
              </g>
            );
          })}
          {/* a face being drawn */}
          {draftPts.length > 0 && (
            <g pointerEvents="none">
              <polyline points={[...draftPts, ...(cursor ? [cursor] : [])].map((q) => `${q.x},${q.y}`).join(' ')} fill="none" stroke="#1d4ed8" strokeWidth={2 * k} strokeDasharray={`${6 * k} ${4 * k}`} />
              {draftPts.map((q, i) => (
                <circle key={i} cx={q.x} cy={q.y} r={4 * k} fill="#1d4ed8" />
              ))}
            </g>
          )}
          {ui.scaleDraft && (
            <g pointerEvents="none">
              <line x1={ui.scaleDraft.a.x} y1={ui.scaleDraft.a.y} x2={(ui.scaleDraft.b ?? cursor ?? ui.scaleDraft.a).x} y2={(ui.scaleDraft.b ?? cursor ?? ui.scaleDraft.a).y} stroke="#dc2626" strokeWidth={2 * k} />
              <circle cx={ui.scaleDraft.a.x} cy={ui.scaleDraft.a.y} r={4 * k} fill="#dc2626" />
            </g>
          )}
        </g>
      </svg>
      <div className="floor-hint">
        {ui.tool === 'face'
          ? 'Click the corners of a roof surface; click the first corner (or press Enter) to close it. Corners snap to other corners and line up with them.'
          : ui.tool === 'scale'
            ? ui.scaleDraft?.b ? 'Enter the real distance in the properties panel.' : ui.scaleDraft ? 'Click the other end of something you know the length of.' : 'Click one end of something on the picture you know the length of.'
            : !roof?.faces.length
              ? 'Draw the roof surfaces with the Surface tool, or start from a roof shape in the palette.'
              : 'Click a surface, an edge or a corner to give its real measures. Drag a corner to move it.'}
      </div>
    </div>
  );
}

/** A roof drawn from the walls needs a plan; helper for the palette. */
export type { Roof };
