// The plumbing of a floor plan: fixtures, pipes (drawn from connection to connection, split by junctions), inline valves and meters,
// and the places of the plumbing panels.
import { STAGE } from '../../model/stageNo';
import { useEffect, useMemo, useRef, useState, type PointerEvent as RPointerEvent } from 'react';
import { planSize } from '../../model/floor';
import { endPlace } from '../../model/plumbEndPlace';
import { addNode, addPipe, addPlumbMarker, endPosition, fixtureConnections, fixtureDn, fixtureName, markerOffset, pipePath, plumbingOf, removeFixture, removeNode, removePipe, removePlumbMarker, serviceInfo, splitPipe, SYMBOL_R, pipeMaterial, connectionFree } from '../../model/plumbing';
import { mainPlumbMarker } from '../../model/plumbRiser';
import type { FloorPlan, PlumbEnd, PlumbNode, PlumbService, Project, Vec } from '../../model/types';
import { WallsLayer } from '../floor/WallsLayer';
import { ObjectsLayer } from '../floor/ObjectsLayer';
import { SuggestionsLayer } from '../floor/SuggestionsLayer';
import { isGhost, linkStage, suggestionStage } from '../../model/stageGhost';
import { StairsLayer } from '../floor/StairsLayer';
import { activePlan, NONE, objVisibility, useFloorUI } from '../floor/floorState';
import { useStore } from '../../store/store';
import { EndSymbol } from './PlumbGlyphs';
import { endFlow } from '../../model/plumbEnds';
import { hopPaths, type LaidCable } from '../../model/cableLayout';
import { layoutPipes } from '../../model/plumbHops';
import { circuitPaths } from '../../model/floor';
import { NO_SEL, usePlumbUI } from './plumbState';
import { useCanvasView } from './useCanvasView';

type Hit = { kind: 'x' | 'n' | 'p' | 'm' | 'c' | 'b' | 'mid' | 'sg'; id: string; extra?: string };
const hitOf = (t: EventTarget | null): Hit | null => {
  let el = t as Element | null;
  while (el && el.getAttribute) {
    const h = el.getAttribute('data-hit');
    if (h) {
      const [kind, id, extra] = h.split(':');
      return { kind: kind as Hit['kind'], id, extra };
    }
    el = el.parentElement;
  }
  return null;
};

const NODE_LABEL: Record<PlumbNode['kind'], string> = { junction: 'Junction', valve: 'Valve', meter: 'Meter', check: 'Check valve', cleanout: 'Clean-out', exit: 'Waste exit', port: 'Floor heating connection' };

export function PlumbPlanEditor() {
  const project = useStore((s) => s.project);
  const floorUI = useFloorUI();
  const ui = usePlumbUI();
  const plan = activePlan(project, floorUI.planId);
  const svgRef = useRef<SVGSVGElement>(null);
  const wrapRef = useRef<HTMLDivElement>(null);
  const planRef = useRef(plan);
  planRef.current = plan;
  const uiRef = useRef(ui);
  uiRef.current = ui;
  const dims = plan ? planSize(plan) : { w: 1600, h: 1000 };
  const { vp, vpRef, set, toWorld } = useCanvasView(plan?.id, dims, svgRef, wrapRef);
  const [cursor, setCursor] = useState<Vec | null>(null);
  const drag = useRef<{ type: 'move' | 'pan' | 'bend'; hit?: Hit; sx: number; sy: number; ox: number; oy: number; vp0?: { x: number; y: number }; started: boolean } | null>(null);

  const edit = (fn: (p: FloorPlan, d: Project) => void, record = true) => {
    const id = planRef.current?.id;
    useStore.getState().mutate((d) => {
      const p = d.floorPlans.find((x) => x.id === id);
      if (p) fn(p, d);
    }, record);
  };
  const notify = useStore.getState().notify;

  // keys: Escape cancels what is being drawn, Delete removes the selection
  useEffect(() => {
    const onKey = (e: KeyboardEvent) => {
      const t = e.target as HTMLElement | null;
      if (t && (t.tagName === 'INPUT' || t.tagName === 'TEXTAREA' || t.tagName === 'SELECT')) return;
      const u = uiRef.current;
      if (u.mode !== 'plan') return;
      if (e.key === 'Escape') {
        u.setPipeDraft(null);
        u.setTool('select');
        u.select(NO_SEL);
      } else if ((e.key === 'Delete' || e.key === 'Backspace') && u.selection.id) {
        e.preventDefault();
        removeSelected();
      }
    };
    window.addEventListener('keydown', onKey);
    return () => window.removeEventListener('keydown', onKey);
  });

  if (!plan) return <div className="floor-empty"><p>Add a floor plan in the Floor plan view first: the pipes are drawn on it.</p></div>;
  const pl = plan.plumbing;
  const k = 1 / vp.z;
  const r = SYMBOL_R;
  const sel = ui.selection;
  // where pipes cross, one goes over the other; only recomputed when the plumbing of the plan changes
  const laidPipes = useMemo(() => (plan ? layoutPipes(plan) : new Map<string, LaidCable>()), [plan]);

  function removeSelected() {
    const s = uiRef.current.selection;
    if (!s.id) return;
    edit((p) => {
      if (s.kind === 'fixture') removeFixture(p, s.id!);
      else if (s.kind === 'pipe') removePipe(p, s.id!);
      else if (s.kind === 'node') removeNode(p, s.id!);
      else if (s.kind === 'marker') removePlumbMarker(p, s.id!);
    });
    uiRef.current.select(NO_SEL);
  }

  const startOf = (end: PlumbEnd, service: PlumbService): Vec | undefined => endPosition(plan, end, service) ?? undefined;

  /** The end of a pipe that is under the pointer: a free connection, a junction or a panel. Starting or ending on a pipe splits it. */
  const endAt = (hit: Hit | null, at: Vec, service: PlumbService | null): { end: PlumbEnd; service: PlumbService } | string | null => {
    if (!hit) return null;
    if (hit.kind === 'c') {
      const s = hit.extra as PlumbService;
      const f = pl?.fixtures.find((x) => x.id === hit.id);
      if (!f) return null;
      if (!connectionFree(plumbingOf(plan), f.id, s)) return 'That connection already has a pipe: click that pipe to branch from it.';
      return { end: { fixture: f.id, service: s }, service: s };
    }
    if (hit.kind === 'n') {
      const n = pl?.nodes.find((x) => x.id === hit.id);
      return n ? { end: { node: n.id }, service: n.service } : null;
    }
    if (hit.kind === 'm') return { end: { marker: hit.id }, service: service ?? uiRef.current.service };
    if (hit.kind === 'p') {
      const p = pl?.pipes.find((x) => x.id === hit.id);
      if (!p) return null;
      if (service && p.service !== service) return `That pipe carries ${serviceInfo(p.service).label.toLowerCase()}.`;
      let id = '';
      edit((pp) => {
        id = splitPipe(pp, p.id, at, 'junction')?.id ?? '';
      });
      return id ? { end: { node: id }, service: p.service } : null;
    }
    return null;
  };

  const finishPipe = (to: { end: PlumbEnd; service: PlumbService }, _at: Vec) => {
    const d = uiRef.current.pipeDraft;
    if (!d) return;
    if (to.service !== d.service && !('marker' in to.end)) {
      notify(`That is ${serviceInfo(to.service).label.toLowerCase()}, not ${serviceInfo(d.service).label.toLowerCase()}.`, 'error');
      return;
    }
    let spec = uiRef.current.spec[d.service];
    // a pipe that ends at a device takes the diameter set for what is connected to it
    for (const e of [d.from, to.end]) {
      const dev = 'fixture' in e ? pl?.fixtures.find((x) => x.id === e.fixture) : undefined;
      if (dev) {
        spec = { ...spec, dn: fixtureDn(dev) };
        break;
      }
    }
    let msg: string | null = null;
    let made = '';
    edit((p) => {
      // only linked: the router designs the route
      const res = addPipe(p, d.service, d.from, to.end, [], spec, true);
      if (typeof res === 'string') msg = res;
      else made = res.id;
    });
    if (msg) notify(msg, 'error');
    else {
      uiRef.current.setPipeDraft(null);
      uiRef.current.select({ kind: 'pipe', id: made });
    }
  };

  const onDown = (e: RPointerEvent<SVGSVGElement>) => {
    if (e.button === 2 || e.button === 1 || ui.tool === 'pan') {
      drag.current = { type: 'pan', sx: e.clientX, sy: e.clientY, ox: vp.x, oy: vp.y, started: true };
      (e.target as Element).setPointerCapture?.(e.pointerId);
      return;
    }
    if (e.button !== 0) return;
    const hit = hitOf(e.target);
    const at0 = toWorld(e.clientX, e.clientY);
    const u = uiRef.current;
    if (u.tool === 'select') {
      if (hit && (hit.kind === 'x' || hit.kind === 'n' || hit.kind === 'm')) {
        const item = hit.kind === 'x' ? pl?.fixtures.find((f) => f.id === hit.id) : hit.kind === 'n' ? pl?.nodes.find((n) => n.id === hit.id) : pl?.markers.find((m) => m.id === hit.id);
        if (!item) return;
        u.select({ kind: hit.kind === 'x' ? 'fixture' : hit.kind === 'n' ? 'node' : 'marker', id: hit.id });
        // the ends of a floor plan object are where the object puts them: they follow it and cannot be moved by hand
        if (hit.kind === 'x' && (item as { source?: { object?: string } }).source?.object) return;
        drag.current = { type: 'move', hit, sx: e.clientX, sy: e.clientY, ox: item.x, oy: item.y, started: false };
        (e.target as Element).setPointerCapture?.(e.pointerId);
      } else if (hit?.kind === 'sg') {
        // a suggested connection: its properties (accept, reject) show on the right
        u.select(NO_SEL);
        floorUI.select({ kind: 'suggestion', id: hit.id, ids: [hit.id] });
      } else if (hit?.kind === 'b' || hit?.kind === 'mid') {
        // a bend handle of the selected pipe, or the middle of a segment (dragging it makes a new bend)
        const pipe = pl?.pipes.find((p) => p.id === hit.id);
        if (!pipe) return;
        const index = Number(hit.extra);
        let start: Vec;
        if (hit.kind === 'mid') {
          const path = pipePath(plan, pipe)!;
          const a = path[index];
          const b = path[index + 1];
          start = { x: (a.x + b.x) / 2, y: (a.y + b.y) / 2 };
          edit((p) => {
            const pp = p.plumbing!.pipes.find((x) => x.id === pipe.id)!;
            const bends = [...(pp.bends ?? [])];
            bends.splice(index, 0, { x: start.x, y: start.y });
            pp.bends = bends;
            delete pp.route;
          });
          hit.kind = 'b';
        } else {
          start = pipe.bends![index];
          useStore.getState().checkpoint();
        }
        drag.current = { type: 'bend', hit: { kind: 'b', id: hit.id, extra: String(index) }, sx: e.clientX, sy: e.clientY, ox: start.x, oy: start.y, started: true };
        (e.target as Element).setPointerCapture?.(e.pointerId);
      } else if (hit?.kind === 'p') u.select({ kind: 'pipe', id: hit.id });
      else if (hit?.kind === 'c') {
        // pressing a connection in select mode starts a pipe from it
        const res = endAt(hit, at0, null);
        if (res && typeof res !== 'string') {
          u.setTool('pipe');
          u.setPipeDraft({ from: res.end, service: res.service, bends: [] });
        }
      } else {
        u.select(NO_SEL);
        floorUI.select(NONE);
        drag.current = { type: 'pan', sx: e.clientX, sy: e.clientY, ox: vp.x, oy: vp.y, started: false };
        (e.target as Element).setPointerCapture?.(e.pointerId);
      }
    } else if (u.tool === 'exit') {
      let id = '';
      edit((p) => {
        const n = addNode(p, 'exit', 'waste', at0.x, at0.y);
        n.label = 'Waste exit';
        id = n.id;
      });
      u.select({ kind: 'node', id });
    } else if (u.tool === 'marker') {
      if (!u.markerPanel) return;
      let id = '';
      edit((p) => {
        id = addPlumbMarker(p, u.markerPanel!, at0.x, at0.y).id;
      });
      u.select({ kind: 'marker', id });
      u.setMarkerPanel(null);
    } else if (u.tool === 'pipe') {
      const draft = u.pipeDraft;
      if (!draft) {
        const res = endAt(hit, at0, null);
        if (typeof res === 'string') return notify(res, 'error');
        if (!res) return notify('Start a pipe on a connection of a fixture (the coloured dot), on a plumbing panel, or on another pipe.', 'info');
        u.setPipeDraft({ from: res.end, service: res.service, bends: [] });
        return;
      }
      const res = endAt(hit, at0, draft.service);
      if (typeof res === 'string') return notify(res, 'error');
      if (res) return finishPipe(res, at0);
      notify('Click a connection, junction, panel or pipe to finish: the pipe is only linked, and the Route button designs its path.', 'info');
    } else if (u.tool === 'junction' || u.tool === 'valve' || u.tool === 'meter' || u.tool === 'check' || u.tool === 'cleanout') {
      if (hit?.kind !== 'p') return notify('Click on a pipe to put it there.', 'info');
      const p = pl?.pipes.find((x) => x.id === hit.id);
      if (!p) return;
      if (u.tool === 'cleanout' && p.service !== 'waste') return notify('A clean-out is for drains.', 'error');
      if (u.tool === 'check' && p.service === 'waste') return notify('A check valve is for supply pipes.', 'error');
      let id = '';
      edit((pp) => {
        const n = splitPipe(pp, p.id, at0, u.tool as PlumbNode['kind']);
        id = n?.id ?? '';
      });
      if (id) u.select({ kind: 'node', id });
    }
  };

  const onMove = (e: RPointerEvent<SVGSVGElement>) => {
    const at = toWorld(e.clientX, e.clientY);
    setCursor(at);
    const d = drag.current;
    if (!d) return;
    if (d.type === 'pan') {
      if (!d.started && Math.hypot(e.clientX - d.sx, e.clientY - d.sy) < 4) return;
      d.started = true;
      set({ x: d.ox + (e.clientX - d.sx), y: d.oy + (e.clientY - d.sy), z: vpRef.current.z });
      return;
    }
    const dx = (e.clientX - d.sx) / vpRef.current.z;
    const dy = (e.clientY - d.sy) / vpRef.current.z;
    if (d.type === 'move' && d.hit) {
      if (!d.started && Math.hypot(dx, dy) * vpRef.current.z < 4) return;
      if (!d.started) {
        useStore.getState().checkpoint();
        d.started = true;
      }
      const nx = Math.round(d.ox + dx);
      const ny = Math.round(d.oy + dy);
      edit((p) => {
        const pp = p.plumbing!;
        const item = d.hit!.kind === 'x' ? pp.fixtures.find((f) => f.id === d.hit!.id) : d.hit!.kind === 'n' ? pp.nodes.find((n) => n.id === d.hit!.id) : pp.markers.find((m) => m.id === d.hit!.id);
        if (item) {
          item.x = nx;
          item.y = ny;
        }
      }, false);
    } else if (d.type === 'bend' && d.hit) {
      if (!d.started) return;
      const idx = Number(d.hit.extra);
      const nx = d.ox + dx;
      const ny = d.oy + dy;
      const pt = { x: Math.round(nx), y: Math.round(ny) };
      edit((p) => {
        const pp = p.plumbing!.pipes.find((x) => x.id === d.hit!.id);
        if (pp?.bends?.[idx]) (pp.bends[idx] = pt), delete pp.route;
      }, false);
    }
  };

  const onUp = () => {
    drag.current = null;
  };

  const onDouble = (e: React.MouseEvent) => {
    const hit = hitOf(e.target);
    if (hit?.kind === 'b') {
      edit((p) => {
        const pp = p.plumbing?.pipes.find((x) => x.id === hit.id);
        if (pp?.bends) (pp.bends.splice(Number(hit.extra), 1), delete pp.route);
        if (pp && !pp.bends?.length) delete pp.bends;
      });
    } else if (hit?.kind === 'n') {
      edit((p) => {
        const n = p.plumbing?.nodes.find((x) => x.id === hit.id);
        if (n && n.kind === 'valve') n.open = n.open === false;
      });
    } else if (ui.pipeDraft && ui.pipeDraft.bends.length) {
      ui.setPipeDraft(null);
    }
  };

  const draft = ui.pipeDraft;
  const draftStart = draft ? startOf(draft.from, draft.service) : undefined;
  const draftPts = draft && draftStart ? [draftStart, ...draft.bends] : [];
  const ghost = cursor && draftPts.length ? cursor : null;
  const selPipe = sel.kind === 'pipe' ? pl?.pipes.find((p) => p.id === sel.id && p.routed !== false) : undefined;

  return (
    <div className={`floor-wrap ${ui.tool === 'pan' ? 'pan' : ui.tool === 'select' ? '' : 'cross'}`} ref={wrapRef}>
      <svg ref={svgRef} className="floor-canvas" role="img" aria-label={`Plumbing of ${plan.name}`} onPointerDown={onDown} onPointerMove={onMove} onPointerUp={onUp} onPointerCancel={onUp} onPointerLeave={() => setCursor(null)} onContextMenu={(e) => e.preventDefault()} onDoubleClick={onDouble}>
        <defs>
          <pattern id="plumb-grid" width="40" height="40" patternUnits="userSpaceOnUse">
            <path d="M40 0H0V40" fill="none" stroke="#c9d1d9" strokeWidth={1} />
          </pattern>
        </defs>
        <g transform={`translate(${vp.x} ${vp.y}) scale(${vp.z})`}>
          <rect x={0} y={0} width={dims.w} height={dims.h} fill="#ffffff" stroke="#9aa4af" strokeWidth={k} />
          {plan.image ? <image href={plan.image.data} x={0} y={0} width={dims.w} height={dims.h} preserveAspectRatio="none" opacity={0.45} /> : <rect x={0} y={0} width={dims.w} height={dims.h} fill="url(#plumb-grid)" />}
          {plan.shapes.map((s) => (s.type === 'rect' ? <rect key={s.id} x={s.x} y={s.y} width={s.w} height={s.h} fill={s.fill === 'none' ? 'none' : s.fill} fillOpacity={s.fillOpacity * 0.5} stroke={s.stroke} strokeWidth={s.strokeWidth} opacity={0.5} pointerEvents="none" /> : s.type === 'line' ? <line key={s.id} x1={s.x} y1={s.y} x2={s.x + s.w} y2={s.y + s.h} stroke={s.stroke} strokeWidth={s.strokeWidth} opacity={0.5} pointerEvents="none" /> : s.type === 'text' ? <text key={s.id} x={s.x} y={s.y} fill={s.stroke} fontSize={s.fontSize ?? 28} opacity={0.5} pointerEvents="none">{s.text}</text> : null))}
          <g pointerEvents="none">
            {objVisibility(floorUI, plan.id, 'walls') !== 'hide' && <WallsLayer plan={plan} k={k} selectedWalls={new Set()} selectedOpening={null} faded={!project.stage || objVisibility(floorUI, plan.id, 'walls') === 'fade'} showHandles={false} ghost={null} />}
            <StairsLayer plan={plan} plans={project.floorPlans} k={k} selected={null} />
          </g>
          {/* what the pipes serve: the furniture, and the suggested water and drain connections to accept or reject (one workspace for the stage) */}
          <g pointerEvents="none">
            {objVisibility(floorUI, plan.id, 'objects') !== 'hide' && <ObjectsLayer plan={plan} project={project} k={k} selected={null} faded={!project.stage || objVisibility(floorUI, plan.id, 'objects') === 'fade'} handles={false} hidden={() => false} />}
          </g>
          {(plan.suggestions ?? []).some((q) => suggestionStage(q) === STAGE.plumbing) && (
            <SuggestionsLayer
              plan={{ ...plan, suggestions: (plan.suggestions ?? []).filter((q) => suggestionStage(q) === STAGE.plumbing) }}
              k={k}
              selected={floorUI.selection.kind === 'suggestion' ? floorUI.selection.id : null}
              labels={vp.z >= 0.9}
            />
          )}

          {/* the cables of the plan, faint, as routed */}
          {(() => {
            const circuits = plan.circuits.filter((c) => !isGhost(project, linkStage(c)));
            if (!circuits.length) return null;
            const items = circuits.flatMap((c) => circuitPaths(plan, c).map((pts, i) => ({ c, line: { group: `${c.id}:${i}`, pts } })));
            const laid: LaidCable[] = items.map((x) => ({ pts: x.line.pts, hops: [] }));
            return (
              <g pointerEvents="none" opacity={0.55}>
                {laid.map((l, n) => (
                  <g key={n}>
                    <path d={hopPaths(l).base} fill="none" stroke="#6b7280" strokeWidth={1.6 * k} strokeLinejoin="round" strokeDasharray={items[n].c.routed === false ? `${3 * k} ${3 * k}` : undefined} />
                    {hopPaths(l).arches.map((d, i) => (
                      <path key={i} d={d} fill="none" stroke="#6b7280" strokeWidth={1.6 * k} />
                    ))}
                  </g>
                ))}
              </g>
            );
          })()}

          {/* pipes: wide transparent line to click, the pipe itself, its diameter; where pipes cross, one goes over the other (a drain never does) */}
          {(pl?.pipes ?? []).map((p) => {
            const path = pipePath(plan, p);
            if (!path) return null;
            const laidP = laidPipes.get(p.id);
            const hopD = laidP?.hops.length ? hopPaths(laidP, 6).base : null;
            const info = serviceInfo(p.service);
            const selected = sel.kind === 'pipe' && sel.id === p.id;
            const pts = path.map((q) => `${q.x},${q.y}`).join(' ');
            const mid = path[Math.floor((path.length - 1) / 2)];
            const next = path[Math.floor((path.length - 1) / 2) + 1];
            const w = (p.routed === false ? 0.6 : 1) * Math.max(2.4, Math.min(8, p.dn / 9)) * Math.max(0.6, Math.min(2, k * 1.4));
            return (
              <g key={p.id} data-hit={`p:${p.id}`}>
                <polyline points={pts} fill="none" stroke="transparent" strokeWidth={Math.max(w + 8 * k, 12 * k)} strokeLinejoin="round" pointerEvents="stroke" />
                {hopD ? (
                  <path d={hopD} fill="none" stroke={selected ? '#1d4ed8' : info.color} strokeWidth={w + (selected ? 2 * k : 0)} strokeLinejoin="round" strokeLinecap="round" strokeDasharray={p.service === 'waste' ? `${10 * k} ${4 * k}` : undefined} opacity={0.92} pointerEvents="none" />
                ) : (
                  <polyline points={pts} fill="none" stroke={selected ? '#1d4ed8' : info.color} strokeWidth={w + (selected ? 2 * k : 0)} strokeLinejoin="round" strokeLinecap="round" strokeDasharray={p.routed === false ? `${5 * k} ${5 * k}` : p.service === 'waste' ? `${10 * k} ${4 * k}` : undefined} opacity={0.92} pointerEvents="none" />
                )}
                {(selected || vp.z > 1.3) && next && (
                  <text x={(mid.x + next.x) / 2} y={(mid.y + next.y) / 2 - 5 * k} fontSize={11 * k} textAnchor="middle" fill={info.color} stroke="#ffffff" strokeWidth={3 * k} paintOrder="stroke" fontFamily="Helvetica, Arial, sans-serif" pointerEvents="none">
                    {pipeMaterial(p.material).short} Ø{p.dn}
                  </text>
                )}
              </g>
            );
          })}

          {(pl?.pipes ?? []).map((p) => {
            const l = laidPipes.get(p.id);
            if (!l?.hops.length) return null;
            const info = serviceInfo(p.service);
            const w = Math.max(2.4, Math.min(8, p.dn / 9)) * Math.max(0.6, Math.min(2, k * 1.4));
            return (
              <g key={`h${p.id}`} pointerEvents="none">
                {hopPaths(l, 6).arches.map((d, i) => (
                  <path key={i} d={d} fill="none" stroke={info.color} strokeWidth={w} strokeLinecap="round" opacity={0.92} />
                ))}
              </g>
            );
          })}

          {/* markers of plumbing panels */}
          {(pl?.markers ?? []).map((m) => {
            const panel = project.plumbingPanels?.find((q) => q.id === m.panelId);
            const rr = r * 1.2;
            const selected = sel.kind === 'marker' && sel.id === m.id;
            const riser = !!mainPlumbMarker(project.floorPlans, plan, m);
            return (
              <g key={m.id} transform={`translate(${m.x} ${m.y})`} data-hit={`m:${m.id}`} style={{ cursor: ui.tool === 'select' ? 'move' : undefined }}>
                <rect x={-rr} y={-rr} width={rr * 2} height={rr * 2} rx={rr * 0.25} fill={riser ? '#475569' : '#0f4c81'} stroke={selected ? '#1d4ed8' : '#ffffff'} strokeWidth={(selected ? 2.4 : 1.6) * (rr / 13)} strokeDasharray={riser ? `${rr * 0.35} ${rr * 0.2}` : undefined} />
                <path d={`M0 ${-rr * 0.65}q${rr * 0.5} ${rr * 0.7} 0 ${rr * 0.9}q${-rr * 0.5} ${-rr * 0.2} 0 ${-rr * 0.9}z`} fill="#bae6fd" />
                {(['cold', 'hot', 'waste'] as const).map((s) => {
                  const o = markerOffset(s, rr);
                  return <circle key={s} cx={o.x} cy={o.y} r={rr * 0.2} fill={serviceInfo(s).color} stroke="#ffffff" strokeWidth={rr * 0.06} data-hit={`m:${m.id}`} />;
                })}
                <text y={rr * 2.2} fontSize={rr * 0.85} textAnchor="middle" fontWeight="bold" fill="#111827" stroke="#ffffff" strokeWidth={rr * 0.3} paintOrder="stroke" fontFamily="Helvetica, Arial, sans-serif" pointerEvents="none">
                  {panel?.name ?? 'Plumbing panel'}{riser ? ' (riser)' : ''}
                </text>
              </g>
            );
          })}

          {/* junctions, valves, meters */}
          {(pl?.nodes ?? []).map((n) => {
            const selected = sel.kind === 'node' && sel.id === n.id;
            const col = serviceInfo(n.service).color;
            const rr = (n.kind === 'junction' ? 5 : n.kind === 'exit' ? 12 : 9) * Math.max(0.8, Math.min(2, k * 1.4));
            return (
              <g key={n.id} transform={`translate(${n.x} ${n.y})`} data-hit={`n:${n.id}`} style={{ cursor: ui.tool === 'select' ? 'move' : undefined }}>
                {n.kind === 'exit' ? (
                  <g>
                    <circle r={rr} fill="#ffffff" stroke={selected ? '#1d4ed8' : col} strokeWidth={2.5 * k * 1.4} />
                    <path d={`M0 ${-rr * 0.6}V${rr * 0.5}M${-rr * 0.4} ${rr * 0.1}L0 ${rr * 0.55}L${rr * 0.4} ${rr * 0.1}`} fill="none" stroke={col} strokeWidth={k * 1.8} pointerEvents="none" />
                  </g>
                ) : n.kind === 'junction' ? (
                  <circle r={rr} fill={col} stroke={selected ? '#1d4ed8' : '#ffffff'} strokeWidth={1.6 * k * 1.4} />
                ) : (
                  <g>
                    <rect x={-rr} y={-rr} width={rr * 2} height={rr * 2} rx={rr * 0.3} fill="#ffffff" stroke={selected ? '#1d4ed8' : col} strokeWidth={2 * k * 1.4} />
                    {n.kind === 'valve' && <path d={`M${-rr * 0.6} ${-rr * 0.6}L${rr * 0.6} ${rr * 0.6}V${-rr * 0.6}L${-rr * 0.6} ${rr * 0.6}z`} fill={n.open === false ? '#fecaca' : '#ffffff'} stroke="#1f2937" strokeWidth={k * 1.2} pointerEvents="none" />}
                    {n.kind === 'meter' && <text y={rr * 0.35} fontSize={rr * 1.1} textAnchor="middle" fontWeight="bold" fill={col} pointerEvents="none">m³</text>}
                    {n.kind === 'check' && <path d={`M${-rr * 0.5} ${-rr * 0.6}L${rr * 0.5} 0L${-rr * 0.5} ${rr * 0.6}zM${rr * 0.65} ${-rr * 0.6}V${rr * 0.6}`} fill="#ffffff" stroke="#1f2937" strokeWidth={k * 1.2} pointerEvents="none" />}
                    {n.kind === 'cleanout' && <text y={rr * 0.35} fontSize={rr * 0.9} textAnchor="middle" fontWeight="bold" fill={col} pointerEvents="none">CO</text>}
                  </g>
                )}
                {vp.z > 0.5 && n.kind !== 'junction' && (
                  <text y={rr * 2.1} fontSize={10 * k * 1.3} textAnchor="middle" fill="#111827" stroke="#ffffff" strokeWidth={3 * k} paintOrder="stroke" pointerEvents="none">
                    {n.label || NODE_LABEL[n.kind]}
                  </text>
                )}
              </g>
            );
          })}

          {/* fixtures with their connections */}
          {(pl?.fixtures ?? []).map((f) => {
            const selected = sel.kind === 'fixture' && sel.id === f.id;
            const rr = r * Math.max(0.9, k);
            return (
              <g key={f.id} transform={`translate(${f.x} ${f.y})`} style={{ cursor: ui.tool === 'select' ? 'move' : undefined }}>
                <g data-hit={`x:${f.id}`}>
                  {/* the device itself is not drawn: only where its pipes end, and the name */}
                  <circle r={rr * 1.35} fill="transparent" stroke={selected ? '#1d4ed8' : 'none'} strokeWidth={rr * 0.12} strokeDasharray={`${rr * 0.3} ${rr * 0.2}`} />
                </g>
                {fixtureConnections(f).map((c) => {
                  // exactly where the fitting comes out of the wall, and pointing out of it: the pipe arrives from inside the wall
                  const pl2 = endPlace(plan, f, c.service);
                  const o = { x: pl2.pos.x - f.x, y: pl2.pos.y - f.y };
                  const dirOut = { x: -pl2.normal.x, y: -pl2.normal.y };
                  const used = !connectionFree(plumbingOf(plan), f.id, c.service);
                  const col = serviceInfo(c.service).color;
                  return (
                    <g key={c.service} transform={`translate(${o.x} ${o.y})`} data-hit={`c:${f.id}:${c.service}`} style={{ cursor: 'crosshair' }}>
                      <EndSymbol r={rr * 0.42} color={col} flow={endFlow(f, c.service)} dir={dirOut} used={used} />
                      <circle r={rr * 0.8} fill="transparent" />
                      <title>{`${f.label} ${c.label.toLowerCase()}: ${endFlow(f, c.service) === 'in' ? 'comes in' : 'goes out'}`}</title>
                    </g>
                  );
                })}
                <text y={-rr * 1.5} fontSize={rr * 0.9} textAnchor="middle" fontWeight="bold" fill="#111827" stroke="#ffffff" strokeWidth={rr * 0.3} paintOrder="stroke" fontFamily="Helvetica, Arial, sans-serif" pointerEvents="none">
                  {f.label}
                </text>
                <title>{`${f.label}: ${fixtureName(f)}`}</title>
              </g>
            );
          })}

          {/* handles of the selected pipe */}
          {selPipe && (() => {
            const path = pipePath(plan, selPipe);
            if (!path) return null;
            return (
              <g>
                {path.slice(0, -1).map((a, i) => (
                  <circle key={`m${i}`} cx={(a.x + path[i + 1].x) / 2} cy={(a.y + path[i + 1].y) / 2} r={4 * k * 1.3} fill="#ffffff" fillOpacity={0.8} stroke="#1d4ed8" strokeWidth={k * 1.4} data-hit={`mid:${selPipe.id}:${i}`} style={{ cursor: 'copy' }}><title>Drag to add a bend</title></circle>
                ))}
                {(selPipe.bends ?? []).map((b, i) => (
                  <circle key={`b${i}`} cx={b.x} cy={b.y} r={5.5 * k * 1.3} fill="#1d4ed8" stroke="#ffffff" strokeWidth={k * 1.6} data-hit={`b:${selPipe.id}:${i}`} style={{ cursor: 'move' }}><title>Drag to move, double-click to remove</title></circle>
                ))}
              </g>
            );
          })()}

          {/* the pipe being drawn */}
          {draft && draftPts.length > 0 && (
            <g pointerEvents="none">
              <polyline points={[...draftPts, ...(ghost ? [ghost] : [])].map((q) => `${q.x},${q.y}`).join(' ')} fill="none" stroke={serviceInfo(draft.service).color} strokeWidth={3 * k * 1.4} strokeDasharray={`${6 * k} ${4 * k}`} />
              {draft.bends.map((b, i) => <circle key={i} cx={b.x} cy={b.y} r={3.5 * k * 1.3} fill={serviceInfo(draft.service).color} />)}
            </g>
          )}
        </g>
      </svg>
      <div className="floor-hint">
        {ui.tool === 'pipe' ? (draft ? 'Click the connection, junction, panel or pipe it goes to. It is a dashed link until you press Route. Esc = cancel.' : 'Click a coloured connection of a fixture, a panel or a pipe to start.') : ui.tool === 'marker' ? 'Click the plan to place the plumbing panel.' : ui.tool === 'exit' ? 'Click the plan where the waste leaves the building (sewer, septic tank, soakaway). Then pipe the drains to it.' : ui.tool === 'select' ? 'Drag junctions and panels (the ends of a floor plan object stay where the object puts them); select a pipe to move its bends. Start a pipe from a coloured dot.' : 'Click a pipe to put it there.'}
      </div>
    </div>
  );
}
