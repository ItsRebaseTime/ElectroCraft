// Stage 6: what is still open in a plan (checks) and what is in it (the parts list as rows). Pure functions of the project; the UI
// lists the checks with a way to jump to the stage and the thing, and saves the rows as CSV.
import { mountIssues } from './mounting';
import { suggestionStage } from './stageGhost';
import { ductIssues } from './ducts';
import { heatingIssues } from './heating';
import { layoutIssues } from './furnitureLayout';
import { drainIssues } from './routing/drains';
import { solarIssues, stringCableMetres } from './solarCheck';
import { microModel, panelModel } from './solarLibrary';
import { circuitOf, circuitPoints, floorKind, mediumInfo, pointCount, pointMedia } from './floor';
import { circuitMetres3D } from './route3d';
import { routeSummary, ROUTE_TYPE_LABEL } from './routing/autoroute';
import { plumbingBom } from './plumbBom';
import { fixtureConnections, wasteWithoutExit, applianceOf } from './plumbing';
import { allFurniture, furnitureDef, objectsOf } from './furniture';
import './furnitureLibrary';
import { zoneAreaM2, zoneKind, zoneLoopMetres, zonesOf } from './zones';
import { STAGE, type Stage } from './stageNo';
import type { FloorPlan, Project } from './types';

export type StageNo = Stage;
export interface Check {
  id: string;
  level: 'error' | 'warn';
  stage: StageNo;
  plan: string;
  text: string;
  /** What to select when jumping to it. */
  select?: { kind: 'point' | 'circuit' | 'zone' | 'object' | 'suggestion'; id: string };
}

export function reviewPlan(project: Project, plan: FloorPlan): Check[] {
  const out: Check[] = [];
  const add = (c: Omit<Check, 'plan' | 'id'>) => out.push({ ...c, plan: plan.id, id: `${plan.id}:${out.length}` });
  const where = ` (${plan.name})`;
  if (!(plan.walls ?? []).length) add({ level: 'warn', stage: STAGE.floor, text: `No walls drawn yet${where}.` });
  for (const z of zonesOf(plan)) {
    if (zoneKind(z.kind).thermostat && !(z.thermostat && plan.points.some((p) => p.id === z.thermostat))) add({ level: 'error', stage: STAGE.hvac, text: `${z.name} has no thermostat.`, select: { kind: 'zone', id: z.id } });
    if (z.kind !== 'nogo' && zoneAreaM2(plan, z) <= 0.01) add({ level: 'warn', stage: STAGE.hvac, text: `${z.name} has no area left (its holes fill it).`, select: { kind: 'zone', id: z.id } });
  }
  const defs = allFurniture(project);
  for (const o of objectsOf(plan)) if (!furnitureDef(project, o.def) && !defs.some((d) => d.id === o.def)) add({ level: 'error', stage: STAGE.furniture, text: `${o.label}: its definition "${o.def}" is missing.`, select: { kind: 'object', id: o.id } });
  for (const [st, label] of [[STAGE.electrical, 'electrical'], [STAGE.plumbing, 'plumbing'], [STAGE.hvac, 'heating and ventilation']] as const) {
    const open = (plan.suggestions ?? []).filter((s) => s.status === 'suggested' && suggestionStage(s) === st);
    if (open.length) add({ level: 'warn', stage: st, text: `${open.length} suggested ${label} device${open.length === 1 ? ' is' : 's are'} not accepted or rejected yet${where}.`, select: { kind: 'suggestion', id: open[0].id } });
  }
  for (const p of plan.points) {
    for (const m of pointMedia(p)) {
      // the speaker device at the far end of a speaker cable is connected through that cable
      if (!circuitOf(plan, p.id, m) && !plan.circuits.some((c) => c.hub === p.id)) add({ level: 'warn', stage: STAGE.connections, text: `${p.label} (${floorKind(p.kind).label}) is not connected (${mediumInfo(m).label.toLowerCase()}).`, select: { kind: 'point', id: p.id } });
    }
  }
  for (const c of plan.circuits) {
    if (!c.panel && !c.hub) add({ level: 'warn', stage: STAGE.connections, text: `${c.name} does not end at a panel.`, select: { kind: 'circuit', id: c.id } });
    else if (circuitPoints(plan, c).length === 0) add({ level: 'warn', stage: STAGE.connections, text: `${c.name} connects no outlets.`, select: { kind: 'circuit', id: c.id } });
  }
  const pl = plan.plumbing;
  if (pl) {
    for (const f of pl.fixtures) {
      const needs = fixtureConnections(f);
      const piped = needs.filter((n) => pl.pipes.some((p) => [p.a, p.b].some((e) => 'fixture' in e && e.fixture === f.id && (!('service' in e) || e.service === n.service))));
      if (needs.length && !piped.length) add({ level: 'warn', stage: STAGE.connections, text: `${applianceOf(f).label} ${f.label ?? ''} has no pipe connected${where}.`.replace('  ', ' ') });
    }
    for (const n of pl.nodes.filter((q) => q.kind === 'junction')) {
      const count = pl.pipes.filter((p) => ('node' in p.a && p.a.node === n.id) || ('node' in p.b && p.b.node === n.id)).length;
      if (count < 2) add({ level: 'error', stage: STAGE.connections, text: `A pipe junction joins ${count === 0 ? 'no pipe' : 'only one pipe'}${where}: a junction needs at least two.` });
    }
    for (const n of pl.nodes.filter((q) => q.kind === 'port')) if (!pl.pipes.some((p) => ('node' in p.a && p.a.node === n.id) || ('node' in p.b && p.b.node === n.id))) add({ level: 'warn', stage: STAGE.connections, text: `${n.label ?? 'Floor heating connection'} is not piped to a plumbing panel${where}.`, ...(n.zone ? { select: { kind: 'zone' as const, id: n.zone } } : {}) });
    if (pl.pipes.length) for (const f of wasteWithoutExit(pl)) add({ level: 'error', stage: STAGE.connections, text: `${applianceOf(f).label} ${f.label ?? ''}: the drain reaches no waste exit${where}.`.replace('  ', ' ') });
  }
  for (const i of ductIssues(project, plan)) add({ level: 'warn', stage: STAGE.connections, text: `${i.text}${where}` });
  for (const i of drainIssues(project, plan)) add({ level: 'error', stage: STAGE.routing, text: `${i.text}${where}` });
  for (const i of mountIssues(plan)) add({ level: 'warn', stage: i.fixture ? STAGE.plumbing : STAGE.electrical, text: `${i.text}${where}`, ...(i.point ? { select: { kind: 'point' as const, id: i.point } } : {}) });
  for (const i of layoutIssues(project, plan)) add({ level: 'warn', stage: STAGE.furniture, text: `${i.text}${where}`, ...(i.object ? { select: { kind: 'object' as const, id: i.object } } : {}) });
  for (const i of heatingIssues(project, plan)) add({ level: 'warn', stage: STAGE.hvac, text: `${i.text}${where}`, ...(i.object ? { select: { kind: 'object' as const, id: i.object } } : {}) });
  for (const t of routeSummary(plan)) if (t.routed < t.total) add({ level: 'warn', stage: STAGE.routing, text: `${t.total - t.routed} of ${t.total} ${ROUTE_TYPE_LABEL[t.type].toLowerCase()} are only links${where}.` });
  return out;
}

/** Checks of the whole building (not of one plan): the solar system. */
function reviewBuilding(project: Project): Check[] {
  const plan = project.floorPlans[0]?.id ?? '';
  return solarIssues(project).map((i, n) => ({ id: `solar:${n}`, level: 'warn' as const, stage: STAGE.solar, plan, text: i.text }));
}

export const reviewProject = (project: Project): Check[] => [...project.floorPlans.flatMap((p) => reviewPlan(project, p)), ...reviewBuilding(project)];

// ---------------------------------------------------------------- the parts list

export interface PartRow {
  section: string;
  item: string;
  qty: number;
  unit: 'pcs' | 'm' | 'm2';
  floor: string;
}

/** Everything in the project as rows: outlets, cables (metres as routed), pipes and fittings, furniture, heating zones. */
export function partsList(project: Project): PartRow[] {
  const rows: PartRow[] = [];
  const add = (section: string, item: string, qty: number, unit: PartRow['unit'], floor: string) => {
    if (qty <= 0) return;
    const r = rows.find((x) => x.section === section && x.item === item && x.unit === unit && x.floor === floor);
    if (r) r.qty = Math.round((r.qty + qty) * 100) / 100;
    else rows.push({ section, item, qty: Math.round(qty * 100) / 100, unit, floor });
  };
  for (const plan of project.floorPlans) {
    for (const p of plan.points) add('Outlets', floorKind(p.kind).label, pointCount(p), 'pcs', plan.name);
    for (const c of plan.circuits) add('Cables', `${mediumInfo(c.medium).label} ${c.cable}`, circuitMetres3D(plan, project, c), 'm', plan.name);
    for (const o of objectsOf(plan)) add('Furniture and appliances', furnitureDef(project, o.def)?.name ?? o.def, 1, 'pcs', plan.name);
    for (const z of zonesOf(plan)) {
      add('Heating zones', z.name || zoneKind(z.kind).label, zoneAreaM2(plan, z), 'm2', plan.name);
      if (z.kind === 'heat-water') add('Heating zones', `${z.name || 'Water zone'}: heating loop pipe`, zoneLoopMetres(plan, z, project), 'm', plan.name);
      else if (z.kind === 'heat-film') add('Heating zones', `${z.name || 'Film zone'}: film strips, ${z.filmWidthMm ?? 500} mm wide in ${z.filmCutMm ?? 300} mm steps`, zoneLoopMetres(plan, z, project), 'm', plan.name);
      else if (z.kind === 'heat-wire') add('Heating zones', `${z.name || 'Cable zone'}: heating cable`, zoneLoopMetres(plan, z, project), 'm', plan.name);
    }
  }
  // solar: the panels, the microinverters and the DC cable of the strings (the inverters and batteries are furniture and appliances above)
  const first = project.floorPlans[0]?.name ?? 'all';
  for (const p of project.solar?.panels ?? []) add('Solar', panelModel(p.model).name, 1, 'pcs', first);
  for (const m of project.solar?.micros ?? []) add('Solar', microModel(m.model).name, 1, 'pcs', first);
  for (const s of project.solar?.strings ?? []) add('Solar', 'DC solar cable 6 mm2 (two conductors)', stringCableMetres(project, s.id), 'm', first);
  for (const l of plumbingBom(project)) rows.push({ section: `Plumbing: ${l.group}`, item: l.text, qty: Math.round(l.qty * 100) / 100, unit: l.unit, floor: 'all' });
  return rows;
}

const cell = (v: string | number) => {
  const s = String(v);
  return /[",\n;]/.test(s) ? `"${s.replace(/"/g, '""')}"` : s;
};
export const partsCsv = (rows: PartRow[]): string => ['Section,Item,Quantity,Unit,Floor', ...rows.map((r) => [r.section, r.item, r.qty, r.unit, r.floor].map(cell).join(','))].join('\n') + '\n';
