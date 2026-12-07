// Drawings of the fixtures on the plan and of the devices of a plumbing panel (plain SVG, drawn from their size).
import type { ReactNode } from 'react';
import type { PlumbDevice } from '../../model/types';

const INK = '#1f2937';

/** A device of the plan (valve, faucet or siphon) in a box of `r` radius around (0, 0): no appliance is drawn, only the device itself. */
export function FixtureSymbol({ kind, r, selected, service }: { kind: string; r: number; selected?: boolean; service?: string }) {
  const sw = r * 0.1;
  const ink = selected ? '#1d4ed8' : INK;
  const common = { fill: '#ffffff', stroke: ink, strokeWidth: selected ? sw * 1.6 : sw };
  let body: ReactNode;
  if (kind === 'valve') {
    // a valve: the bow-tie on a short pipe with a handle
    body = (
      <>
        <line x1={-r * 0.9} y1={0} x2={r * 0.9} y2={0} stroke={ink} strokeWidth={sw} />
        <path d={`M${-r * 0.55} ${-r * 0.45}L${r * 0.55} ${r * 0.45}V${-r * 0.45}L${-r * 0.55} ${r * 0.45}z`} {...common} fill={service === 'hot' ? '#fecaca' : '#dbeafe'} />
        <path d={`M0 0V${-r * 0.85}M${-r * 0.35} ${-r * 0.85}h${r * 0.7}`} stroke={ink} strokeWidth={sw * 1.2} fill="none" />
      </>
    );
  } else if (kind === 'siphon') {
    // a trap: the U of the water seal
    body = (
      <>
        <path d={`M${-r * 0.6} ${-r * 0.8}V${r * 0.1}a${r * 0.6} ${r * 0.6} 0 0 0 ${r * 1.2} 0V${-r * 0.35}h${r * 0.4}`} fill="none" stroke={ink} strokeWidth={sw * 1.5} strokeLinecap="round" />
        <path d={`M${-r * 0.45} ${r * 0.1}a${r * 0.45} ${r * 0.45} 0 0 0 ${r * 0.9} 0z`} fill="#dbeafe" stroke="none" />
      </>
    );
  } else {
    // a faucet: the body with a spout, and a handle each for cold and hot
    body = (
      <>
        <rect x={-r * 0.35} y={-r * 0.15} width={r * 0.7} height={r * 0.7} rx={r * 0.1} {...common} />
        <path d={`M0 ${-r * 0.15}V${-r * 0.55}h${r * 0.7}v${r * 0.3}`} fill="none" stroke={ink} strokeWidth={sw * 1.4} strokeLinecap="round" />
        <circle cx={-r * 0.6} cy={r * 0.05} r={r * 0.2} fill="#1d6fd6" stroke={ink} strokeWidth={sw * 0.6} />
        {service !== 'cold-only' && <circle cx={r * 0.0 + r * 0.6} cy={r * 0.05} r={r * 0.2} fill="#d93025" stroke={ink} strokeWidth={sw * 0.6} />}
      </>
    );
  }
  return <g>{body}</g>;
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
