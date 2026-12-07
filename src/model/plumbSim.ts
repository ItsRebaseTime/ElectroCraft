// Water in a plumbing panel: where it is, and how much flows through every pipe and device. The demand comes from the pipes of the
// floor plans that arrive at the panel (what the fixtures beyond them use); it travels the shortest way through the open valves to
// a supply (cold and hot water) or to a drain (waste). Meters read what passes them.
import { devicePassages, devicePorts, plumbDef } from './plumbDevices';
import { markerEnd, pipeDemand, velocity } from './plumbing';
import type { PlumbDevice, PlumbPanel, PlumbService, Project } from './types';

export interface PlumbIssue {
  text: string;
  device?: string;
  pipe?: string;
}

export interface PlumbFlow {
  /** Ports that have water from a supply (cold and hot). */
  wet: Set<string>;
  /** Litres per minute through each pipe and through each device. */
  pipeFlow: Record<string, number>;
  deviceFlow: Record<string, number>;
  /** Peak speed in m/s per pipe with flow. */
  pipeSpeed: Record<string, number>;
  issues: PlumbIssue[];
}

const key = (device: string, port: string) => `${device}:${port}`;

/** A pipe of a plan that carries the waste away from the panel (it is marked so, or it goes to a waste exit). */
export const leavesPanel = (d: PlumbDevice): boolean => !!d.link && d.params.out === true;
/** A pipe of a plan that brings water in: the hot pipe of a heater on the plan. */
export const bringsWater = (d: PlumbDevice): boolean => !!d.link && d.params.src === true;

/** The pipe of a floor plan that a device of the panel stands for, with its demand in L/min. */
function linkedDemand(project: Project, d: PlumbDevice): { service: PlumbService; lpm: number; name: string } | null {
  if (!d.link) return null;
  for (const plan of project.floorPlans) {
    const pl = plan.plumbing;
    const pipe = pl?.pipes.find((p) => p.id === d.link!.pipe);
    if (pl && pipe && markerEnd(pipe)) return { service: pipe.service, lpm: pipeDemand(pl, pipe), name: d.label || pipe.label || '' };
  }
  return null;
}

export function simulatePlumbing(project: Project, panel: PlumbPanel): PlumbFlow {
  const flow: PlumbFlow = { wet: new Set(), pipeFlow: {}, deviceFlow: {}, pipeSpeed: {}, issues: [] };
  const byId = new Map(panel.devices.map((d) => [d.id, d]));

  // the graph: ports joined by pipes and by the open passages inside devices
  interface Edge {
    to: string;
    pipe?: string;
    device?: string;
    service?: PlumbService;
  }
  const adj = new Map<string, Edge[]>();
  const link = (a: string, b: string, e: Omit<Edge, 'to'>) => {
    (adj.get(a) ?? adj.set(a, []).get(a)!).push({ to: b, ...e });
    (adj.get(b) ?? adj.set(b, []).get(b)!).push({ to: a, ...e });
  };
  for (const p of panel.pipes) link(key(p.from.device, p.from.port), key(p.to.device, p.to.port), { pipe: p.id, service: p.service });
  for (const d of panel.devices) for (const [a, b] of devicePassages(d)) link(key(d.id, a), key(d.id, b), { device: d.id });

  // water from the supplies
  const supplies = [...panel.devices.filter((d) => d.kind === 'inlet' && d.on).map((d) => key(d.id, 'out')), ...panel.devices.filter((d) => d.kind === 'heatsrc' && d.on).flatMap((d) => [key(d.id, 'flow'), key(d.id, 'return')]), ...panel.devices.filter(bringsWater).map((d) => key(d.id, 'p'))];
  // the waste leaves through an outlet device, or through a waste pipe of the plan that leaves the panel (to a waste exit or other pipes)
  const drains = [...panel.devices.filter((d) => d.kind === 'outlet').map((d) => key(d.id, 'in')), ...panel.devices.filter(leavesPanel).map((d) => key(d.id, 'p'))];
  const queue = [...supplies];
  for (const s of supplies) flow.wet.add(s);
  while (queue.length) {
    const at = queue.shift()!;
    for (const e of adj.get(at) ?? []) {
      if (e.service === 'waste' || flow.wet.has(e.to)) continue;
      flow.wet.add(e.to);
      queue.push(e.to);
    }
  }

  // the demand of the pipes of the plans, along the shortest way to a supply or a drain
  for (const d of panel.devices) {
    const need = linkedDemand(project, d);
    if (d.link && leavesPanel(d) && !panel.pipes.some((p) => p.from.device === d.id || p.to.device === d.id)) flow.issues.push({ device: d.id, text: `${deviceName(d)}: the waste pipe that leaves the panel is not connected to anything in it.` });
    if (!d.link || leavesPanel(d) || bringsWater(d)) continue;
    const start = key(d.id, 'p');
    if (!need) {
      flow.issues.push({ device: d.id, text: `${deviceName(d)}: its pipe is no longer on a floor plan.` });
      continue;
    }
    if (!panel.pipes.some((p) => (p.from.device === d.id) || (p.to.device === d.id))) {
      flow.issues.push({ device: d.id, text: `${deviceName(d)} (${need.service}) is not connected to anything in the panel.` });
      continue;
    }
    const targets = new Set(need.service === 'waste' ? drains : supplies);
    // a hot pipe is fed through the heater from the cold side; a cold pipe is not fed from hot pipes
    const allowed = (s?: PlumbService) => !s || s === need.service || (need.service === 'hot' && s === 'cold');
    const prev = new Map<string, { from: string; edge: Edge }>();
    const seen = new Set([start]);
    const q = [start];
    let found: string | null = null;
    while (q.length && !found) {
      const at = q.shift()!;
      for (const e of adj.get(at) ?? []) {
        if (seen.has(e.to) || !allowed(e.service)) continue;
        seen.add(e.to);
        prev.set(e.to, { from: at, edge: e });
        if (targets.has(e.to)) {
          found = e.to;
          break;
        }
        q.push(e.to);
      }
    }
    if (!found) {
      flow.issues.push({ device: d.id, text: need.service === 'waste' ? `${deviceName(d)}: the waste cannot get out of the panel (a valve or a gap in the way, or no waste pipe or outlet leaves the panel).` : `${deviceName(d)}: no ${need.service} water reaches it (closed valve, switched off heater or no supply).` });
      continue;
    }
    for (let at = found; at !== start; ) {
      const step = prev.get(at)!;
      if (step.edge.pipe) flow.pipeFlow[step.edge.pipe] = (flow.pipeFlow[step.edge.pipe] ?? 0) + need.lpm;
      if (step.edge.device) flow.deviceFlow[step.edge.device] = (flow.deviceFlow[step.edge.device] ?? 0) + need.lpm;
      at = step.from;
    }
  }

  for (const p of panel.pipes) {
    const lpm = flow.pipeFlow[p.id] ?? 0;
    if (!lpm || p.rigid) continue; // screwed together: the water goes through the thread, not a pipe
    const v = velocity(lpm, p.material, p.dn);
    flow.pipeSpeed[p.id] = v;
    if (p.service !== 'waste' && v > 2) flow.issues.push({ pipe: p.id, text: `A ${p.dn} mm pipe carries ${lpm.toFixed(0)} L/min at ${v.toFixed(1)} m/s: use a larger diameter (under 2 m/s).` });
  }
  // an unconnected port of a device that needs water
  for (const d of panel.devices) {
    if (d.link || d.kind === 'cap') continue;
    const def = plumbDef(d.kind);
    if (!def) continue;
    const loose = devicePorts(d).filter((p) => !panel.pipes.some((q) => (q.from.device === d.id && q.from.port === p.id) || (q.to.device === d.id && q.to.port === p.id)));
    if (loose.length && def.group !== 'Collectors' && d.kind !== 'gauge' && d.kind !== 'vessel' && d.kind !== 'softener') flow.issues.push({ device: d.id, text: `${deviceName(d)} has ${loose.length === 1 ? 'a port' : 'ports'} with no pipe (${loose.map((p) => p.label || p.id).join(', ')}).` });
  }
  void byId;
  return flow;
}

const deviceName = (d: PlumbDevice) => d.label || plumbDef(d.kind)?.name || d.kind;
