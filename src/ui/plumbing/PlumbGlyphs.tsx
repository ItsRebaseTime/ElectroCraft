// Drawings of the fixtures on the plan and of the devices of a plumbing panel (plain SVG, drawn from their size).
import type { PlumbDevice } from '../../model/types';

const INK = '#1f2937';

/**
 * The end of a pipe at a device: a simple circle in the colour of what flows (blue cold, red hot, orange heating, brown waste) with an arrow that
 * comes into the circle (a supply) or leaves it (a drain, a return). `dir` is the way from the device to the pipe (unit vector).
 */
export function EndSymbol({ r, color, flow, dir, used, selected }: { r: number; color: string; flow: 'in' | 'out'; dir: { x: number; y: number }; used: boolean; selected?: boolean }) {
  const len = r * 1.7;
  // the arrow lies along the way of the pipe: in = from the pipe side towards the circle, out = from the circle away to the pipe side
  const [from, to] = flow === 'in' ? [r + len, r * 1.05] : [r * 1.05, r + len];
  const p = (d: number) => ({ x: dir.x * d, y: dir.y * d });
  const a = p(from);
  const b = p(to);
  const head = r * 0.5;
  const sgn = to > from ? 1 : -1;
  const side = { x: -dir.y, y: dir.x };
  const h1 = { x: b.x - dir.x * head * sgn + side.x * head * 0.55, y: b.y - dir.y * head * sgn + side.y * head * 0.55 };
  const h2 = { x: b.x - dir.x * head * sgn - side.x * head * 0.55, y: b.y - dir.y * head * sgn - side.y * head * 0.55 };
  return (
    <g pointerEvents="none">
      <line x1={a.x} y1={a.y} x2={b.x} y2={b.y} stroke={color} strokeWidth={r * 0.28} strokeLinecap="round" />
      <path d={`M${h1.x} ${h1.y}L${b.x} ${b.y}L${h2.x} ${h2.y}`} fill="none" stroke={color} strokeWidth={r * 0.28} strokeLinecap="round" strokeLinejoin="round" />
      <circle r={r} fill={used ? color : '#ffffff'} fillOpacity={used ? 0.25 : 1} stroke={selected ? '#1d4ed8' : color} strokeWidth={r * (selected ? 0.45 : 0.3)} />
    </g>
  );
}

/** The pipe of a floor plan that arrives at the panel: a dashed pill with its name (every other device is drawn from its model). */
export function PipeEndGlyph({ w, h, d }: { w: number; h: number; d: PlumbDevice }) {
  return (
    <>
      <rect x={1} y={1} width={w - 2} height={h - 2} rx={h / 2} fill="#f8fafc" stroke={INK} strokeWidth={1.2} strokeDasharray="4 2" />
      <text x={10} y={h / 2 + 4} fontSize={11} fill={INK} fontFamily="Helvetica, Arial, sans-serif" pointerEvents="none" transform={d.rot ? `rotate(${-d.rot} ${w / 2} ${h / 2})` : undefined}>
        {(d.label || 'pipe').slice(0, 26)}
      </text>
    </>
  );
}
