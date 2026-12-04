import { SUGGESTION_COLORS, SUGGESTION_LABELS } from '../../model/placement';
import { mmToPx } from '../../model/walls';
import type { FloorPlan } from '../../model/types';

/** Suggested devices: a dashed rounded outline on the wall face (or a ring on the ceiling) in the colour of what it is, until it is accepted. */
export function SuggestionsLayer({ plan, k, selected, labels }: { plan: FloorPlan; k: number; selected: string | null; labels: boolean }) {
  const px = (mm: number) => mmToPx(plan, mm);
  return (
    <g>
      {(plan.suggestions ?? [])
        .filter((s) => s.status === 'suggested')
        .map((s) => {
          const color = SUGGESTION_COLORS[s.kind];
          const sel = selected === s.id;
          const ceiling = s.heightMm === 'ceiling';
          // along the wall: the tangent is the normal turned a quarter
          const ang = (Math.atan2(s.ny, s.nx) * 180) / Math.PI;
          const w = Math.max(px(90), 7 * k) * (ceiling ? 1.4 : Math.min(s.count, 4) * 0.9 + 0.2);
          const h = Math.max(px(90), 7 * k);
          return (
            <g key={s.id} data-hit={`sg:${s.id}`} style={{ cursor: 'pointer' }}>
              {ceiling ? (
                <circle cx={s.x} cy={s.y} r={Math.max(px(130), 8 * k)} fill={color} fillOpacity={0.18} stroke={sel ? '#1d4ed8' : color} strokeWidth={(sel ? 2.4 : 1.6) * k} strokeDasharray={`${4 * k} ${3 * k}`} />
              ) : (
                <g transform={`translate(${s.x + s.nx * h * 0.6} ${s.y + s.ny * h * 0.6}) rotate(${ang - 90})`}>
                  <rect x={-w / 2} y={-h / 2} width={w} height={h} rx={h * 0.28} fill={color} fillOpacity={0.2} stroke={sel ? '#1d4ed8' : color} strokeWidth={(sel ? 2.4 : 1.6) * k} strokeDasharray={`${4 * k} ${3 * k}`} />
                </g>
              )}
              {(labels || sel) && (
                <text x={s.x + s.nx * px(260)} y={s.y + s.ny * px(260) + 3 * k} fontSize={9 * k} textAnchor="middle" fill={color} stroke="#ffffff" strokeWidth={2.4 * k} paintOrder="stroke" fontFamily="Helvetica, Arial, sans-serif" pointerEvents="none">
                  {SUGGESTION_LABELS[s.kind]}
                  {s.count > 1 ? ` ×${s.count}` : ''}
                </text>
              )}
              <title>{`${s.label}${s.note ? ` (${s.note})` : ''}: click to see it, accept or reject`}</title>
            </g>
          );
        })}
    </g>
  );
}
