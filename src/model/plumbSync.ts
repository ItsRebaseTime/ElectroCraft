// Keeps the plumbing panels in step with the floor plans, and the electrical panels in step with the powered plumbing devices:
//  - every pipe of a plan that ends at a plumbing panel is a "pipe from the plan" device in that panel, to connect to its devices;
//  - every powered device (electric valve, pump, descaler, heater ...) is a load in an electrical panel (the one it names, or the first).
import { createItem } from './project';
import { createDevice, deviceVolts, deviceWatts, isPowered, plumbDef } from './plumbDevices';
import { applianceOf, markerEnd, serviceInfo } from './plumbing';
import { syncZonePorts } from './zones';
import { placeFloorItems } from './floorSync';
import type { PlumbDevice, PlumbPanel, Project } from './types';

export const POWER_PREFIX = 'plumb:';
const COL_X = 20;
const ROW_H = 44;

/** What a pipe of a plan is called in the panel: its service and what it leads to. */
function pipeEndLabel(project: Project, pipeId: string): { text: string; service: string; out: boolean; src: boolean } | null {
  for (const plan of project.floorPlans) {
    const pl = plan.plumbing;
    const pipe = pl?.pipes.find((p) => p.id === pipeId);
    if (!pl || !pipe) continue;
    const me = markerEnd(pipe);
    if (!me) return null;
    const far = me.far;
    let to = '';
    let out = false;
    let src = false;
    if ('fixture' in far) {
      const f = pl.fixtures.find((x) => x.id === far.fixture);
      // the hot pipe of a heater on the plan brings water in: it is a supply of the panel
      src = !!f && f.appliance === 'water-heater' && pipe.service === 'hot';
      to = f ? `${f.label} ${applianceOf(f).label.toLowerCase()}` : '';
    } else if ('node' in far) {
      const n = pl.nodes.find((x) => x.id === far.node);
      const below = pl.pipes.filter((p) => p.id !== pipe.id && ('node' in p.a && p.a.node === far.node ? true : 'node' in p.b && p.b.node === far.node)).length;
      to = n ? `${n.label || (n.kind === 'junction' ? 'branch' : n.kind === 'exit' ? 'waste exit' : n.kind)} (${below} more)` : '';
      out = pipe.service === 'waste' && n?.kind === 'exit';
      if (out) to = n!.label || 'waste exit';
    }
    return { text: `${serviceInfo(pipe.service).label}: ${plan.name}${to ? ` to ${to}` : ''}`, service: pipe.service, out, src };
  }
  return null;
}

/** Pipes of the plans that end at a marker of this panel (pipe ids). */
export function pipesToPanel(project: Project, panelId: string): string[] {
  const out: string[] = [];
  for (const plan of project.floorPlans) {
    const pl = plan.plumbing;
    if (!pl) continue;
    for (const p of pl.pipes) {
      const me = markerEnd(p);
      if (me && pl.markers.find((m) => m.id === me.marker)?.panelId === panelId) out.push(p.id);
    }
  }
  return out;
}

function nextFreeSpot(panel: PlumbPanel): { x: number; y: number } {
  let y = 20;
  const taken = new Set(panel.devices.filter((d) => d.link).map((d) => d.y));
  while (taken.has(y)) y += ROW_H;
  return { x: COL_X, y };
}

/** Returns true when something changed. */
export function syncPlumbingLinks(project: Project): boolean {
  let changed = false;
  if (!project.plumbingPanels) project.plumbingPanels = [];
  const panelIds = new Set(project.plumbingPanels.map((p) => p.id));
  // markers of panels that no longer exist
  for (const plan of project.floorPlans) if (syncZonePorts(plan)) changed = true;
  for (const plan of project.floorPlans) {
    const pl = plan.plumbing;
    if (!pl) continue;
    const gone = pl.markers.filter((m) => !panelIds.has(m.panelId)).map((m) => m.id);
    if (gone.length) {
      pl.markers = pl.markers.filter((m) => !gone.includes(m.id));
      pl.pipes = pl.pipes.filter((p) => !(('marker' in p.a && gone.includes(p.a.marker)) || ('marker' in p.b && gone.includes(p.b.marker))));
      changed = true;
    }
  }
  for (const panel of project.plumbingPanels) {
    const want = new Set(pipesToPanel(project, panel.id));
    const removed = panel.devices.filter((d) => d.link && !want.has(d.link.pipe)).map((d) => d.id);
    if (removed.length) {
      panel.devices = panel.devices.filter((d) => !removed.includes(d.id));
      panel.pipes = panel.pipes.filter((p) => !removed.includes(p.from.device) && !removed.includes(p.to.device));
      changed = true;
    }
    const have = new Map(panel.devices.filter((d) => d.link).map((d) => [d.link!.pipe, d]));
    for (const id of want) {
      const info = pipeEndLabel(project, id);
      if (!info) continue;
      const d = have.get(id);
      if (!d) {
        const at = nextFreeSpot(panel);
        panel.devices.push(createDevice('pipe-end', at.x, at.y, { label: info.text, link: { pipe: id }, params: { out: info.out, src: info.src } }));
        changed = true;
      } else if (d.label !== info.text) {
        d.label = info.text;
        changed = true;
      }
    }
  }
  if (syncPowerLoads(project)) changed = true;
  return changed;
}

/** The electrical panel a powered device is fed from. */
function powerPanelOf(project: Project, d: PlumbDevice) {
  const wanted = typeof d.params.powerPanel === 'string' ? d.params.powerPanel : '';
  return project.panels.find((p) => p.id === wanted) ?? project.panels[0];
}

function syncPowerLoads(project: Project): boolean {
  let changed = false;
  const wanted = new Map<string, { device: PlumbDevice; plumb: PlumbPanel }>();
  for (const plumb of project.plumbingPanels ?? []) for (const d of plumb.devices) if (isPowered(d)) wanted.set(d.id, { device: d, plumb });
  const created = new Set<string>();
  for (const panel of project.panels) {
    const gone = panel.items.filter((i) => i.link?.circuit.startsWith(POWER_PREFIX) && (!wanted.has(i.link.circuit.slice(POWER_PREFIX.length)) || powerPanelOf(project, wanted.get(i.link.circuit.slice(POWER_PREFIX.length))!.device)?.id !== panel.id));
    if (gone.length) {
      const ids = new Set(gone.map((i) => i.id));
      panel.items = panel.items.filter((i) => !ids.has(i.id));
      panel.wires = panel.wires.filter((w) => !ids.has(w.from.item) && !ids.has(w.to.item));
      changed = true;
    }
  }
  for (const { device, plumb } of wanted.values()) {
    const panel = powerPanelOf(project, device);
    if (!panel) continue;
    const key = POWER_PREFIX + device.id;
    const volts = deviceVolts(device);
    const watts = Math.round(deviceWatts(device));
    const name = `${device.label || plumbDef(device.kind)?.name || device.kind} (${plumb.name})`;
    const note = `Plumbing: ${plumbDef(device.kind)?.name ?? device.kind}, ${volts} V`;
    // only mains voltage loads are made; low voltage devices (24 V valves) are fed from a power supply the user adds
    const kind = device.kind === 'heater' ? 'heater' : device.kind.startsWith('pump') || device.kind === 'lift-pump' ? 'motor' : 'generic';
    let item = panel.items.find((i) => i.link?.circuit === key);
    if (!item) {
      item = createItem('load', { description: name, note, link: { circuit: key } });
      item.params = { ...item.params, kind, phases: 1, P: watts };
      panel.items.push(item);
      created.add(panel.id);
      changed = true;
      continue;
    }
    const next = { ...item.params, kind, P: watts };
    if (JSON.stringify(next) !== JSON.stringify(item.params) || item.description !== name || item.note !== note) {
      item.params = next;
      item.description = name;
      item.note = note;
      changed = true;
    }
  }
  for (const panel of project.panels) if (created.has(panel.id)) placeFloorItems(project, panel);
  return changed;
}
