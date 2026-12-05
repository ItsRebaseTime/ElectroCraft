import { describe, expect, it } from 'vitest';
import { isGhost, linkStage, THING_STAGE } from './stageGhost';

describe('going back a stage', () => {
  it('ghosts what is made in a later stage, and nothing in free editing', () => {
    expect(isGhost({}, THING_STAGE.point)).toBe(false);
    expect(isGhost({ stage: 2 }, THING_STAGE.object)).toBe(false);
    expect(isGhost({ stage: 2 }, THING_STAGE.point)).toBe(true);
    expect(isGhost({ stage: 1 }, THING_STAGE.object)).toBe(true);
    expect(isGhost({ stage: 6 }, 5)).toBe(false);
  });
  it('links belong to stage 4 and routes to stage 5', () => {
    expect(linkStage({ routed: false })).toBe(4);
    expect(linkStage({})).toBe(5);
    expect(isGhost({ stage: 4 }, linkStage({}))).toBe(true);
    expect(isGhost({ stage: 4 }, linkStage({ routed: false }))).toBe(false);
  });
});
