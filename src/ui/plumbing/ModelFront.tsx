// The front of a device: the parts of its 3D model seen from the front (the board behind them), in the box (0, 0)-(w, h) before turning.
import { useMemo } from 'react';
import { deviceParts, type MPart } from '../../model/plumbModels';
import type { PlumbDevice } from '../../model/types';

const shade = (hex: string, k: number) => {
  const n = parseInt(hex.slice(1), 16);
  const f = (v: number) => Math.max(0, Math.min(255, Math.round(v * k)));
  return `#${[f((n >> 16) & 255), f((n >> 8) & 255), f(n & 255)].map((v) => v.toString(16).padStart(2, '0')).join('')}`;
};

/** One part seen from the front; y goes down on the screen, up in the model. */
function Part({ q, h }: { q: MPart; h: number }) {
  const y = h - q.y - q.h;
  const stroke = shade(q.color, 0.55);
  const common = { fill: q.color, stroke, strokeWidth: 0.8 };
  if (q.shape === 'cylz' || q.shape === 'sphere') {
    const rx = q.w / 2;
    return (
      <g>
        <ellipse cx={q.x + rx} cy={y + q.h / 2} rx={rx} ry={q.h / 2} {...common} />
        <ellipse cx={q.x + rx * 0.85} cy={y + q.h * 0.4} rx={rx * 0.45} ry={q.h * 0.3} fill="#ffffff" opacity={0.22} />
      </g>
    );
  }
  return (
    <g>
      <rect x={q.x} y={y} width={q.w} height={q.h} rx={q.shape === 'box' ? 1.5 : 0} {...common} />
      {/* a round part has a light stripe along its length */}
      {q.shape === 'cylx' && <rect x={q.x} y={y + q.h * 0.18} width={q.w} height={q.h * 0.18} fill="#ffffff" opacity={0.28} />}
      {q.shape === 'cyly' && <rect x={q.x + q.w * 0.18} y={y} width={q.w * 0.18} height={q.h} fill="#ffffff" opacity={0.28} />}
      {(q.shape === 'hexx' || q.shape === 'hexy') && <rect x={q.x} y={y + q.h * 0.46} width={q.w} height={Math.min(1, q.h)} fill={stroke} opacity={0.5} />}
    </g>
  );
}

export function ModelFront({ d, h }: { d: Pick<PlumbDevice, 'kind' | 'params' | 'on'>; h: number }) {
  const key = `${d.kind}|${JSON.stringify(d.params)}|${d.on}`;
  const parts = useMemo(() => [...deviceParts(d)].sort((a, b) => a.z + a.d - (b.z + b.d)), [key]); // eslint-disable-line react-hooks/exhaustive-deps
  return (
    <g pointerEvents="all">
      {parts.map((q, i) => (
        <Part key={i} q={q} h={h} />
      ))}
    </g>
  );
}
