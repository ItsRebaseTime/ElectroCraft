// Lanes for wires of the same type: they run along the left or right side of the panel, in the free strip between the devices and the
// edge of the enclosure, each in its own lane, so the wires of a kind are bunched together instead of spread over the panel.
import type { Layout } from './geometry';
import type { Panel, Vec } from './types';

/** On which side the automatic router bunches the wires of N and PE (the panel's setting; N on the left and PE on the right by default). */
export const bunchOf = (panel: Pick<Panel, 'bunch'>): Record<'N' | 'PE', 'left' | 'right' | 'off'> => ({ N: panel.bunch?.N ?? 'left', PE: panel.bunch?.PE ?? 'right' });

/** The x of the lane of every wire: the wires that span more of the panel get the lanes nearer the edge, so the lanes do not cross. */
export function assignLanes(layout: Layout, wires: { id: string; a: Vec; b: Vec }[], side: 'left' | 'right'): Map<string, number> {
  const e = layout.encl;
  const list = [...wires].sort((p, q) => Math.abs(q.a.y - q.b.y) - Math.abs(p.a.y - p.b.y));
  const n = list.length;
  const inside = [...layout.placed.values()].filter((p) => p.y >= e.y - 1 && p.y + p.h <= e.y + e.h + 1 && p.x >= e.x - 1 && p.x + p.w <= e.x + e.w + 1);
  const free = side === 'left' ? Math.min(...inside.map((p) => p.x)) - e.x : e.x + e.w - Math.max(...inside.map((p) => p.x + p.w));
  const strip = Number.isFinite(free) ? Math.max(0, free) : 0;
  const pitch = Math.max(3.4, Math.min(4, (strip - 6) / Math.max(1, n - 1))); // the wires (3.3 mm with their outline) stay apart; many wires reach in behind the devices
  const out = new Map<string, number>();
  list.forEach((w, rank) => {
    const off = 3 + rank * pitch;
    out.set(w.id, side === 'left' ? e.x + off : e.x + e.w - off);
  });
  return out;
}
