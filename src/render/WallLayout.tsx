import type * as React from 'react';
import { renderToStaticMarkup } from 'react-dom/server';
import { floorKind, FLOOR_MEDIA, mediumInfo, pointLayer } from '../model/floor';
import { roomElevations, type ElevationPipeEnd, type FaceElevation } from '../model/wallLayout';
import { serviceInfo } from '../model/plumbing';
import type { FloorMedium, FloorPlan, PlumbService, Project } from '../model/types';
import { openingEnds, flatOpenings, flatWalls, type Room } from '../model/walls';
import { toWorld } from '../model/floor3d';

/** The kinds of pipe end the sheets can show: water, heating, waste and the ducts of the ventilation. */
export type PipeGroup = 'cold' | 'hot' | 'heat' | 'waste' | 'air';
export const PIPE_GROUPS: { id: PipeGroup; label: string }[] = [
  { id: 'cold', label: 'Cold water' },
  { id: 'hot', label: 'Hot water' },
  { id: 'heat', label: 'Heating' },
  { id: 'waste', label: 'Waste' },
  { id: 'air', label: 'Ventilation ducts' },
];
export const pipeGroupOf = (s: PlumbService): PipeGroup => (s.startsWith('air') ? 'air' : (s as PipeGroup));

export interface WallLayoutOptions {
  /** The ends of the pipes at the devices (valves, mixers, traps), which kinds, and what is written next to them (type, thread, diameter). */
  pipeEnds: boolean;
  pipeGroups: Record<PipeGroup, boolean>;
  pipeEndLabels: boolean;
  /** Dimension lines for the pipe ends: height from the floor, distance from the wall end, and the 150 mm between the hot and the cold end of a mixer. */
  pipeDims: boolean;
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
  /** The floor and the ceiling, hinged on one wall of the row of walls. */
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
}

export const DEFAULT_WALL_LAYOUT_OPTIONS: WallLayoutOptions = {
  pipeEnds: true,
  pipeGroups: { cold: true, hot: true, heat: true, waste: true, air: true },
  pipeEndLabels: true,
  pipeDims: true,
  wires: true,
  media: { power: true, lighting: true, network: true, coax: true, audio: true, fiber: true, phone: true, other: true },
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

/** The ends of the pipes on a wall: a ring for a female thread, a full dot for a male one, a bigger circle for a waste socket; the type, thread and diameter beside it. */
function PipeEnds({ ends, labels, Y }: { ends: ElevationPipeEnd[]; labels: boolean; Y: (v: number) => number }) {
  const sorted = [...ends].sort((a, b) => a.s - b.s);
  // the labels of a hot end go left of it and of a cold end right of it, so the two (150 mm apart) do not write over each other; the rest are
  // centred below, and a label that would overlap one already there goes a line lower
  const placed: { x0: number; x1: number; line: number }[] = [];
  return (
    <g fontFamily={FONT}>
      {sorted.map((q) => {
        const color = serviceInfo(q.service).color;
        const waste = q.service === 'waste';
        const r = waste ? Math.max(28, q.dn / 2) : 24;
        const male = q.fitting.startsWith('Male');
        const tag = labels ? `${q.label}${q.thread ? ' ' + q.thread + (male ? ' M' : ' F') : ''} Ø${q.dn}` : '';
        const size = FS * 0.7;
        const w = tag.length * size * 0.56 + size * 0.5;
        const anchor: 'start' | 'middle' | 'end' = q.service === 'hot' ? 'end' : q.service === 'cold' ? 'start' : 'middle';
        const x = q.s + (anchor === 'end' ? -r - 14 : anchor === 'start' ? r + 14 : 0);
        const x0 = anchor === 'end' ? x - w : anchor === 'start' ? x : x - w / 2;
        let line = 0;
        while (placed.some((o) => o.line === line && x0 < o.x1 + 20 && x0 + w > o.x0 - 20)) line++;
        if (labels) placed.push({ x0, x1: x0 + w, line });
        const ty = Y(q.y) + r + size * 1.4 + line * size * 1.5;
        return (
          <g key={q.id}>
            <circle cx={q.s} cy={Y(q.y)} r={r + 6} fill="#ffffff" />
            <circle cx={q.s} cy={Y(q.y)} r={r} fill={waste || male ? color : '#ffffff'} stroke={color} strokeWidth={waste ? 8 : 12} />
            {!waste && !male && <circle cx={q.s} cy={Y(q.y)} r={r * 0.35} fill={color} />}
            {labels && (
              <g>
                <rect x={x0} y={ty - size * 0.95} width={w} height={size * 1.3} rx={size * 0.2} fill="#ffffff" fillOpacity={0.85} />
                <text x={anchor === 'end' ? x - size * 0.25 : anchor === 'start' ? x + size * 0.25 : x} y={ty} fontSize={size} textAnchor={anchor} fill={color} fontWeight="bold">
                  {tag}
                </text>
              </g>
            )}
            <title>{`${q.device}: ${q.text} (${q.fitting}), ${Math.round(q.y)} mm above the floor`}</title>
          </g>
        );
      })}
    </g>
  );
}

const DIM_BASE = 330; // first dimension row below the floor line
const DIM_STEP = 210;
const DIM_LEVELS = 6;

/** The pipe ends of a wall that get dimension lines. */
const shownPipeEnds = (e: FaceElevation, o: WallLayoutOptions): ElevationPipeEnd[] => (o.pipeEnds && o.pipeDims ? e.pipeEnds.filter((q) => o.pipeGroups[pipeGroupOf(q.service)]) : []);

/** The rows of horizontal dimensions below a wall: how much room they need under the floor line. */
export function dimsHeight(e: FaceElevation, o: WallLayoutOptions): number {
  const n = (o.deviceDims ? e.outlets.filter((q) => o.media[q.medium]).length : 0) + (o.openingDims ? e.openings.length : 0) + shownPipeEnds(e, o).length;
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
  // the pipe ends: the distance of each from the nearest end of the wall and its height, and the distance between the hot and the cold end of a mixer
  const pipes = shownPipeEnds(e, o).sort((a, b) => a.s - b.s);
  const mixed = new Set<string>();
  for (const q of pipes) {
    const color = serviceInfo(q.service).color;
    const mate = q.service === 'hot' ? pipes.find((x) => x.fixture === q.fixture && x.service === 'cold') : undefined;
    const left = (mate ? (q.s + mate.s) / 2 : q.s) <= L / 2;
    if (mixed.has(q.id)) continue;
    horizontal(`hp-${q.id}`, left ? 0 : L, q.s, Y(q.y) + 40, color);
    if (mate) {
      mixed.add(mate.id);
      horizontal(`hm-${q.id}`, q.s, mate.s, Y(q.y) + 40, color);
    }
    if (q.y > 120) out.push(<DimLine key={`vp-${q.id}`} x1={q.s + 120} y1={Y(0)} x2={q.s + 120} y2={Y(q.y)} text={fmt(q.y)} vertical color={color} />);
    // the other end of a pair is at the same height: one height line is enough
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
      {o.pipeEnds && <PipeEnds ends={e.pipeEnds.filter((q) => o.pipeGroups[pipeGroupOf(q.service)])} labels={o.pipeEndLabels} Y={Y} />}
      <ElevationDims e={e} o={o} />
      {o.dimensions && (
        <>
          <Dim x1={0} y1={Y(0) + 230 + dimsHeight(e, o)} x2={e.lengthMm} y2={Y(0) + 230 + dimsHeight(e, o)} text={`${fmt(e.lengthMm)} mm`} />
          <Dim x1={-230} y1={Y(e.topMm)} x2={-230} y2={Y(e.baseMm)} text={`${fmt(e.topMm - e.baseMm)} mm`} vertical />
        </>
      )}
      <text x={70} y={FS * 1.7} fontSize={FS * 1.3} fontWeight="bold" fill={INK}>
        Wall {e.label}
        <tspan fontWeight="normal" fontSize={FS}> - {m(e.lengthMm)} x {m(e.topMm - e.baseMm)} m</tspan>
      </text>
      <title>{project.name}</title>
    </g>
  );
}

/**
 * The floor or the ceiling of the room, as one end of the fan-out: the room seen from above (floor) or from below (ceiling), its walls
 * with doors and windows, and the outlets on that surface. `tf` puts a point of the plan (mm) where it goes on the sheet.
 */
function SurfaceView({ plan, room, o, tf, kind }: { plan: FloorPlan; room: Room; o: WallLayoutOptions; tf: (p: { x: number; z: number }) => { x: number; y: number }; kind: 'floor' | 'ceiling' }) {
  const world = room.polygon.map((p) => toWorld(plan, p));
  const pts = world.map(tf);
  const ids = new Set(room.wallIds);
  const poly = pts.map((p) => `${p.x},${p.y}`).join(' ');
  const cx = pts.reduce((a, p) => a + p.x, 0) / pts.length;
  const cy = pts.reduce((a, p) => a + p.y, 0) / pts.length;
  const here = (p: FloorPlan['points'][number]) => (pointLayer(plan, p) === 'ceiling') === (kind === 'ceiling');
  return (
    <g fontFamily={FONT}>
      <polygon points={poly} fill={kind === 'floor' ? '#f8fafc' : '#f1f5f9'} stroke="none" />
      {room.polygon.map((a, i) => {
        const b = room.polygon[(i + 1) % room.polygon.length];
        const mid = { x: (a.x + b.x) / 2, y: (a.y + b.y) / 2 };
        const w = flatWalls(plan).find((q) => ids.has(q.id) && distToWall(q, mid) < 1.5);
        if (!w) return null;
        const pa = tf(toWorld(plan, a));
        const pb = tf(toWorld(plan, b));
        return (
          <g key={i}>
            <line x1={pa.x} y1={pa.y} x2={pb.x} y2={pb.y} stroke={INK} strokeWidth={w.thicknessMm + 16} />
            <line x1={pa.x} y1={pa.y} x2={pb.x} y2={pb.y} stroke="#9ca3af" strokeWidth={w.thicknessMm} />
          </g>
        );
      })}
      {o.openings &&
        flatOpenings(plan)
          .filter((q) => ids.has(q.wallId))
          .map((q) => {
            const w = flatWalls(plan).find((x) => x.id === q.wallId)!;
            const [a, b] = openingEnds(plan, w, q).map((v) => toWorld(plan, v));
            if (!nearEdge(world, { x: (a.x + b.x) / 2, z: (a.z + b.z) / 2 }, 60)) return null;
            const ta = tf(a);
            const tb = tf(b);
            return <line key={q.id} x1={ta.x} y1={ta.y} x2={tb.x} y2={tb.y} stroke={q.kind === 'window' ? '#2563eb' : '#f59e0b'} strokeWidth={Math.max(60, w.thicknessMm * 0.7)} />;
          })}
      {o.outlets &&
        plan.points.filter(here).map((p) => {
          const w = toWorld(plan, p);
          const inside = world.length > 2 && pointIn(world, w);
          if (!inside && !nearEdge(world, w, 400)) return null;
          const t = tf(w);
          const info = mediumInfo(floorKind(p.kind).medium);
          return (
            <g key={p.id}>
              <circle cx={t.x} cy={t.y} r={70} fill={info.color} stroke="#ffffff" strokeWidth={8} />
              {o.outletLabels && <Tag x={t.x} y={t.y - 110} size={FS * 0.8} text={p.label} />}
            </g>
          );
        })}
      {kind === 'ceiling' &&
        o.lightDims &&
        plan.points
          .filter((p) => p.kind === 'light')
          .map((p) => {
            const w = toWorld(plan, p);
            if (!(world.length > 2 && pointIn(world, w))) return null;
            const t = tf(w);
            return (
              <g key={`ld-${p.id}`}>
                {lightWalls(world, w).map((l, i) => {
                  const f = tf({ x: l.fx, z: l.fz });
                  return <DimLine key={i} x1={t.x} y1={t.y} x2={f.x} y2={f.y} text={fmt(l.d)} vertical={Math.abs(f.y - t.y) > Math.abs(f.x - t.x)} color="#b45309" />;
                })}
              </g>
            );
          })}
      <text x={cx} y={cy} fontSize={FS * 1.5} textAnchor="middle" fill={INK} fontWeight="bold">
        {kind === 'floor' ? room.name : 'Ceiling'}
      </text>
      <text x={cx} y={cy + FS * 1.5} fontSize={FS} textAnchor="middle" fill="#4b5563">
        {kind === 'floor' ? `Floor, ${room.areaM2.toFixed(1)} m²` : room.name}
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

/** The kinds of pipe end on a list of elevations, for the legend. */
function pipeGroupsUsed(els: FaceElevation[], o: WallLayoutOptions): PipeGroup[] {
  const used = new Set<PipeGroup>();
  for (const e of els) for (const q of e.pipeEnds) if (o.pipeGroups[pipeGroupOf(q.service)]) used.add(pipeGroupOf(q.service));
  return PIPE_GROUPS.filter((g) => used.has(g.id)).map((g) => g.id);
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


/**
 * The sheet of one room, the walls fanned out like a box laid flat: all the walls in a row, left to right as they come round the room,
 * the ceiling hinged on the top edge of one wall and the floor on its bottom edge (the longest wall). Real size, as an SVG.
 */
export function roomSheet(project: Project, plan: FloorPlan, room: Room, o: WallLayoutOptions): SheetSvg {
  const els = roomElevations(plan, project, room);
  const pad = 700;
  const titleH = 700;
  const world = room.polygon.map((p) => toWorld(plan, p));
  // the wall the floor and the ceiling are hinged on
  const ci = els.reduce((best, e, i) => (e.lengthMm > els[best].lengthMm ? i : best), 0);
  const xs: number[] = [];
  let acc = 0;
  for (const e of els) {
    xs.push(acc);
    acc += e.lengthMm;
  }
  const Hmax = Math.max(1, ...els.map((e) => e.topMm));
  const e0 = els[ci];
  let floorG: React.ReactNode = null;
  let ceilG: React.ReactNode = null;
  let minY = -450;
  let maxY = Math.max(...els.map((e) => dimsHeight(e, o))) + 700;
  let minX = 0;
  let maxX = acc;
  if (e0 && o.planView) {
    const L = e0.lengthMm || 1;
    const d = { x: (e0.b.x - e0.a.x) / L, z: (e0.b.z - e0.a.z) / L };
    const n = { x: -d.z, z: d.x }; // into the room
    const s = (p: { x: number; z: number }) => (p.x - e0.a.x) * d.x + (p.z - e0.a.z) * d.z;
    const t = (p: { x: number; z: number }) => (p.x - e0.a.x) * n.x + (p.z - e0.a.z) * n.z;
    const depth = Math.max(...world.map(t), 1000);
    const x0 = xs[ci];
    const wallTop = Hmax - e0.topMm; // the top edge of the wall on the sheet (the floor line is at Hmax)
    const yF = Hmax + dimsHeight(e0, o) + 500;
    const yC = wallTop;
    floorG = <SurfaceView plan={plan} room={room} o={o} kind="floor" tf={(p) => ({ x: x0 + s(p), y: yF + t(p) })} />;
    ceilG = <SurfaceView plan={plan} room={room} o={o} kind="ceiling" tf={(p) => ({ x: x0 + s(p), y: yC - t(p) })} />;
    minY = yC - depth - 500;
    maxY = yF + depth + 400;
    minX = Math.min(minX, x0 + Math.min(...world.map(s)) - 300);
    maxX = Math.max(maxX, x0 + Math.max(...world.map(s)) + 300);
  }
  const legendMedia = o.legend ? mediaUsed(els, o) : [];
  const legendPipes = o.legend && o.pipeEnds ? pipeGroupsUsed(els, o) : [];
  const legendH = legendMedia.length + legendPipes.length ? 400 : 0;
  const width = Math.max(maxX - minX + 2 * pad, 6000);
  const height = maxY - minY + titleH + 2 * pad + legendH;
  const ox = pad - minX + (width - (maxX - minX + 2 * pad)) / 2;
  const oy = titleH + pad - minY;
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
      <g transform={`translate(${ox} ${oy})`}>
        {ceilG}
        {floorG}
        {els.map((e, i) => (
          <g key={e.wallId} transform={`translate(${xs[i]} ${Hmax - e.topMm})`}>
            <Elevation e={e} o={o} project={project} />
          </g>
        ))}
        {/* the corners where the walls are hinged */}
        {xs.slice(1).map((x, i) => (
          <line key={i} x1={x} y1={0} x2={x} y2={Hmax} stroke={INK} strokeWidth={14} />
        ))}
      </g>
      {legendMedia.length + legendPipes.length > 0 && (
        <g transform={`translate(${pad} ${height - pad / 2 - 150})`} fontFamily={FONT} fontSize={FS}>
          {legendMedia.map((id, i) => (
            <g key={id} transform={`translate(${i * 1700} 0)`}>
              <rect width={90} height={90} rx={12} fill={mediumInfo(id).color} />
              <text x={130} y={80} fill={INK}>
                {mediumInfo(id).label}
              </text>
            </g>
          ))}
          {legendPipes.map((g, i) => (
            <g key={g} transform={`translate(${(legendMedia.length + i) * 1700} 0)`}>
              <circle cx={45} cy={45} r={32} fill="#ffffff" stroke={serviceInfo(g === 'air' ? 'air-supply' : g).color} strokeWidth={12} />
              <text x={130} y={80} fill={INK}>
                {PIPE_GROUPS.find((x) => x.id === g)!.label}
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
