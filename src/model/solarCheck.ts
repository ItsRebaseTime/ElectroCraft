// What is wrong with the solar system: strings that do not suit their inverter (voltage in the cold, in the heat, current), panels
// that are connected to nothing, microinverters on a branch that is too small, an inverter much smaller than its panels.
import { toWorld } from './floor3d';
import { objectsOf } from './furniture';
import { roofBaseMm } from './roof';
import { faceStats } from './roof';
import { inverterSpec, isSolarObject, microModel, MICRO_BRANCH_VA, panelModel } from './solarLibrary';
import type { FloorObject, Project } from './types';

export interface SolarIssue {
  text: string;
  /** The string, micro or panel it is about. */
  string?: string;
  micro?: string;
}

/** The solar equipment on the floor plans: inverters, batteries, AC boxes. */
export const solarObjects = (project: Project): FloorObject[] => project.floorPlans.flatMap((p) => objectsOf(p)).filter(isSolarObject);

const COLD = -10;
const HOT = 70;

/** Voltages of a string of `n` panels at three temperatures: open circuit in the cold, the working point in the cold and in the heat. */
export function stringVoltages(model: string, n: number): { vocCold: number; vmpCold: number; vmpHot: number; isc: number } {
  const m = panelModel(model);
  const t = (c: number) => 1 + (m.coefVoc / 100) * (c - 25);
  return { vocCold: m.voc * t(COLD) * n, vmpCold: m.vmp * t(COLD) * n, vmpHot: m.vmp * t(HOT) * n, isc: m.isc };
}

export function solarIssues(project: Project): SolarIssue[] {
  const solar = project.solar;
  if (!solar) return [];
  const out: SolarIssue[] = [];
  const objects = new Map(solarObjects(project).map((o) => [o.id, o]));
  const wired = new Set([...solar.strings.flatMap((s) => s.panels), ...solar.micros.flatMap((m) => m.panels)]);
  const loose = solar.panels.filter((p) => !wired.has(p.id)).length;
  if (loose) out.push({ text: `${loose} solar panel${loose === 1 ? ' is' : 's are'} not connected to an inverter or microinverter.` });
  const dcByInverter = new Map<string, number>();
  solar.strings.forEach((s, i) => {
    const name = `String ${i + 1}`;
    const inv = objects.get(s.inverter);
    const spec = inv ? inverterSpec(project, inv) : null;
    if (!spec || (spec.kind !== 'string' && spec.kind !== 'hybrid')) {
      out.push({ text: `${name} goes to an inverter that is not on a floor plan any more.`, string: s.id });
      return;
    }
    const panels = s.panels.map((id) => solar.panels.find((p) => p.id === id)).filter((p): p is NonNullable<typeof p> => !!p);
    if (!panels.length) return;
    const models = new Set(panels.map((p) => p.model));
    if (models.size > 1) out.push({ text: `${name} mixes different panel models: the weakest sets the current.`, string: s.id });
    const orient = new Set(panels.map((p) => {
      const f = project.roof?.faces.find((q) => q.id === p.face);
      const st = f && project.roof ? faceStats(project.roof, f) : null;
      return st && !f?.flat ? `${Math.round((st.azimuthDeg ?? 0) / 5)}/${Math.round(st.pitchDeg)}` : `flat/${p.facing ?? 180}/${p.tiltDeg ?? 12}`;
    }));
    if (orient.size > 1) out.push({ text: `${name} runs over roof surfaces that face different ways: when one is in the shade it holds back the others (use microinverters or one input for each).`, string: s.id });
    const v = stringVoltages(panels[0].model, panels.length);
    if (v.vocCold > spec.maxDcV) out.push({ text: `${name}: ${v.vocCold.toFixed(0)} V open circuit in the cold, the inverter takes ${spec.maxDcV} V: take out panels.`, string: s.id });
    if (v.vmpHot < spec.mpptMin) out.push({ text: `${name}: ${v.vmpHot.toFixed(0)} V in the heat, the input starts at ${spec.mpptMin} V: add panels.`, string: s.id });
    if (v.vmpCold > spec.mpptMax) out.push({ text: `${name}: ${v.vmpCold.toFixed(0)} V in the cold, the input stops at ${spec.mpptMax} V: take out panels.`, string: s.id });
    if (s.mppt >= spec.mppts) out.push({ text: `${name} goes to input ${s.mppt + 1}, the inverter has ${spec.mppts}.`, string: s.id });
    const parallel = solar.strings.filter((q) => q.inverter === s.inverter && q.mppt === s.mppt).length;
    if (parallel * v.isc > spec.maxA) out.push({ text: `${parallel} strings on input ${s.mppt + 1} of the inverter carry ${(parallel * v.isc).toFixed(0)} A, it takes ${spec.maxA} A.`, string: s.id });
    dcByInverter.set(s.inverter, (dcByInverter.get(s.inverter) ?? 0) + panels.reduce((a, p) => a + panelModel(p.model).wp, 0));
  });
  for (const [id, wp] of dcByInverter) {
    const spec = inverterSpec(project, objects.get(id)!);
    if (spec && wp > spec.acW * 1.5) out.push({ text: `The panels on an inverter of ${(spec.acW / 1000).toFixed(0)} kW add up to ${(wp / 1000).toFixed(1)} kWp: more than half of it is lost in the sunniest hours (use a bigger inverter or fewer panels).` });
  }
  const byBox = new Map<string, number>();
  for (const m of solar.micros) {
    const model = microModel(m.model);
    const panels = m.panels.map((id) => solar.panels.find((p) => p.id === id)).filter((p): p is NonNullable<typeof p> => !!p);
    for (const p of panels) {
      const pm = panelModel(p.model);
      if (pm.voc * 1.12 > model.maxDcV) out.push({ text: `A ${pm.name} has ${(pm.voc * 1.12).toFixed(0)} V open circuit in the cold, the microinverter takes ${model.maxDcV} V.`, micro: m.id });
      if (pm.isc > model.maxIsc) out.push({ text: `A ${pm.name} gives ${pm.isc} A, the microinverter takes ${model.maxIsc} A.`, micro: m.id });
    }
    if (panels.length < model.inputs) out.push({ text: `A microinverter for ${model.inputs} panels has only ${panels.length} connected.`, micro: m.id });
    if (!m.acTo || !objects.has(m.acTo)) out.push({ text: 'The AC cable of a microinverter goes nowhere: choose an AC box or a hybrid inverter on the floor plan.', micro: m.id });
    else byBox.set(m.acTo, (byBox.get(m.acTo) ?? 0) + model.acVA);
  }
  for (const va of byBox.values()) if (va > MICRO_BRANCH_VA) out.push({ text: `The microinverters on one AC box add up to ${(va / 1000).toFixed(1)} kVA: a branch of 16 A takes ${(MICRO_BRANCH_VA / 1000).toFixed(1)} kVA, use two branches (two AC boxes).` });
  const batteries = solarObjects(project).filter((o) => inverterSpec(project, o)?.kind === 'battery').length;
  const hybrids = solarObjects(project).filter((o) => inverterSpec(project, o)?.kind === 'hybrid').length;
  if (batteries && !hybrids) out.push({ text: 'There is a battery but no hybrid inverter to charge it.' });
  return out;
}

/** Metres of DC cable (two conductors, run as one cable) of a string: between its panels, and from the last one over the roof edge and down to the inverter. */
export function stringCableMetres(project: Project, id: string): number {
  const solar = project.solar;
  const s = solar?.strings.find((q) => q.id === id);
  if (!solar || !s) return 0;
  const pts = s.panels.map((pid) => solar.panels.find((p) => p.id === pid)).filter((p): p is NonNullable<typeof p> => !!p);
  let mm = 0;
  for (let i = 1; i < pts.length; i++) mm += Math.hypot(pts[i].x - pts[i - 1].x, pts[i].y - pts[i - 1].y);
  const inv = solarObjects(project).find((o) => o.id === s.inverter);
  const plan = inv ? project.floorPlans.find((p) => objectsOf(p).some((o) => o.id === inv.id)) : undefined;
  const last = pts[pts.length - 1];
  if (inv && plan && last) {
    const w = toWorld(plan, inv);
    // the way down: from the roof to the floor of the plan the inverter is on, plus the wall height it hangs at, and across
    mm += Math.hypot(w.x - last.x, w.z - last.y) + Math.max(0, roofBaseMm(project) - (plan.elevationMm ?? 0)) + 1200;
  }
  return (mm * 2) / 1000;
}
