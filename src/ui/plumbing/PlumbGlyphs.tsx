// Drawings of the fixtures on the plan and of the devices of a plumbing panel (plain SVG, drawn from their size).
import type { ReactNode } from 'react';
import type { PlumbGlyph } from '../../model/plumbDevices';
import { fixtureKind } from '../../model/plumbing';
import type { PlumbDevice } from '../../model/types';

const INK = '#1f2937';

/** A fixture seen from above, in a box of `r` radius around (0, 0). */
export function FixtureSymbol({ kind, r, selected }: { kind: string; r: number; selected?: boolean }) {
  const g = fixtureKind(kind).glyph;
  const sw = r * 0.09;
  const common = { fill: '#ffffff', stroke: selected ? '#1d4ed8' : INK, strokeWidth: selected ? sw * 1.6 : sw };
  let body: ReactNode;
  switch (g) {
    case 'basin':
      body = (
        <>
          <rect x={-r} y={-r * 0.75} width={r * 2} height={r * 1.5} rx={r * 0.3} {...common} />
          <ellipse cx={0} cy={r * 0.05} rx={r * 0.62} ry={r * 0.45} fill="#dbeafe" stroke={INK} strokeWidth={sw * 0.7} />
          <circle cx={0} cy={r * 0.05} r={r * 0.08} fill={INK} />
        </>
      );
      break;
    case 'sink':
    case 'utility':
      body = (
        <>
          <rect x={-r * 1.1} y={-r * 0.75} width={r * 2.2} height={r * 1.5} rx={r * 0.1} {...common} />
          <rect x={-r * 0.95} y={-r * 0.55} width={r * 1.1} height={r * 1.1} rx={r * 0.15} fill="#dbeafe" stroke={INK} strokeWidth={sw * 0.7} />
          {g === 'sink' && <rect x={r * 0.3} y={-r * 0.55} width={r * 0.6} height={r * 1.1} rx={r * 0.1} fill="#dbeafe" stroke={INK} strokeWidth={sw * 0.7} />}
        </>
      );
      break;
    case 'shower':
      body = (
        <>
          <rect x={-r} y={-r} width={r * 2} height={r * 2} {...common} />
          <circle cx={0} cy={0} r={r * 0.55} fill="#dbeafe" stroke={INK} strokeWidth={sw * 0.7} />
          <path d={`M${-r * 0.3} ${-r * 0.3}L${r * 0.3} ${r * 0.3}M${r * 0.3} ${-r * 0.3}L${-r * 0.3} ${r * 0.3}`} stroke={INK} strokeWidth={sw * 0.7} />
        </>
      );
      break;
    case 'bath':
      body = (
        <>
          <rect x={-r * 1.3} y={-r * 0.75} width={r * 2.6} height={r * 1.5} rx={r * 0.35} {...common} />
          <rect x={-r * 1.1} y={-r * 0.55} width={r * 2.2} height={r * 1.1} rx={r * 0.5} fill="#dbeafe" stroke={INK} strokeWidth={sw * 0.7} />
        </>
      );
      break;
    case 'wc':
      body = (
        <>
          <rect x={-r * 0.6} y={-r * 0.95} width={r * 1.2} height={r * 0.5} rx={r * 0.1} {...common} />
          <path d={`M${-r * 0.55} ${-r * 0.4}h${r * 1.1}v${r * 0.45}a${r * 0.55} ${r * 0.7} 0 0 1 ${-r * 1.1} 0z`} {...common} />
        </>
      );
      break;
    case 'urinal':
      body = <path d={`M${-r * 0.6} ${-r * 0.9}h${r * 1.2}v${r * 1}a${r * 0.6} ${r * 0.8} 0 0 1 ${-r * 1.2} 0z`} {...common} />;
      break;
    case 'bidet':
      body = <ellipse cx={0} cy={0} rx={r * 0.6} ry={r * 0.9} {...common} />;
      break;
    case 'washer':
    case 'dishwasher':
      body = (
        <>
          <rect x={-r * 0.9} y={-r * 0.9} width={r * 1.8} height={r * 1.8} rx={r * 0.12} {...common} />
          <circle cx={0} cy={r * 0.1} r={r * 0.5} fill="#dbeafe" stroke={INK} strokeWidth={sw * 0.7} />
          {g === 'dishwasher' && <path d={`M${-r * 0.3} ${r * 0.1}h${r * 0.6}`} stroke={INK} strokeWidth={sw * 0.7} />}
        </>
      );
      break;
    case 'tap':
      body = (
        <>
          <circle cx={0} cy={0} r={r * 0.7} {...common} />
          <path d={`M${-r * 0.35} ${r * 0.1}h${r * 0.7}M0 ${r * 0.1}v${-r * 0.4}`} stroke={INK} strokeWidth={sw * 1.2} />
        </>
      );
      break;
    case 'drain':
      body = (
        <>
          <rect x={-r * 0.7} y={-r * 0.7} width={r * 1.4} height={r * 1.4} {...common} />
          <path d={`M${-r * 0.4} ${-r * 0.2}h${r * 0.8}M${-r * 0.4} ${r * 0.2}h${r * 0.8}M${-r * 0.4} 0h${r * 0.8}`} stroke={INK} strokeWidth={sw * 0.7} />
        </>
      );
      break;
    default:
      body = <circle r={r * 0.8} {...common} />;
  }
  return <g>{body}</g>;
}

/** The symbol of a device inside its box (0, 0)-(w, h) before turning. */
export function DeviceGlyph({ glyph, w, h, d, flow }: { glyph: PlumbGlyph; w: number; h: number; d: PlumbDevice; flow?: number }) {
  const cx = w / 2;
  const cy = h / 2;
  const s = { fill: '#ffffff', stroke: INK, strokeWidth: 1.4 };
  const thin = { fill: 'none', stroke: INK, strokeWidth: 1.2 };
  const open = d.on;
  // text stays upright when the device is turned
  const text = (t: string, x = cx, y = cy + 3.5, size = 10, fill = INK) => (
    <text x={x} y={y} fontSize={size} textAnchor="middle" fill={fill} fontFamily="Helvetica, Arial, sans-serif" fontWeight={600} pointerEvents="none" transform={d.rot ? `rotate(${-d.rot} ${x} ${y - size * 0.35})` : undefined}>
      {t}
    </text>
  );
  const bow = (fill = '#ffffff') => <path d={`M${w * 0.28} ${cy - h * 0.22}L${w * 0.72} ${cy + h * 0.22}V${cy - h * 0.22}L${w * 0.28} ${cy + h * 0.22}z`} fill={fill} stroke={INK} strokeWidth={1.4} />;
  switch (glyph) {
    case 'inlet':
      return (
        <>
          <rect x={1} y={1} width={w - 2} height={h - 2} rx={6} fill={d.on ? '#dbeafe' : '#f3f4f6'} stroke={INK} strokeWidth={1.4} />
          {text(String(d.params.source ?? 'Supply'), cx, cy - 2, 9)}
          {text(`${d.params.bar ?? 3} bar`, cx, cy + 11, 9)}
        </>
      );
    case 'outlet':
      return (
        <>
          <rect x={1} y={1} width={w - 2} height={h - 2} rx={6} fill="#efe3d3" stroke={INK} strokeWidth={1.4} />
          {text(String(d.params.target ?? 'Sewer'), cx, cy - 2, 9)}
          {text(`Ø${d.params.dn ?? 110}`, cx, cy + 11, 9)}
        </>
      );
    case 'ball':
    case 'backflow':
      return (
        <>
          <line x1={0} y1={cy} x2={w} y2={cy} {...thin} />
          {bow(open ? '#ffffff' : '#fecaca')}
          <path d={open ? `M${cx} ${cy}V${cy - h * 0.38}M${cx - 7} ${cy - h * 0.38}h14` : `M${cx} ${cy}V${cy - h * 0.38}M${cx} ${cy - h * 0.38}h0`} stroke={open ? INK : '#b91c1c'} strokeWidth={2} fill="none" />
          {!open && <path d={`M${cx - 5} ${cy - h * 0.38}h10`} stroke="#b91c1c" strokeWidth={2} transform={`rotate(90 ${cx} ${cy - h * 0.38})`} />}
          {glyph === 'backflow' && text('BP', cx, cy + h * 0.42, 8)}
        </>
      );
    case 'check':
      return (
        <>
          <line x1={0} y1={cy} x2={w} y2={cy} {...thin} />
          <path d={`M${w * 0.3} ${cy - h * 0.25}L${w * 0.65} ${cy}L${w * 0.3} ${cy + h * 0.25}z`} {...s} />
          <line x1={w * 0.7} y1={cy - h * 0.28} x2={w * 0.7} y2={cy + h * 0.28} stroke={INK} strokeWidth={2.2} />
          {!open && <path d={`M${w * 0.2} ${cy - h * 0.4}L${w * 0.8} ${cy + h * 0.4}`} stroke="#b91c1c" strokeWidth={2} />}
        </>
      );
    case 'evalve':
      return (
        <>
          <line x1={0} y1={cy + 4} x2={w} y2={cy + 4} {...thin} />
          <g transform={`translate(0 4)`}>{bow(open ? '#bbf7d0' : '#fecaca')}</g>
          <line x1={cx} y1={cy + 4} x2={cx} y2={cy - h * 0.2} stroke={INK} strokeWidth={1.4} />
          <rect x={cx - 11} y={1} width={22} height={cy - h * 0.2 - 1} rx={3} fill="#fef9c3" stroke={INK} strokeWidth={1.2} />
          {text(String(d.params.type ?? '').startsWith('Sol') ? 'S' : 'M', cx, cy - h * 0.2 - 3.5, 9)}
        </>
      );
    case 'prv':
      return (
        <>
          <line x1={0} y1={cy} x2={w} y2={cy} {...thin} />
          {bow()}
          <path d={`M${cx} ${cy}V${cy - h * 0.2}`} stroke={INK} strokeWidth={1.4} />
          <path d={`M${cx - 7} ${cy - h * 0.2}h14M${cx - 6} ${cy - h * 0.3}h12M${cx - 7} ${cy - h * 0.4}h14`} stroke={INK} strokeWidth={1.4} />
        </>
      );
    case 'mixing':
    case 'diverter':
      return (
        <>
          <circle cx={cx} cy={cy} r={Math.min(w, h) * 0.3} {...s} fill={glyph === 'mixing' ? '#fde68a' : '#ffffff'} />
          {text(glyph === 'mixing' ? 'MIX' : open ? '→1' : '→2', cx, cy + 3, 8)}
          <path d={`M0 ${h * 0.3}H${cx - 10}M0 ${h * 0.7}H${cx - 10}M${w} ${h * 0.5}H${cx + 10}`} {...thin} />
        </>
      );
    case 'manifold':
    case 'header':
      return (
        <>
          <rect x={w * 0.35} y={4} width={w * 0.3} height={h - 8} rx={5} fill={glyph === 'manifold' ? '#e0f2fe' : '#efe3d3'} stroke={INK} strokeWidth={1.6} />
          {text(glyph === 'manifold' ? 'M' : 'H', cx, cy + 3.5, 10)}
          <line x1={0} y1={cy} x2={w * 0.35} y2={cy} {...thin} />
          <line x1={w * 0.65} y1={cy} x2={w} y2={cy} {...thin} />
        </>
      );
    case 'bend': {
      const a = Number(d.params.angle ?? 90);
      return (
        <>
          <path d={a >= 90 ? `M0 ${cy}H${cx}Q${w} ${cy} ${w * 0.5} ${h}` : `M0 ${cy}H${w * 0.4}L${w} ${cy + (h * 0.5) * Math.tan((a * Math.PI) / 180) * 0.5}`} fill="none" stroke={INK} strokeWidth={3} />
          {text(`${a}°`, cx + 8, cy - 5, 9)}
        </>
      );
    }
    case 'tee':
    case 'wye':
    case 'cross':
      return (
        <>
          <path d={`M0 ${cy}H${w}M${cx} ${cy}V${h}${glyph === 'cross' ? `M${cx} 0V${cy}` : ''}`} fill="none" stroke={INK} strokeWidth={3} />
          {glyph === 'wye' && <path d={`M${cx - 12} ${cy}L${cx + 2} ${h}`} stroke={INK} strokeWidth={0} />}
          {text(glyph === 'tee' ? 'T' : glyph === 'wye' ? '45°' : '+', cx + 9, cy - 5, 9)}
        </>
      );
    case 'reducer':
      return (
        <>
          <path d={`M0 ${cy - 9}L${w} ${cy - 5}V${cy + 5}L0 ${cy + 9}z`} {...s} />
          {text(`${d.params.from ?? ''}→${d.params.to ?? ''}`, cx, cy + 20, 8)}
        </>
      );
    case 'adapter':
      return (
        <>
          <rect x={4} y={cy - 8} width={w * 0.42} height={16} fill="#e5e7eb" stroke={INK} strokeWidth={1.2} />
          <rect x={w * 0.54} y={cy - 6} width={w * 0.42} height={12} fill="#fde68a" stroke={INK} strokeWidth={1.2} />
          {text(`${String(d.params.joinA ?? '').slice(0, 5)}/${String(d.params.joinB ?? '').slice(0, 5)}`, cx, cy + 22, 7)}
        </>
      );
    case 'union':
      return (
        <>
          <line x1={0} y1={cy} x2={w} y2={cy} {...thin} />
          <rect x={cx - 12} y={cy - 8} width={10} height={16} {...s} />
          <rect x={cx + 2} y={cy - 8} width={10} height={16} {...s} />
        </>
      );
    case 'cap':
      return (
        <>
          <line x1={0} y1={cy} x2={w * 0.6} y2={cy} {...thin} />
          <line x1={w * 0.6} y1={cy - 9} x2={w * 0.6} y2={cy + 9} stroke={INK} strokeWidth={3.5} />
        </>
      );
    case 'filter':
    case 'strainer':
    case 'dosing':
    case 'descaler':
    case 'uv':
    case 'tank':
    case 'grease':
      return (
        <>
          <line x1={0} y1={cy} x2={w} y2={cy} {...thin} />
          <rect x={w * 0.22} y={cy - h * 0.34} width={w * 0.56} height={h * 0.68} rx={glyph === 'tank' ? 4 : 8} fill={glyph === 'uv' ? '#ede9fe' : glyph === 'descaler' ? '#fef3c7' : '#ffffff'} stroke={INK} strokeWidth={1.4} />
          {glyph === 'filter' && <path d={`M${w * 0.32} ${cy - 8}L${w * 0.68} ${cy + 8}M${w * 0.32} ${cy}L${w * 0.68} ${cy + 16}M${w * 0.32} ${cy - 16}L${w * 0.68} ${cy}`} stroke={INK} strokeWidth={0.9} clipPath="none" />}
          {glyph === 'strainer' && <path d={`M${w * 0.3} ${cy - 6}L${w * 0.7} ${cy + 6}`} stroke={INK} strokeWidth={1.2} />}
          {glyph === 'uv' && text('UV', cx, cy + 3.5, 10)}
          {glyph === 'descaler' && <path d={`M${w * 0.3} ${cy}q4 -9 8 0q4 9 8 0q4 -9 8 0`} fill="none" stroke={INK} strokeWidth={1.3} />}
          {glyph === 'dosing' && <path d={`M${cx} ${cy - 10}q-6 9 0 13q6 -4 0 -13z`} fill="#38bdf8" stroke={INK} strokeWidth={1} />}
          {glyph === 'tank' && text('T', cx, cy + 3.5, 10)}
          {glyph === 'grease' && text('G', cx, cy + 3.5, 10)}
        </>
      );
    case 'softener':
      return (
        <>
          <rect x={w * 0.2} y={4} width={w * 0.6} height={h - 22} rx={10} fill="#ecfccb" stroke={INK} strokeWidth={1.4} />
          {text('SOFT', cx, h * 0.4, 9)}
          <rect x={w * 0.3} y={h - 18} width={w * 0.4} height={14} rx={3} fill="#f3f4f6" stroke={INK} strokeWidth={1.2} />
          {text('salt', cx, h - 8, 8)}
        </>
      );
    case 'meter':
    case 'sensor':
      return (
        <>
          <line x1={0} y1={cy} x2={w} y2={cy} {...thin} />
          <circle cx={cx} cy={cy} r={Math.min(w, h) * 0.34} fill="#ffffff" stroke={INK} strokeWidth={1.6} />
          {text(glyph === 'sensor' ? 'F' : 'm³', cx, cy - 1, 10)}
          {flow !== undefined && text(`${flow.toFixed(1)}`, cx, cy + 9, 8, '#1d4ed8')}
        </>
      );
    case 'gauge':
      return (
        <>
          <circle cx={cx} cy={cy - 3} r={14} fill="#ffffff" stroke={INK} strokeWidth={1.4} />
          <path d={`M${cx} ${cy - 3}L${cx + 7} ${cy - 10}`} stroke="#b91c1c" strokeWidth={1.6} />
          <line x1={cx} y1={cy + 11} x2={cx} y2={h} {...thin} />
        </>
      );
    case 'heater':
      return (
        <>
          <rect x={8} y={6} width={w - 16} height={h - 22} rx={14} fill={d.on ? '#fee2e2' : '#f3f4f6'} stroke={INK} strokeWidth={1.6} />
          <path d={`M${cx - 18} ${cy - 10}l6 -8l6 16l6 -16l6 16l6 -16l6 8`} fill="none" stroke="#b91c1c" strokeWidth={1.6} />
          {text(`${d.params.litres ?? 80} L`, cx, cy + 12, 10)}
        </>
      );
    case 'pump':
      return (
        <>
          <line x1={0} y1={cy} x2={w} y2={cy} {...thin} />
          <circle cx={cx} cy={cy} r={Math.min(w, h) * 0.34} fill={d.on ? '#dcfce7' : '#f3f4f6'} stroke={INK} strokeWidth={1.6} />
          <path d={`M${cx - 6} ${cy - 8}L${cx + 9} ${cy}L${cx - 6} ${cy + 8}z`} fill={INK} />
        </>
      );
    case 'vessel':
      return (
        <>
          <circle cx={cx} cy={cy - 6} r={Math.min(w, h) * 0.38} fill="#e0f2fe" stroke={INK} strokeWidth={1.5} />
          <path d={`M${cx - 20} ${cy - 6}H${cx + 20}`} stroke={INK} strokeWidth={1} strokeDasharray="3 2" />
          <line x1={cx} y1={cy + 12} x2={cx} y2={h} {...thin} />
        </>
      );
    case 'trap':
      return (
        <>
          <path d={`M0 ${cy - 6}H${w * 0.3}V${cy + 10}Q${cx} ${cy + 18} ${w * 0.7} ${cy + 10}V${cy + 6}H${w}`} fill="none" stroke={INK} strokeWidth={3} />
        </>
      );
    case 'cleanout':
      return (
        <>
          <line x1={0} y1={cy} x2={w} y2={cy} stroke={INK} strokeWidth={3} />
          <rect x={cx - 5} y={cy - 12} width={10} height={9} {...s} />
          {text('CO', cx, cy + 14, 8)}
        </>
      );
    case 'backwater':
      return (
        <>
          <line x1={0} y1={cy} x2={w} y2={cy} stroke={INK} strokeWidth={3} />
          <path d={`M${cx - 8} ${cy - 10}L${cx + 8} ${cy + 2}`} stroke={INK} strokeWidth={2} />
          {text('BV', cx, cy + 15, 8)}
        </>
      );
    case 'pipeend':
      return (
        <>
          <rect x={1} y={1} width={w - 2} height={h - 2} rx={h / 2} fill="#f8fafc" stroke={INK} strokeWidth={1.2} strokeDasharray="4 2" />
          <text x={8} y={h / 2 + 3} fontSize={8.5} fill={INK} fontFamily="Helvetica, Arial, sans-serif" pointerEvents="none" transform={d.rot ? `rotate(${-d.rot} ${w / 2} ${h / 2})` : undefined}>
            {(d.label || "pipe").slice(0, 32)}
          </text>
        </>
      );
    default:
      return <rect x={1} y={1} width={w - 2} height={h - 2} {...s} />;
  }
}
