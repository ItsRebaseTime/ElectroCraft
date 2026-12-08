import { describe, expect, it } from 'vitest';
import { createFloorPlan } from './floor';
import { createProject, parseProject, serializeProject } from './project';
import { addObject, builtinFurniture } from './furniture';
import './furnitureLibrary';
import { faceStats, makeRoof } from './roof';
import { solveRoof } from './roofSolve';
import { createSolar, fillFace, panelCorners, peakWatts } from './solar';
import { clearSky, instant, simulateAt, simulateDay, simulateYear, sunPosition } from './solarSim';
import { sanitizeSolar } from './solarSanitize';
import { solarIssues, stringCableMetres, stringVoltages } from './solarCheck';
import { partsList } from './review';
import type { FloorObject, Project } from './types';

const def = (id: string) => builtinFurniture().find((d) => d.id === id)!;

describe('the sun', () => {
  it('is at the known place: equinox noon at Greenwich, solstice noon, and the middle of the night', () => {
    const eq = sunPosition(new Date(Date.UTC(2026, 2, 20, 12, 0)), 51.48, 0);
    expect(eq.elevation).toBeGreaterThan(37);
    expect(eq.elevation).toBeLessThan(40);
    expect(Math.abs(eq.azimuth - 180)).toBeLessThan(4);
    const sol = sunPosition(new Date(Date.UTC(2026, 5, 21, 12, 0)), 51.48, 0);
    expect(sol.elevation).toBeGreaterThan(61);
    expect(sol.elevation).toBeLessThan(63.2);
    const winter = sunPosition(new Date(Date.UTC(2026, 11, 21, 12, 0)), 51.48, 0);
    expect(winter.elevation).toBeGreaterThan(14.5);
    expect(winter.elevation).toBeLessThan(16.5);
    expect(sunPosition(new Date(Date.UTC(2026, 5, 21, 0, 0)), 51.48, 0).elevation).toBeLessThan(0);
    // morning is in the east, evening in the west
    expect(sunPosition(new Date(Date.UTC(2026, 5, 21, 7, 0)), 51.48, 0).azimuth).toBeLessThan(120);
    expect(sunPosition(new Date(Date.UTC(2026, 5, 21, 17, 0)), 51.48, 0).azimuth).toBeGreaterThan(240);
  });
  it('the clock time follows the time zone of the site', () => {
    const d = instant({ lon: 15, utcOffsetH: undefined }, 2026, 6, 21, 12);
    expect(d.getUTCHours()).toBe(11); // lon 15 is one hour east of UTC
    expect(clearSky(0).dni).toBe(0);
    expect(clearSky(90).dni).toBeGreaterThan(900);
    expect(clearSky(90, 0.5).dni).toBeCloseTo(clearSky(90).dni / 2, 5);
  });
});

function system() {
  const project = createProject('t');
  const plan = createFloorPlan('F');
  plan.pxPerM = 100;
  project.floorPlans.push(plan);
  project.roof = makeRoof('gable', { x: 0, y: 0, w: 10000, h: 8000 }, { pitchDeg: 30, overhangMm: 400, ridge: 'x' });
  solveRoof(project.roof);
  project.solar = createSolar();
  project.solar.site = { lat: 50, lon: 10, northDeg: 0, albedo: 0.2 };
  const south = project.roof.faces.find((f) => Math.round(faceStats(project.roof!, f).azimuthDeg ?? -1) === 180)!;
  const north = project.roof.faces.find((f) => Math.round(faceStats(project.roof!, f).azimuthDeg ?? -1) === 0)!;
  const inverter = addObject(plan, def('solar-inverter-string'), 300, 300, { kw: 5, mppts: 2 }) as FloorObject;
  return { project, plan, south, north, inverter };
}

describe('solar panels on a roof', () => {
  it('fill a roof surface in rows inside a free edge, none outside it', () => {
    const { project, south } = system();
    const panels = fillFace(project.roof!, south, { model: 'mono-410', setbackMm: 300 });
    expect(panels.length).toBeGreaterThan(10);
    // all four corners are on the surface (inside its plan outline)
    const nodes = south.nodes.map((id) => project.roof!.nodes.find((n) => n.id === id)!);
    const xs = nodes.map((n) => n.x), ys = nodes.map((n) => n.y);
    for (const p of panels) for (const c of panelCorners(project.roof!, p)) {
      expect(c.x).toBeGreaterThan(Math.min(...xs));
      expect(c.x).toBeLessThan(Math.max(...xs));
      expect(c.y).toBeGreaterThan(Math.min(...ys) - 1);
      expect(c.y).toBeLessThan(Math.max(...ys) + 1);
    }
    // panels do not overlap each other: the distance between middles is at least the width
    for (let i = 0; i < panels.length; i++) for (let j = i + 1; j < panels.length; j++) expect(Math.hypot(panels[i].x - panels[j].x, panels[i].y - panels[j].y)).toBeGreaterThan(1000);
    // a bigger free edge leaves room for fewer
    expect(fillFace(project.roof!, south, { model: 'mono-410', setbackMm: 1500 }).length).toBeLessThan(panels.length);
    expect(peakWatts({ panels })).toBe(410 * panels.length);
  });

  it('a flat roof gets racks: rows with space between them, tilted and facing south', () => {
    const project = createProject('t');
    project.roof = makeRoof('flat', { x: 0, y: 0, w: 10000, h: 8000 }, { overhangMm: 0 });
    const f = project.roof.faces[0];
    const panels = fillFace(project.roof, f, { model: 'mono-410', tiltDeg: 15, facing: 180 });
    expect(panels.length).toBeGreaterThan(8);
    expect(panels.every((p) => p.tiltDeg === 15 && p.facing === 180)).toBe(true);
    const rows = new Set(panels.map((p) => p.y));
    expect(rows.size).toBeGreaterThan(1);
    const ys = [...rows].sort((a, b) => a - b);
    // the rows are more than a panel apart on the plan (the shade of the one in front)
    expect(ys[1] - ys[0]).toBeGreaterThan(1722 * Math.cos((15 * Math.PI) / 180));
  });
});

describe('what the system makes', () => {
  const wire = () => {
    const s = system();
    const panels = fillFace(s.project.roof!, s.south, { model: 'mono-410', setbackMm: 300 }).slice(0, 10);
    s.project.solar!.panels = panels;
    return { ...s, panels };
  };
  it('nothing at night, and at noon in June a south facing panel gives most of its rating', () => {
    const { project, panels, inverter } = wire();
    project.solar!.strings = [{ id: 's1', panels: panels.slice(0, 6).map((p) => p.id), inverter: inverter.id, mppt: 0 }, { id: 's2', panels: panels.slice(6).map((p) => p.id), inverter: inverter.id, mppt: 1 }];
    (inverter.params as Record<string, number>).mpptMin = 100;
    const night = simulateAt(project, instant(project.solar!.site, 2026, 6, 21, 1));
    expect(night.acW).toBe(0);
    const noon = simulateAt(project, instant(project.solar!.site, 2026, 6, 21, 13.5)); // solar noon at lon 10 with UTC+1 (clock 12:20) in summer: near
    const per = noon.panels[panels[0].id];
    expect(per.poa).toBeGreaterThan(700);
    expect(per.dcW).toBeGreaterThan(250);
    expect(per.dcW).toBeLessThan(410);
    // 10 panels of 410 W = 4.1 kWp feed a 5 kW inverter
    expect(noon.acW).toBeGreaterThan(2500);
    expect(noon.acW).toBeLessThanOrEqual(5000);
    expect(noon.strings.s1.outOfWindow).toBe(false);
  });

  it('a string whose voltage is outside the window of the input gives nothing, and the inverter limits what it gives', () => {
    const { project, panels, inverter } = wire();
    // one panel alone is about 31 V: under the 160 V the inverter starts at
    project.solar!.strings = [{ id: 's1', panels: [panels[0].id], inverter: inverter.id, mppt: 0 }];
    const r = simulateAt(project, instant(project.solar!.site, 2026, 6, 21, 13));
    expect(r.strings.s1.outOfWindow).toBe(true);
    expect(r.acW).toBe(0);
    // ten panels in series are 310 V, in the window; a 2 kW inverter clips
    (inverter.params as Record<string, number>).kw = 2;
    project.solar!.strings = [{ id: 's1', panels: panels.map((p) => p.id), inverter: inverter.id, mppt: 0 }];
    const r2 = simulateAt(project, instant(project.solar!.site, 2026, 6, 21, 13));
    expect(r2.strings.s1.outOfWindow).toBe(false);
    expect(r2.acW).toBe(2000);
    expect(r2.inverters[inverter.id].clipped).toBe(true);
  });

  it('a panel in the shade holds back its whole string, a microinverter only its own panel', () => {
    const { project, south, north, inverter } = wire();
    const one = fillFace(project.roof!, south, { model: 'mono-410', setbackMm: 300 })[0];
    const dark = fillFace(project.roof!, north, { model: 'mono-410', setbackMm: 300 })[0];
    project.solar!.panels = [one, dark];
    // in the evening in June the sun is in the north-west: the north face is lit, the south one too; take a winter morning when the north face gets no direct light
    const t = instant(project.solar!.site, 2026, 12, 21, 11);
    project.solar!.strings = [{ id: 's', panels: [one.id, dark.id], inverter: inverter.id, mppt: 0 }];
    (inverter.params as Record<string, number>).mpptMin = 10;
    const string = simulateAt(project, t);
    const alone = string.panels[one.id].dcW + string.panels[dark.id].dcW;
    expect(string.panels[dark.id].dcW).toBeLessThan(string.panels[one.id].dcW);
    project.solar!.strings = [];
    project.solar!.micros = [{ id: 'm1', model: 'micro-1', panels: [one.id] }, { id: 'm2', model: 'micro-1', panels: [dark.id] }];
    const micro = simulateAt(project, t);
    // the micros give all the panels give; the series string gives less (the weak panel sets the current)
    expect(micro.acW).toBeGreaterThan(string.acW);
    expect(micro.acW).toBeLessThanOrEqual(alone);
  });

  it('a chimney casts a shadow on the panels behind it', () => {
    const { project, plan, south } = wire();
    const p = fillFace(project.roof!, south, { model: 'mono-410', setbackMm: 300 })[0];
    project.solar!.panels = [p];
    const t = instant(project.solar!.site, 2026, 12, 21, 12);
    const free = simulateAt(project, t).panels[p.id].poa;
    // a chimney just south of the panel, rising above the roof: a winter sun in the south is blocked (the plan is the top plan, at the origin)
    addObject(plan, def('hvac-chimney'), (p.x + 0) / 10, (p.y + 600) / 10 + 0);
    const shaded = simulateAt(project, t);
    expect(shaded.panels[p.id].poa).toBeLessThan(free);
  });

  it('a day gives a few kWh in winter and many in summer; a year in a normal sky is near 1000 kWh per kWp', () => {
    const { project, panels, inverter } = wire();
    project.solar!.strings = [{ id: 's1', panels: panels.map((p) => p.id), inverter: inverter.id, mppt: 0 }];
    (inverter.params as Record<string, number>).kw = 10;
    const june = simulateDay(project, 2026, 6, 21, 60).kWh;
    const dec = simulateDay(project, 2026, 12, 21, 60).kWh;
    expect(june).toBeGreaterThan(20);
    expect(june).toBeLessThan(36);
    expect(dec).toBeGreaterThan(2);
    expect(dec).toBeLessThan(june / 3);
    project.solar!.site.sky = 0.6;
    const year = simulateYear(project, 2026);
    const perKwp = year.kWh / (peakWatts(project.solar!) / 1000);
    expect(perKwp).toBeGreaterThan(750);
    expect(perKwp).toBeLessThan(1350);
    expect(year.months).toHaveLength(12);
    expect(year.months[5]).toBeGreaterThan(year.months[11] * 3);
  });
});

describe('what is wrong with the wiring', () => {
  const wired = () => {
    const s = system();
    const panels = fillFace(s.project.roof!, s.south, { model: 'mono-410', setbackMm: 300 }).slice(0, 12);
    s.project.solar!.panels = panels;
    return { ...s, panels };
  };
  it('voltages of a string in the cold and in the heat, from the panel and the number of panels', () => {
    const v = stringVoltages('mono-410', 10);
    expect(v.vocCold).toBeGreaterThan(37.4 * 10); // the cold raises the voltage
    expect(v.vmpHot).toBeLessThan(31.3 * 10); // the heat lowers it
  });
  it('flags loose panels, a string with too few or too many panels, and a micro that goes nowhere', () => {
    const { project, panels, inverter } = wired();
    expect(solarIssues(project).some((i) => /not connected/.test(i.text))).toBe(true);
    // 3 panels: about 90 V, under the 160 V
    project.solar!.strings = [{ id: 's1', panels: panels.slice(0, 3).map((p) => p.id), inverter: inverter.id, mppt: 0 }];
    expect(solarIssues(project).some((i) => /input starts at/.test(i.text) && i.string === 's1')).toBe(true);
    // 12 panels: 12 x 37.4 x 1.1 = 490 V: fine for 1000 V; but at 800 V the working point in the cold is 31.3*1.1*12 = 413 V: fine too
    project.solar!.strings = [{ id: 's1', panels: panels.map((p) => p.id), inverter: inverter.id, mppt: 0 }];
    expect(solarIssues(project).filter((i) => i.string === 's1')).toEqual([]);
    // an inverter that takes 400 V: too many panels in the cold
    (inverter.params as Record<string, number>).maxDcV = 400;
    expect(solarIssues(project).some((i) => /open circuit in the cold/.test(i.text))).toBe(true);
    // microinverters: no AC target
    project.solar!.strings = [];
    project.solar!.micros = [{ id: 'm1', model: 'micro-1', panels: [panels[0].id] }];
    expect(solarIssues(project).some((i) => /goes nowhere/.test(i.text) && i.micro === 'm1')).toBe(true);
  });
  it('a string over two roof surfaces that face different ways is flagged, and the parts list counts the panels and the cable', () => {
    const { project, south, north, inverter } = wired();
    const a = fillFace(project.roof!, south, { model: 'mono-410', setbackMm: 300 })[0];
    const b = fillFace(project.roof!, north, { model: 'mono-410', setbackMm: 300 })[0];
    project.solar!.panels = [a, b];
    project.solar!.strings = [{ id: 's1', panels: [a.id, b.id], inverter: inverter.id, mppt: 0 }];
    expect(solarIssues(project).some((i) => /face different ways/.test(i.text))).toBe(true);
    expect(stringCableMetres(project, 's1')).toBeGreaterThan(10);
    const rows = partsList(project).filter((r) => r.section === 'Solar');
    expect(rows.find((r) => /410 W/.test(r.item))!.qty).toBe(2);
    expect(rows.find((r) => /DC solar cable/.test(r.item))!.qty).toBeGreaterThan(10);
  });
});

describe('solar in the file', () => {
  it('is kept in the project file; panels on faces that are gone, strings to nothing and bad numbers are dropped', () => {
    const { project, south } = system();
    project.solar!.panels = fillFace(project.roof!, south, { model: 'mono-410' }).slice(0, 3);
    project.solar!.site.lat = 48.2;
    project.solar!.strings = [{ id: 's', panels: project.solar!.panels.map((p) => p.id), inverter: 'o1', mppt: 0 }];
    const back = parseProject(serializeProject(project)).project;
    expect(back.solar!.panels).toHaveLength(3);
    expect(back.solar!.site.lat).toBe(48.2);
    expect(back.solar!.strings).toHaveLength(1);
    const dirty = JSON.parse(JSON.stringify(project.solar));
    dirty.panels.push({ id: 'x', face: 'nope', x: 0, y: 0, model: 'mono-410' });
    dirty.site.lat = 400;
    dirty.strings.push({ id: 'bad', panels: ['nope'], inverter: 'o1', mppt: 0 });
    const clean = sanitizeSolar(dirty, project.roof)!;
    expect(clean.panels).toHaveLength(3);
    expect(clean.site.lat).toBe(90);
    expect(clean.strings.map((s) => s.id)).toEqual(['s']);
    expect(sanitizeSolar('x', project.roof)).toBeUndefined();
  });
});

void (null as unknown as Project);
