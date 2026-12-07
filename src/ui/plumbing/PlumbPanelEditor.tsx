// Inside a plumbing panel: devices on a board, pipes between their ports, and (while simulating) the water in them.
import { useEffect, useMemo, useRef, useState, type PointerEvent as RPointerEvent } from 'react';
import { connectPorts, createDevice, devicePorts, deviceSize, panelSize, plumbDef, portGeometry, portService, removeDevice, deviceTitle } from '../../model/plumbDevices';
import { clusterOf, joinTouching, pipeSpecFor, rotateCluster, snapCluster, unjoin } from '../../model/plumbAssembly';
import { connLabel } from '../../model/plumbConn';
import { deviceDepth } from '../../model/plumbModels';
import { pipeMaterial, serviceInfo } from '../../model/plumbing';
import { simulatePlumbing } from '../../model/plumbSim';
import type { PlumbDevice, PlumbPanel, PlumbPanelPipe, PlumbService, Vec } from '../../model/types';
import { useStore } from '../../store/store';
import { ModelFront } from './ModelFront';
import { DeviceGlyph } from './PlumbGlyphs';
import { NO_SEL, usePlumbUI } from './plumbState';
import { useCanvasView } from './useCanvasView';

const STUB = 30;
const GRID = 10;
type Hit = { kind: 'd' | 'port' | 'q'; id: string; port?: string };
const hitOf = (t: EventTarget | null): Hit | null => {
  let el = t as Element | null;
  while (el && el.getAttribute) {
    const h = el.getAttribute('data-hit');
    if (h) {
      const [kind, id, port] = h.split(':');
      return { kind: kind as Hit['kind'], id, port };
    }
    el = el.parentElement;
  }
  return null;
};

/** The route of a pipe between two ports: out of each port by a stub, then straight across with at most two bends. */
export function routePanelPipe(panel: PlumbPanel, p: PlumbPanelPipe): Vec[] | null {
  const da = panel.devices.find((d) => d.id === p.from.device);
  const db = panel.devices.find((d) => d.id === p.to.device);
  const a = da && portGeometry(da, p.from.port);
  const b = db && portGeometry(db, p.to.port);
  if (!a || !b) return null;
  const sa = { x: a.at.x + a.dir.x * STUB, y: a.at.y + a.dir.y * STUB };
  const sb = { x: b.at.x + b.dir.x * STUB, y: b.at.y + b.dir.y * STUB };
  const mid: Vec[] = [];
  if (p.nodes && p.nodes.length) {
    for (const n of p.nodes) mid.push(n);
  } else if (sa.x !== sb.x && sa.y !== sb.y) {
    // leave horizontally when the port faces sideways, else vertically; meet halfway
    if (a.dir.x !== 0) {
      const mx = Math.round((sa.x + sb.x) / 2 / GRID) * GRID;
      mid.push({ x: mx, y: sa.y }, { x: mx, y: sb.y });
    } else {
      const my = Math.round((sa.y + sb.y) / 2 / GRID) * GRID;
      mid.push({ x: sa.x, y: my }, { x: sb.x, y: my });
    }
  }
  return [a.at, sa, ...mid, sb, b.at];
}

export function PlumbPanelEditor() {
  const project = useStore((s) => s.project);
  const ui = usePlumbUI();
  const panel = project.plumbingPanels?.find((p) => p.id === ui.panelId) ?? project.plumbingPanels?.[0];
  const svgRef = useRef<SVGSVGElement>(null);
  const wrapRef = useRef<HTMLDivElement>(null);
  const panelRef = useRef(panel);
  panelRef.current = panel;
  const uiRef = useRef(ui);
  uiRef.current = ui;

  const bounds = useMemo(() => {
    const b = panel ? panelSize(panel) : { w: 900, h: 600 };
    let w = b.w;
    let h = b.h;
    for (const d of panel?.devices ?? []) {
      const s = deviceSize(d);
      w = Math.max(w, d.x + s.w + 40);
      h = Math.max(h, d.y + s.h + 40);
    }
    return { w, h };
  }, [panel]);
  const { vp, vpRef, set, toWorld } = useCanvasView(panel?.id, bounds, svgRef, wrapRef);
  const [cursor, setCursor] = useState<Vec | null>(null);
  const drag = useRef<{ type: 'move' | 'pan'; id?: string; sx: number; sy: number; ox: number; oy: number; started: boolean; group?: Map<string, Vec> } | null>(null);
  const [snapTo, setSnapTo] = useState<Vec | null>(null);
  const flow = useMemo(() => (panel && ui.sim ? simulatePlumbing(project, panel) : null), [project, panel, ui.sim]);

  const edit = (fn: (p: PlumbPanel) => void, record = true) => {
    const id = panelRef.current?.id;
    useStore.getState().mutate((d) => {
      const p = d.plumbingPanels?.find((x) => x.id === id);
      if (p) fn(p);
    }, record);
  };
  const notify = useStore.getState().notify;

  useEffect(() => {
    const onKey = (e: KeyboardEvent) => {
      const t = e.target as HTMLElement | null;
      if (t && (t.tagName === 'INPUT' || t.tagName === 'TEXTAREA' || t.tagName === 'SELECT')) return;
      const u = uiRef.current;
      if (u.mode !== 'panel') return;
      if (e.key === 'Escape') {
        u.setPortDraft(null);
        u.setTool('select');
        u.select(NO_SEL);
      } else if ((e.key === 'Delete' || e.key === 'Backspace') && u.selection.id) {
        e.preventDefault();
        const s = u.selection;
        edit((p) => {
          if (s.kind === 'device') {
            if (p.devices.find((d) => d.id === s.id)?.link) return; // the pipe end of a plan pipe goes with its pipe
            removeDevice(p, s.id!);
          } else if (s.kind === 'ppipe') p.pipes = p.pipes.filter((q) => q.id !== s.id);
        });
        u.select(NO_SEL);
      } else if (e.key.toLowerCase() === 'r' && u.selection.kind === 'device' && u.selection.id) {
        const id = u.selection.id;
        edit((p) => rotateCluster(p, id));
      }
    };
    window.addEventListener('keydown', onKey);
    return () => window.removeEventListener('keydown', onKey);
  });

  if (!panel) return <div className="floor-empty"><p>Add a plumbing panel (the plus in the left list) to place valves, collectors and meters.</p></div>;
  const sel = ui.selection;

  const startConnection = (d: PlumbDevice, port: string) => {
    const u = uiRef.current;
    if (u.portDraft && !(u.portDraft.device === d.id && u.portDraft.port === port)) {
      const from = panel.devices.find((x) => x.id === u.portDraft!.device);
      if (!from) return u.setPortDraft(null);
      // the service of the pipe: what the ports say, else the chosen one
      const sa = portService(panel, from, u.portDraft.port);
      const sb = portService(panel, d, port);
      const pick = (s: PlumbService | 'any') => (s === 'any' ? null : s);
      const service: PlumbService = pick(sa) ?? pick(sb) ?? u.service;
      // a press end or a drain socket says what pipe goes on it
      const conn = (dev: PlumbDevice, pid: string) => devicePorts(dev).find((q) => q.id === pid)!.conn;
      const spec = { ...u.spec[service], ...pipeSpecFor(conn(from, u.portDraft.port), conn(d, port), u.spec[service]) };
      let msg: string | null = null;
      edit((p) => {
        msg = connectPorts(p, u.portDraft!, { device: d.id, port }, { service, ...spec }, { strict: true });
      });
      if (msg) notify(msg, 'error');
      u.setPortDraft(null);
    } else u.setPortDraft({ device: d.id, port });
  };

  const onDown = (e: RPointerEvent<SVGSVGElement>) => {
    if (e.button === 2 || e.button === 1 || ui.tool === 'pan') {
      drag.current = { type: 'pan', sx: e.clientX, sy: e.clientY, ox: vp.x, oy: vp.y, started: true };
      (e.target as Element).setPointerCapture?.(e.pointerId);
      return;
    }
    if (e.button !== 0) return;
    const hit = hitOf(e.target);
    const at = toWorld(e.clientX, e.clientY);
    const u = uiRef.current;
    if (hit?.kind === 'port') {
      const d = panel.devices.find((x) => x.id === hit.id);
      if (d) startConnection(d, hit.port!);
      return;
    }
    if (u.tool === 'device') {
      let id = '';
      const def = plumbDef(u.deviceKind);
      if (!def) return;
      edit((p) => {
        const dev = createDevice(u.deviceKind, 0, 0);
        const sz = deviceSize(dev);
        dev.x = Math.max(0, Math.round((at.x - sz.w / 2) / GRID) * GRID);
        dev.y = Math.max(0, Math.round((at.y - sz.h / 2) / GRID) * GRID);
        p.devices.push(dev);
        id = dev.id;
        // next to a part it screws into: it snaps on and stays
        const v = snapCluster(p, new Set([dev.id]));
        if (v) {
          dev.x += v.x;
          dev.y += v.y;
          joinTouching(p, new Set([dev.id]));
        }
      });
      u.select({ kind: 'device', id });
      return;
    }
    if (hit?.kind === 'd') {
      const d = panel.devices.find((x) => x.id === hit.id);
      if (!d) return;
      u.select({ kind: 'device', id: d.id });
      // Alt takes the part out of what it is screwed to; else the whole assembly moves
      if (e.altKey && clusterOf(panel, d.id).size > 1) edit((p) => void unjoin(p, d.id));
      const ids = e.altKey ? new Set([d.id]) : clusterOf(panel, d.id);
      drag.current = { type: 'move', id: d.id, sx: e.clientX, sy: e.clientY, ox: d.x, oy: d.y, started: false, group: new Map(panel.devices.filter((x) => ids.has(x.id)).map((x) => [x.id, { x: x.x, y: x.y }])) };
      (e.target as Element).setPointerCapture?.(e.pointerId);
    } else if (hit?.kind === 'q') u.select({ kind: 'ppipe', id: hit.id });
    else {
      u.select(NO_SEL);
      u.setPortDraft(null);
      drag.current = { type: 'pan', sx: e.clientX, sy: e.clientY, ox: vp.x, oy: vp.y, started: false };
      (e.target as Element).setPointerCapture?.(e.pointerId);
    }
  };

  const onMove = (e: RPointerEvent<SVGSVGElement>) => {
    setCursor(toWorld(e.clientX, e.clientY));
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
    if (!d.started && Math.hypot(dx, dy) * vpRef.current.z < 4) return;
    if (!d.started) {
      useStore.getState().checkpoint();
      d.started = true;
    }
    edit((p) => {
      const lead = p.devices.find((x) => x.id === d.id);
      if (!lead || !d.group) return;
      const sz = panelSize(p);
      const ls = deviceSize(lead);
      let mx = Math.round(dx / GRID) * GRID;
      let my = Math.round(dy / GRID) * GRID;
      // the leader stays on the board
      mx = Math.min(Math.max(mx, -d.ox), Math.max(0, sz.w - ls.w) - d.ox);
      my = Math.min(Math.max(my, -d.oy), Math.max(0, sz.h - ls.h) - d.oy);
      for (const x of p.devices) {
        const o = d.group.get(x.id);
        if (o) {
          x.x = o.x + mx;
          x.y = o.y + my;
        }
      }
      // a thread near the thread it screws into pulls the group onto it (Alt: free)
      const v = e.altKey ? null : snapCluster(p, new Set(d.group.keys()));
      if (v) for (const x of p.devices) if (d.group.has(x.id)) (x.x += v.x), (x.y += v.y);
      setSnapTo(v ? { x: lead.x, y: lead.y } : null);
    }, false);
  };
  const onUp = () => {
    const d = drag.current;
    drag.current = null;
    setSnapTo(null);
    if (d?.type === 'move' && d.started && d.group) edit((p) => void joinTouching(p, new Set(d.group!.keys())), false);
  };

  const onDouble = (e: React.MouseEvent) => {
    const hit = hitOf(e.target);
    if (hit?.kind !== 'd') return;
    // a valve opens and closes, a powered device switches on and off
    edit((p) => {
      const d = p.devices.find((x) => x.id === hit.id);
      if (d && (plumbDef(d.kind)?.switchable || d.kind === 'inlet')) d.on = !d.on;
    });
  };

  const board = panelSize(panel);
  const tooDeep = panel.devices.filter((d) => !d.link && deviceDepth(d) > board.d);
  const draftDevice = ui.portDraft && panel.devices.find((d) => d.id === ui.portDraft!.device);
  const draftGeo = draftDevice && portGeometry(draftDevice, ui.portDraft!.port);

  return (
    <div className={`floor-wrap ${ui.tool === 'pan' ? 'pan' : ui.tool === 'select' ? '' : 'cross'}`} ref={wrapRef}>
      <svg ref={svgRef} className="floor-canvas" role="img" aria-label={`Plumbing panel ${panel.name}`} onPointerDown={onDown} onPointerMove={onMove} onPointerUp={onUp} onPointerCancel={onUp} onPointerLeave={() => setCursor(null)} onContextMenu={(e) => e.preventDefault()} onDoubleClick={onDouble}>
        <defs>
          <pattern id="plumb-board" width="20" height="20" patternUnits="userSpaceOnUse">
            <path d="M20 0H0V20" fill="none" stroke="#dde3ea" strokeWidth={0.8} />
          </pattern>
          <style>{`@keyframes plumb-flow{to{stroke-dashoffset:-24}} .plumb-flow{animation:plumb-flow 1.2s linear infinite}`}</style>
        </defs>
        <g transform={`translate(${vp.x} ${vp.y}) scale(${vp.z})`}>
          <rect x={0} y={0} width={bounds.w} height={bounds.h} fill="#eef1f4" />
          <rect x={0} y={0} width={board.w} height={board.h} fill="#f8fafc" stroke="#475569" strokeWidth={2 / vp.z} />
          <rect x={0} y={0} width={board.w} height={board.h} fill="url(#plumb-board)" />
          <text x={board.w / 2} y={-8} fontSize={14} textAnchor="middle" fill="#475569" fontFamily="Helvetica, Arial, sans-serif" pointerEvents="none">
            {board.w} x {board.h} mm, {board.d} mm deep
          </text>

          {panel.pipes.filter((p) => !p.rigid).map((p) => {
            const path = routePanelPipe(panel, p);
            if (!path) return null;
            const info = serviceInfo(p.service);
            const selected = sel.kind === 'ppipe' && sel.id === p.id;
            const lpm = flow?.pipeFlow[p.id];
            const wet = flow && (flow.wet.has(`${p.from.device}:${p.from.port}`) || flow.wet.has(`${p.to.device}:${p.to.port}`)) && p.service !== 'waste';
            const pts = path.map((q) => `${q.x},${q.y}`).join(' ');
            const w = Math.max(6, Math.min(60, p.dn));
            const m = path[Math.floor(path.length / 2)];
            return (
              <g key={p.id} data-hit={`q:${p.id}`}>
                <polyline points={pts} fill="none" stroke="transparent" strokeWidth={14} pointerEvents="stroke" />
                <polyline points={pts} fill="none" stroke={selected ? '#1d4ed8' : info.color} strokeWidth={w} strokeLinejoin="round" strokeLinecap="round" opacity={flow && !wet && p.service !== 'waste' && !lpm ? 0.35 : 1} pointerEvents="none" />
                {(wet || lpm) && <polyline points={pts} fill="none" stroke="#ffffff" strokeOpacity={0.7} strokeWidth={Math.max(1.2, w / 3)} strokeDasharray="6 18" className="plumb-flow" pointerEvents="none" />}
                <text x={m.x + 4} y={m.y - 6} fontSize={12} fill={info.color} stroke="#f8fafc" strokeWidth={3} paintOrder="stroke" fontFamily="Helvetica, Arial, sans-serif" pointerEvents="none">
                  {pipeMaterial(p.material).short} Ø{p.dn}{lpm ? ` · ${lpm.toFixed(0)} L/min` : ''}
                </text>
              </g>
            );
          })}

          {panel.devices.map((d) => {
            const def = plumbDef(d.kind);
            if (!def) return null;
            const base = def.size(d.params);
            const rot = d.rot ?? 0;
            const sz = deviceSize(d);
            const selected = sel.kind === 'device' && sel.id === d.id;
            const lpm = flow?.deviceFlow[d.id];
            const powered = !!def.power;
            return (
              <g key={d.id}>
                <g transform={`translate(${d.x} ${d.y}) rotate(${rot} ${sz.w / 2} ${sz.h / 2}) translate(${rot === 90 || rot === 270 ? (sz.w - base.w) / 2 : 0} ${rot === 90 || rot === 270 ? (sz.h - base.h) / 2 : 0})`} data-hit={`d:${d.id}`} style={{ cursor: 'move' }}>
                  <rect x={-3} y={-3} width={base.w + 6} height={base.h + 6} rx={6} fill={selected ? '#dbeafe' : 'transparent'} stroke={selected ? '#1d4ed8' : 'none'} strokeWidth={1.6} />
                  {d.link ? <DeviceGlyph glyph={def.glyph} w={base.w} h={base.h} d={d} /> : <ModelFront d={d} h={base.h} />}
                  {lpm !== undefined && def.meter && <text x={base.w / 2} y={base.h + 26} fontSize={12} textAnchor="middle" fill="#1d4ed8" fontFamily="Helvetica, Arial, sans-serif">{lpm.toFixed(0)} L/min</text>}
                  <title>{`${deviceTitle(d)}${def.switchable ? ' (double-click to switch)' : ''}`}</title>
                </g>
                {!d.link && (
                  <text x={d.x + sz.w / 2} y={d.y + sz.h + 16} fontSize={13} textAnchor="middle" fill="#111827" stroke="#f8fafc" strokeWidth={3} paintOrder="stroke" fontFamily="Helvetica, Arial, sans-serif" pointerEvents="none">
                    {d.label || def.name}{powered ? ` ⚡${d.on ? '' : ' off'}` : ''}{!d.on && def.switchable === 'valve' ? ' (closed)' : ''}
                  </text>
                )}
                {devicePorts(d).map((pt) => {
                  const g = portGeometry(d, pt.id);
                  if (!g) return null;
                  const used = panel.pipes.some((q) => (q.from.device === d.id && q.from.port === pt.id) || (q.to.device === d.id && q.to.port === pt.id));
                  const col = pt.service === 'any' ? '#64748b' : serviceInfo(pt.service).color;
                  const drafting = ui.portDraft?.device === d.id && ui.portDraft.port === pt.id;
                  const male = pt.conn.t === 'thread' && pt.conn.g === 'm';
                  return (
                    <g key={pt.id} data-hit={`port:${d.id}:${pt.id}`} style={{ cursor: 'crosshair' }}>
                      <circle cx={g.at.x} cy={g.at.y} r={12} fill="transparent" />
                      {pt.conn.t === 'thread' ? (
                        <rect x={g.at.x - 5} y={g.at.y - 5} width={10} height={10} rx={male ? 5 : 1} fill={used ? col : '#ffffff'} stroke={drafting ? '#1d4ed8' : col} strokeWidth={2} />
                      ) : (
                        <circle cx={g.at.x} cy={g.at.y} r={drafting ? 7 : 5.5} fill={used ? col : '#ffffff'} stroke={drafting ? '#1d4ed8' : col} strokeWidth={2} />
                      )}
                      <title>{`${pt.label || pt.id}: ${connLabel(pt.conn)}${pt.service === 'any' ? '' : `, ${pt.service}`}`}</title>
                    </g>
                  );
                })}
              </g>
            );
          })}

          {draftGeo && cursor && (
            <line x1={draftGeo.at.x} y1={draftGeo.at.y} x2={cursor.x} y2={cursor.y} stroke="#1d4ed8" strokeWidth={2.4} strokeDasharray="6 4" pointerEvents="none" />
          )}
        </g>
      </svg>
      <div className="floor-hint">
        {snapTo ? 'Release to screw the parts together.' : ui.portDraft ? 'Click another port to connect the pipe. Esc cancels.' : ui.tool === 'device' ? 'Click the board to place the device.' : 'Drag a part next to one it screws into: it snaps on and they move together (Alt + drag takes it off). Click a round port, then another, to connect a pipe (a square port is a thread: it needs an adapter). Double-click a valve to open or close it. R turns.'}
      </div>
      {tooDeep.length > 0 && (
        <div className="plumb-issues" role="status" style={{ top: 'auto', bottom: 40 }}>
          {tooDeep.slice(0, 3).map((d) => (
            <div key={d.id}>⚠ {deviceTitle(d)} stands {Math.round(deviceDepth(d))} mm out of the board; the panel is {board.d} mm deep.</div>
          ))}
        </div>
      )}
      {flow && flow.issues.length > 0 && (
        <div className="plumb-issues" role="status">
          {flow.issues.slice(0, 4).map((i, n) => (
            <div key={n}>⚠ {i.text}</div>
          ))}
          {flow.issues.length > 4 && <div>… and {flow.issues.length - 4} more</div>}
        </div>
      )}
    </div>
  );
}
