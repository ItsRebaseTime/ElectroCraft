// The lighting of the floor plan examples: every room has its own chain of lights, a momentary switch inside the room at the
// door (on the side away from the hinges) and an impulse relay in the panel that the switch drives.
import { readFileSync } from 'node:fs';
import { describe, expect, it } from 'vitest';
import { circuitPoints } from './floor';
import { parseProject } from './project';
import { detectRooms, mmToPx, openingEnds, openingsOf, pointInPolygon, wallsOf } from './walls';

const dir = 'src/assets/examples/';

describe.each(['apartment.ec', 'house-floorplan.ec'])('%s lighting', (file) => {
  const { project } = parseProject(readFileSync(dir + file, 'utf8'));
  for (const plan of project.floorPlans) {
    const rooms = detectRooms(plan).filter((r) => plan.points.some((p) => p.kind === 'light' && pointInPolygon(r.polygon, p)));
    it(`${plan.name}: a chain, a switch at the door and an impulse relay per room`, () => {
      expect(rooms.length).toBeGreaterThan(2);
      for (const r of rooms) {
        const lights = plan.points.filter((p) => p.kind === 'light' && pointInPolygon(r.polygon, p));
        const chain = plan.circuits.find((c) => c.name === `Lighting ${r.name}`);
        expect(chain, `lighting of ${r.name}`).toBeDefined();
        expect(circuitPoints(plan, chain!).map((p) => p.id).sort()).toEqual(lights.map((p) => p.id).sort());
        // the switch loop and its momentary switch inside the room
        const loop = plan.circuits.find((c) => c.name === `Switch ${r.name}`);
        const sw = loop && circuitPoints(plan, loop)[0];
        expect(sw?.kind, `switch of ${r.name}`).toBe('switch');
        expect(pointInPolygon(r.polygon, sw!)).toBe(true);
        // beside a door of the room, on the latch side (the hinge is at the start of the opening for 'left' swings)
        const near = openingsOf(plan).some((o) => {
          if (o.kind === 'window') return false;
          const w = wallsOf(plan).find((q) => q.id === o.wallId)!;
          const [a, b] = openingEnds(plan, w, o);
          const latch = o.kind === 'door' ? (o.swing === 'left' ? b : a) : b;
          const hinge = latch === a ? b : a;
          const d = Math.hypot(sw!.x - latch.x, sw!.y - latch.y);
          return d < mmToPx(plan, 700) && Math.hypot(sw!.x - hinge.x, sw!.y - hinge.y) > d;
        });
        expect(near, `${sw!.label} of ${r.name} at a door`).toBe(true);
        // the panel: relay contact feeds the lamps, the switch loop leads to the coil
        const marker = plan.panels.find((m) => m.id === chain!.panel)!;
        const panel = project.panels.find((p) => p.id === marker.panelId)!;
        const lamp = panel.items.find((i) => i.link?.circuit === chain!.id)!;
        const cable = panel.items.find((i) => i.link?.circuit === loop!.id)!;
        const into = panel.wires.find((w) => w.to.item === lamp.id && w.to.terminal === 'L1')!;
        const relay = panel.items.find((i) => i.id === into.from.item)!;
        expect(cable.params.kind).toBe('switch');
        expect(relay.defId).toBe('lib-impulse-relay');
        expect(into.from.terminal).toBe('B0_1');
        expect(panel.wires.some((w) => w.from.item === cable.id && w.to.item === relay.id && w.to.terminal === 'T0_0')).toBe(true);
      }
    });
  }
});
