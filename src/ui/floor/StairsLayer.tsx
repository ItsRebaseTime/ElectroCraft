import { memo } from 'react';
import { stairSteps, slabOpenings, stairRise, stepsOf } from '../../model/stairs';
import type { FloorPlan, FloorStair } from '../../model/types';
import { mmToPx } from '../../model/walls';

const FILL = '#d6d3d1';
const EDGE = '#57534e';

/** The stairs of a plan drawn from above (steps and an arrow up), and the openings the stairs of the floor below make in this floor. */
function StairsLayerInner({ plan, plans, k, selected }: { plan: FloorPlan; plans: FloorPlan[]; k: number; selected: string | null }) {
  const px = (mm: number) => mmToPx(plan, mm);
  const pt = (p: { x: number; z: number }) => `${px(p.x)},${px(p.z)}`;
  const holes = slabOpenings(plans, plan).filter((o) => o.through === 'floor');
  return (
    <g>
      {holes.map((o) => (
        <polygon key={`${o.owner.id}-${o.stair.id}`} points={o.outline.map(pt).join(' ')} fill="#fef3c7" fillOpacity={0.45} stroke="#b45309" strokeWidth={1.4 * k} strokeDasharray={`${5 * k} ${3 * k}`} pointerEvents="none" />
      ))}
      {(plan.stairs ?? []).map((s) => (
        <StairView key={s.id} plan={plan} plans={plans} s={s} k={k} selected={selected === s.id} />
      ))}
    </g>
  );
}

function StairView({ plan, plans, s, k, selected }: { plan: FloorPlan; plans: FloorPlan[]; s: FloorStair; k: number; selected: boolean }) {
  const px = (mm: number) => mmToPx(plan, mm);
  const rise = stairRise(plans, plan);
  const steps = stairSteps(plan, s, rise);
  const stroke = selected ? '#1d4ed8' : EDGE;
  const sw = (selected ? 2 : 1.2) * k;
  const cx = s.x;
  const cy = s.y;
  const a = (s.angle * Math.PI) / 180;
  // the arrow shows the way up: along a straight stair, round a spiral
  let arrow;
  if (s.kind === 'straight') {
    const len = px(s.lengthMm) * 0.36;
    const ux = Math.cos(a);
    const uy = Math.sin(a);
    const tip = { x: cx + ux * len, y: cy + uy * len };
    arrow = (
      <g stroke={stroke} strokeWidth={sw} fill="none" pointerEvents="none">
        <line x1={cx - ux * len} y1={cy - uy * len} x2={tip.x} y2={tip.y} />
        <polyline points={`${tip.x - ux * 8 * k - uy * 5 * k},${tip.y - uy * 8 * k + ux * 5 * k} ${tip.x},${tip.y} ${tip.x - ux * 8 * k + uy * 5 * k},${tip.y - uy * 8 * k - ux * 5 * k}`} />
      </g>
    );
  } else {
    const r = px(s.radiusMm) * 0.62;
    const dir = s.turn === 'cw' ? 1 : -1;
    const a0 = a + dir * 0.35;
    const a1 = a + dir * 2.4;
    const p0 = { x: cx + r * Math.cos(a0), y: cy + r * Math.sin(a0) };
    const p1 = { x: cx + r * Math.cos(a1), y: cy + r * Math.sin(a1) };
    const ta = a1 + dir * Math.PI / 2;
    arrow = (
      <g stroke={stroke} strokeWidth={sw} fill="none" pointerEvents="none">
        <path d={`M${p0.x},${p0.y} A${r},${r} 0 0 ${dir === 1 ? 1 : 0} ${p1.x},${p1.y}`} />
        <polyline points={`${p1.x - Math.cos(ta) * 8 * k + Math.sin(ta) * 5 * k},${p1.y - Math.sin(ta) * 8 * k - Math.cos(ta) * 5 * k} ${p1.x},${p1.y} ${p1.x - Math.cos(ta) * 8 * k - Math.sin(ta) * 5 * k},${p1.y - Math.sin(ta) * 8 * k + Math.cos(ta) * 5 * k}`} />
      </g>
    );
  }
  return (
    <g data-hit={`st:${s.id}`} style={{ cursor: 'move' }}>
      {s.kind === 'spiral' && <circle cx={cx} cy={cy} r={px(s.radiusMm)} fill="#ffffff" fillOpacity={0.6} stroke={stroke} strokeWidth={sw} />}
      {steps.map((st, i) => (
        <polygon key={i} points={st.poly.map((p) => `${px(p.x)},${px(p.z)}`).join(' ')} fill={FILL} fillOpacity={0.85} stroke={stroke} strokeWidth={sw * 0.7} />
      ))}
      {arrow}
      <text x={cx} y={cy + 4 * k} fontSize={11 * k} textAnchor="middle" fill={stroke} stroke="#ffffff" strokeWidth={3 * k} paintOrder="stroke" pointerEvents="none">
        UP {stepsOf(s, rise)}
      </text>
    </g>
  );
}

/** Drawn again only when the plan, the zoom or what it is given changes (not while the view is panned or something else on the plan changes). */
export const StairsLayer = memo(StairsLayerInner);
