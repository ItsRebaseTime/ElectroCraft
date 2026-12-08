// The numbers of the stages of the workflow, in one place so that every part of the program (what is ghosted, what is shown, the review)
// uses the same ones.
export type Stage = 1 | 2 | 3 | 4 | 5 | 6 | 7 | 8 | 9 | 10 | 11 | 12;
/** The stage numbers by what is done in them. */
export const STAGE = { floor: 1, roof: 2, hvac: 3, furniture: 4, plumbing: 5, plumbingPanel: 6, electrical: 7, electricalPanel: 8, solar: 9, connections: 10, routing: 11, review: 12 } as const;
export const LAST_STAGE = 12;
export const STAGE_NUMBERS: readonly Stage[] = [1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12];
