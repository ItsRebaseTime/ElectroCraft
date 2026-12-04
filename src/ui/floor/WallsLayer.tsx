import type { FloorOpening, FloorPlan, FloorWall, Vec } from '../../model/types';
import { wallPointAt, wallPolyline } from '../../model/wallGeom';
import { mmToPx, openingEnds, openingsOf, wallOutline, wallsOf } from '../../model/walls';

const WALL_FILL = '#4b5563';

/** The drawing of one door or window on its wall: a gap with the symbol of the kind (arc of a door, glass of a window). */
export function OpeningSymbol({ plan, wall, o, k, selected, ghost }: { plan: FloorPlan; wall: FloorWall; o: FloorOpening; k: number; selected?: boolean; ghost?: boolean }) {
  const [a, b] = openingEnds(plan, wall, o);
  const len = Math.hypot(b.x - a.x, b.y - a.y) || 1;
  const ux = (b.x - a.x) / len;
  const uy = (b.y - a.y) / len;
  const nx = -uy;
  const ny = ux;
  const ht = Math.max(mmToPx(plan, wall.thicknessMm) / 2, 1.5 * k);
  const pt = (p: Vec, s: number) => `${p.x + nx * ht * s},${p.y + ny * ht * s}`;
  const gap = `${pt(a, 1)} ${pt(b, 1)} ${pt(b, -1)} ${pt(a, -1)}`;
  const stroke = selected ? '#1d4ed8' : '#111827';
  const sw = 1.5 * k;
  let symbol;
  if (o.kind === 'window') {
    const m = (s: number): [Vec, Vec] => [{ x: a.x + nx * ht * s, y: a.y + ny * ht * s }, { x: b.x + nx * ht * s, y: b.y + ny * ht * s }];
    const [c1, c2] = m(0.4);
    const [d1, d2] = m(-0.4);
    symbol = (
      <g stroke={stroke} strokeWidth={sw} fill="none">
        <line x1={a.x} y1={a.y} x2={b.x} y2={b.y} strokeWidth={sw * 1.4} stroke="#2563eb" />
        <line x1={c1.x} y1={c1.y} x2={c2.x} y2={c2.y} />
        <line x1={d1.x} y1={d1.y} x2={d2.x} y2={d2.y} />
      </g>
    );
  } else if (o.kind === 'door') {
    const swing = o.swing ?? 'right';
    if (swing === 'none') {
      symbol = (
        <g stroke={stroke} strokeWidth={sw} fill="none">
          <line x1={a.x + nx * ht * 0.3} y1={a.y + ny * ht * 0.3} x2={b.x - ux * len * 0.5 + nx * ht * 0.3} y2={b.y - uy * len * 0.5 + ny * ht * 0.3} />
          <line x1={a.x + ux * len * 0.5 - nx * ht * 0.3} y1={a.y + uy * len * 0.5 - ny * ht * 0.3} x2={b.x - nx * ht * 0.3} y2={b.y - ny * ht * 0.3} />
        </g>
      );
    } else {
      const left = swing === 'left';
      const hinge = left ? a : b;
      const free = left ? b : a;
      const leaf = { x: hinge.x + nx * len, y: hinge.y + ny * len };
      symbol = (
        <g stroke={stroke} strokeWidth={sw} fill="none">
          <line x1={hinge.x} y1={hinge.y} x2={leaf.x} y2={leaf.y} strokeWidth={sw * 1.4} />
          <path d={`M${leaf.x} ${leaf.y} A${len} ${len} 0 0 ${left ? 0 : 1} ${free.x} ${free.y}`} strokeDasharray={`${4 * k} ${3 * k}`} strokeWidth={sw * 0.8} />
        </g>
      );
    }
  } else {
    symbol = <line x1={a.x} y1={a.y} x2={b.x} y2={b.y} stroke={stroke} strokeWidth={sw} strokeDasharray={`${3 * k} ${3 * k}`} />;
  }
  return (
    <g opacity={ghost ? 0.55 : undefined} data-hit={ghost ? undefined : `o:${o.id}`} data-opening={o.id}>
      <polygon points={gap} fill="#ffffff" stroke={selected ? '#1d4ed8' : 'none'} strokeWidth={sw} />
      {symbol}
    </g>
  );
}

/** Walls, with the doors and windows in them, and their handles when selected. */
export function WallsLayer({
  plan,
  k,
  selectedWalls,
  selectedOpening,
  faded,
  showHandles,
  ghost,
}: {
  plan: FloorPlan;
  k: number;
  selectedWalls: Set<string>;
  selectedOpening: string | null;
  faded: boolean;
  showHandles: boolean;
  ghost: FloorOpening | null;
}) {
  const walls = wallsOf(plan);
  const byId = new Map(walls.map((w) => [w.id, w]));
  const ghostWall = ghost ? byId.get(ghost.wallId) : undefined;
  return (
    <g opacity={faded ? 0.3 : undefined}>
      {walls.map((w) => {
        const sel = selectedWalls.has(w.id);
        const pts = wallOutline(plan, w).map((p) => `${p.x},${p.y}`).join(' ');
        return (
          <g key={w.id} data-hit={`w:${w.id}`}>
            <polygon points={pts} fill={w.color ?? WALL_FILL} stroke={sel ? '#1d4ed8' : '#1f2937'} strokeWidth={(sel ? 2 : 1) * k} strokeLinejoin="miter" />
            {/* a wider invisible stroke so thin walls are easy to click */}
            <polyline points={wallPolyline(w).map((p) => `${p.x},${p.y}`).join(' ')} fill="none" stroke="transparent" strokeWidth={Math.max(mmToPx(plan, w.thicknessMm), 12 * k)} pointerEvents="stroke" />
          </g>
        );
      })}
      {openingsOf(plan).map((o) => {
        const w = byId.get(o.wallId);
        return w ? <OpeningSymbol key={o.id} plan={plan} wall={w} o={o} k={k} selected={selectedOpening === o.id} /> : null;
      })}
      {ghost && ghostWall && <OpeningSymbol plan={plan} wall={ghostWall} o={ghost} k={k} ghost />}
      {showHandles &&
        walls
          .filter((w) => selectedWalls.has(w.id))
          .flatMap((w) =>
            [
              ...([1, 2] as const).map((end) => (
                <circle key={`${w.id}${end}`} cx={end === 1 ? w.x1 : w.x2} cy={end === 1 ? w.y1 : w.y2} r={5 * k} fill="#ffffff" stroke="#1d4ed8" strokeWidth={2 * k} data-hit={`wh:${w.id}:${end}`} style={{ cursor: 'move' }} />
              )),
              // the middle of the wall: drag it sideways to bend the wall into an arc (back to the middle line: straight again)
              (() => {
                const m = wallPointAt(w, 0.5);
                return <rect key={`${w.id}b`} x={m.x - 4.5 * k} y={m.y - 4.5 * k} width={9 * k} height={9 * k} rx={2 * k} fill="#fde68a" stroke="#1d4ed8" strokeWidth={1.8 * k} transform={`rotate(45 ${m.x} ${m.y})`} data-hit={`wb:${w.id}`} style={{ cursor: 'move' }}><title>Drag to curve the wall</title></rect>;
              })(),
            ],
          )}
    </g>
  );
}
