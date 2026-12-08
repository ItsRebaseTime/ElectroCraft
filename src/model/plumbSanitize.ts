// Reads the plumbing of a loaded project file: whatever is wrong or unknown is dropped, numbers are limited.
import { DRAIN_SIZES } from './plumbConn';
import { createPlumbPanel, DEFAULT_PANEL_SIZE, defaultDeviceParams, devicePorts, plumbDef } from './plumbDevices';
import { sanitizeSegs } from './routing/sanitize';
import { pruneJunctions, applianceKind, fixtureConnections, isDeviceKind, nextFixtureLabel, pipeSpec, plumbUid } from './plumbing';
import type { PlanPlumbing, PlumbDevice, PlumbEnd, PlumbFixture, PlumbMarker, PlumbNode, PlumbPanel, PlumbPanelPipe, PlumbPipe, PlumbService, ParamValue, Vec } from './types';

const SERVICES: PlumbService[] = ['cold', 'hot', 'waste', 'heat', 'air-fresh', 'air-supply', 'air-extract', 'air-exhaust'];
const COORD = 40_000;
const isObj = (v: unknown): v is Record<string, unknown> => !!v && typeof v === 'object' && !Array.isArray(v);
const num = (v: unknown, lo: number, hi: number, fb: number) => (typeof v === 'number' && Number.isFinite(v) ? Math.min(hi, Math.max(lo, v)) : fb);
const str = (v: unknown, max = 120) => (typeof v === 'string' ? v.slice(0, max) : '');
const service = (v: unknown): PlumbService | null => (SERVICES.includes(v as PlumbService) ? (v as PlumbService) : null);

export function sanitizePlanPlumbing(raw: unknown): PlanPlumbing | undefined {
  if (!isObj(raw)) return undefined;
  const ids = new Set<string>();
  const uniq = (v: unknown, prefix: string) => {
    let id = typeof v === 'string' && v && !ids.has(v) ? v : plumbUid(prefix);
    while (ids.has(id)) id = plumbUid(prefix);
    ids.add(id);
    return id;
  };
  const out: PlanPlumbing = { fixtures: [], nodes: [], pipes: [], markers: [] };
  for (const f of (Array.isArray(raw.fixtures) ? raw.fixtures : []).slice(0, 2000)) {
    if (!isObj(f) || !isDeviceKind(f.kind)) continue;
    const fx: PlumbFixture = { id: uniq(f.id, 'x'), kind: f.kind, appliance: applianceKind(typeof f.appliance === 'string' ? f.appliance : undefined).id, x: num(f.x, -COORD, COORD, 0), y: num(f.y, -COORD, COORD, 0), label: str(f.label, 20) || nextFixtureLabel({ fixtures: out.fixtures }, applianceKind(typeof f.appliance === 'string' ? f.appliance : undefined).prefix) };
    if (f.service === 'hot') fx.service = 'hot';
    else if (typeof f.service === 'string' && f.service !== 'cold' && f.service !== 'waste' && service(f.service)) fx.service = f.service as PlumbFixture['service'];
    if (f.hot === false) fx.hot = false;
    if (typeof f.valveType === 'string' && f.valveType) fx.valveType = f.valveType.slice(0, 60);
    if (typeof f.dn === 'number') fx.dn = num(f.dn, 6, 400, 16);
    if (typeof f.heightMm === 'number') fx.heightMm = num(f.heightMm, -5000, 20_000, 0);
    if (typeof f.flowLpm === 'number') fx.flowLpm = num(f.flowLpm, 0, 1000, 0);
    if (typeof f.airM3h === 'number') fx.airM3h = num(f.airM3h, 0, 5000, 0);
    if (typeof f.note === 'string' && f.note) fx.note = f.note.slice(0, 200);
    if (isObj(f.source) && typeof f.source.object === 'string') fx.source = { object: f.source.object.slice(0, 40), need: typeof f.source.need === 'string' ? f.source.need.slice(0, 24) : undefined };
    out.fixtures.push(fx);
  }
  for (const n of (Array.isArray(raw.nodes) ? raw.nodes : []).slice(0, 4000)) {
    const sv = isObj(n) ? service(n.service) : null;
    if (!isObj(n) || !sv || !['junction', 'valve', 'meter', 'check', 'cleanout', 'exit', 'port'].includes(String(n.kind))) continue;
    const node: PlumbNode = { id: uniq(n.id, 'n'), kind: n.kind as PlumbNode['kind'], service: n.kind === 'exit' ? 'waste' : sv, x: num(n.x, -COORD, COORD, 0), y: num(n.y, -COORD, COORD, 0) };
    if (typeof n.heightMm === 'number') node.heightMm = num(n.heightMm, -5000, 20_000, 0);
    if (typeof n.label === 'string' && n.label) node.label = n.label.slice(0, 40);
    if (n.open === false) node.open = false;
    if (n.kind === 'port') {
      node.service = 'heat';
      if (typeof n.zone === 'string') node.zone = n.zone.slice(0, 40);
      node.port = n.port === 'out' ? 'out' : 'in';
    }
    if (n.kind === 'exit') node.dn = DRAIN_SIZES.includes(Number(n.dn)) ? Number(n.dn) : 110;
    if (n.kind === 'exit' && isObj(n.stack) && typeof n.stack.plan === 'string' && typeof n.stack.node === 'string') node.stack = { plan: n.stack.plan.slice(0, 80), node: n.stack.node.slice(0, 80) };
    out.nodes.push(node);
  }
  for (const m of (Array.isArray(raw.markers) ? raw.markers : []).slice(0, 100)) {
    if (!isObj(m) || typeof m.panelId !== 'string') continue;
    const mk: PlumbMarker = { id: uniq(m.id, 'pm'), panelId: m.panelId, x: num(m.x, -COORD, COORD, 0), y: num(m.y, -COORD, COORD, 0) };
    if (typeof m.heightMm === 'number') mk.heightMm = num(m.heightMm, -5000, 20_000, 1000);
    out.markers.push(mk);
  }
  const end = (e: unknown, sv: PlumbService): PlumbEnd | null => {
    if (!isObj(e)) return null;
    if (typeof e.fixture === 'string') {
      const s = service(e.service) ?? sv;
      const f = out.fixtures.find((x) => x.id === e.fixture);
      return f && fixtureConnections(f).some((c) => c.service === s) ? { fixture: f.id, service: s } : null;
    }
    if (typeof e.node === 'string') return out.nodes.some((n) => n.id === e.node) ? { node: e.node } : null;
    if (typeof e.marker === 'string') return out.markers.some((m) => m.id === e.marker) ? { marker: e.marker } : null;
    return null;
  };
  for (const p of (Array.isArray(raw.pipes) ? raw.pipes : []).slice(0, 8000)) {
    const sv = isObj(p) ? service(p.service) : null;
    if (!isObj(p) || !sv) continue;
    const a = end(p.a, sv);
    const b = end(p.b, sv);
    if (!a || !b) continue;
    const spec = pipeSpec(sv, typeof p.material === 'string' ? p.material : undefined, typeof p.dn === 'number' ? p.dn : undefined);
    const pipe: PlumbPipe = { id: uniq(p.id, 'pp'), service: sv, ...spec, a, b };
    const bends = (Array.isArray(p.bends) ? p.bends : []).slice(0, 200).filter((v): v is Vec => isObj(v) && typeof v.x === 'number' && typeof v.y === 'number').map((v) => ({ x: num(v.x, -COORD, COORD, 0), y: num(v.y, -COORD, COORD, 0) }));
    if (p.routed === false) pipe.routed = false;
    if (p.auto === true && pipe.routed === false) pipe.auto = true;
    if (pipe.routed !== false && Array.isArray(p.route)) {
      const route = sanitizeSegs(p.route);
      if (route) pipe.route = route;
      else pipe.routed = false;
    }
    // the bends are the drawing of the pipe on the plan: a routed pipe has them too (they are its route seen from above)
    if (bends.length && pipe.routed !== false) pipe.bends = bends;
    if (typeof p.heightMm === 'number') pipe.heightMm = num(p.heightMm, -5000, 20_000, 0);
    if (typeof p.slopePct === 'number') pipe.slopePct = num(p.slopePct, 0, 20, 2);
    if (typeof p.ductH === 'number' && (pipe.material === 'duct-rect' || pipe.material === 'duct-flat')) pipe.ductH = num(p.ductH, 30, 600, 100);
    if (typeof p.label === 'string' && p.label) pipe.label = p.label.slice(0, 40);
    out.pipes.push(pipe);
  }
  // a junction joins two pipes or more: one that joins fewer is dropped
  pruneJunctions(out);
  return out.fixtures.length || out.nodes.length || out.pipes.length || out.markers.length ? out : undefined;
}

export function sanitizePlumbPanels(raw: unknown): PlumbPanel[] {
  const out: PlumbPanel[] = [];
  const seen = new Set<string>();
  for (const rp of (Array.isArray(raw) ? raw : []).slice(0, 100)) {
    if (!isObj(rp)) continue;
    const panel = createPlumbPanel(str(rp.name, 80) || `Plumbing panel ${out.length + 1}`, {
      id: typeof rp.id === 'string' && rp.id && !seen.has(rp.id) ? rp.id : plumbUid('wp'),
      code: str(rp.code, 12),
      floor: str(rp.floor, 60) || 'Ground floor',
      room: str(rp.room, 60),
      notes: str(rp.notes, 5000),
      size: isObj(rp.size) ? { w: num(rp.size.w, 100, 4000, DEFAULT_PANEL_SIZE.w), h: num(rp.size.h, 100, 4000, DEFAULT_PANEL_SIZE.h), d: num(rp.size.d, 40, 800, DEFAULT_PANEL_SIZE.d) } : { ...DEFAULT_PANEL_SIZE },
    });
    seen.add(panel.id);
    const ids = new Set<string>();
    for (const rd of (Array.isArray(rp.devices) ? rp.devices : []).slice(0, 1000)) {
      if (!isObj(rd) || typeof rd.kind !== 'string') continue;
      const def = plumbDef(rd.kind);
      if (!def) continue;
      let id = typeof rd.id === 'string' && rd.id && !ids.has(rd.id) ? rd.id : plumbUid('d');
      while (ids.has(id)) id = plumbUid('d');
      ids.add(id);
      const params: Record<string, ParamValue> = defaultDeviceParams(def);
      if (isObj(rd.params)) for (const [k, v] of Object.entries(rd.params)) if (k in params && (typeof v === 'string' || typeof v === 'number' || typeof v === 'boolean')) params[k] = v;
      const d: PlumbDevice = { id, kind: def.id, x: num(rd.x, -COORD, COORD, 0), y: num(rd.y, -COORD, COORD, 0), params, on: rd.on !== false, label: str(rd.label, 80) };
      if (rd.rot === 90 || rd.rot === 180 || rd.rot === 270) d.rot = rd.rot;
      if (typeof rd.note === 'string' && rd.note) d.note = rd.note.slice(0, 300);
      if (isObj(rd.link) && typeof rd.link.pipe === 'string') d.link = { pipe: rd.link.pipe };
      panel.devices.push(d);
    }
    for (const rq of (Array.isArray(rp.pipes) ? rp.pipes : []).slice(0, 4000)) {
      const sv = isObj(rq) ? service(rq.service) : null;
      if (!isObj(rq) || !sv || !isObj(rq.from) || !isObj(rq.to)) continue;
      const ok = (r: Record<string, unknown>) => {
        const d = panel.devices.find((x) => x.id === r.device);
        return !!d && devicePorts(d).some((p) => p.id === r.port);
      };
      if (!ok(rq.from) || !ok(rq.to)) continue;
      const spec = pipeSpec(sv, typeof rq.material === 'string' ? rq.material : undefined, typeof rq.dn === 'number' ? rq.dn : undefined);
      const pipe: PlumbPanelPipe = {
        id: typeof rq.id === 'string' && rq.id ? rq.id : plumbUid('wq'),
        service: sv,
        ...spec,
        from: { device: String(rq.from.device), port: String(rq.from.port) },
        to: { device: String(rq.to.device), port: String(rq.to.port) },
      };
      if (Array.isArray(rq.nodes)) pipe.nodes = rq.nodes.filter((v): v is Vec => isObj(v) && typeof v.x === 'number' && typeof v.y === 'number').map((v) => ({ x: num(v.x, -COORD, COORD, 0), y: num(v.y, -COORD, COORD, 0) }));
      if (typeof rq.label === 'string' && rq.label) pipe.label = rq.label.slice(0, 40);
      if (rq.rigid === true) pipe.rigid = true;
      panel.pipes.push(pipe);
    }
    out.push(panel);
  }
  return out;
}
