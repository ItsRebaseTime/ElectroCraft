import { buildingRect } from '../../model/roof';
import { useStore } from '../../store/store';
import { editSolar } from './solarState';

const Z = 17;
const TILE = 256;
const N = 2 ** Z * TILE;
const toPx = (lat: number, lon: number) => ({ x: ((lon + 180) / 360) * N, y: ((1 - Math.log(Math.tan((lat * Math.PI) / 180) + 1 / Math.cos((lat * Math.PI) / 180)) / Math.PI) / 2) * N });
const toLatLon = (x: number, y: number) => {
  const n = Math.PI - (2 * Math.PI * y) / N;
  return { lat: (180 / Math.PI) * Math.atan(Math.sinh(n)), lon: (x / N) * 360 - 180 };
};

/** An online map (OpenStreetMap tiles, loaded only when this is shown) to pick the place of the building and to see how the house stands on it. */
export function SiteMap() {
  const project = useStore((s) => s.project);
  const site = project.solar?.site;
  if (!site) return null;
  const c = toPx(site.lat, site.lon);
  const w = 3 * TILE;
  const x0 = Math.floor(c.x / TILE) - 1;
  const y0 = Math.floor(c.y / TILE) - 1;
  const left = x0 * TILE;
  const top = y0 * TILE;
  const rect = buildingRect(project);
  // metres per map pixel at this latitude, to draw the house at its real size
  const mPerPx = 156543.03392 * Math.cos((site.lat * Math.PI) / 180) / 2 ** Z;
  const hw = rect ? rect.w / 1000 / mPerPx / 2 : 0;
  const hh = rect ? rect.h / 1000 / mPerPx / 2 : 0;
  return (
    <div className="site-map" style={{ position: 'relative', width: '100%', aspectRatio: '1', overflow: 'hidden', border: '1px solid #cbd5e1', borderRadius: 6 }} data-testid="site-map">
      <svg viewBox={`${c.x - w / 2} ${c.y - w / 2} ${w} ${w}`} style={{ width: '100%', height: '100%', display: 'block', cursor: 'crosshair' }} onClick={(e) => {
        const r = e.currentTarget.getBoundingClientRect();
        const p = { x: c.x - w / 2 + ((e.clientX - r.left) / r.width) * w, y: c.y - w / 2 + ((e.clientY - r.top) / r.height) * w };
        const ll = toLatLon(p.x, p.y);
        editSolar((s) => ((s.site.lat = Math.round(ll.lat * 10000) / 10000), (s.site.lon = Math.round(ll.lon * 10000) / 10000)));
      }}>
        {[0, 1, 2].flatMap((i) => [0, 1, 2].map((j) => <image key={`${i}${j}`} href={`https://tile.openstreetmap.org/${Z}/${x0 + i}/${y0 + j}.png`} x={left + i * TILE} y={top + j * TILE} width={TILE} height={TILE} />))}
        {rect && (
          <g transform={`translate(${c.x} ${c.y}) rotate(${site.northDeg})`} pointerEvents="none">
            <rect x={-hw} y={-hh} width={hw * 2} height={hh * 2} fill="#ef4444" fillOpacity={0.35} stroke="#b91c1c" strokeWidth={1.5} />
            <path d={`M0 ${-hh - 2} l-5 -10 l10 0 z`} fill="#1d4ed8" />
          </g>
        )}
        <circle cx={c.x} cy={c.y} r={3} fill="#1d4ed8" pointerEvents="none" />
      </svg>
      <span style={{ position: 'absolute', right: 4, bottom: 2, fontSize: 10, background: 'rgba(255,255,255,.8)', padding: '0 3px' }}>© OpenStreetMap contributors</span>
    </div>
  );
}
