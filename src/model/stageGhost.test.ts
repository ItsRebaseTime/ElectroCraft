import { describe, expect, it } from 'vitest';
import { isGhost, linkStage, suggestionStage, THING_STAGE } from './stageGhost';

describe('going back a stage', () => {
  it('ghosts what is made in a later stage, and nothing in free editing', () => {
    expect(isGhost({}, THING_STAGE.point)).toBe(false);
    expect(isGhost({ stage: 2 }, THING_STAGE.object)).toBe(false);
    expect(isGhost({ stage: 2 }, THING_STAGE.point)).toBe(true);
    expect(isGhost({ stage: 3 }, suggestionStage({ kind: 'power' }))).toBe(false);
    expect(isGhost({ stage: 3 }, suggestionStage({ kind: 'waste' }))).toBe(true);
    expect(isGhost({ stage: 4 }, suggestionStage({ kind: 'cold' }))).toBe(false);
    expect(isGhost({ stage: 1 }, THING_STAGE.object)).toBe(true);
    expect(isGhost({ stage: 7 }, 6)).toBe(false);
  });
  it('links belong to stage 5 and routes to stage 6', () => {
    expect(linkStage({ routed: false })).toBe(5);
    expect(linkStage({})).toBe(6);
    expect(isGhost({ stage: 5 }, linkStage({}))).toBe(true);
    expect(isGhost({ stage: 5 }, linkStage({ routed: false }))).toBe(false);
  });
});
