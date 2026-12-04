import { objectFront, resolveFurniture, furnitureDef } from '../../model/furniture';
import { mmToPx } from '../../model/walls';
import type { FloorPlan, Project } from '../../model/types';

/** Furniture and appliances seen from above: the parts as shapes, turned by the rotation of the object; the front is marked. */
export function ObjectsLayer({ plan, project, k, selected, faded, handles, hidden }: { plan: FloorPlan; project: Project; k: number; selected: string | null; faded: boolean; handles: boolean; hidden: (id: string) => boolean }) {
  const px = (mm: number) => mmToPx(plan, mm);
  return (
    <g opacity={faded ? 0.3 : undefined}>
      {(plan.objects ?? []).map((o) => {
        const d = furnitureDef(project, o.def);
        if (!d || hidden(o.id)) return null;
        const r = resolveFurniture(d, o.params);
        const W = px(r.width);
        const D = px(r.depth);
        const sel = selected === o.id;
        const lift = d.mount === 'wall' || d.mount === 'ceiling';
        const f = objectFront(o);
        return (
          <g key={o.id} data-hit={`ob:${o.id}`} transform={`translate(${o.x} ${o.y}) rotate(${o.rot})`} style={{ cursor: handles ? 'move' : undefined }}>
            <rect x={-W / 2} y={-D / 2} width={W} height={D} fill="#ffffff" fillOpacity={lift ? 0.25 : 0.55} stroke={sel ? '#1d4ed8' : '#6b7280'} strokeWidth={(sel ? 2 : 1) * k} strokeDasharray={lift ? `${4 * k} ${3 * k}` : undefined} />
            {r.parts.map((p, i) => {
              const x = px(p.x) - W / 2;
              const y = px(p.z) - D / 2;
              const w = px(p.w);
              const h = px(p.d);
              const cut = p.op !== 'add';
              const common = { fill: cut ? '#ffffff' : p.color, fillOpacity: cut ? 0.9 : lift ? 0.45 : 0.8, stroke: '#4b5563', strokeWidth: 0.6 * k, strokeOpacity: 0.7 };
              return p.shape === 'cylinder' ? <ellipse key={i} cx={x + w / 2} cy={y + h / 2} rx={w / 2} ry={h / 2} {...common} /> : <rect key={i} x={x} y={y} width={w} height={h} {...common} />;
            })}
            {/* the front: a small arrow on its middle */}
            <path d={`M${-4 * k} ${D / 2 + 2 * k} L0 ${D / 2 + 7 * k} L${4 * k} ${D / 2 + 2 * k}`} fill="none" stroke={sel ? '#1d4ed8' : '#6b7280'} strokeWidth={1.4 * k} />
            <g transform={`rotate(${-o.rot})`} pointerEvents="none">
              <text y={0} fontSize={Math.min(11 * k, Math.max(7 * k, Math.min(W, D) * 0.28))} textAnchor="middle" fill="#111827" stroke="#ffffff" strokeWidth={2.4 * k} paintOrder="stroke" fontFamily="Helvetica, Arial, sans-serif">
                {o.label}
              </text>
            </g>
            {sel && handles && (
              <g>
                <line x1={0} y1={D / 2} x2={0} y2={D / 2 + 22 * k} stroke="#1d4ed8" strokeWidth={1.4 * k} />
                <circle cx={0} cy={D / 2 + 22 * k} r={5 * k} fill="#ffffff" stroke="#1d4ed8" strokeWidth={2 * k} data-hit={`or:${o.id}`} style={{ cursor: 'grab' }}>
                  <title>Drag to turn it</title>
                </circle>
              </g>
            )}
            <title>{`${o.label}: ${d.name}, ${Math.round(r.width)} x ${Math.round(r.depth)} x ${Math.round(r.height)} mm (front ${f.x.toFixed(0)},${f.y.toFixed(0)})`}</title>
          </g>
        );
      })}
    </g>
  );
}
