import { memo } from 'react';
import type { FloorPlan, FloorZone, Project, Vec } from '../../model/types';
import { portPosition, zoneDepth, zoneLayout, zoneKind, zonesOf } from '../../model/zones';

const path = (nodes: Vec[]) => `M${nodes.map((p) => `${p.x},${p.y}`).join(' L')} Z`;

/** Heating zones and no-go areas on the floor of the plan: the outer ones first, the ones inside them on top. */
function ZonesLayerInner({ plan, project, k, selected, handles, faded }: { plan: FloorPlan; project: Project; k: number; selected: string | null; handles: boolean; faded: boolean }) {
  const zones = [...zonesOf(plan)].sort((a, b) => zoneDepth(plan, a) - zoneDepth(plan, b));
  return (
    <g opacity={faded ? 0.3 : undefined}>
      <defs>
        <pattern id="zone-nogo" width="8" height="8" patternUnits="userSpaceOnUse" patternTransform="rotate(45)">
          <rect width="8" height="8" fill="#e5e7eb" fillOpacity="0.6" />
          <line x1="0" y1="0" x2="0" y2="8" stroke="#6b7280" strokeWidth="1.6" />
        </pattern>
      </defs>
      {zones.map((z) => {
        const info = zoneKind(z.kind);
        const sel = selected === z.id;
        const fill = z.kind === 'nogo' ? 'url(#zone-nogo)' : info.color;
        const mid = z.nodes.reduce((a, p) => ({ x: a.x + p.x / z.nodes.length, y: a.y + p.y / z.nodes.length }), { x: 0, y: 0 });
        return (
          <g key={z.id} data-hit={`z:${z.id}`}>
            <path d={path(z.nodes)} fill={fill} fillOpacity={z.kind === 'nogo' ? 1 : 0.16} stroke={sel ? '#1d4ed8' : info.color} strokeWidth={(sel ? 2.4 : 1.6) * k} strokeDasharray={z.kind === 'heat-film' ? `${6 * k} ${3 * k}` : undefined} strokeLinejoin="round" />
            <ZoneFill plan={plan} project={project} z={z} k={k} color={info.color} />
            <text x={mid.x} y={mid.y} fontSize={11 * k} textAnchor="middle" fill={info.color} stroke="#ffffff" strokeWidth={3 * k} paintOrder="stroke" fontWeight="bold" fontFamily="Helvetica, Arial, sans-serif" pointerEvents="none">
              {z.name}
            </text>
            {z.ports &&
              (['in', 'out'] as const).map((w) => {
                const p = portPosition(z, z.ports![w]);
                return (
                  <g key={w} data-hit={handles && sel ? `zp:${z.id}:${w}` : undefined} style={{ cursor: handles && sel ? 'grab' : undefined }}>
                    <circle cx={p.x} cy={p.y} r={6 * k} fill={w === 'in' ? '#dc2626' : '#2563eb'} stroke="#ffffff" strokeWidth={2 * k} />
                    <text x={p.x} y={p.y + 3.2 * k} fontSize={8 * k} textAnchor="middle" fill="#ffffff" fontWeight="bold" pointerEvents="none">
                      {w === 'in' ? 'S' : 'R'}
                    </text>
                    <title>{w === 'in' ? 'Supply pipe (drag along the edge)' : 'Return pipe (drag along the edge)'}</title>
                  </g>
                );
              })}
            {sel &&
              handles &&
              z.nodes.map((p, i) => (
                <circle key={i} cx={p.x} cy={p.y} r={5 * k} fill="#ffffff" stroke="#1d4ed8" strokeWidth={2 * k} data-hit={`zn:${z.id}:${i}`} style={{ cursor: 'move' }} />
              ))}
            {sel &&
              handles &&
              z.nodes.map((a, i) => {
                const b = z.nodes[(i + 1) % z.nodes.length];
                return <circle key={`m${i}`} cx={(a.x + b.x) / 2} cy={(a.y + b.y) / 2} r={3 * k} fill="#bfdbfe" stroke="#1d4ed8" strokeWidth={1.2 * k} data-hit={`zm:${z.id}:${i}`} style={{ cursor: 'copy' }}><title>Drag to add a corner</title></circle>;
              })}
          </g>
        );
      })}
    </g>
  );
}

/** What is laid in the floor: the loop of pipe or cable (opened at its connection), or the strips of film with their lengths. */
function ZoneFill({ plan, project, z, k, color }: { plan: FloorPlan; project: Project; z: FloorZone; k: number; color: string }) {
  const l = zoneLayout(plan, z, project);
  const d = (pts: Vec[]) => `M${pts.map((q) => `${q.x},${q.y}`).join(' L')}`;
  if (l.kind === 'loop' && l.path.length > 1)
    return (
      <g pointerEvents="none">
        <path d={d(l.path)} fill="none" stroke={color} strokeOpacity="0.7" strokeWidth={(z.kind === 'heat-water' ? 2 : 1.3) * k} strokeLinejoin="round" strokeLinecap="round" />
        {l.connectors.map((c, i) => (
          <path key={i} d={d(c)} fill="none" stroke={l.crossing ? '#dc2626' : color} strokeOpacity="0.7" strokeWidth={1.6 * k} strokeDasharray={`${4 * k} ${3 * k}`} />
        ))}
      </g>
    );
  if (l.kind === 'rolls')
    return (
      <g pointerEvents="none">
        {l.rolls.map((r, i) => {
          const c = r.corners;
          const mid = { x: (c[0].x + c[2].x) / 2, y: (c[0].y + c[2].y) / 2 };
          return (
            <g key={i}>
              <polygon points={c.map((q) => `${q.x},${q.y}`).join(' ')} fill={color} fillOpacity="0.28" stroke={color} strokeWidth={1 * k} />
              <line x1={c[0].x} y1={c[0].y} x2={c[1].x} y2={c[1].y} stroke="#111827" strokeWidth={2.4 * k} />
              <text x={mid.x} y={mid.y} fontSize={8 * k} textAnchor="middle" fill="#7c2d12" stroke="#ffffff" strokeWidth={2 * k} paintOrder="stroke" fontFamily="Helvetica, Arial, sans-serif">
                {(r.lengthMm / 1000).toFixed(2)} m
              </text>
            </g>
          );
        })}
      </g>
    );
  return null;
}

/** Drawn again only when the plan, the zoom or what it is given changes (not while the view is panned or something else on the plan changes). */
export const ZonesLayer = memo(ZonesLayerInner);
