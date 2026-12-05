import type { FloorPlan, FloorZone, Vec } from '../../model/types';
import { portPosition, zoneDepth, zoneLoop, zoneKind, zonesOf } from '../../model/zones';

const path = (nodes: Vec[]) => `M${nodes.map((p) => `${p.x},${p.y}`).join(' L')} Z`;

/** Heating zones and no-go areas on the floor of the plan: the outer ones first, the ones inside them on top. */
export function ZonesLayer({ plan, k, selected, handles, faded }: { plan: FloorPlan; k: number; selected: string | null; handles: boolean; faded: boolean }) {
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
            {z.kind === 'heat-wire' && <WireHatch z={z} k={k} />}
            {z.kind === 'heat-water' && <path d={`M${zoneLoop(plan, z).map((p) => `${p.x},${p.y}`).join(' L')}`} fill="none" stroke={info.color} strokeOpacity="0.55" strokeWidth={1.4 * k} strokeLinejoin="round" pointerEvents="none" />}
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

/** A few lines across a cable heated zone so that it reads as heating. */
function WireHatch({ z, k }: { z: FloorZone; k: number }) {
  const xs = z.nodes.map((p) => p.x);
  const ys = z.nodes.map((p) => p.y);
  const [x0, x1, y0, y1] = [Math.min(...xs), Math.max(...xs), Math.min(...ys), Math.max(...ys)];
  const step = Math.max(10 * k, (y1 - y0) / 14);
  const lines: number[] = [];
  for (let y = y0 + step / 2; y < y1; y += step) lines.push(y);
  const id = `zclip-${z.id}`;
  return (
    <g pointerEvents="none">
      <clipPath id={id}>
        <path d={path(z.nodes)} />
      </clipPath>
      <g clipPath={`url(#${id})`} stroke="#dc2626" strokeOpacity={0.35} strokeWidth={1 * k} fill="none">
        {lines.map((y) => (
          <line key={y} x1={x0} y1={y} x2={x1} y2={y} />
        ))}
      </g>
    </g>
  );
}
