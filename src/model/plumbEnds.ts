// The ends of the pipes where they come out of the wall to meet a device: a pipe is mounted inside the wall and a fitting stands out of it for
// the valve, the mixer or the trap. A hot and a cold end of one mixer are 150 mm apart, hot on the left and cold on the right as you face the wall
// (the EU habit, G 1/2" each); a washing machine takes one G 3/4" valve end, a sink trap a socket of 50 mm, a WC a socket of 110 mm.
import { HEAT_SOURCES, applianceOf, fixtureConnections, fixtureDn, fixtureHeight, serviceInfo } from './plumbing';
import type { PlumbFixture, PlumbService } from './types';

export interface PipeEnd {
  service: PlumbService;
  /** Hot, Cold, Flow, Return, Waste, Air. */
  label: string;
  /** Where it is along the wall, mm from the middle of the device, to the right as you face the wall (hot -75, cold +75). */
  dxMm: number;
  /** Height of the fitting above the floor, mm. */
  heightMm: number;
  /** What stands out of the wall: the fitting. */
  fitting: string;
  /** The thread (G 1/2" and so on), when it has one. */
  thread?: string;
  /** The nominal diameter, mm: the pipe it takes (the outer diameter of a waste socket). */
  dn: number;
  /** Which way the water or air goes at this end, seen from the device: into it (a supply) or out of it (a drain, a return). */
  flow: 'in' | 'out';
  /** One line for a drawing: "Hot, wall elbow G 1/2" F, Ø16". */
  text: string;
}

/** The devices with one supply and one drain that stand at one wall, and how far apart the two ends are, mm. */
const SUPPLY_AND_DRAIN = ['wc', 'urinal', 'washer', 'dishwasher'];
const SUPPLY_DRAIN_SPREAD_MM = 200;

/** Distance between the hot and the cold end of a mixer, mm (EU). */
export const MIXER_CENTRES_MM = 150;

/** The thread that goes with a pipe: 16 mm and under G 1/2", 20 mm G 3/4", up to 26 mm G 1", then G 1 1/4" and over. */
export function threadForDn(dn: number): string {
  return dn <= 18 ? 'G 1/2"' : dn <= 22 ? 'G 3/4"' : dn <= 28 ? 'G 1"' : dn <= 36 ? 'G 1 1/4"' : 'G 1 1/2"';
}

const SERVICE_LABEL: Partial<Record<PlumbService, string>> = { cold: 'Cold', hot: 'Hot', waste: 'Waste', heat: 'Heating' };

/** Which way the medium flows at a connection of a device, from the device's point of view: supplies go in, drains and returns come out. */
export function endFlow(f: Pick<PlumbFixture, 'appliance' | 'source'>, service: PlumbService): 'in' | 'out' {
  const need = f.source?.need ?? '';
  const app = f.appliance ?? '';
  if (service === 'waste') return 'out';
  // a water heater takes cold water in and gives hot water out; every other fixture takes both in
  if (service === 'hot' && app === 'water-heater') return 'out';
  if (service === 'cold' || service === 'hot') return 'in';
  if (service === 'heat') {
    const ret = /return/.test(need);
    // a furnace, heat pump or district unit gives its heat to the pipes: its flow goes out and its return comes in
    return HEAT_SOURCES.includes(app) ? (ret ? 'in' : 'out') : ret ? 'out' : 'in';
  }
  // ducts
  if (app === 'hvac-unit') return service === 'air-fresh' || service === 'air-extract' ? 'in' : 'out';
  if (app === 'duct-fan') return /-out$/.test(need) ? 'out' : 'in';
  if (service === 'air-supply') return 'in';
  if (service === 'air-extract') return 'out';
  // the hoods: fresh air comes in through the intake hood and goes out into the duct; the exhaust hood takes the duct's air out of the house
  return service === 'air-fresh' ? 'out' : 'in';
}

/** What the fixture is: the ends of the pipes that reach the device, with their fitting and place. */
export function fixtureEnds(f: PlumbFixture): PipeEnd[] {
  const app = applianceOf(f);
  const services = fixtureConnections(f);
  const mixer = f.kind === 'faucet' && services.length === 2;
  const out: PipeEnd[] = [];
  for (const c of services) {
    const dn = f.kind === 'siphon' || c.service === 'waste' ? (typeof f.dn === 'number' ? f.dn : app.wasteDn) : fixtureDn(f);
    const height = fixtureHeight(f);
    let label = SERVICE_LABEL[c.service] ?? serviceInfo(c.service).label;
    let fitting: string;
    let thread: string | undefined;
    let dx = 0;
    if (c.service === 'waste') {
      fitting = dn >= 90 ? 'Waste socket (push-fit), for the WC outlet' : 'Waste socket (push-fit)';
      if (app.id === 'dishwasher' || app.id === 'washer') fitting = 'Waste spigot for the hose connector';
      if (SUPPLY_AND_DRAIN.includes(app.id)) dx = SUPPLY_DRAIN_SPREAD_MM / 2;
    } else if (serviceInfo(c.service).id.startsWith('air')) {
      fitting = 'Duct spigot';
      label = serviceInfo(c.service).label;
    } else {
      thread = app.id === 'washer' || app.id === 'dishwasher' ? 'G 3/4"' : app.id === 'water-heater' || app.id === 'tap' ? 'G 3/4"' : app.id === 'furnace' || app.id === 'heat-pump' || app.id === 'heat-interface' ? 'G 1"' : threadForDn(dn);
      fitting = app.id === 'water-heater' || app.id === 'furnace' || app.id === 'heat-pump' || app.id === 'heat-interface' ? 'Male nipple' : app.id === 'radiator' ? 'Wall elbow for the radiator valve (female)' : app.id === 'shower' || app.id === 'bath' ? 'Wall elbow for the mixer eccentrics (female)' : 'Wall elbow (female)';
      if (c.service === 'heat') {
        const ret = !!f.source?.need && /return/.test(f.source.need);
        label = ret ? 'Return' : 'Flow';
        // the flow and the return of a heat source are two ends of one machine: flow on the left, return on the right, 150 mm apart
        if (HEAT_SOURCES.includes(app.id)) dx = ret ? MIXER_CENTRES_MM / 2 : -MIXER_CENTRES_MM / 2;
      }
      if (mixer) dx = c.service === 'hot' ? -MIXER_CENTRES_MM / 2 : MIXER_CENTRES_MM / 2;
      // a WC, a washing machine or a dishwasher has its supply and its drain side by side, 200 mm apart: the supply on the left
      else if (SUPPLY_AND_DRAIN.includes(app.id)) dx = -SUPPLY_DRAIN_SPREAD_MM / 2;
    }
    const gender = fitting.startsWith('Male') ? 'M' : fitting.includes('female') || fitting.includes('(female)') || fitting.startsWith('Wall elbow') ? 'F' : '';
    out.push({ service: c.service, label, flow: endFlow(f, c.service), dxMm: dx, heightMm: height, fitting, ...(thread ? { thread } : {}), dn, text: [label, thread ? `${thread}${gender ? ' ' + gender : ''}` : fitting.toLowerCase(), `Ø${dn}`].join(', ') });
  }
  return out;
}

/** The end of a fixture for a service (or null). */
export const fixtureEnd = (f: PlumbFixture, service: PlumbService): PipeEnd | null => fixtureEnds(f).find((e) => e.service === service) ?? null;
