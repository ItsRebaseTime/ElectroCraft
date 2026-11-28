import { readFileSync, writeFileSync } from 'node:fs';
import { describe, expect, it, vi } from 'vitest';
import { addFloorPoint, addPointToCircuit, createFloorPlan, startFloorCircuit } from '../model/floor';
import { createProject } from '../model/project';
import { addOpening, addWall, detectRooms } from '../model/walls';
import { DEFAULT_WALL_LAYOUT_OPTIONS, roomSheet } from '../render/WallLayout';
import { buildWallLayoutPdf, DEFAULT_WALL_PDF_OPTIONS } from './pdf';

(SVGElement.prototype as unknown as { getBBox: () => unknown }).getBBox = function (this: Element) {
  const fs = Number((this.getAttribute('font-size') ?? '4').replace(/[^\d.]/g, '')) || 4;
  return { x: 0, y: -fs, width: (this.textContent?.length ?? 0) * fs * 0.52, height: fs * 1.2 };
};

/** Two rooms side by side (4 x 3 m each, sharing a wall), a door and a window, three sockets wired in a circuit. */
function twoRooms() {
  const project = createProject();
  const p = createFloorPlan('Ground floor');
  p.pxPerM = 100;
  for (const [a, b, c, d] of [[0, 0, 800, 0], [800, 0, 800, 300], [800, 300, 0, 300], [0, 300, 0, 0], [400, 0, 400, 300]]) addWall(p, a, b, c, d);
  addOpening(p, 'door', { x: 400, y: 150 }, 10);
  addOpening(p, 'window', { x: 200, y: 0 }, 10);
  const pts = [100, 200, 300].map((x) => addFloorPoint(p, 'socket', x, 5));
  const c = startFloorCircuit(p, pts[0].id);
  if (typeof c === 'string') throw new Error(c);
  addPointToCircuit(p, c.id, pts[1].id);
  addPointToCircuit(p, c.id, pts[2].id);
  p.rooms = [{ id: 'k', x: 200, y: 150, name: 'Kitchen' }];
  project.floorPlans.push(p);
  return { project, plan: p };
}

const pages = (bytes: Uint8Array) => (new TextDecoder('latin1').decode(bytes).match(/\/Type\s*\/Page[^s]/g) ?? []).length;

describe('wall layouts', () => {
  it('a sheet shows the room, its walls with sizes, the outlets and the cable', () => {
    const { project, plan } = twoRooms();
    const [kitchen] = detectRooms(plan).filter((r) => r.name === 'Kitchen');
    const s = roomSheet(project, plan, kitchen, DEFAULT_WALL_LAYOUT_OPTIONS);
    expect(s.svg).toContain('Kitchen');
    expect(s.svg).toContain('Wall A');
    expect(s.svg).toContain('Window');
    expect(s.svg).toContain('900 x 2100');
    expect(s.svg).toContain('S1');
    expect(s.width).toBeGreaterThan(5000);
  });

  it('the wire options take cables, outlets and openings out of the drawing', () => {
    const { project, plan } = twoRooms();
    const room = detectRooms(plan).find((r) => r.name === 'Kitchen')!;
    const full = roomSheet(project, plan, room, DEFAULT_WALL_LAYOUT_OPTIONS).svg;
    const noWires = roomSheet(project, plan, room, { ...DEFAULT_WALL_LAYOUT_OPTIONS, wires: false }).svg;
    const noPower = roomSheet(project, plan, room, { ...DEFAULT_WALL_LAYOUT_OPTIONS, media: { ...DEFAULT_WALL_LAYOUT_OPTIONS.media, power: false } }).svg;
    const noOutlets = roomSheet(project, plan, room, { ...DEFAULT_WALL_LAYOUT_OPTIONS, outlets: false }).svg;
    const count = (s: string) => (s.match(/<polyline/g) ?? []).length;
    expect(count(full)).toBeGreaterThan(0);
    expect(count(noWires)).toBe(0);
    expect(count(noPower)).toBe(0);
    expect(noOutlets.length).toBeLessThan(full.length);
    const noOpenings = roomSheet(project, plan, room, { ...DEFAULT_WALL_LAYOUT_OPTIONS, openings: false }).svg;
    expect(noOpenings).not.toContain('900 x 2100');
    expect(roomSheet(project, plan, room, { ...DEFAULT_WALL_LAYOUT_OPTIONS, planView: false }).height).toBeLessThan(roomSheet(project, plan, room, DEFAULT_WALL_LAYOUT_OPTIONS).height);
  });

  it('builds one page per room, or one page for all of them', async () => {
    vi.stubGlobal('fetch', async (url: URL | string) => {
      const buf = readFileSync(`public/fonts/${String(url).split('/').pop()}`);
      return { ok: true, arrayBuffer: async () => buf.buffer.slice(buf.byteOffset, buf.byteOffset + buf.byteLength) };
    });
    const { project, plan } = twoRooms();
    const base = { ...DEFAULT_WALL_PDF_OPTIONS, planId: plan.id, layoutOptions: DEFAULT_WALL_LAYOUT_OPTIONS };
    const per = await buildWallLayoutPdf(project, base);
    if (process.env.WALL_PDF_OUT) writeFileSync(process.env.WALL_PDF_OUT, per);
    expect(String.fromCharCode(...per.slice(0, 5))).toBe('%PDF-');
    expect(pages(per)).toBe(2);
    const one = await buildWallLayoutPdf(project, { ...base, layout: 'combined' });
    expect(pages(one)).toBe(1);
    const picked = await buildWallLayoutPdf(project, { ...base, roomIds: [detectRooms(plan)[0].id] });
    expect(pages(picked)).toBe(1);
  }, 60000);

  it('says why there is nothing to print', async () => {
    vi.stubGlobal('fetch', async () => ({ ok: true, arrayBuffer: async () => new ArrayBuffer(0) }));
    const project = createProject();
    project.floorPlans.push(createFloorPlan('x'));
    await expect(buildWallLayoutPdf(project, { ...DEFAULT_WALL_PDF_OPTIONS, planId: project.floorPlans[0].id, layoutOptions: DEFAULT_WALL_LAYOUT_OPTIONS })).rejects.toThrow(/no closed rooms/);
  });
});
