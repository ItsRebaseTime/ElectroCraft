import { describe, expect, it } from 'vitest';
import { isGhost, linkStage, suggestionStage, THING_STAGE } from './stageGhost';

describe('going back a stage', () => {
  it('ghosts what is made in a later stage, and nothing in free editing', () => {
    expect(isGhost({}, THING_STAGE.point)).toBe(false);
    expect(isGhost({ stage: 2 }, THING_STAGE.object)).toBe(false);
    expect(isGhost({ stage: 3 }, THING_STAGE.point)).toBe(true);
    // plumbing devices come before the electrical ones
    expect(isGhost({ stage: 4 }, suggestionStage({ kind: 'waste' }))).toBe(false);
    expect(isGhost({ stage: 4 }, suggestionStage({ kind: 'power' }))).toBe(true);
    expect(isGhost({ stage: 6 }, suggestionStage({ kind: 'cold' }))).toBe(false);
    expect(isGhost({ stage: 1 }, THING_STAGE.object)).toBe(true);
    expect(isGhost({ stage: 10 }, 9)).toBe(false);
  });
  it('links belong to stage 8 and routes to stage 9', () => {
    expect(linkStage({ routed: false })).toBe(8);
    expect(linkStage({})).toBe(9);
    expect(isGhost({ stage: 8 }, linkStage({}))).toBe(true);
    expect(isGhost({ stage: 8 }, linkStage({ routed: false }))).toBe(false);
  });
});
