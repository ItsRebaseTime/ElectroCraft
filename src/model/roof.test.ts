import { describe, expect, it } from 'vitest';
import { addRoofFace, addRoofNode, createRoof, edgeLength, faceStats, makeRoof, roofEdges, roofHeightAt, roofTopMm } from './roof';
import { solveRoof } from './roofSolve';
import { sanitizeRoof } from './roofSanitize';
import { createProject, parseProject, serializeProject } from './project';

const rect = { x: 0, y: 0, w: 10000, h: 6000 };
const deg = (a: number) => (a * Math.PI) / 180;

describe('roof shapes', () => {
  it('a gable roof of 30 degrees: the ridge is as high as the pitch gives, and the faces are 30 degrees', () => {
    const roof = makeRoof('gable', rect, { pitchDeg: 30, overhangMm: 0 });
    const rep = solveRoof(roof);
    expect(rep.converged).toBe(true);
    expect(roofTopMm(roof)).toBeCloseTo(3000 * Math.tan(deg(30)), 0);
    for (const f of roof.faces) expect(faceStats(roof, f).pitchDeg).toBeCloseTo(30, 1);
    // the faces look north and south
    const az = roof.faces.map((f) => Math.round(faceStats(roof, f).azimuthDeg!));
    expect(az.sort((a, b) => a - b)).toEqual([0, 180]);
    // a real area: plan area / cos(pitch)
    expect(roof.faces.reduce((s, f) => s + faceStats(roof, f).areaM2, 0)).toBeCloseTo(60 / Math.cos(deg(30)), 1);
  });

  it('a hip roof has four faces at the same pitch, and a ridge shorter than the house', () => {
    const roof = makeRoof('hip', rect, { pitchDeg: 35, overhangMm: 0 });
    expect(solveRoof(roof).converged).toBe(true);
    expect(roof.faces).toHaveLength(4);
    for (const f of roof.faces) expect(faceStats(roof, f).pitchDeg).toBeCloseTo(35, 1);
    const ridge = roof.nodes.filter((n) => !n.fixed);
    expect(Math.abs(ridge[0].x - ridge[1].x)).toBeCloseTo(4000, 0);
  });

  it('a flat roof stays flat; a mono pitch rises to one side', () => {
    const flat = makeRoof('flat', rect);
    expect(solveRoof(flat).converged).toBe(true);
    expect(roofTopMm(flat)).toBe(0);
    expect(faceStats(flat, flat.faces[0]).azimuthDeg).toBeNull();
    const mono = makeRoof('mono', rect, { pitchDeg: 10, overhangMm: 0 });
    solveRoof(mono);
    expect(faceStats(mono, mono.faces[0]).pitchDeg).toBeCloseTo(10, 1);
    expect(faceStats(mono, mono.faces[0]).azimuthDeg).toBeCloseTo(180, 0); // the north edge is high: it runs off to the south
  });
});

describe('measures', () => {
  it('a measured distance between two corners of different faces gives the height of the ridge, with no pitch typed', () => {
    const roof = makeRoof('gable', rect, { pitchDeg: 30, overhangMm: 0 });
    for (const f of roof.faces) delete f.pitchDeg;
    // the ridge corner is 4000 mm from the nearest eave corner on the other slope: sqrt(3000^2 + h^2) -> h
    const ridge = roof.nodes.find((n) => !n.fixed)!;
    const eave = roof.nodes.find((n) => n.fixed && Math.abs(n.y - ridge.y) > 100 && Math.abs(n.x - ridge.x) < 1)!;
    roof.lengths.push({ id: 'l1', a: ridge.id, b: eave.id, mm: 4000, hidden: true });
    const rep = solveRoof(roof);
    expect(rep.converged).toBe(true);
    const ridges = roof.nodes.filter((n) => !n.fixed);
    for (const n of ridges) expect(n.h).toBeCloseTo(Math.sqrt(4000 ** 2 - 3000 ** 2), 0);
    expect(edgeLength(roof, ridge.id, eave.id).trueMm).toBeCloseTo(4000, 0);
  });

  it('a true edge length along a slope gives the pitch', () => {
    const roof = makeRoof('gable', rect, { pitchDeg: 30, overhangMm: 0 });
    for (const f of roof.faces) delete f.pitchDeg;
    const e = roofEdges(roof).find((x) => x.faces.length === 1 && [x.a, x.b].some((id) => !roof.nodes.find((n) => n.id === id)!.fixed))!; // a gable end edge: eave to ridge
    roof.lengths.push({ id: 'l1', a: e.a, b: e.b, mm: 3464.1 });
    solveRoof(roof);
    expect(faceStats(roof, roof.faces[0]).pitchDeg).toBeCloseTo(30, 0);
  });

  it('measures that do not fit are reported', () => {
    const roof = makeRoof('gable', rect, { pitchDeg: 30, overhangMm: 0 });
    const ridge = roof.nodes.find((n) => !n.fixed)!;
    const eave = roof.nodes.find((n) => n.fixed && Math.abs(n.y - ridge.y) > 100 && Math.abs(n.x - ridge.x) < 1)!;
    roof.lengths.push({ id: 'l1', a: ridge.id, b: eave.id, mm: 9000 });
    const rep = solveRoof(roof);
    expect(rep.converged).toBe(false);
    expect(rep.messages.length).toBe(1);
  });

  it('the height of the roof at a place on the plan follows the face over it', () => {
    const roof = makeRoof('gable', rect, { pitchDeg: 45, overhangMm: 0 });
    solveRoof(roof);
    expect(roofHeightAt(roof, 5000, 3000)).toBeCloseTo(3000, 0); // the ridge
    expect(roofHeightAt(roof, 5000, 0)).toBeCloseTo(0, 0);
    expect(roofHeightAt(roof, 5000, 1500)).toBeCloseTo(1500, 0);
    expect(roofHeightAt(roof, 50000, 0)).toBeNull();
  });
});

describe('roof in the file', () => {
  it('is kept in the project file, and bad data is dropped', () => {
    const project = createProject('t');
    project.roof = makeRoof('gable', rect, { pitchDeg: 30 });
    solveRoof(project.roof);
    const back = parseProject(serializeProject(project)).project;
    expect(back.roof!.faces).toHaveLength(2);
    expect(back.roof!.nodes).toHaveLength(6);
    expect(roofTopMm(back.roof!)).toBeCloseTo(roofTopMm(project.roof), 0);
    const r = createRoof();
    const a = addRoofNode(r, 0, 0), b = addRoofNode(r, 100, 0), c = addRoofNode(r, 0, 100);
    addRoofFace(r, [a.id, b.id, c.id]);
    const dirty = JSON.parse(JSON.stringify(r));
    dirty.faces.push({ id: 'x', nodes: ['nope', a.id, b.id] }, { id: 'y', nodes: [a.id] });
    dirty.lengths.push({ id: 'l', a: 'nope', b: a.id, mm: 5 });
    dirty.nodes[0].h = 1e12;
    const clean = sanitizeRoof(dirty)!;
    expect(clean.faces).toHaveLength(1);
    expect(clean.lengths).toHaveLength(0);
    expect(clean.nodes[0].h).toBe(50_000);
    expect(sanitizeRoof({ nodes: 3 })).toBeUndefined();
  });
});
