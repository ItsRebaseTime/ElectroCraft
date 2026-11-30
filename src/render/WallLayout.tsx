import type * as React from 'react';
import { renderToStaticMarkup } from 'react-dom/server';
import { floorKind, FLOOR_MEDIA, mediumInfo } from '../model/floor';
import { roomElevations, type FaceElevation } from '../model/wallLayout';
import type { FloorMedium, FloorPlan, Project } from '../model/types';
import { openingEnds, openingsOf, wallsOf, type Room } from '../model/walls';
import { toWorld } from '../model/floor3d';

export interface WallLayoutOptions {
  /** Draw the cables on the walls, and which media. */
  wires: boolean;
  media: Record<FloorMedium, boolean>;
  outlets: boolean;
  outletLabels: boolean;
  /** Height of each outlet written next to it. */
  outletHeights: boolean;
  openings: boolean;
  /** Door / window sizes and their position along the wall. */
  openingLabels: boolean;
  /** Length and height of every wall. */
  dimensions: boolean;
  panels: boolean;
  /** A plan view of the room above its walls. */
  planView: boolean;
  /** Names of the cables. */
  cableLabels: boolean;
  legend: boolean;
  /** Dimension lines for every outlet and switch: its height from the floor and its distance from the wall end. */
  deviceDims: boolean;
  /** Dimension lines for doors and windows: height from the floor and distance from the wall end. */
  openingDims: boolean;
  /** Plan view: the distance of every light from the two nearest walls. */
  lightDims: boolean;
  /** Arrange the walls round the plan view like an unfolded box (floor in the middle, a wall on each side of it). */
  unfolded: boolean;
}

export const DEFAULT_WALL_LAYOUT_OPTIONS: WallLayoutOptions = {
  wires: true,
  media: { power: true, network: true, coax: true, audio: true, fiber: true, phone: true, other: true },
  outlets: true,
  outletLabels: true,
  outletHeights: true,
  openings: true,
  openingLabels: true,
  dimensions: true,
  panels: true,
  planView: true,
  cableLabels: false,
  legend: true,
  deviceDims: true,
  openingDims: true,
  lightDims: true,
  unfolded: false,
};

export interface SheetSvg {
  svg: string;
  /** The drawing without its outer <svg> element, to place several sheets on one page. */
  inner: string;
  /** Size of the drawing in mm (1 SVG unit = 1 mm of the real wall). */
  width: number;
  height: number;
}

const FONT = 'Helvetica, Arial, sans-serif';
const INK = '#1f2937';
const FS = 100; // label size in mm of wall
const m = (v: number) => (v / 1000).toFixed(v % 1000 === 0 ? 0 : 2);
const fmt = (v: number) => `${Math.round(v)}`;

/** Text with a white backing so it reads over lines (a stroke halo does not survive the PDF export). */
function Tag({ x, y, size, text, fill = INK, bold }: { x: number; y: number; size: number; text: string; fill?: string; bold?: boolean }) {
  const w = text.length * size * 0.56 + size * 0.5;
  return (
    <g>
      <rect x={x - w / 2} y={y - size * 0.95} width={w} height={size * 1.3} rx={size * 0.2} fill="#ffffff" fillOpacity={0.85} />
      <text x={x} y={y} fontSize={size} textAnchor="middle" fill={fill} fontWeight={bold ? 'bold' : undefined}>
        {text}
      </text>
    </g>
  );
}

function Dim({ x1, y1, x2, y2, text, vertical }: { x1: number; y1: number; x2: number; y2: number; text: string; vertical?: boolean }) {
  const t = 45;
  return (
    <g stroke={INK} strokeWidth={6} fill="none">
      <line x1={x1} y1={y1} x2={x2} y2={y2} />
      {vertical ? (
        <>
          <line x1={x1 - t} y1={y1} x2={x1 + t} y2={y1} />
          <line x1={x2 - t} y1={y2} x2={x2 + t} y2={y2} />
        </>
      ) : (
        <>
          <line x1={x1} y1={y1 - t} x2={x1} y2={y1 + t} />
          <line x1={x2} y1={y2 - t} x2={x2} y2={y2 + t} />
        </>
      )}
      <text x={(x1 + x2) / 2} y={(y1 + y2) / 2} fontSize={FS} fill={INK} stroke="none" fontFamily={FONT} textAnchor="middle" transform={vertical ? `rotate(-90 ${(x1 + x2) / 2 - 30} ${(y1 + y2) / 2})` : undefined} dy={vertical ? -30 : -30} dx={vertical ? -30 : 0}>
        {text}
      </text>
    </g>
  );
}

const DIM_BASE = 330; // first dimension row below the floor line
const DIM_STEP = 210;
const DIM_LEVELS = 6;

/** The rows of horizontal dimensions below a wall: how much room they need under the floor line. */
export function dimsHeight(e: FaceElevation, o: WallLayoutOptions): number {
  const n = (o.deviceDims ? e.outlets.filter((q) => o.media[q.medium]).length : 0) + (o.openingDims ? e.openings.length : 0);
  return n ? DIM_BASE + Math.min(n, DIM_LEVELS) * DIM_STEP : 0;
}

/** A dimension line with end ticks and its text above the middle (vertical ones read upwards). */
function DimLine({ x1, y1, x2, y2, text, vertical, color = INK }: { x1: number; y1: number; x2: number; y2: number; text: string; vertical?: boolean; color?: string }) {
  const t = 40;
  const mx = (x1 + x2) / 2;
  const my = (y1 + y2) / 2;
  return (
    <g stroke={color} strokeWidth={5} fill="none">
      <line x1={x1} y1={y1} x2={x2} y2={y2} />
      {vertical ? (
        <>
          <line x1={x1 - t} y1={y1} x2={x1 + t} y2={y1} />
          <line x1={x2 - t} y1={y2} x2={x2 + t} y2={y2} />
        </>
      ) : (
        <>
          <line x1={x1} y1={y1 - t} x2={x1} y2={y1 + t} />
          <line x1={x2} y1={y2 - t} x2={x2} y2={y2 + t} />
        </>
      )}
      <g stroke="none">
        <rect x={mx - (text.length * FS * 0.28 + 20)} y={my - FS * 0.62 - (vertical ? 0 : 20)} width={text.length * FS * 0.56 + 40} height={FS * 0.95} fill="#ffffff" fillOpacity={0.9} transform={vertical ? `rotate(-90 ${mx} ${my})` : undefined} />
        <text x={mx} y={vertical ? my + FS * 0.25 : my - 45} fontSize={FS * 0.78} fill={color} textAnchor="middle" fontFamily={FONT} transform={vertical ? `rotate(-90 ${mx} ${my})` : undefined}>
          {text}
        </text>
      </g>
    </g>
  );
}

/** The dimensions of the things on a wall: heights from the floor, distances from the ends of the wall, in rows below the floor line. */
function ElevationDims({ e, o }: { e: FaceElevation; o: WallLayoutOptions }) {
  const H = e.topMm;
  const Y = (y: number) => H - y;
  const L = e.lengthMm;
  const out: React.ReactNode[] = [];
  let row = 0;
  const horizontal = (key: string, from: number, to: number, ext: number, color: string) => {
    const y = Y(0) + DIM_BASE + (row++ % DIM_LEVELS) * DIM_STEP;
    out.push(
      <g key={key}>
        <line x1={to} y1={ext} x2={to} y2={y + 40} stroke={color} strokeWidth={3} strokeDasharray="25 25" />
        <DimLine x1={from} y1={y} x2={to} y2={y} text={fmt(Math.abs(to - from))} color={color} />
      </g>,
    );
  };
  if (o.deviceDims) {
    for (const q of [...e.outlets].filter((x) => o.media[x.medium]).sort((a, b) => a.s - b.s)) {
      const left = q.s <= L / 2;
      horizontal(`h-${q.id}`, left ? 0 : L, q.s, Y(q.y) + 50, '#b45309');
      if (q.y > 120) out.push(<DimLine key={`v-${q.id}`} x1={q.s - 170} y1={Y(0)} x2={q.s - 170} y2={Y(q.y)} text={fmt(q.y)} vertical color="#b45309" />);
    }
  }
  if (o.openingDims) {
    for (const q of [...e.openings].sort((a, b) => a.s0 - b.s0)) {
      const left = (q.s0 + q.s1) / 2 <= L / 2;
      const edge = left ? q.s0 : q.s1;
      horizontal(`ho-${q.id}`, left ? 0 : L, edge, Y(q.y0) + 40, '#1d4ed8');
      if (q.sillMm > 0) out.push(<DimLine key={`vs-${q.id}`} x1={q.s0 - 120} y1={Y(0)} x2={q.s0 - 120} y2={Y(q.y0)} text={fmt(q.sillMm)} vertical color="#1d4ed8" />);
      out.push(<DimLine key={`vh-${q.id}`} x1={q.s1 + 120} y1={Y(q.y0)} x2={q.s1 + 120} y2={Y(q.y1)} text={fmt(q.heightMm)} vertical color="#1d4ed8" />);
    }
  }
  return <g fontFamily={FONT}>{out}</g>;
}

/** One wall seen from inside the room, at its real size (x along the wall, the floor at the bottom). */
function Elevation({ e, o, project }: { e: FaceElevation; o: WallLayoutOptions; project: Project }) {
  const H = e.topMm;
  const Y = (y: number) => H - y; // up -> down
  return (
    <g fontFamily={FONT}>
      <text x={0} y={-140} fontSize={FS * 1.3} fontWeight="bold" fill={INK}>
        Wall {e.label}
        <tspan fontWeight="normal" fontSize={FS}> - {m(e.lengthMm)} x {m(e.topMm - e.baseMm)} m</tspan>
      </text>
      <rect x={0} y={Y(e.topMm)} width={e.lengthMm} height={e.topMm - e.baseMm} fill="#f8fafc" stroke={INK} strokeWidth={10} />
      <line x1={-100} y1={Y(0)} x2={e.lengthMm + 100} y2={Y(0)} stroke={INK} strokeWidth={6} strokeDasharray="40 30" />
      {o.openings &&
        e.openings.map((q) => (
          <g key={q.id}>
            <rect x={q.s0} y={Y(q.y1)} width={q.s1 - q.s0} height={q.y1 - q.y0} fill={q.kind === 'window' ? '#dbeafe' : q.kind === 'door' ? '#fef3c7' : '#ffffff'} stroke={INK} strokeWidth={8} />
            {q.kind === 'window' && (
              <g stroke={INK} strokeWidth={5}>
                <line x1={q.s0} y1={Y(q.y0)} x2={q.s1} y2={Y(q.y1)} />
                <line x1={q.s1} y1={Y(q.y0)} x2={q.s0} y2={Y(q.y1)} />
              </g>
            )}
            {o.openingLabels && (
              <g fill={INK} fontSize={FS * 0.85} textAnchor="middle">
                <text x={(q.s0 + q.s1) / 2} y={Y((q.y0 + q.y1) / 2) - 10}>
                  {q.kind === 'door' ? 'Door' : q.kind === 'window' ? 'Window' : 'Opening'}
                </text>
                <text x={(q.s0 + q.s1) / 2} y={Y((q.y0 + q.y1) / 2) + FS}>
                  {fmt(q.widthMm)} x {fmt(q.heightMm)}
                </text>
                {q.sillMm > 0 && (
                  <text x={(q.s0 + q.s1) / 2} y={Y(q.y0) + FS * 1.1} fill="#1d4ed8">
                    {fmt(q.sillMm)} from floor
                  </text>
                )}
              </g>
            )}
          </g>
        ))}
      {o.panels &&
        e.panels.map((q) => (
          <g key={q.id}>
            <rect x={q.s0} y={Y(q.y1)} width={q.s1 - q.s0} height={q.y1 - q.y0} fill="#cbd5e1" stroke={INK} strokeWidth={8} />
            <text x={(q.s0 + q.s1) / 2} y={Y((q.y0 + q.y1) / 2)} fontSize={FS} textAnchor="middle" fill={INK} fontWeight="bold">
              {q.name}
            </text>
          </g>
        ))}
      {o.wires &&
        e.cables
          .filter((c) => o.media[c.medium])
          .map((c) => (
            <g key={c.circuitId}>
              {c.lines.map((line, i) => (
                <g key={i}>
                  <polyline points={line.map((q) => `${q.s},${Y(q.y)}`).join(' ')} fill="none" stroke="#ffffff" strokeWidth={30} strokeLinejoin="round" strokeLinecap="round" />
                  <polyline points={line.map((q) => `${q.s},${Y(q.y)}`).join(' ')} fill="none" stroke={c.color} strokeWidth={18} strokeLinejoin="round" strokeLinecap="round" />
                </g>
              ))}
              {o.cableLabels && c.lines[0] && <Tag x={c.lines[0][0].s + 300} y={Y(c.lines[0][0].y) - 60} size={FS * 0.8} text={c.name} fill={c.color} bold />}
            </g>
          ))}
      {o.outlets &&
        e.outlets
          .filter((q) => o.media[q.medium])
          .map((q) => (
            <g key={q.id}>
              <rect x={q.s - 45} y={Y(q.y) - 45} width={90} height={90} rx={12} fill={mediumInfo(q.medium).color} stroke="#ffffff" strokeWidth={8} />
              {(o.outletLabels || o.outletHeights) && <Tag x={q.s} y={Y(q.y) - 80} size={FS * 0.8} text={[o.outletLabels ? q.label + (q.count > 1 ? ` x${q.count}` : '') : '', o.outletHeights ? `${fmt(q.y)}` : ''].filter(Boolean).join('  ')} />}
            </g>
          ))}
      <ElevationDims e={e} o={o} />
      {o.dimensions && (
        <>
          <Dim x1={0} y1={Y(0) + 230 + dimsHeight(e, o)} x2={e.lengthMm} y2={Y(0) + 230 + dimsHeight(e, o)} text={`${fmt(e.lengthMm)} mm`} />
          <Dim x1={-230} y1={Y(e.topMm)} x2={-230} y2={Y(e.baseMm)} text={`${fmt(e.topMm - e.baseMm)} mm`} vertical />
        </>
      )}
      <title>{project.name}</title>
    </g>
  );
}

/** Plan view of the room: its walls, doors and windows, outlets. */
function PlanView({ plan, room, o }: { plan: FloorPlan; room: Room; o: WallLayoutOptions }) {
  const pts = room.polygon.map((p) => toWorld(plan, p));
  const toW = (p: { x: number; y: number }) => toWorld(plan, p);
  const ids = new Set(room.wallIds);
  return (
    <g fontFamily={FONT}>
      <polygon points={pts.map((p) => `${p.x},${p.z}`).join(' ')} fill="#f8fafc" stroke="none" />
      {/* the walls along the edges of the room only (a wall shared with the next room goes on past it) */}
      {room.polygon.map((a, i) => {
        const b = room.polygon[(i + 1) % room.polygon.length];
        const mid = { x: (a.x + b.x) / 2, y: (a.y + b.y) / 2 };
        const w = wallsOf(plan).find((q) => ids.has(q.id) && distToWall(q, mid) < 1.5);
        if (!w) return null;
        const pa = toW(a);
        const pb = toW(b);
        return (
          <g key={i}>
            <line x1={pa.x} y1={pa.z} x2={pb.x} y2={pb.z} stroke={INK} strokeWidth={w.thicknessMm + 16} />
            <line x1={pa.x} y1={pa.z} x2={pb.x} y2={pb.z} stroke="#9ca3af" strokeWidth={w.thicknessMm} />
          </g>
        );
      })}
      {o.openings &&
        openingsOf(plan)
          .filter((q) => ids.has(q.wallId))
          .map((q) => {
            const w = wallsOf(plan).find((x) => x.id === q.wallId)!;
            const [a, b] = openingEnds(plan, w, q).map(toW);
            if (!nearEdge(pts, { x: (a.x + b.x) / 2, z: (a.z + b.z) / 2 }, 60)) return null;
            return <line key={q.id} x1={a.x} y1={a.z} x2={b.x} y2={b.z} stroke={q.kind === 'window' ? '#2563eb' : '#f59e0b'} strokeWidth={Math.max(60, w.thicknessMm * 0.7)} />;
          })}
      {o.outlets &&
        plan.points.map((p) => {
          const w = toW(p);
          const inside = pts.length > 2 && pointIn(pts, w);
          if (!inside && !nearEdge(pts, w, 400)) return null;
          const info = mediumInfo(floorKind(p.kind).medium);
          return (
            <g key={p.id}>
              <circle cx={w.x} cy={w.z} r={70} fill={info.color} stroke="#ffffff" strokeWidth={8} />
              {o.outletLabels && <Tag x={w.x} y={w.z - 110} size={FS * 0.8} text={p.label} />}
            </g>
          );
        })}
      {o.lightDims &&
        plan.points
          .filter((p) => p.kind === 'light')
          .map((p) => {
            const w = toW(p);
            if (!(pts.length > 2 && pointIn(pts, w))) return null;
            return (
              <g key={`ld-${p.id}`}>
                {lightWalls(pts, w).map((l, i) => (
                  <DimLine key={i} x1={w.x} y1={w.z} x2={l.fx} y2={l.fz} text={fmt(l.d)} color="#b45309" />
                ))}
              </g>
            );
          })}
      <text x={(Math.min(...pts.map((p) => p.x)) + Math.max(...pts.map((p) => p.x))) / 2} y={(Math.min(...pts.map((p) => p.z)) + Math.max(...pts.map((p) => p.z))) / 2} fontSize={FS * 1.6} textAnchor="middle" fill={INK} fontWeight="bold">
        {room.name}
      </text>
      <text x={(Math.min(...pts.map((p) => p.x)) + Math.max(...pts.map((p) => p.x))) / 2} y={(Math.min(...pts.map((p) => p.z)) + Math.max(...pts.map((p) => p.z))) / 2 + FS * 1.5} fontSize={FS} textAnchor="middle" fill="#4b5563">
        {room.areaM2.toFixed(1)} m²
      </text>
    </g>
  );
}

/** The two nearest walls of a room to a point, not parallel to each other: the distance and the foot of the perpendicular on each. */
function lightWalls(poly: { x: number; z: number }[], p: { x: number; z: number }): { d: number; fx: number; fz: number }[] {
  const edges = poly.map((a, i) => {
    const b = poly[(i + 1) % poly.length];
    const dx = b.x - a.x;
    const dz = b.z - a.z;
    const l = Math.hypot(dx, dz) || 1;
    const t = ((p.x - a.x) * dx + (p.z - a.z) * dz) / (l * l);
    const tc = Math.min(1, Math.max(0, t));
    const fx = a.x + tc * dx;
    const fz = a.z + tc * dz;
    return { ux: dx / l, uz: dz / l, d: Math.hypot(p.x - fx, p.z - fz), fx, fz, inside: t > 0.001 && t < 0.999 };
  });
  const sorted = [...edges].sort((q, r) => Number(r.inside) - Number(q.inside) || q.d - r.d);
  const first = [...edges].filter((q) => q.inside).sort((q, r) => q.d - r.d)[0] ?? sorted[0];
  if (!first) return [];
  const second = edges.filter((q) => q !== first && q.inside && Math.abs(q.ux * first.uz - q.uz * first.ux) > 0.5).sort((q, r) => q.d - r.d)[0];
  return [first, ...(second ? [second] : [])].map((q) => ({ d: Math.round(q.d), fx: q.fx, fz: q.fz }));
}

const distToWall = (w: { x1: number; y1: number; x2: number; y2: number }, p: { x: number; y: number }) => {
  const dx = w.x2 - w.x1;
  const dy = w.y2 - w.y1;
  const l2 = dx * dx + dy * dy || 1;
  const t = Math.min(1, Math.max(0, ((p.x - w.x1) * dx + (p.y - w.y1) * dy) / l2));
  return Math.hypot(w.x1 + t * dx - p.x, w.y1 + t * dy - p.y);
};

function pointIn(poly: { x: number; z: number }[], p: { x: number; z: number }) {
  let c = false;
  for (let i = 0, j = poly.length - 1; i < poly.length; j = i++) {
    const a = poly[i];
    const b = poly[j];
    if (a.z > p.z !== b.z > p.z && p.x < ((b.x - a.x) * (p.z - a.z)) / (b.z - a.z) + a.x) c = !c;
  }
  return c;
}
function nearEdge(poly: { x: number; z: number }[], p: { x: number; z: number }, tol: number) {
  for (let i = 0; i < poly.length; i++) {
    const a = poly[i];
    const b = poly[(i + 1) % poly.length];
    const dx = b.x - a.x;
    const dz = b.z - a.z;
    const l2 = dx * dx + dz * dz || 1;
    const t = Math.min(1, Math.max(0, ((p.x - a.x) * dx + (p.z - a.z) * dz) / l2));
    if (Math.hypot(a.x + t * dx - p.x, a.z + t * dz - p.z) <= tol) return true;
  }
  return false;
}

/** The media that appear in a list of elevations, for the legend. */
function mediaUsed(els: FaceElevation[], o: WallLayoutOptions): FloorMedium[] {
  const used = new Set<FloorMedium>();
  for (const e of els) {
    if (o.wires) for (const c of e.cables) if (o.media[c.medium]) used.add(c.medium);
    if (o.outlets) for (const q of e.outlets) if (o.media[q.medium]) used.add(q.medium);
  }
  return FLOOR_MEDIA.filter((x) => used.has(x.id)).map((x) => x.id);
}

/** The elevations round the plan view like an unfolded box: each wall hinged on its floor edge and folded outwards. Null when they would overlap. */
function unfoldedLayout(els: FaceElevation[], pts: { x: number; z: number }[], o: WallLayoutOptions): { e: FaceElevation; m: [number, number, number, number, number, number]; box: [number, number, number, number] }[] | null {
  const out: { e: FaceElevation; m: [number, number, number, number, number, number]; box: [number, number, number, number] }[] = [];
  for (const e of els) {
    const L = e.lengthMm || 1;
    const dx = (e.b.x - e.a.x) / L;
    const dz = (e.b.z - e.a.z) / L;
    // folded out: away from the room, which is where the left normal of the walk a -> b does not point when the room is on its right
    const cx = pts.reduce((a, q) => a + q.x, 0) / pts.length;
    const cz = pts.reduce((a, q) => a + q.z, 0) / pts.length;
    let fx = dz;
    let fz = -dx;
    const mx = (e.a.x + e.b.x) / 2;
    const mz = (e.a.z + e.b.z) / 2;
    if ((cx - mx) * fx + (cz - mz) * fz > 0) {
      fx = -fx;
      fz = -fz; // pointing into the room: the other way round (a wall seen from outside would be mirrored, so this room does not unfold)
      return null;
    }
    const extra = dimsHeight(e, o);
    const H = e.topMm;
    // the floor line moves out by the room the dimensions need, so they do not lie on the plan
    const ax = e.a.x + fx * extra;
    const az = e.a.z + fz * extra;
    const m: [number, number, number, number, number, number] = [dx, dz, -fx, -fz, ax + H * fx, az + H * fz];
    const corner = (X: number, Yl: number) => ({ x: m[0] * X + m[2] * Yl + m[4], z: m[1] * X + m[3] * Yl + m[5] });
    const cs = [corner(0, -330), corner(L, -330), corner(L, H + extra), corner(0, H + extra)];
    out.push({ e, m, box: [Math.min(...cs.map((q) => q.x)), Math.min(...cs.map((q) => q.z)), Math.max(...cs.map((q) => q.x)), Math.max(...cs.map((q) => q.z))] });
  }
  for (let i = 0; i < out.length; i++) {
    for (let j = i + 1; j < out.length; j++) {
      const a = out[i].box;
      const b = out[j].box;
      if (a[0] < b[2] && b[0] < a[2] && a[1] < b[3] && b[1] < a[3]) return null;
    }
  }
  return out;
}

/** The sheet of one room: its title, the plan view and the walls unfolded, as an SVG at real size. */
export function roomSheet(project: Project, plan: FloorPlan, room: Room, o: WallLayoutOptions): SheetSvg {
  const els = roomElevations(plan, project, room);
  const pts = room.polygon.map((p) => toWorld(plan, p));
  const net = o.unfolded && o.planView && els.length >= 3 ? unfoldedLayout(els, pts, o) : null;
  if (net) return netSheet(project, plan, room, o, els, net, pts);
  const longest = Math.max(1000, ...els.map((e) => e.lengthMm));
  const x0 = Math.min(...pts.map((p) => p.x));
  const z0 = Math.min(...pts.map((p) => p.z));
  const pw = Math.max(...pts.map((p) => p.x)) - x0;
  const ph = Math.max(...pts.map((p) => p.z)) - z0;
  const pad = 700;
  const gap = 900;
  // pack the walls in rows no wider than the longest of them plus the room's plan, or about twice the longest
  const rowTarget = Math.max(longest + pad, Math.min(els.reduce((a, e) => a + e.lengthMm + gap, 0), longest * 2.1));
  let width = Math.max(rowTarget, pw + 2 * pad) + 2 * pad;
  const rows: { e: FaceElevation; x: number }[][] = [];
  let row: { e: FaceElevation; x: number }[] = [];
  let cx = 0;
  for (const e of els) {
    if (row.length && cx + e.lengthMm > rowTarget) {
      rows.push(row);
      row = [];
      cx = 0;
    }
    row.push({ e, x: cx });
    cx += e.lengthMm + gap;
  }
  if (row.length) rows.push(row);
  const titleH = 700;
  const planH = o.planView ? ph + 2 * 400 + 300 : 0;
  let y = titleH + planH;
  const placed: { e: FaceElevation; x: number; y: number }[] = [];
  for (const r of rows) {
    const rowH = Math.max(...r.map((q) => q.e.topMm + dimsHeight(q.e, o))) + 700;
    for (const q of r) placed.push({ e: q.e, x: q.x + pad, y: y + 300 + (rowH - 700 - dimsHeight(q.e, o) - q.e.topMm) });
    y += rowH + 300;
  }
  const legendMedia = o.legend ? mediaUsed(els, o) : [];
  const legendH = legendMedia.length ? 400 : 0;
  const height = y + legendH + pad / 2;
  width = Math.max(width, 6000);
  const inner = renderToStaticMarkup(
    <>
      <rect width={width} height={height} fill="#ffffff" />
      <text x={pad} y={430} fontSize={FS * 3.2} fontWeight="bold" fill={INK} fontFamily={FONT}>
        {room.name}
        <tspan fontSize={FS * 1.8} fontWeight="normal" fill="#4b5563">
          {'  '}
          {room.areaM2.toFixed(1)} m² - {plan.name}
        </tspan>
      </text>
      {o.planView && (
        <g transform={`translate(${pad + (width - 2 * pad - pw) / 2 - x0} ${titleH + 400 - z0})`}>
          <PlanView plan={plan} room={room} o={o} />
        </g>
      )}
      {placed.map(({ e, x, y: ey }) => (
        <g key={e.wallId} transform={`translate(${x} ${ey})`}>
          <Elevation e={e} o={o} project={project} />
        </g>
      ))}
      {legendMedia.length > 0 && (
        <g transform={`translate(${pad} ${height - pad / 2 - 150})`} fontFamily={FONT} fontSize={FS}>
          {legendMedia.map((id, i) => (
            <g key={id} transform={`translate(${i * 1700} 0)`}>
              <rect width={90} height={90} rx={12} fill={mediumInfo(id).color} />
              <text x={130} y={80} fill={INK}>
                {mediumInfo(id).label}
              </text>
            </g>
          ))}
        </g>
      )}
    </>,
  );
  const svg = `<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 ${width} ${height}" width="${width}mm" height="${height}mm">${inner}</svg>`;
  return { svg, inner, width, height };
}


/** A room as an unfolded box: the plan view in the middle and every wall folded out from its edge. */
function netSheet(project: Project, plan: FloorPlan, room: Room, o: WallLayoutOptions, els: FaceElevation[], net: NonNullable<ReturnType<typeof unfoldedLayout>>, pts: { x: number; z: number }[]): SheetSvg {
  const pad = 700;
  const titleH = 700;
  const px0 = Math.min(...pts.map((p) => p.x));
  const pz0 = Math.min(...pts.map((p) => p.z));
  const px1 = Math.max(...pts.map((p) => p.x));
  const pz1 = Math.max(...pts.map((p) => p.z));
  const bx0 = Math.min(px0, ...net.map((n) => n.box[0]));
  const bz0 = Math.min(pz0, ...net.map((n) => n.box[1]));
  const bx1 = Math.max(px1, ...net.map((n) => n.box[2]));
  const bz1 = Math.max(pz1, ...net.map((n) => n.box[3]));
  const legendMedia = o.legend ? mediaUsed(els, o) : [];
  const legendH = legendMedia.length ? 400 : 0;
  const width = Math.max(bx1 - bx0 + 2 * pad, 6000);
  const height = bz1 - bz0 + titleH + 2 * pad + legendH;
  const ox = pad - bx0 + (width - (bx1 - bx0 + 2 * pad)) / 2;
  const oz = titleH + pad - bz0;
  const inner = renderToStaticMarkup(
    <>
      <rect width={width} height={height} fill="#ffffff" />
      <text x={pad} y={430} fontSize={FS * 3.2} fontWeight="bold" fill={INK} fontFamily={FONT}>
        {room.name}
        <tspan fontSize={FS * 1.8} fontWeight="normal" fill="#4b5563">
          {'  '}
          {room.areaM2.toFixed(1)} m² - {plan.name}
        </tspan>
      </text>
      <g transform={`translate(${ox} ${oz})`}>
        <PlanView plan={plan} room={room} o={o} />
        {net.map(({ e, m }) => (
          <g key={e.wallId} transform={`matrix(${m.join(' ')})`}>
            <Elevation e={e} o={o} project={project} />
          </g>
        ))}
      </g>
      {legendMedia.length > 0 && (
        <g transform={`translate(${pad} ${height - pad / 2 - 150})`} fontFamily={FONT} fontSize={FS}>
          {legendMedia.map((id, i) => (
            <g key={id} transform={`translate(${i * 1700} 0)`}>
              <rect width={90} height={90} rx={12} fill={mediaInfoColor(id)} />
              <text x={130} y={80} fill={INK}>
                {mediumInfo(id).label}
              </text>
            </g>
          ))}
        </g>
      )}
    </>,
  );
  const svg = `<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 ${width} ${height}" width="${width}mm" height="${height}mm">${inner}</svg>`;
  return { svg, inner, width, height };
}
const mediaInfoColor = (id: FloorMedium) => mediumInfo(id).color;
