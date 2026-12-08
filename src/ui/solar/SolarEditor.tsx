import { useCallback, useEffect, useMemo, useRef, useState, type PointerEvent as RPointerEvent } from 'react';
import { buildingRect, faceNodes, faceStats, roofBounds, roofNode, roofUid, topPlan } from '../../model/roof';
import { fillFace, panelOutline, panelPlane } from '../../model/solar';
import { microModel, panelModel } from '../../model/solarLibrary';
import { instant, simulateAt } from '../../model/solarSim';
import { flatWalls, pxToMm } from '../../model/walls';
import { useStore } from '../../store/store';
import { faceColor } from '../roof/RoofEditor';
import { useRoofUI } from '../roof/roofState';
import { editSolar, useSolarUI } from './solarState';
import type { FloorPlan, Project, SolarPanel } from '../../model/types';

const wallLines = (plan: FloorPlan | null) => (plan ? flatWalls(plan).map((w) => ({ a: { x: pxToMm(plan, w.x1) + (plan.offsetMm?.x ?? 0), y: pxToMm(plan, w.y1) + (plan.offsetMm?.z ?? 0) }, b: { x: pxToMm(plan, w.x2) + (plan.offsetMm?.x ?? 0), y: pxToMm(plan, w.y2) + (plan.offsetMm?.z ?? 0) } })) : []);

/** A colour for the power of a panel: dark blue (nothing) to yellow-green (its rating). */
export const powerColor = (frac: number): string => `hsl(${Math.round(215 - Math.min(1, Math.max(0, frac)) * 155)} 70% ${Math.round(30 + Math.min(1, Math.max(0, frac)) * 25)}%)`;

/** The roof from above with the solar panels, the wires between them, and the power each gives at the chosen moment. */
export function SolarEditor() {
  const project = useStore((s) => s.project);
  const roof = project.roof;
  const solar = project.solar;
  const ui = useSolarUI();
  const roofUI = useRoofUI();
  const wrapRef = useRef<HTMLDivElement>(null);
  const svgRef = useRef<SVGSVGElement>(null);
  const [size, setSize] = useState({ w: 0, h: 0 });
  const drag = useRef<{ type: 'pan'; sx: number; sy: number; vx: number; vy: number; moved: boolean } | { type: 'panel'; ids: string[]; at: { x: number; y: number }; started: boolean } | null>(null);
  const plan = topPlan(project);
  const vp = roofUI.vp ?? { x: 0, y: 0, z: 0.05 };

  useEffect(() => {
    const el = wrapRef.current;
    if (!el) return;
    const ro = new ResizeObserver(() => setSize({ w: el.clientWidth, h: el.clientHeight }));
    ro.observe(el);
    setSize({ w: el.clientWidth, h: el.clientHeight });
    return () => ro.disconnect();
  }, []);
  const fit = useCallback(() => {
    if (!size.w) return;
    const r = roof?.nodes.length ? roofBounds(roof) : (() => { const b = buildingRect(project); return b ? { x1: b.x, y1: b.y, x2: b.x + b.w, y2: b.y + b.h } : { x1: 0, y1: 0, x2: 12000, y2: 8000 }; })();
    const w = Math.max(1000, r.x2 - r.x1), h = Math.max(1000, r.y2 - r.y1);
    const z = Math.min((size.w - 80) / w, (size.h - 80) / h);
    useRoofUI.getState().setVp({ z, x: (size.w - w * z) / 2 - r.x1 * z, y: (size.h - h * z) / 2 - r.y1 * z });
  }, [size, roof, project]);
  useEffect(() => {
    if (!roofUI.vp && size.w) fit();
  }, [roofUI.vp, size.w, fit]);

  const toMm = (cx: number, cy: number) => {
    const r = svgRef.current!.getBoundingClientRect();
    return { x: (cx - r.left - vp.x) / vp.z, y: (cy - r.top - vp.y) / vp.z };
  };
  const faceAt = (p: { x: number; y: number }): string | null => {
    for (const f of roof?.faces ?? []) {
      const poly = faceNodes(roof!, f);
      let inside = false;
      for (let i = 0, j = poly.length - 1; i < poly.length; j = i++) if (poly[i].y > p.y !== poly[j].y > p.y && p.x < ((poly[j].x - poly[i].x) * (p.y - poly[i].y)) / (poly[j].y - poly[i].y) + poly[i].x) inside = !inside;
      if (inside) return f.id;
    }
    return null;
  };

  // what the system gives at the chosen moment
  const sim = useMemo(() => (solar ? simulateAt(project as Project, instant(solar.site, ui.year, ui.month, ui.day, ui.hours)) : null), [project, solar, ui.year, ui.month, ui.day, ui.hours]);

  const addString = () => {
    const s = useSolarUI.getState();
    if (!s.draft.length || !s.inverter) return;
    editSolar((sys) => {
      sys.strings.push({ id: roofUid('st'), panels: [...s.draft], inverter: s.inverter, mppt: s.mppt });
    });
    s.set({ draft: [] });
  };

  const onDown = (e: RPointerEvent<SVGSVGElement>) => {
    (e.currentTarget as Element).setPointerCapture?.(e.pointerId);
    const u = useSolarUI.getState();
    const p = toMm(e.clientX, e.clientY);
    const hit = (e.target as Element).closest('[data-hit]')?.getAttribute('data-hit') ?? '';
    const panning = e.button === 1 || e.button === 2 || u.tool === 'pan';
    if (!panning && (u.tool === 'fill' || u.tool === 'panel')) {
      const fid = faceAt(p);
      const face = roof?.faces.find((f) => f.id === fid);
      if (!face || !roof) return;
      if (u.tool === 'fill') {
        const made = fillFace(roof, face, { model: u.model, landscape: u.landscape, setbackMm: u.setbackMm, tiltDeg: u.tiltDeg, facing: u.facing });
        editSolar((sys) => {
          const gone = new Set(sys.panels.filter((q) => q.face === face.id).map((q) => q.id));
          sys.panels = [...sys.panels.filter((q) => q.face !== face.id), ...made];
          sys.strings = sys.strings.map((s) => ({ ...s, panels: s.panels.filter((id) => !gone.has(id)) })).filter((s) => s.panels.length);
          sys.micros = sys.micros.map((m) => ({ ...m, panels: m.panels.filter((id) => !gone.has(id)) })).filter((m) => m.panels.length);
        });
      } else {
        editSolar((sys) => {
          sys.panels.push({ id: roofUid('sp'), face: face.id, x: Math.round(p.x), y: Math.round(p.y), model: u.model, ...(u.landscape ? { landscape: true as const } : {}), ...(faceStats(roof, face).azimuthDeg === null || face.flat ? { tiltDeg: u.tiltDeg, facing: u.facing } : {}) });
        });
      }
      return;
    }
    if (!panning && (u.tool === 'string' || u.tool === 'micro') && hit.startsWith('p:')) {
      const id = hit.slice(2);
      const draft = u.draft.includes(id) ? u.draft.filter((d) => d !== id) : [...u.draft, id];
      if (u.tool === 'micro') {
        const m = microModel(u.microModel);
        if (draft.length >= m.inputs) {
          editSolar((sys) => {
            sys.micros.push({ id: roofUid('mi'), model: m.id, panels: draft.slice(0, m.inputs), ...(u.acTo ? { acTo: u.acTo } : {}) });
          });
          u.set({ draft: [] });
          return;
        }
      }
      u.set({ draft });
      return;
    }
    if (!panning && u.tool === 'select' && hit.startsWith('p:')) {
      const id = hit.slice(2);
      const ids = e.shiftKey ? (u.selection.kind === 'panel' && u.selection.ids.includes(id) ? u.selection.ids.filter((x) => x !== id) : [...(u.selection.kind === 'panel' ? u.selection.ids : []), id]) : u.selection.kind === 'panel' && u.selection.ids.includes(id) ? u.selection.ids : [id];
      u.select({ kind: 'panel', ids });
      drag.current = { type: 'panel', ids, at: p, started: false };
      return;
    }
    if (!panning && u.tool === 'select' && (hit.startsWith('s:') || hit.startsWith('m:'))) {
      u.select({ kind: hit.startsWith('s:') ? 'string' : 'micro', ids: [hit.slice(2)] });
      return;
    }
    drag.current = { type: 'pan', sx: e.clientX, sy: e.clientY, vx: vp.x, vy: vp.y, moved: false };
  };
  const onMove = (e: RPointerEvent<SVGSVGElement>) => {
    const d = drag.current;
    if (!d) return;
    if (d.type === 'pan') {
      const dx = e.clientX - d.sx, dy = e.clientY - d.sy;
      if (!d.moved && Math.hypot(dx, dy) < 3) return;
      d.moved = true;
      useRoofUI.getState().setVp({ z: vp.z, x: d.vx + dx, y: d.vy + dy });
    } else {
      const p = toMm(e.clientX, e.clientY);
      if (!d.started) {
        if (Math.hypot(p.x - d.at.x, p.y - d.at.y) * vp.z < 4) return;
        d.started = true;
        useStore.getState().checkpoint();
      }
      const dx = p.x - d.at.x, dy = p.y - d.at.y;
      d.at = p;
      editSolar((sys) => {
        for (const q of sys.panels) if (d.ids.includes(q.id)) (q.x = Math.round(q.x + dx)), (q.y = Math.round(q.y + dy));
      }, false);
    }
  };
  const onUp = () => {
    const d = drag.current;
    drag.current = null;
    if (d?.type === 'pan' && !d.moved && useSolarUI.getState().tool === 'select') useSolarUI.getState().select({ kind: null, ids: [] });
  };

  useEffect(() => {
    const el = wrapRef.current;
    if (!el) return;
    const onWheel = (e: WheelEvent) => {
      e.preventDefault();
      const r = svgRef.current!.getBoundingClientRect();
      const v = useRoofUI.getState().vp ?? vp;
      const z = Math.min(2, Math.max(0.004, v.z * Math.exp(-e.deltaY * 0.0016)));
      const px = e.clientX - r.left, py = e.clientY - r.top;
      useRoofUI.getState().setVp({ z, x: px - ((px - v.x) / v.z) * z, y: py - ((py - v.y) / v.z) * z });
    };
    el.addEventListener('wheel', onWheel, { passive: false });
    return () => el.removeEventListener('wheel', onWheel);
  });
  useEffect(() => {
    const onZoom = (e: Event) => {
      const r = svgRef.current?.getBoundingClientRect();
      const v = useRoofUI.getState().vp;
      if (!r || !v) return;
      const z = Math.min(2, Math.max(0.004, v.z * (e as CustomEvent<number>).detail));
      useRoofUI.getState().setVp({ z, x: r.width / 2 - ((r.width / 2 - v.x) / v.z) * z, y: r.height / 2 - ((r.height / 2 - v.y) / v.z) * z });
    };
    window.addEventListener('ec-zoom', onZoom);
    window.addEventListener('ec-fit', fit);
    return () => {
      window.removeEventListener('ec-zoom', onZoom);
      window.removeEventListener('ec-fit', fit);
    };
  }, [fit]);
  useEffect(() => {
    const onKey = (e: KeyboardEvent) => {
      const t = e.target as HTMLElement;
      if (t.tagName === 'INPUT' || t.tagName === 'SELECT' || t.tagName === 'TEXTAREA') return;
      const u = useSolarUI.getState();
      if (e.key === 'Escape') u.set({ draft: [] });
      else if (e.key === 'Enter') addString();
      else if ((e.key === 'Delete' || e.key === 'Backspace') && u.selection.kind) {
        const s = u.selection;
        editSolar((sys) => {
          if (s.kind === 'panel') {
            const gone = new Set(s.ids);
            sys.panels = sys.panels.filter((q) => !gone.has(q.id));
            sys.strings = sys.strings.map((x) => ({ ...x, panels: x.panels.filter((id) => !gone.has(id)) })).filter((x) => x.panels.length);
            sys.micros = sys.micros.map((x) => ({ ...x, panels: x.panels.filter((id) => !gone.has(id)) })).filter((x) => x.panels.length);
          } else if (s.kind === 'string') sys.strings = sys.strings.filter((x) => !s.ids.includes(x.id));
          else if (s.kind === 'micro') sys.micros = sys.micros.filter((x) => !s.ids.includes(x.id));
        });
        u.select({ kind: null, ids: [] });
      }
    };
    window.addEventListener('keydown', onKey);
    return () => window.removeEventListener('keydown', onKey);
  });

  const k = 1 / vp.z;
  const panelsById = new Map((solar?.panels ?? []).map((p) => [p.id, p]));
  const centre = (id: string) => {
    const p = panelsById.get(id);
    return p ? { x: p.x, y: p.y } : null;
  };
  const wireColors = ['#dc2626', '#2563eb', '#16a34a', '#9333ea', '#ea580c', '#0891b2'];
  const cls = ui.tool === 'pan' ? 'pan' : ui.tool === 'select' ? '' : 'cross';
  const selPanels = new Set(ui.selection.kind === 'panel' ? ui.selection.ids : []);
  const arrow = (p: SolarPanel) => {
    const pl = panelPlane(roof!, roof!.faces.find((f) => f.id === p.face), p);
    return { x: pl.v.x * 300, y: pl.v.y * 300 };
  };

  return (
    <div className={`floor-wrap ${cls}`} ref={wrapRef}>
      <svg ref={svgRef} className="floor-canvas solar-canvas" role="img" aria-label="Solar panels on the roof from above" onPointerDown={onDown} onPointerMove={onMove} onPointerUp={onUp} onPointerCancel={onUp} onContextMenu={(e) => e.preventDefault()}>
        <g transform={`translate(${vp.x} ${vp.y}) scale(${vp.z})`}>
          {roof?.image && <image href={roof.image.data} x={roof.image.x} y={roof.image.y} width={(roof.image.w / roof.image.pxPerM) * 1000} height={(roof.image.h / roof.image.pxPerM) * 1000} preserveAspectRatio="none" opacity={0.5} />}
          {wallLines(plan).map((w, i) => (
            <line key={i} x1={w.a.x} y1={w.a.y} x2={w.b.x} y2={w.b.y} stroke="#64748b" strokeWidth={2 * k} strokeOpacity={0.4} pointerEvents="none" />
          ))}
          {roof?.faces.map((f) => (
            <polygon key={f.id} points={faceNodes(roof, f).map((n) => `${n.x},${n.y}`).join(' ')} fill={faceColor(faceStats(roof, f).azimuthDeg)} fillOpacity={0.3} stroke="#374151" strokeWidth={1.5 * k} pointerEvents="none" />
          ))}
          {/* the panels, coloured by what they give now */}
          {solar?.panels.map((p) => {
            const m = panelModel(p.model);
            const r = sim?.panels[p.id];
            const frac = r ? r.dcW / m.wp : 0;
            const out = panelOutline(roof!, p);
            const a = arrow(p);
            const selected = selPanels.has(p.id);
            const inDraft = ui.draft.includes(p.id);
            return (
              <g key={p.id} data-hit={`p:${p.id}`} style={{ cursor: ui.tool === 'select' ? 'move' : undefined }}>
                <polygon points={out.map((q) => `${q.x},${q.y}`).join(' ')} fill={r && r.poa > 0 ? powerColor(frac) : '#1e3a8a'} stroke={selected ? '#facc15' : inDraft ? '#dc2626' : '#e5e7eb'} strokeWidth={(selected || inDraft ? 4 : 1.2) * k} />
                {vp.z > 0.05 && <line x1={p.x} y1={p.y} x2={p.x + a.x} y2={p.y + a.y} stroke="#ffffff" strokeOpacity={0.5} strokeWidth={1.5 * k} pointerEvents="none" />}
                {r?.shaded && <circle cx={p.x} cy={p.y} r={70} fill="none" stroke="#f87171" strokeWidth={2 * k} pointerEvents="none" />}
              </g>
            );
          })}
          {/* wires: a string runs through its panels in order */}
          {solar?.strings.map((s, i) => {
            const pts = s.panels.map(centre).filter((q): q is { x: number; y: number } => !!q);
            if (pts.length < 1) return null;
            const selected = ui.selection.kind === 'string' && ui.selection.ids.includes(s.id);
            return (
              <g key={s.id} data-hit={`s:${s.id}`}>
                <polyline points={pts.map((q) => `${q.x},${q.y}`).join(' ')} fill="none" stroke="transparent" strokeWidth={14 * k} />
                <polyline points={pts.map((q) => `${q.x},${q.y}`).join(' ')} fill="none" stroke={wireColors[i % wireColors.length]} strokeWidth={(selected ? 5 : 3) * k} pointerEvents="none" />
                <circle cx={pts[0].x} cy={pts[0].y} r={6 * k} fill="#111827" pointerEvents="none" />
                {sim?.strings[s.id]?.outOfWindow && (
                  <text x={pts[0].x} y={pts[0].y - 10 * k} fontSize={11 * k} fill="#b91c1c" stroke="#ffffff" strokeWidth={3 * k} paintOrder="stroke" pointerEvents="none">
                    out of the MPPT window
                  </text>
                )}
              </g>
            );
          })}
          {solar?.micros.map((m) => {
            const pts = m.panels.map(centre).filter((q): q is { x: number; y: number } => !!q);
            if (!pts.length) return null;
            const c = { x: pts.reduce((a, q) => a + q.x, 0) / pts.length, y: pts.reduce((a, q) => a + q.y, 0) / pts.length };
            const selected = ui.selection.kind === 'micro' && ui.selection.ids.includes(m.id);
            return (
              <g key={m.id} data-hit={`m:${m.id}`}>
                {pts.map((q, i) => (
                  <line key={i} x1={c.x} y1={c.y} x2={q.x} y2={q.y} stroke="#ea580c" strokeWidth={2 * k} pointerEvents="none" />
                ))}
                <rect x={c.x - 14 * k} y={c.y - 14 * k} width={28 * k} height={28 * k} fill="#fb923c" stroke={selected ? '#1d4ed8' : '#7c2d12'} strokeWidth={(selected ? 3 : 1.5) * k} rx={3 * k} />
              </g>
            );
          })}
          {ui.draft.length > 0 && (
            <polyline points={ui.draft.map(centre).filter((q): q is { x: number; y: number } => !!q).map((q) => `${q.x},${q.y}`).join(' ')} fill="none" stroke="#dc2626" strokeWidth={3 * k} strokeDasharray={`${6 * k} ${4 * k}`} pointerEvents="none" />
          )}
          {!roof?.faces.length && (
            <text x={0} y={0} fontSize={14 * k} fill="#6b7280">
              Draw the roof first (the Roof stage).
            </text>
          )}
          {roofNode(roof ?? { nodes: [] }, '') && null}
        </g>
      </svg>
      <div className="floor-hint">
        {ui.tool === 'fill'
          ? 'Click a roof surface to fill it with panels (what is on it is replaced).'
          : ui.tool === 'panel'
            ? 'Click a roof surface to put a panel there.'
            : ui.tool === 'string'
              ? `Click the panels of a string in order (${ui.draft.length} so far), choose the inverter and input in the palette, then Enter.`
              : ui.tool === 'micro'
                ? `Click ${microModel(ui.microModel).inputs} panel${microModel(ui.microModel).inputs > 1 ? 's' : ''} for the microinverter.`
                : 'Select panels to move or delete them. Colours show the power at the time set on the right.'}
      </div>
    </div>
  );
}
