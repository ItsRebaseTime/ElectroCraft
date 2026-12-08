import { describe, expect, it } from 'vitest';
import { createFloorPlan, sanitizeFloorPlans } from './floor';
import { createProject, parseProject, serializeProject } from './project';
import { addObject, builtinFurniture, snapObjectToWall } from './furniture';
import './furnitureLibrary';
import { roomTypeOf, acceptAllSuggestions, acceptSuggestion, clearSuggestions, placeDevices, rejectSuggestion, suggestionCounts, wantedDevices } from './placement';
import { addOpening, addWall } from './walls';
import type { FloorPlan, Project } from './types';

const def = (id: string) => builtinFurniture().find((d) => d.id === id)!;

/** A room of 5 m x 4 m (100 px per metre) with a door in the bottom wall near the left. */
function room(): { project: Project; plan: FloorPlan } {
  const project = createProject('t');
  const plan = createFloorPlan('F');
  plan.pxPerM = 100;
  project.floorPlans.push(plan);
  addWall(plan, 0, 0, 500, 0);
  addWall(plan, 500, 0, 500, 400);
  addWall(plan, 500, 400, 0, 400);
  addWall(plan, 0, 400, 0, 0);
  return { project, plan };
}
const against = (plan: FloorPlan, id: string, at: { x: number; y: number }, params?: Record<string, number>) => {
  const d = def(id);
  const o = addObject(plan, d, at.x, at.y, params);
  const depth = params?.depth ?? Number(d.params.find((p) => p.key === 'depth')!.default);
  const s = snapObjectToWall(plan, depth, at, 40 + (depth * plan.pxPerM) / 2000)!;
  Object.assign(o, { x: s.x, y: s.y, rot: s.rot, attach: { wall: s.wall, side: s.side } });
  return o;
};

describe('placing devices', () => {
  it('puts the bedside sockets and switch on the wall behind the bed, beside it, at the usual heights', () => {
    const { project, plan } = room();
    const bed = against(plan, 'bed', { x: 250, y: 60 });
    against(plan, 'nightstand', { x: 110, y: 40 });
    const wants = wantedDevices(project, plan, { rooms: false });
    const sockets = wants.filter((w) => w.kind === 'power' && w.label.startsWith('Nightstand'));
    expect(sockets).toHaveLength(1);
    // on the face of the top wall (y = 7.5 px at 150 mm thick), 650 mm up, the room side
    expect(sockets[0].y).toBeCloseTo(7.5, 0);
    expect(sockets[0].heightMm).toBe(650);
    expect(sockets[0].count).toBe(2);
    expect(sockets[0].ny).toBeGreaterThan(0.9); // away from the wall into the room
    const sw = wants.find((w) => w.kind === 'switch')!;
    expect(sw.heightMm).toBe(1100);
    expect(bed.attach).toBeTruthy();
  });

  it('puts the connections of a sink on the wall behind it, and a lamp in the middle of a room on the nearest wall', () => {
    const { project, plan } = room();
    against(plan, 'kitchen-sink', { x: 150, y: 340 }, { width: 1200 });
    const lamp = addObject(plan, def('lamp-floor'), 300, 200);
    const wants = wantedDevices(project, plan, { rooms: false });
    const kinds = wants.filter((w) => w.object).map((w) => w.kind).sort();
    expect(kinds).toContain('cold');
    expect(kinds).toContain('hot');
    expect(kinds).toContain('waste');
    const cold = wants.find((w) => w.kind === 'cold')!;
    expect(cold.y).toBeCloseTo(400 - 7.5, 0); // the bottom wall's face
    const l = wants.find((w) => w.object === lamp.id)!;
    expect(l.heightMm).toBe(300);
    expect(l.wall).toBeTruthy();
    // it is on a wall face, not in the middle of the room
    expect(Math.min(l.x, 500 - l.x, l.y, 400 - l.y)).toBeLessThan(10);
  });

  it('gives each room a ceiling light, a switch at the door and sockets along the walls', () => {
    const { project, plan } = room();
    addOpening(plan, 'door', { x: 100, y: 400 }, 20);
    const wants = wantedDevices(project, plan, { rooms: true });
    expect(wants.filter((w) => w.kind === 'light')).toHaveLength(Math.ceil(20 / 12));
    const sw = wants.filter((w) => w.kind === 'switch');
    expect(sw).toHaveLength(1);
    expect(sw[0].y).toBeLessThan(400); // inside the room
    expect(Math.abs(sw[0].x - 100)).toBeGreaterThan(45); // beside the door, not in it
    expect(wants.filter((w) => w.kind === 'power').length).toBeGreaterThanOrEqual(2);
    // the sockets keep clear of the door
    for (const w of wants.filter((q) => q.kind === 'power')) expect(Math.hypot(w.x - 100, w.y - 400)).toBeGreaterThan(110);
    // no room rules: nothing without furniture
    expect(wantedDevices(project, plan, { rooms: false })).toEqual([]);
  });

  it('keeps what is decided when run again: accepted ones follow their furniture, rejected ones stay out, vanished ones go', () => {
    const { project, plan } = room();
    const desk = against(plan, 'desk', { x: 250, y: 60 });
    expect(placeDevices(project, plan, { rooms: false }).added).toBeGreaterThan(0);
    const first = plan.suggestions!.filter((s) => s.object === desk.id);
    expect(first.every((s) => s.status === 'suggested')).toBe(true);
    const power = first.find((s) => s.kind === 'power')!;
    const net = first.find((s) => s.kind === 'network')!;
    const x0 = power.x;
    expect(acceptSuggestion(project, plan, power.id)).toBeNull();
    rejectSuggestion(plan, net.id);
    expect(plan.points).toHaveLength(1);
    expect(plan.points[0]).toMatchObject({ kind: 'socket', count: 3, heightMm: 1000, source: { object: desk.id } });
    // the desk moves along the wall: the accepted socket moves with it
    desk.x += 100;
    const again = placeDevices(project, plan, { rooms: false });
    expect(again.added).toBe(0);
    expect(again.moved).toBeGreaterThan(0);
    expect(plan.points[0].x).toBeCloseTo(x0 + 100, 0);
    expect(plan.suggestions!.find((s) => s.id === net.id)!.status).toBe('rejected');
    expect(suggestionCounts(plan)).toMatchObject({ accepted: 1, rejected: 1 });
    // the desk is deleted: what nobody asks for goes, the accepted outlet stays
    plan.objects = [];
    placeDevices(project, plan, { rooms: false });
    expect(plan.suggestions!.map((s) => s.status)).toEqual(['accepted']);
    expect(plan.points).toHaveLength(1);
    clearSuggestions(plan);
    expect(plan.suggestions).toHaveLength(1);
  });

  it('builds a faucet from the cold and hot of one piece, a siphon from its drain, sized for its appliance', () => {
    const { project, plan } = room();
    against(plan, 'basin', { x: 250, y: 360 });
    placeDevices(project, plan, { rooms: false });
    const n = acceptAllSuggestions(project, plan, ['cold', 'hot', 'waste']);
    expect(n).toBe(3);
    const fx = plan.plumbing!.fixtures;
    expect(fx.map((f) => f.kind).sort()).toEqual(['faucet', 'siphon']);
    expect(fx.every((f) => f.appliance === 'basin')).toBe(true);
    expect(fx.find((f) => f.kind === 'siphon')!.source?.object).toBeTruthy();
    // lights and the rest
    expect(acceptAllSuggestions(project, plan)).toBeGreaterThan(0);
    expect(plan.suggestions!.every((s) => s.status === 'accepted')).toBe(true);
  });

  it('survive saving', () => {
    const { project, plan } = room();
    against(plan, 'tv-unit', { x: 250, y: 40 });
    placeDevices(project, plan, { rooms: true });
    acceptSuggestion(project, plan, plan.suggestions![0].id);
    const back = parseProject(serializeProject(project)).project.floorPlans[0];
    expect(back.suggestions).toHaveLength(plan.suggestions!.length);
    expect(back.suggestions![0]).toMatchObject({ status: 'accepted', made: { point: plan.suggestions![0].made!.point } });
    expect(back.points[0].source).toBeTruthy();
    const raw = JSON.parse(JSON.stringify([plan]));
    raw[0].suggestions.push({ key: 'x', kind: 'nope' }, { key: plan.suggestions![0].key, kind: 'power' });
    expect(sanitizeFloorPlans(raw)[0].suggestions).toHaveLength(plan.suggestions!.length); // the broken one and the repeated key are dropped
  });

  it('knows what a room is from its furniture and puts the sockets of a bathroom and a kitchen at their usual height', () => {
    const { project, plan } = room();
    expect(roomTypeOf(plan, { polygon: [{ x: 0, y: 0 }, { x: 500, y: 0 }, { x: 500, y: 400 }, { x: 0, y: 400 }] })).toBe('other');
    against(plan, 'wc', { x: 250, y: 30 });
    expect(roomTypeOf(plan, { polygon: [{ x: 0, y: 0 }, { x: 500, y: 0 }, { x: 500, y: 400 }, { x: 0, y: 400 }] })).toBe('bathroom');
    const sockets = wantedDevices(project, plan, { rooms: true }).filter((w) => w.key.includes(':socket:'));
    expect(sockets.length).toBeGreaterThan(0);
    expect(sockets.every((w) => w.heightMm === 1200 && w.count === 1)).toBe(true);
    expect(sockets[0].label.startsWith('Bathroom')).toBe(true);
  });
});

describe('electrical and plumbing devices are separate', () => {
  it('suggests only the devices of the stage and leaves the others alone', () => {
    const { project, plan } = room();
    against(plan, 'dishwasher', { x: 250, y: 380 });
    against(plan, 'nightstand', { x: 110, y: 40 });
    placeDevices(project, plan, { rooms: false, domain: 'electrical' });
    const kinds = (plan.suggestions ?? []).map((s) => s.kind);
    expect(kinds.length).toBeGreaterThan(0);
    expect(kinds.every((k) => k !== 'cold' && k !== 'waste' && k !== 'hot')).toBe(true);
    placeDevices(project, plan, { rooms: false, domain: 'plumbing' });
    const all = (plan.suggestions ?? []).map((s) => s.kind);
    expect(all.some((k) => k === 'cold')).toBe(true);
    expect(all.filter((k) => k === 'power').length).toBeGreaterThan(0); // the electrical ones stay
    clearSuggestions(plan, 'plumbing');
    expect((plan.suggestions ?? []).some((s) => s.kind === 'cold')).toBe(false);
    expect((plan.suggestions ?? []).some((s) => s.kind === 'power')).toBe(true);
  });
});

describe('the pipe ends of a piece are suggested the way they are made', () => {
  it('hot and cold of a basin are 150 mm apart, hot on the left and cold on the right as you face the wall, with the fitting in the note', () => {
    for (const [at, label] of [[{ x: 250, y: 60 }, 'on the north wall'], [{ x: 250, y: 340 }, 'on the south wall'], [{ x: 60, y: 200 }, 'on the west wall']] as const) {
      const { project, plan } = room();
      against(plan, 'basin', at);
      placeDevices(project, plan, { rooms: false, domain: 'plumbing' });
      const hot = plan.suggestions!.find((s) => s.kind === 'hot')!;
      const cold = plan.suggestions!.find((s) => s.kind === 'cold')!;
      expect(Math.hypot(hot.x - cold.x, hot.y - cold.y) * 10, label).toBeCloseTo(150, 0); // px to mm at 100 px per metre
      // facing the wall from the room: on the north wall the right is east, on the south wall west, on the west wall north
      const right = label.includes('north') ? cold.x - hot.x : label.includes('south') ? hot.x - cold.x : hot.y - cold.y;
      expect(right, label).toBeGreaterThan(0);
      expect(hot.note).toMatch(/G 1\/2"/);
      expect(plan.suggestions!.find((s) => s.kind === 'waste')!.note).toMatch(/socket/);
      acceptAllSuggestions(project, plan);
      expect(plan.plumbing!.fixtures.some((f) => f.kind === 'faucet')).toBe(true);
    }
  });
});
