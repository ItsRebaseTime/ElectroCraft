// The parts list of the plumbing: pipe by material and diameter, and the fittings the drawn network needs (bends of every angle,
// tees, wyes, crosses, reducers, adapters between materials, connections to fixtures and panels), plus the devices of the panels.
import { plumbDef } from './plumbDevices';
import { ductDims } from './ducts';
import { fixtureEnds } from './plumbEnds';
import { JOINTS, PLUMB_SERVICES, isAir, applianceOf, fixtureDn, fixtureName, fixtureValve, markerEnd, pipeMaterial, pipePath, pipesAt, polyLength, serviceInfo } from './plumbing';
import { mainPlumbMarker, riserMm } from './plumbRiser';
import { stackInfo } from './plumbRoute3d';
import { routeLengthMm } from './routing/autoroute';
import { flatWalls } from './walls';
import type { FloorPlan, PlumbPipe, PlumbService, Project } from './types';

export interface BomLine {
  group: 'Pipe' | 'Bends' | 'Junctions' | 'Reducers and adapters' | 'Connections' | 'Valves and meters' | 'Fixture devices' | 'Panel devices';
  text: string;
  qty: number;
  unit: 'm' | 'pcs';
  service?: PlumbService;
}

/** The standard bend angles: a bend in a drawn route is the nearest of them. */
export const BEND_ANGLES = [15, 22.5, 30, 45, 60, 90];

/** The deflection of a pipe at a vertex (0 = straight on, 90 = a right angle) in degrees. */
export function deflection(a: { x: number; y: number }, b: { x: number; y: number }, c: { x: number; y: number }): number {
  const v1 = { x: b.x - a.x, y: b.y - a.y };
  const v2 = { x: c.x - b.x, y: c.y - b.y };
  const l = Math.hypot(v1.x, v1.y) * Math.hypot(v2.x, v2.y);
  if (!l) return 0;
  return (Math.acos(Math.max(-1, Math.min(1, (v1.x * v2.x + v1.y * v2.y) / l))) * 180) / Math.PI;
}
export const standardAngle = (deg: number): number => BEND_ANGLES.reduce((best, a) => (Math.abs(a - deg) < Math.abs(best - deg) ? a : best), BEND_ANGLES[0]);

const part = (material: string, dn: number, name: string) => {
  const m = pipeMaterial(material);
  return `${m.short} Ø${dn} ${name} (${JOINTS[m.joints[0]]})`;
};

/** The size of a duct or pipe as the parts list writes it: Ø125, or 300 x 100 for a rectangular duct. */
const ductSize = (p: PlumbPipe): string => (p.material === 'duct-rect' || p.material === 'duct-flat' ? `${ductDims(p).w} x ${ductDims(p).h}` : `Ø${p.dn}`);

const flatWallMap = (plan: FloorPlan) => new Map(flatWalls(plan).map((w) => [w.id, w]));

export function plumbingBom(project: Project): BomLine[] {
  const lines = new Map<string, BomLine>();
  const add = (group: BomLine['group'], text: string, qty: number, unit: BomLine['unit'], service?: PlumbService) => {
    if (qty <= 0) return;
    const k = `${group}|${text}|${unit}`;
    const l = lines.get(k);
    if (l) l.qty += qty;
    else lines.set(k, { group, text, qty, unit, service });
  };

  for (const plan of project.floorPlans) {
    const pl = plan.plumbing;
    if (!pl) continue;
    for (const p of pl.pipes) {
      const path = pipePath(plan, p);
      if (!path) continue;
      const m = pipeMaterial(p.material);
      let metres = p.route && p.routed !== false ? routeLengthMm(plan, flatWallMap(plan), p.route) / 1000 : plan.pxPerM > 0 ? polyLength(path) / plan.pxPerM : 0;
      const me = markerEnd(p);
      const marker = me && pl.markers.find((x) => x.id === me.marker);
      const main = marker ? mainPlumbMarker(project.floorPlans, plan, marker) : null;
      if (main && marker) metres += riserMm(plan, marker, main) / 1000;
      const size = ductSize(p);
      add('Pipe', `${m.short} ${size} (${m.name})`, Math.round(metres * 100) / 100, 'm', p.service);
      for (let i = 1; i < path.length - 1; i++) {
        const d = deflection(path[i - 1], path[i], path[i + 1]);
        if (d >= 8) add('Bends', part(p.material, p.dn, `bend ${standardAngle(d)}°`), 1, 'pcs', p.service);
      }
      for (const e of [p.a, p.b]) {
        if ('fixture' in e) {
          const f = pl.fixtures.find((x) => x.id === e.fixture);
          const kind = f ? applianceOf(f).label.toLowerCase() : 'fixture';
          if (isAir(p.service)) add('Connections', `${m.short} ${size} spigot with clamp to ${kind}${f && f.dn && f.dn !== p.dn ? ` (reducer to Ø${f.dn})` : ''}`, 1, 'pcs', p.service);
          else add('Connections', p.service === 'waste' ? part(p.material, p.dn, `waste connector to ${kind}`) : part(p.material, p.dn, `adapter to ${kind} (G 1/2" thread)`), 1, 'pcs', p.service);
        } else if ('marker' in e) {
          add('Connections', part(p.material, p.dn, 'adapter to the plumbing panel'), 1, 'pcs', p.service);
        }
      }
    }
    // the valves, taps and traps at the ends of the pipes, as set for what is connected
    for (const f of pl.fixtures) {
      if (!pipesAt(pl, { fixture: f.id }).length) continue;
      add('Fixture devices', `${fixtureValve(f)} (${applianceOf(f).label.toLowerCase()}, Ø${fixtureDn(f)})`, 1, 'pcs', f.kind === 'siphon' ? 'waste' : undefined);
    }
    // where each pipe comes out of the wall: the fitting for the valve, the mixer or the trap
    for (const f of pl.fixtures) {
      for (const e of fixtureEnds(f)) {
        if (!pipesAt(pl, { fixture: f.id }).some((p) => p.service === e.service)) continue;
        add('Connections', e.thread ? `${e.fitting}, ${e.thread} (${e.label.toLowerCase()}, ${applianceOf(f).label.toLowerCase()})` : `${e.fitting} Ø${e.dn} (${applianceOf(f).label.toLowerCase()})`, 1, 'pcs', e.service);
      }
    }
    void fixtureName;
    for (const n of pl.nodes) {
      const touching = pipesAt(pl, { node: n.id });
      if (!touching.length) continue;
      if (n.kind === 'exit') {
        const big = touching.reduce((a, b) => (b.dn > a.dn ? b : a));
        const st = stackInfo(project, plan, n);
        if (st) {
          // the waste goes on down in a stack: its pipe, and a bend where it leaves the floor and one where it joins the exit below
          add('Pipe', `${pipeMaterial(st.material).short} Ø${st.dn} (${pipeMaterial(st.material).name})`, Math.round(st.metres * 100) / 100, 'm', 'waste');
          add('Bends', part(st.material, st.dn, 'bend 90°'), 2, 'pcs', 'waste');
        } else add('Connections', part(big.material, big.dn, 'waste exit connection (sewer, septic tank or soakaway)'), 1, 'pcs', 'waste');
        continue;
      }
      if (n.kind !== 'junction') {
        const name = n.kind === 'valve' ? 'Isolation valve' : n.kind === 'check' ? 'Check valve' : n.kind === 'cleanout' ? 'Clean-out (inspection)' : n.service === 'waste' ? 'Waste flow meter' : `Water meter (${n.service})`;
        const big = touching.reduce((a, b) => (b.dn > a.dn ? b : a));
        add('Valves and meters', part(big.material, big.dn, name), 1, 'pcs', n.service);
        continue;
      }
      junctionParts(n.service, touching, add);
    }
  }

  for (const panel of project.plumbingPanels ?? []) {
    for (const d of panel.devices) {
      if (d.link) continue;
      const def = plumbDef(d.kind);
      if (!def) continue;
      add('Panel devices', def.part(d.params), 1, 'pcs');
    }
    for (const p of panel.pipes.filter((q) => !q.rigid)) add('Panel devices', `Pipe piece ${pipeMaterial(p.material).short} Ø${p.dn} (${serviceInfo(p.service).label.toLowerCase()})`, 1, 'pcs', p.service);
  }
  const order = ['Pipe', 'Bends', 'Junctions', 'Reducers and adapters', 'Connections', 'Valves and meters', 'Fixture devices', 'Panel devices'];
  return [...lines.values()].sort((a, b) => order.indexOf(a.group) - order.indexOf(b.group) || a.text.localeCompare(b.text));
}

/** What a junction of pipes needs: the elbow, tee, wye or cross, reducers for the smaller pipes and adapters for another material. */
function junctionParts(service: PlumbService, touching: PlumbPipe[], add: (g: BomLine['group'], t: string, q: number, u: 'pcs', s?: PlumbService) => void) {
  const big = touching.reduce((a, b) => (b.dn > a.dn ? b : a));
  const deg = touching.length;
  if (deg === 2) add('Junctions', part(big.material, big.dn, 'coupling'), 1, 'pcs', service);
  else if (deg === 3) add('Junctions', part(big.material, big.dn, service === 'waste' ? 'wye 45° branch' : 'tee'), 1, 'pcs', service);
  else if (deg === 4) add('Junctions', part(big.material, big.dn, 'cross'), 1, 'pcs', service);
  else add('Junctions', part(big.material, big.dn, `${deg}-way collector`), 1, 'pcs', service);
  for (const p of touching) {
    if (p.dn < big.dn) add('Reducers and adapters', part(big.material, big.dn, `reducer to Ø${p.dn}`), 1, 'pcs', service);
    if (p.material !== big.material) add('Reducers and adapters', `Transition adapter ${pipeMaterial(big.material).short} to ${pipeMaterial(p.material).short} Ø${p.dn} (${JOINTS[pipeMaterial(p.material).joints[0]]} / ${JOINTS[pipeMaterial(big.material).joints[0]]})`, 1, 'pcs', service);
  }
}

/** Total length of the pipes of a plan in metres, by service. */
export function pipeTotals(plan: FloorPlan): Record<PlumbService, number> {
  const out = Object.fromEntries(PLUMB_SERVICES.map((s) => [s.id, 0])) as Record<PlumbService, number>;
  for (const p of plan.plumbing?.pipes ?? []) {
    const path = pipePath(plan, p);
    if (path && plan.pxPerM > 0) out[p.service] += polyLength(path) / plan.pxPerM;
  }
  return out;
}
