import { useEffect, useMemo, useRef, useState, type PointerEvent as RPointerEvent } from 'react';
import { GRID, dragHandle, edgeAxis, insertStep, insertVertex, moveEdge, moveVertexOrtho, isMirrored, MIRROR_OF, moveShape, moveVertex, nearestEdge, outlineOfFace, removeVertex, resizeConfig, resizeHandle, roundVertex, setEdge, shapeAtPoint, shapeBounds, SOURCE_OF, faceSize, withFaceOutline, snap } from '../../model/artEdit';
import { configFor, drawShapes, faceBackground, outlinePolygon, rectOutline, type Prim } from '../../model/deviceArt';
import { showOptionsFor } from '../../model/customModule';
import { FACE_NAMES, type CustomModule, type DeviceShape, type FaceName, type ShapeKind } from '../../model/types';
import { PrimEl } from '../../render/deviceView';
import { Field, NumberField, TextField } from '../fields';
import { Icon } from '../Icon';
import { previewContext, previewKey, previewTiles, type PreviewState } from './preview';

type Mode = 'shapes' | 'outline';
type Tool = 'select' | ShapeKind;
type Drag =
  | { type: 'move'; id: string; sx: number; sy: number; orig: DeviceShape; started: boolean }
  | { type: 'handle'; id: string; started: boolean }
  | { type: 'vertex'; index: number }
  | { type: 'edge'; index: number; sx: number; sy: number; orig: ReturnType<typeof outlineOfFace> };

const FACE_LABEL: Record<FaceName, string> = { front: 'Front', back: 'Back', left: 'Left', right: 'Right', top: 'Top', bottom: 'Bottom' };
const TOOLS: { id: Tool; icon: string; label: string }[] = [
  { id: 'select', icon: 'select', label: 'Select and move (V)' },
  { id: 'rect', icon: 'rect', label: 'Rectangle (R)' },
  { id: 'circle', icon: 'circle', label: 'Circle (C)' },
  { id: 'line', icon: 'lineShape', label: 'Line (L)' },
  { id: 'text', icon: 'text', label: 'Text (T)' },
  { id: 'polygon', icon: 'shapes', label: 'Polygon (triangle to start from)' },
  { id: 'terminal', icon: 'terminal', label: 'Connection point (terminal)' },
];

/** `#abc` -> `#aabbcc` (input[type=color] needs six digits). */
const hex6 = (v: string, fb = '#888888') => (/^#[0-9a-fA-F]{6}$/.test(v) ? v : /^#[0-9a-fA-F]{3}$/.test(v) ? `#${v[1]}${v[1]}${v[2]}${v[2]}${v[3]}${v[3]}` : fb);

export function ColorField({ value, onChange, allowNone }: { value: string; onChange: (v: string) => void; allowNone?: boolean }) {
  const none = value === 'none' || value === 'transparent';
  return (
    <span className="colorfield">
      <input type="color" aria-label="Colour" value={hex6(value)} disabled={none || value.includes('{{')} onChange={(e) => onChange(e.target.value)} />
      <TextField value={none ? 'none' : value} onCommit={(v) => onChange(/^(#[0-9a-fA-F]{3,8}|none|\{\{[\w.]+#hex\}\})$/.test(v.trim()) ? v.trim() : value)} />
      {allowNone && (
        <label className="check" title="No colour">
          <input type="checkbox" checked={none} onChange={(e) => onChange(e.target.checked ? 'none' : '#888888')} /> none
        </label>
      )}
    </span>
  );
}

export function ArtEditor({ m, setM, preview }: { m: CustomModule; setM: (fn: (m: CustomModule) => CustomModule) => void; preview: PreviewState }) {
  const dev = m.device;
  const art = dev.art;
  const [face, setFace] = useState<FaceName>('front');
  const [mode, setMode] = useState<Mode>('shapes');
  const [tool, setTool] = useState<Tool>('select');
  const [selected, setSelected] = useState<string | null>(null);
  const [vertex, setVertex] = useState<number | null>(null);
  const [ortho, setOrtho] = useState(true);
  const [zoom, setZoom] = useState(1);
  const svgRef = useRef<SVGSVGElement>(null);
  const drag = useRef<Drag | null>(null);
  const [mmPerPx, setMmPerPx] = useState(0.2);

  const key = previewKey(m, preview);
  const cfg = configFor(art, key, undefined);
  const size = faceSize(cfg, face);
  const fa = art.faces[face];
  const outline = outlineOfFace(cfg, face);
  const mirrored = isMirrored(face);
  const tiles = previewTiles(m, preview);
  const polesApply = face !== 'left' && face !== 'right';

  const setArt = (fn: (a: typeof art) => typeof art) => setM((x) => ({ ...x, device: { ...x.device, art: fn(x.device.art) } }));
  const setShapes = (fn: (s: DeviceShape[]) => DeviceShape[]) => setArt((a) => ({ ...a, faces: { ...a.faces, [face]: { ...a.faces[face], shapes: fn(a.faces[face].shapes) } } }));
  const setFace_ = (p: Partial<typeof fa>) => setArt((a) => ({ ...a, faces: { ...a.faces, [face]: { ...a.faces[face], ...p } } }));
  const setCfg = (fn: (c: typeof cfg) => typeof cfg) => setArt((a) => ({ ...a, configs: { ...a.configs, [key]: fn(a.configs[key] ?? cfg) } }));
  const setShape = (id: string, p: Partial<DeviceShape>) => setShapes((l) => l.map((s) => (s.id === id ? { ...s, ...p } : s)));
  const sel = fa.shapes.find((s) => s.id === selected) ?? null;

  // keep the margin of the view a fixed share of the drawing
  const margin = Math.max(4, Math.max(size.w, size.h) * 0.06);
  const vb = { x: -margin, y: -margin, w: size.w + 2 * margin, h: size.h + 2 * margin };
  useEffect(() => {
    const el = svgRef.current;
    if (!el) return;
    const upd = () => setMmPerPx(vb.w / Math.max(1, el.clientWidth));
    upd();
    const ro = new ResizeObserver(upd);
    ro.observe(el);
    return () => ro.disconnect();
  });

  const toMm = (e: { clientX: number; clientY: number }) => {
    const r = svgRef.current!.getBoundingClientRect();
    return { x: vb.x + ((e.clientX - r.left) / r.width) * vb.w, y: vb.y + ((e.clientY - r.top) / r.height) * vb.h };
  };

  // ---- what is drawn
  const prims = useMemo<Prim[]>(() => {
    const base = previewContext(m, preview);
    const axis = dev.tileAxis === 'y' && face === 'front' ? 'y' : 'x';
    return [
      faceBackground(fa, outline, base),
      ...drawShapes(fa.shapes, { ctx: base, tiles: polesApply ? tiles : 0, axis, tile: art.tile, poleCtx: (p) => previewContext(m, preview, p) }),
    ];
  }, [m, preview, face, fa, outline, tiles, polesApply, art.tile, dev.tileAxis]);

  /** The shape under a point: pole shapes are tested in every pole's copy, stretched ones scaled. */
  const shapeUnder = (x: number, y: number): DeviceShape | null => {
    for (let i = fa.shapes.length - 1; i >= 0; i--) {
      const s = fa.shapes[i];
      const variants: { dx: number; dy: number; k: number }[] = [];
      if (s.repeat === 'pole' && polesApply && tiles > 0) for (let p = 0; p < tiles; p++) variants.push({ dx: dev.tileAxis === 'y' && face === 'front' ? 0 : p * art.tile.w, dy: dev.tileAxis === 'y' && face === 'front' ? p * art.tile.h : 0, k: 1 });
      else if (s.repeat === 'stretch' && polesApply && tiles > 1) variants.push({ dx: 0, dy: 0, k: tiles });
      else variants.push({ dx: 0, dy: 0, k: 1 });
      for (const v of variants) {
        const b = shapeBounds(s);
        const x0 = b.x0 * v.k + v.dx - 0.8;
        const x1 = b.x1 * v.k + v.dx + 0.8;
        if (x >= x0 && x <= x1 && y >= b.y0 + v.dy - 0.8 && y <= b.y1 + v.dy + 0.8) return s;
      }
    }
    return null;
  };

  // ---- pointer
  const onDown = (e: RPointerEvent<SVGSVGElement>) => {
    if (e.button !== 0) return;
    const p = toMm(e);
    svgRef.current!.setPointerCapture(e.pointerId);
    if (mode === 'outline') {
      const t = (e.target as Element).closest('[data-vertex]')?.getAttribute('data-vertex');
      if (t !== null && t !== undefined) {
        setVertex(Number(t));
        drag.current = { type: 'vertex', index: Number(t) };
        return;
      }
      const hit = nearestEdge(outline, p.x, p.y, 5 * mmPerPx);
      if (hit && ortho && edgeAxis(outline, hit.index)) {
        // a horizontal or vertical edge is dragged sideways; double-click adds a step
        setVertex(null);
        drag.current = { type: 'edge', index: hit.index, sx: p.x, sy: p.y, orig: outline };
        return;
      }
      if (hit) {
        const next = insertVertex(outline, hit.index, p);
        setArt((a) => ({ ...a, configs: { ...a.configs, [key]: withFaceOutline(a.configs[key] ?? cfg, face, next) } }));
        setVertex(hit.index + 1);
        drag.current = { type: 'vertex', index: hit.index + 1 };
        return;
      }
      setVertex(null);
      return;
    }
    if (tool !== 'select') {
      const s = shapeAtPoint(tool, p.x, p.y, fa.shapes);
      setShapes((l) => [...l, s]);
      setSelected(s.id);
      setTool('select');
      return;
    }
    const handle = (e.target as Element).closest('[data-handle]');
    if (handle && sel) {
      drag.current = { type: 'handle', id: sel.id, started: false };
      return;
    }
    const s = shapeUnder(p.x, p.y);
    setSelected(s?.id ?? null);
    if (s) drag.current = { type: 'move', id: s.id, sx: p.x, sy: p.y, orig: s, started: false };
  };
  const onMove = (e: RPointerEvent<SVGSVGElement>) => {
    const d = drag.current;
    if (!d) return;
    const p = toMm(e);
    if (d.type === 'vertex') {
      const next = ortho ? moveVertexOrtho(outline, d.index, p.x, p.y, size) : moveVertex(outline, d.index, p.x, p.y, size);
      setArt((a) => ({ ...a, configs: { ...a.configs, [key]: withFaceOutline(a.configs[key] ?? cfg, face, next) } }));
    } else if (d.type === 'edge') {
      const next = moveEdge(d.orig, d.index, p.x - d.sx, p.y - d.sy, size);
      setArt((a) => ({ ...a, configs: { ...a.configs, [key]: withFaceOutline(a.configs[key] ?? cfg, face, next) } }));
    } else if (d.type === 'move') {
      // a stretched shape moves by what its drawing moves
      const k = d.orig.repeat === 'stretch' && polesApply && tiles > 1 ? tiles : 1;
      setShape(d.id, { ...moveShape(d.orig, (p.x - d.sx) / k, p.y - d.sy) });
    } else if (d.type === 'handle') {
      const s = fa.shapes.find((x) => x.id === d.id);
      if (s) {
        const k = s.repeat === 'stretch' && polesApply && tiles > 1 ? tiles : 1;
        const pole = s.repeat === 'pole' && polesApply && tiles > 1 ? Math.max(0, Math.min(tiles - 1, Math.floor(p.x / art.tile.w))) : 0;
        const q = dragHandle(s, p.x / k - (s.repeat === 'pole' && dev.tileAxis !== 'y' ? pole * art.tile.w : 0), p.y);
        setShape(d.id, q);
      }
    }
  };
  const onUp = () => {
    drag.current = null;
  };
  const onDouble = (e: { clientX: number; clientY: number }) => {
    if (mode !== 'outline' || mirrored) return;
    const p = toMm(e);
    const hit = nearestEdge(outline, p.x, p.y, 5 * mmPerPx);
    if (!hit) return;
    const next = ortho ? insertStep(outline, hit.index, p) : insertVertex(outline, hit.index, p);
    setArt((a) => ({ ...a, configs: { ...a.configs, [key]: withFaceOutline(a.configs[key] ?? cfg, face, next) } }));
  };

  // ---- keyboard
  useEffect(() => {
    const onKey = (e: KeyboardEvent) => {
      const t = e.target as HTMLElement;
      if (/^(INPUT|TEXTAREA|SELECT)$/.test(t.tagName) || t.isContentEditable) return;
      const k = e.key.toLowerCase();
      if ((k === 'delete' || k === 'backspace') && mode === 'outline' && vertex !== null) {
        e.preventDefault();
        setArt((a) => ({ ...a, configs: { ...a.configs, [key]: withFaceOutline(a.configs[key] ?? cfg, face, removeVertex(outline, vertex)) } }));
        setVertex(null);
      } else if ((k === 'delete' || k === 'backspace') && mode === 'shapes' && selected) {
        e.preventDefault();
        setShapes((l) => l.filter((s) => s.id !== selected));
        setSelected(null);
      } else if (k === 'escape') {
        if (tool !== 'select') setTool('select');
        else (setSelected(null), setVertex(null));
      } else if (mode === 'shapes' && !e.ctrlKey && !e.metaKey) {
        const map: Record<string, Tool> = { v: 'select', r: 'rect', c: 'circle', l: 'line', t: 'text' };
        if (map[k]) setTool(map[k]);
        else if (selected && k.startsWith('arrow')) {
          e.preventDefault();
          const s = fa.shapes.find((x) => x.id === selected);
          if (s) setShape(s.id, moveShape(s, k === 'arrowleft' ? -GRID : k === 'arrowright' ? GRID : 0, k === 'arrowup' ? -GRID : k === 'arrowdown' ? GRID : 0));
        }
      }
    };
    window.addEventListener('keydown', onKey);
    return () => window.removeEventListener('keydown', onKey);
  });

  // ---- the overlay of the selection
  const selBox = sel && mode === 'shapes' ? shapeBounds(sel) : null;
  const handle = sel && mode === 'shapes' ? resizeHandle(sel) : null;
  const polyPts = outlinePolygon(outline, 12);
  void polyPts;
  const hr = 4.5 * mmPerPx;

  return (
    <div className="art-editor">
      <div className="me-tools art-bar">
        <span className="seg small" role="group" aria-label="Face">
          {FACE_NAMES.map((f) => (
            <button key={f} className={face === f ? 'on' : ''} aria-pressed={face === f} title={isMirrored(f) ? `${FACE_LABEL[f]}: its outline is the mirror image of ${FACE_LABEL[MIRROR_OF[f]]}` : undefined} onClick={() => (setFace(f), setSelected(null), setVertex(null))}>
              {FACE_LABEL[f]}
            </button>
          ))}
        </span>
        <span className="seg small" role="group" aria-label="Mode">
          <button className={mode === 'shapes' ? 'on' : ''} aria-pressed={mode === 'shapes'} onClick={() => (setMode('shapes'), setVertex(null))}>
            Shapes
          </button>
          <button className={mode === 'outline' ? 'on' : ''} aria-pressed={mode === 'outline'} onClick={() => (setMode('outline'), setTool('select'), setSelected(null))}>
            Outline
          </button>
        </span>
        <label className="check" title="Zoom">
          <Icon name="zoomIn" size={16} />
          <input type="range" min={0.5} max={4} step={0.25} value={zoom} onChange={(e) => setZoom(Number(e.target.value))} aria-label="Zoom" />
        </label>
      </div>

      {mode === 'shapes' && (
        <div className="me-tools art-tools" role="toolbar" aria-label="Shape tools">
          {TOOLS.map((t) => (
            <button key={t.id} className={`tool ${tool === t.id ? 'on' : ''}`} title={t.label} aria-label={t.label} aria-pressed={tool === t.id} onClick={() => setTool(t.id)}>
              <Icon name={t.icon} />
            </button>
          ))}
        </div>
      )}

      <div className="art-canvas-wrap">
        <svg ref={svgRef} className="mod-canvas art-canvas" role="img" aria-label={`${FACE_LABEL[face]} of the device`} viewBox={`${vb.x} ${vb.y} ${vb.w} ${vb.h}`} style={{ width: `${zoom * 100}%` }} onPointerDown={onDown} onPointerMove={onMove} onPointerUp={onUp} onPointerCancel={onUp} onDoubleClick={onDouble}>
          <defs>
            <pattern id="art-grid" width={5} height={5} patternUnits="userSpaceOnUse">
              <path d="M5 0H0V5" fill="none" stroke="#c9d1d9" strokeWidth={mmPerPx * 0.8} />
            </pattern>
          </defs>
          <rect x={vb.x} y={vb.y} width={vb.w} height={vb.h} fill="var(--canvas)" />
          <rect x={0} y={0} width={size.w} height={size.h} fill="url(#art-grid)" stroke="#9aa4af" strokeWidth={mmPerPx} />
          <g pointerEvents={mode === 'outline' ? 'none' : undefined}>{prims.map((p, i) => <PrimEl key={i} p={p} k={i} />)}</g>

          {mode === 'outline' && (
            <g>
              <path d={outlineD(outline)} fill="none" stroke="#2563eb" strokeWidth={2 * mmPerPx} />
              {outline.points.map((p, i) => (
                <g key={i}>
                  {p.arc && <circle cx={p.x} cy={p.y} r={hr * 0.55} fill="#f59e0b" pointerEvents="none" />}
                  <circle data-vertex={mirrored ? undefined : i} cx={p.x} cy={p.y} r={hr} fill={vertex === i ? '#2563eb' : '#ffffff'} stroke="#2563eb" strokeWidth={1.6 * mmPerPx} style={{ cursor: mirrored ? 'default' : 'move' }} />
                </g>
              ))}
            </g>
          )}
          {selBox && (
            <g pointerEvents="none">
              <rect x={selBox.x0} y={selBox.y0} width={selBox.x1 - selBox.x0} height={selBox.y1 - selBox.y0} fill="none" stroke="#2563eb" strokeWidth={1.4 * mmPerPx} strokeDasharray={`${4 * mmPerPx} ${3 * mmPerPx}`} />
            </g>
          )}
          {handle && <rect data-handle="1" x={handle.x - hr} y={handle.y - hr} width={2 * hr} height={2 * hr} fill="#ffffff" stroke="#2563eb" strokeWidth={1.6 * mmPerPx} style={{ cursor: 'nwse-resize' }} />}
        </svg>
      </div>
      <p className="meta art-hint">
        {mode === 'outline'
          ? mirrored
            ? `This outline is the mirror image of the ${FACE_LABEL[MIRROR_OF[face]].toLowerCase()} one: changing it here changes both.`
            : 'Drag the round handles. Drag a straight edge sideways, double-click it to add a step. Delete removes the selected corner.'
          : tool === 'select'
            ? 'Click a shape to select it, drag to move, drag the square to resize.'
            : 'Click on the drawing to place the shape.'}
        {mirrored && mode === 'shapes' ? ` The shapes of the ${FACE_LABEL[face].toLowerCase()} are its own.` : ''}
      </p>

      <aside className="art-side">
        <h4>Size of this configuration</h4>
        <p className="meta">
          Width {cfg.w} mm (poles x {art.tile.w} mm). Outlines are per configuration: {previewKey(m, preview)}.
        </p>
        <div className="art-size">
          <Field label="Height">
            <NumberField value={cfg.h} min={5} max={400} step={0.5} unit="mm" onCommit={(v) => setCfg((c) => resizeConfig(c, v, c.d))} />
          </Field>
          <Field label="Depth">
            <NumberField value={cfg.d} min={3} max={600} step={0.5} unit="mm" onCommit={(v) => setCfg((c) => resizeConfig(c, c.h, v))} />
          </Field>
        </div>

        <h4>{FACE_LABEL[face]} face</h4>
        <Field label="Colour">
          <ColorField value={fa.fill} onChange={(v) => setFace_({ fill: v })} />
        </Field>
        <Field label="Outline colour">
          <ColorField value={fa.stroke} allowNone onChange={(v) => setFace_({ stroke: v })} />
        </Field>

        {mode === 'outline' ? (
          <OutlinePanel
            outline={outline}
            vertex={vertex}
            readOnlyHint={mirrored}
            ortho={ortho}
            setOrtho={setOrtho}
            size={size}
            onChange={(o, v) => {
              setArt((a) => ({ ...a, configs: { ...a.configs, [key]: withFaceOutline(a.configs[key] ?? cfg, face, o) } }));
              if (v !== undefined) setVertex(v);
            }}
            reset={(r) => setArt((a) => ({ ...a, configs: { ...a.configs, [key]: withFaceOutline(a.configs[key] ?? cfg, face, rectOutline(size.w, size.h, r)) } }))}
            copyFrom={Object.keys(art.configs).filter((k) => k !== key)}
            onCopy={(k) => setArt((a) => ({ ...a, configs: { ...a.configs, [key]: { ...(a.configs[key] ?? cfg), [SOURCE_OF[face]]: a.configs[k][SOURCE_OF[face]] } } }))}
          />
        ) : (
          <ShapePanel m={m} face={face} shapes={fa.shapes} selected={selected} select={setSelected} setShape={setShape} setShapes={setShapes} polesApply={polesApply} />
        )}
      </aside>
    </div>
  );
}

function outlineD(o: { points: { x: number; y: number; arc?: 1 | -1 }[] }): string {
  return outlinePolygon(o as never, 16).map((p, i) => `${i ? 'L' : 'M'}${p.x} ${p.y}`).join('') + 'Z';
}

// ---------------------------------------------------------------- outline panel

function OutlinePanel({ outline, vertex, ortho, setOrtho, size, onChange, reset, copyFrom, onCopy, readOnlyHint }: { outline: ReturnType<typeof outlineOfFace>; vertex: number | null; ortho: boolean; setOrtho: (b: boolean) => void; size: { w: number; h: number }; onChange: (o: ReturnType<typeof outlineOfFace>, vertex?: number | null) => void; reset: (r: number) => void; copyFrom: string[]; onCopy: (key: string) => void; readOnlyHint: boolean }) {
  const [radius, setRadius] = useState(1.6);
  const v = vertex !== null ? outline.points[vertex] : null;
  return (
    <>
      <h4>Outline</h4>
      <p className="meta">Straight lines and quarter circles. {readOnlyHint ? 'Mirrored faces change the drawn one.' : ''}</p>
      <label className="check" title="Moving a corner keeps its edges horizontal or vertical; drag an edge to move it sideways, double-click an edge to add a step">
        <input type="checkbox" checked={ortho} onChange={(e) => setOrtho(e.target.checked)} /> Right angles
      </label>
      <div className="row gap-s">
        <button className="small" onClick={() => reset(0)}>
          Rectangle
        </button>
        <button className="small" onClick={() => reset(radius)}>
          Rounded
        </button>
        <NumberField value={radius} min={0.2} max={20} step={0.2} unit="mm" onCommit={setRadius} />
      </div>
      {copyFrom.length > 0 && (
        <Field label="Copy from configuration">
          <select aria-label="Copy outline from" value="" onChange={(e) => e.target.value && onCopy(e.target.value)}>
            <option value="">Choose...</option>
            {copyFrom.map((k) => (
              <option key={k}>{k}</option>
            ))}
          </select>
        </Field>
      )}
      {v && vertex !== null ? (
        <div className="sw-card">
          <div className="row spread">
            <strong>Corner {vertex + 1}</strong>
            <button className="icon-btn" aria-label="Delete the corner" disabled={outline.points.length <= 3} onClick={() => onChange(removeVertex(outline, vertex), null)}>
              <Icon name="trash" size={16} />
            </button>
          </div>
          <div className="row gap-s">
            <Field label="x">
              <NumberField value={v.x} min={0} max={size.w} step={0.5} onCommit={(x) => onChange(ortho ? moveVertexOrtho(outline, vertex, x, v.y, size) : moveVertex(outline, vertex, x, v.y, size))} />
            </Field>
            <Field label="y">
              <NumberField value={v.y} min={0} max={size.h} step={0.5} onCommit={(y) => onChange(ortho ? moveVertexOrtho(outline, vertex, v.x, y, size) : moveVertex(outline, vertex, v.x, y, size))} />
            </Field>
          </div>
          <Field label="Edge to the next corner">
            <span className="seg small" role="group" aria-label="Edge type">
              <button className={!v.arc ? 'on' : ''} onClick={() => onChange(setEdge(outline, vertex, null))}>
                Line
              </button>
              <button className={v.arc === -1 ? 'on' : ''} title="Quarter circle bulging to the left of the way to the next corner" onClick={() => onChange(setEdge(outline, vertex, -1))}>
                Arc 1
              </button>
              <button className={v.arc === 1 ? 'on' : ''} title="Quarter circle bulging to the right of the way to the next corner" onClick={() => onChange(setEdge(outline, vertex, 1))}>
                Arc 2
              </button>
            </span>
          </Field>
          <button className="small" onClick={() => onChange(roundVertex(outline, vertex, radius), null)}>
            Round this corner ({radius} mm)
          </button>
        </div>
      ) : (
        <p className="meta">Select a corner to change its position or the edge that follows it.</p>
      )}
    </>
  );
}

// ---------------------------------------------------------------- shapes panel

function ShapePanel({ m, shapes, selected, select, setShape, setShapes, polesApply }: { m: CustomModule; face: FaceName; shapes: DeviceShape[]; selected: string | null; select: (id: string | null) => void; setShape: (id: string, p: Partial<DeviceShape>) => void; setShapes: (fn: (s: DeviceShape[]) => DeviceShape[]) => void; polesApply: boolean }) {
  const sel = shapes.find((s) => s.id === selected) ?? null;
  const options = showOptionsFor(m.device);
  const move = (id: string, dir: -1 | 1) =>
    setShapes((l) => {
      const i = l.findIndex((s) => s.id === id);
      const j = i + dir;
      if (i < 0 || j < 0 || j >= l.length) return l;
      const out = [...l];
      [out[i], out[j]] = [out[j], out[i]];
      return out;
    });
  return (
    <>
      <h4>Shapes</h4>
      <ul className="shape-list" aria-label="Shapes of this face">
        {[...shapes].reverse().map((s) => (
          <li key={s.id} className={selected === s.id ? 'sel' : ''}>
            <button className="link" onClick={() => select(s.id)}>
              {s.kind === 'terminal' ? `${s.name} (${s.terminal?.name})` : s.name}
            </button>
          </li>
        ))}
      </ul>
      {!shapes.length && <p className="meta">No shapes yet: pick a tool and click the drawing.</p>}
      {sel && (
        <div className="sw-card">
          <div className="row spread">
            <TextField value={sel.name} onCommit={(v) => setShape(sel.id, { name: v.slice(0, 40) || sel.name })} />
            <span className="row gap-s">
              <button className="icon-btn" aria-label="Move up (drawn later)" onClick={() => move(sel.id, 1)}>
                <Icon name="up2" size={16} />
              </button>
              <button className="icon-btn" aria-label="Move down" onClick={() => move(sel.id, -1)}>
                <Icon name="down2" size={16} />
              </button>
              <button className="icon-btn" aria-label="Duplicate" onClick={() => setShapes((l) => [...l, { ...sel, id: Math.random().toString(36).slice(2, 9), name: `${sel.name} copy`, x: sel.x + 2, y: sel.y + 2 }])}>
                <Icon name="copy" size={16} />
              </button>
              <button className="icon-btn" aria-label="Delete the shape" onClick={() => (setShapes((l) => l.filter((s) => s.id !== sel.id)), select(null))}>
                <Icon name="trash" size={16} />
              </button>
            </span>
          </div>
          <ShapeFields shape={sel} onChange={(p) => setShape(sel.id, p)} options={options} polesApply={polesApply} />
        </div>
      )}
    </>
  );
}

function ShapeFields({ shape: s, onChange, options, polesApply }: { shape: DeviceShape; onChange: (p: Partial<DeviceShape>) => void; options: { value: string; label: string }[]; polesApply: boolean }) {
  const n = (label: string, key: keyof DeviceShape, min = -2000, max = 2000, step = 0.1) => (
    <Field label={label}>
      <NumberField value={s[key] as number} min={min} max={max} step={step} onCommit={(v) => onChange({ [key]: v } as Partial<DeviceShape>)} />
    </Field>
  );
  return (
    <>
      <div className="row gap-s">
        {n(s.kind === 'rect' ? 'Left' : 'x', 'x')}
        {n(s.kind === 'rect' ? 'Top' : 'y', 'y')}
      </div>
      {s.kind === 'rect' && (
        <>
          <div className="row gap-s">
            {n('Width', 'w')}
            {n('Height', 'h')}
          </div>
          {n('Corner radius', 'r', 0, 100)}
        </>
      )}
      {(s.kind === 'circle' || s.kind === 'terminal') && n('Radius', 'r', 0.2, 100)}
      {s.kind === 'line' && (
        <div className="row gap-s">
          {n('dx', 'w')}
          {n('dy', 'h')}
        </div>
      )}
      {s.kind === 'polygon' && (
        <Field label="Corners" hint="x, y pairs relative to the position">
          <TextField value={s.points.join(', ')} onCommit={(v) => onChange({ points: v.split(/[\s,]+/).map(Number).filter((x) => Number.isFinite(x)).slice(0, 200) })} />
        </Field>
      )}
      {s.kind === 'text' && (
        <>
          <Field label="Text" hint="Tokens such as {{In}}A {{marking}} {{current}}">
            <TextField value={s.text} onCommit={(v) => onChange({ text: v.slice(0, 120) })} />
          </Field>
          <div className="row gap-s">
            {n('Size', 'fontSize', 0.5, 200, 0.1)}
            {n('Turn', 'rotate', -360, 360, 5)}
          </div>
          <div className="row gap-s">
            <select aria-label="Alignment" value={s.anchor} onChange={(e) => onChange({ anchor: e.target.value as DeviceShape['anchor'] })}>
              <option value="start">Left aligned</option>
              <option value="middle">Centred</option>
              <option value="end">Right aligned</option>
            </select>
            <label className="check">
              <input type="checkbox" checked={s.bold} onChange={(e) => onChange({ bold: e.target.checked })} /> Bold
            </label>
          </div>
        </>
      )}
      {s.kind === 'terminal' && s.terminal && (
        <>
          <Field label="Name" hint="top / bottom: the poles of a DIN device (T0, B0 ...); other names are connections of the device">
            <TextField value={s.terminal.name} onCommit={(v) => /^[\w.+-]{1,24}$/.test(v.trim()) && onChange({ terminal: { ...s.terminal!, name: v.trim() } })} />
          </Field>
          <Field label="Label">
            <TextField value={s.terminal.label} onCommit={(v) => onChange({ terminal: { ...s.terminal!, label: v.slice(0, 12) } })} />
          </Field>
          <Field label="A wire leaves">
            <select aria-label="Direction" value={s.terminal.dir} onChange={(e) => onChange({ terminal: { ...s.terminal!, dir: e.target.value as 'up' | 'down' | 'left' | 'right' } })}>
              <option value="up">Upwards</option>
              <option value="down">Downwards</option>
              <option value="left">To the left</option>
              <option value="right">To the right</option>
            </select>
          </Field>
        </>
      )}
      {s.kind !== 'line' && s.kind !== 'text' && (
        <Field label="Fill" hint="A colour, or {{param#hex}} for the colour of an option">
          <ColorField value={s.fill} allowNone onChange={(v) => onChange({ fill: v })} />
        </Field>
      )}
      {s.kind === 'text' && (
        <Field label="Colour">
          <ColorField value={s.fill} onChange={(v) => onChange({ fill: v })} />
        </Field>
      )}
      {s.kind !== 'text' && (
        <div className="row gap-s">
          <Field label="Line">
            <ColorField value={s.stroke} allowNone onChange={(v) => onChange({ stroke: v })} />
          </Field>
          {n('Width', 'strokeWidth', 0, 20, 0.1)}
        </div>
      )}
      {n('Opacity', 'opacity', 0, 1, 0.05)}
      {polesApply && (
        <Field label="On several poles" hint="Repeat: once for every pole; stretch: scaled over the whole device">
          <select aria-label="Repeat" value={s.repeat} onChange={(e) => onChange({ repeat: e.target.value as DeviceShape['repeat'] })}>
            <option value="once">Once</option>
            <option value="pole">For every pole</option>
            <option value="stretch">Stretched over all poles</option>
          </select>
        </Field>
      )}
      <Field label="Shown when" hint="Conditions separated by commas: on, !tripped, powered, pole-first, kind==lamp ...">
        <span className="row gap-s">
          <select aria-label="Shown when" value={options.some((o) => o.value === s.show) ? s.show : '__custom'} onChange={(e) => e.target.value !== '__custom' && onChange({ show: e.target.value })}>
            {options.map((o) => (
              <option key={o.value} value={o.value}>
                {o.label}
              </option>
            ))}
            <option value="__custom">Other...</option>
          </select>
          <TextField value={s.show} onCommit={(v) => onChange({ show: v.slice(0, 120) })} />
        </span>
      </Field>
      {(s.kind === 'circle' || s.kind === 'rect') && (
        <>
          <Field label="Lights up when" hint="Like an indicator lamp: the fill changes while this holds">
            <TextField value={s.activeWhen} onCommit={(v) => onChange({ activeWhen: v.slice(0, 120) })} />
          </Field>
          {s.activeWhen && (
            <Field label="Lit colour">
              <ColorField value={s.activeFill} onChange={(v) => onChange({ activeFill: v })} />
            </Field>
          )}
        </>
      )}
      <Field label="Animation" hint="While it is shown, in the flat view">
        <select aria-label="Animation" value={s.anim} onChange={(e) => onChange({ anim: e.target.value as DeviceShape['anim'] })}>
          <option value="">None</option>
          <option value="pulse">Pulse (a glow)</option>
          <option value="spin">Spin</option>
        </select>
      </Field>
    </>
  );
}

export { snap };
