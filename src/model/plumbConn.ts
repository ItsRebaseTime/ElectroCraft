// How plumbing parts join: pipe threads (ISO 228 "G"), press ends for pipe (PEX, copper, stainless) and sockets for drains.
// Two parts screw together when their threads are the same size and one is male, one female. A pipe goes only on a press end of its size.
// Sizes are real: the thread and hex sizes of brass fittings, the lengths brass nipples are sold in.
import { pipeMaterial } from './plumbing';

export interface ThreadSpec {
  id: string;
  label: string;
  /** Major diameter of the thread, mm. */
  od: number;
  /** Across the flats of a hex body, mm. */
  hex: number;
  /** Length of thread that screws in, mm. */
  engage: number;
  /** Length of a ball valve (female both ends), mm. */
  valve: number;
}

export const THREADS: ThreadSpec[] = [
  { id: 'G 3/8"', label: 'G 3/8"', od: 16.66, hex: 21, engage: 10, valve: 48 },
  { id: 'G 1/2"', label: 'G 1/2"', od: 20.96, hex: 26, engage: 13, valve: 58 },
  { id: 'G 3/4"', label: 'G 3/4"', od: 26.44, hex: 32, engage: 14.5, valve: 66 },
  { id: 'G 1"', label: 'G 1"', od: 33.25, hex: 40, engage: 16.8, valve: 78 },
  { id: 'G 1 1/4"', label: 'G 1 1/4"', od: 41.91, hex: 50, engage: 19.1, valve: 92 },
  { id: 'G 1 1/2"', label: 'G 1 1/2"', od: 47.8, hex: 56, engage: 19.1, valve: 104 },
  { id: 'G 2"', label: 'G 2"', od: 59.61, hex: 70, engage: 23.4, valve: 120 },
];
export const THREAD_IDS = THREADS.map((t) => t.id);
export const thread = (id: string): ThreadSpec => THREADS.find((t) => t.id === id) ?? THREADS[2];

/** The lengths brass nipples are sold in (overall, mm); a "close" nipple is two threads back to back. */
export const NIPPLE_LENGTHS = [30, 40, 50, 60, 80, 100, 120, 150, 200, 300];

export type Gender = 'm' | 'f';
export type PressFamily = 'pex' | 'copper' | 'stainless';

export type Conn =
  | { t: 'thread'; size: string; g: Gender }
  | { t: 'press'; fam: PressFamily; dn: number }
  | { t: 'socket'; dn: number }
  | { t: 'any' };

/** Pipe sizes a press fitting of a family comes in (outer diameter, mm). */
export const PRESS_SIZES: Record<PressFamily, number[]> = {
  pex: [16, 20, 25, 26, 32],
  copper: [15, 18, 22, 28, 35, 42, 54],
  stainless: [15, 18, 22, 28, 35, 42, 54],
};
export const PRESS_LABEL: Record<PressFamily, string> = { pex: 'PEX / multilayer', copper: 'Copper', stainless: 'Stainless steel' };

/** The press family of a pipe material, or null when no press fitting exists for it. */
export function pressFamily(material: string): PressFamily | null {
  if (material === 'pex' || material === 'pex-al' || material === 'pert') return 'pex';
  if (material === 'copper') return 'copper';
  if (material === 'stainless') return 'stainless';
  return null;
}

/** The pipe material a press end of a family takes by default. */
export const FAMILY_MATERIAL: Record<PressFamily, string> = { pex: 'pex-al', copper: 'copper', stainless: 'stainless' };

/** Standard drain sizes: the outer diameter of the pipe that goes into the socket, mm. */
export const DRAIN_SIZES = [32, 40, 50, 75, 90, 110, 125, 160, 200, 250, 315];

export const connLabel = (c: Conn): string =>
  c.t === 'thread' ? `${c.size} ${c.g === 'm' ? 'male' : 'female'}` : c.t === 'press' ? `press ${PRESS_LABEL[c.fam]} Ø${c.dn}` : c.t === 'socket' ? `drain socket Ø${c.dn}` : 'any pipe';

/** Do two ends screw together: the same thread size, one male and one female. */
export function mates(a: Conn, b: Conn): boolean {
  return a.t === 'thread' && b.t === 'thread' && a.size === b.size && a.g !== b.g;
}

/** Can a pipe be put on this end. Returns why not. */
export function pipeFits(c: Conn, pipe: { material: string; dn: number }): string | null {
  if (c.t === 'any') return null;
  if (c.t === 'thread') return `The thread ${connLabel(c)} takes no pipe: put a brass to press adapter on it first.`;
  if (c.t === 'socket') return pipe.dn === c.dn && pipeMaterial(pipe.material).services.includes('waste') ? null : `A drain pipe of Ø${c.dn} mm goes in this socket.`;
  const fam = pressFamily(pipe.material);
  if (fam !== c.fam) return `This press end takes ${PRESS_LABEL[c.fam]} pipe.`;
  return pipe.dn === c.dn ? null : `This press end takes pipe of Ø${c.dn} mm.`;
}

/** The pipe a press or socket end takes, when it says (else null). */
export function pipeOf(c: Conn): { material: string; dn: number } | null {
  if (c.t === 'press') return { material: FAMILY_MATERIAL[c.fam], dn: c.dn };
  if (c.t === 'socket') return { material: 'pvc-waste', dn: c.dn };
  return null;
}
