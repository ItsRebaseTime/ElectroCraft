import { describe, expect, it } from 'vitest';
import { createFloorPlan, sanitizeFloorPlans } from './floor';
import { createProject, parseProject, serializeProject } from './project';
import { addObject, applyObjectAttachments, builtinFurniture, furnitureDef, objectFootprint, objectFront, paramValues, resolveFurniture, snapObjectToWall } from './furniture';
import './furnitureLibrary';
import { sanitizeFurnitureDef } from './furnitureSanitize';
import { addWall } from './walls';
import type { FurnitureDef } from './types';

const get = (id: string): FurnitureDef => builtinFurniture().find((d) => d.id === id)!;

describe('the furniture library', () => {
  it('has about thirty pieces that all resolve without a wrong formula, with parts inside their size', () => {
    const lib = builtinFurniture();
    expect(lib.length).toBeGreaterThanOrEqual(30);
    expect(new Set(lib.map((d) => d.id)).size).toBe(lib.length);
    for (const d of lib) {
      const r = resolveFurniture(d);
      expect(r.errors, d.id).toEqual([]);
      expect(r.parts.length, d.id).toBeGreaterThan(0);
      expect(r.width, d.id).toBeGreaterThan(0);
      for (const p of r.parts.filter((q) => q.op === 'add')) {
        // taps, handles and lamp cords may stand out a little: nothing is far outside the box of the piece
        expect(p.x, `${d.id}.${p.id}`).toBeGreaterThanOrEqual(-1);
        expect(p.x + p.w, `${d.id}.${p.id}`).toBeLessThanOrEqual(r.width + 60);
        expect(p.y, `${d.id}.${p.id}`).toBeGreaterThanOrEqual(-1);
        expect(p.y + p.h, `${d.id}.${p.id}`).toBeLessThanOrEqual(r.height + (/^(tap|flush|handle|tapbase)/.test(p.id) ? 300 : 60));
        expect(p.z, `${d.id}.${p.id}`).toBeGreaterThanOrEqual(-1);
        expect(p.z + p.d, `${d.id}.${p.id}`).toBeLessThanOrEqual(r.depth + 60);
      }
      for (const n of r.needs) expect(Number.isFinite(n.x) && Number.isFinite(n.y), `${d.id}.${n.id}`).toBe(true);
    }
    // real-world sizes
    expect(resolveFurniture(get('bed'), { width: 1800 }).depth).toBe(2000);
    expect(resolveFurniture(get('wc')).width).toBe(370);
    expect(resolveFurniture(get('base-cabinet')).height).toBe(850);
    expect(resolveFurniture(get('bath')).depth).toBe(750);
  });

  it('turns a 2 m sofa into three sections and a 3.5 m one into four, unless the user sets the number', () => {
    const sofa = get('sofa');
    const seats = (w: number, over: Record<string, number> = {}) => resolveFurniture(sofa, { width: w, ...over }).parts.filter((p) => p.id.startsWith('seat')).length;
    expect(seats(2000)).toBe(3);
    expect(seats(3500)).toBe(4);
    expect(seats(3500, { sections: 5 })).toBe(5);
    expect(paramValues(sofa, { width: 2000 }).sections).toBe(3);
    // the seats fill the space between the arms
    const r = resolveFurniture(sofa, { width: 3500 });
    const last = r.parts.filter((p) => p.id.startsWith('seat')).at(-1)!;
    expect(last.x + last.w).toBeCloseTo(3500 - 150 - 6, 0);
  });

  it('cuts holes: the sink bowl is taken out of the counter, the bath tub out of its shell', () => {
    const sink = resolveFurniture(get('kitchen-sink'));
    expect(sink.parts.some((p) => p.op === 'subtract' && p.id === 'bowl')).toBe(true);
    expect(sink.parts.findIndex((p) => p.id === 'bowl')).toBeGreaterThan(sink.parts.findIndex((p) => p.id === 'top'));
    expect(resolveFurniture(get('bath')).parts.some((p) => p.op === 'subtract')).toBe(true);
  });

  it('refers to earlier parts and skips a part whose formula is wrong', () => {
    const d: FurnitureDef = { id: 't', name: 'T', category: 'Other', params: [{ key: 'width', label: 'W', type: 'number', default: 1000 }, { key: 'depth', label: 'D', type: 'number', default: 500 }, { key: 'height', label: 'H', type: 'number', default: 700 }], needs: [],
      parts: [
        { id: 'a', shape: 'box', x: '0', y: '0', z: '0', w: '400', h: '100', d: '200', op: 'add', color: '#ffffff' },
        { id: 'b', shape: 'box', x: 'a.x2 + 10', y: 'a.y2', z: '0', w: '100', h: '50', d: '50', op: 'add', color: '#ffffff' },
        { id: 'c', shape: 'box', x: 'nope', y: '0', z: '0', w: '1', h: '1', d: '1', op: 'add', color: '#ffffff' },
      ] };
    const r = resolveFurniture(d);
    expect(r.parts.map((p) => p.id)).toEqual(['a', 'b']);
    expect(r.parts[1].x).toBe(410);
    expect(r.parts[1].y).toBe(100);
    expect(r.errors.length).toBe(1);
  });
});

describe('objects on a plan', () => {
  const room = () => {
    const p = createFloorPlan('F');
    p.pxPerM = 100;
    addWall(p, 0, 0, 600, 0);
    addWall(p, 600, 0, 600, 500);
    addWall(p, 600, 500, 0, 500);
    addWall(p, 0, 500, 0, 0);
    return p;
  };

  it('snap with their back to the wall they are dragged to and face into the room', () => {
    const p = room();
    const bed = get('bed');
    // near the top wall: the back is against it, the front faces south (into the room)
    const top = snapObjectToWall(p, 2000, { x: 300, y: 112 }, 20)!;
    expect(top.rot).toBeCloseTo(0, 0);
    expect(top.y).toBeCloseTo(7.5 + 100, 0); // half a wall (75 mm) + half the depth (1000 mm), in px at 100 px/m
    // near the right wall: the front faces west
    const right = snapObjectToWall(p, 2000, { x: 480, y: 250 }, 20)!;
    const o = addObject(p, bed, right.x, right.y);
    o.rot = right.rot;
    expect(objectFront(o).x).toBeCloseTo(-1, 1);
    expect(snapObjectToWall(p, 2000, { x: 300, y: 250 }, 10)).toBeNull(); // the middle of the room: no wall near
  });

  it('keep their wall when it moves', () => {
    const p = room();
    const project = createProject('t');
    project.floorPlans.push(p);
    const o = addObject(p, get('wardrobe'), 300, 40);
    const s = snapObjectToWall(p, 600, { x: 300, y: 40 }, 30)!;
    Object.assign(o, { x: s.x, y: s.y, rot: s.rot, attach: { wall: s.wall, side: s.side } });
    const wall = p.walls![0];
    wall.y1 = 20;
    wall.y2 = 20; // the wall moves 20 px down
    applyObjectAttachments(project);
    expect(o.y).toBeCloseTo(20 + 7.5 + 30, 0);
    expect(o.rot).toBeCloseTo(0, 0);
    // a footprint is the box turned
    const fp = objectFootprint(p, o, resolveFurniture(get('wardrobe')));
    expect(fp.w).toBeCloseTo(180);
    expect(fp.d).toBeCloseTo(60);
  });

  it('survive saving, with the furniture the user designed', () => {
    const project = createProject('t');
    const plan = room();
    project.floorPlans.push(plan);
    const sofa = addObject(plan, get('sofa'), 100, 100, { width: 3200 });
    project.furnitureDefs = [{ ...get('chair'), id: 'my-chair', name: 'My chair', builtin: undefined }];
    const back = parseProject(serializeProject(project)).project;
    expect(back.floorPlans[0].objects![0]).toMatchObject({ id: sofa.id, def: 'sofa', params: { width: 3200 } });
    expect(furnitureDef(back, 'my-chair')?.name).toBe('My chair');
    expect(furnitureDef(back, 'sofa')?.builtin).toBe(true);
    // broken things are dropped
    const raw = JSON.parse(serializeProject(project));
    raw.floorPlans[0].objects.push({ id: 'x', def: 5 });
    raw.furnitureDefs.push({ id: '', name: 'no id' }, { id: 'ok', name: 'ok', parts: [{ id: 'p', shape: 'box', x: 'process.exit()', w: '1' }] });
    const again = parseProject(JSON.stringify(raw)).project;
    expect(again.floorPlans[0].objects).toHaveLength(1);
    expect(again.furnitureDefs!.map((d) => d.id)).toEqual(['my-chair', 'ok']);
    expect(resolveFurniture(again.furnitureDefs![1]).parts).toHaveLength(0); // the formula is not run, the part is left out
    expect(sanitizeFurnitureDef({ id: 'q' })!.params.map((p) => p.key).sort()).toEqual(['depth', 'height', 'width']); // a piece always has a size
    void sanitizeFloorPlans;
  });
});

describe('built-in appliances in kitchen cabinets', () => {
  it('shows the chosen appliance front instead of the doors and adds its connections only then', async () => {
    const { furnitureDef, resolveFurniture } = await import('./furniture');
    await import('./furnitureLibrary');
    const base = furnitureDef({ furnitureDefs: [] } as never, 'base-cabinet')!;
    const ids = (built: number) => resolveFurniture(base, { built }).parts.map((p) => p.id);
    expect(ids(0)).toContain('door');
    expect(ids(1)).toContain('dwfront');
    expect(ids(1)).not.toContain('door');
    expect(ids(2)).toContain('ovenfront');
    expect(ids(3)).toContain('microfront');
    expect(resolveFurniture(base, { built: 0 }).needs).toHaveLength(0);
    expect(resolveFurniture(base, { built: 1 }).needs.map((n) => n.kind).sort()).toEqual(['cold', 'power', 'waste']);
    const tall = furnitureDef({ furnitureDefs: [] } as never, 'tall-cabinet')!;
    expect(resolveFurniture(tall, { built: 3 }).needs).toHaveLength(2);
    expect(resolveFurniture(tall, { built: 2 }).needs.map((n) => n.id)).toEqual(['micro-power']);
    const fr = resolveFurniture(tall, { built: 4 });
    expect(fr.parts.map((p) => p.id)).toEqual(expect.arrayContaining(['fridgedoor', 'freezerdoor']));
    expect(fr.parts.map((p) => p.id).filter((i) => i.startsWith('door'))).toEqual([]);
    expect(fr.needs.map((n) => n.id)).toEqual(['fridge-power']);
    expect(resolveFurniture(tall, { built: 0 }).parts.map((p) => p.id)).toContain('door2');
    expect(resolveFurniture(tall, { built: 1 }).parts.map((p) => p.id)).not.toContain('door2');
  });
});

describe('kitchen pieces snap together', () => {
  it('puts a cabinet flush against the side of its neighbour, backs in line, and leaves other pieces alone', async () => {
    const { addObject, furnitureDef, snapObjectToNeighbour } = await import('./furniture');
    const { createFloorPlan } = await import('./floor');
    await import('./furnitureLibrary');
    const project = { furnitureDefs: [] };
    const plan = createFloorPlan('F');
    plan.pxPerM = 100;
    const base = furnitureDef(project, 'base-cabinet')!;
    const a = addObject(plan, base, 200, 100); // 60 cm wide, 60 cm deep: 60 px
    // a second one dropped 5 px off the right side and 4 px forward
    const s = snapObjectToNeighbour(project, plan, { def: base }, { x: 200 + 65, y: 104, rot: 0 }, 10)!;
    expect(s.x).toBeCloseTo(260, 1);
    expect(s.y).toBeCloseTo(100, 1);
    expect(s.rot).toBe(a.rot);
    // far away: nothing
    expect(snapObjectToNeighbour(project, plan, { def: base }, { x: 400, y: 100, rot: 0 }, 10)).toBeNull();
    // a sofa is not a kitchen piece
    expect(snapObjectToNeighbour(project, plan, { def: furnitureDef(project, 'sofa')! }, { x: 265, y: 104, rot: 0 }, 10)).toBeNull();
  });
});
