import { describe, expect, it } from 'vitest';
import { isGhost, linkStage, suggestionStage, THING_STAGE } from './stageGhost';
import { STAGE } from './stageNo';

describe('going back a stage', () => {
  it('ghosts what is made in a later stage, and nothing in free editing', () => {
    expect(isGhost({}, THING_STAGE.point)).toBe(false);
    expect(isGhost({ stage: STAGE.hvac }, THING_STAGE.object)).toBe(false);
    expect(isGhost({ stage: STAGE.furniture }, THING_STAGE.point)).toBe(true);
    // plumbing devices come before the electrical ones
    expect(isGhost({ stage: STAGE.plumbing }, suggestionStage({ kind: 'waste' }))).toBe(false);
    expect(isGhost({ stage: STAGE.plumbing }, suggestionStage({ kind: 'power' }))).toBe(true);
    expect(isGhost({ stage: STAGE.electrical }, suggestionStage({ kind: 'cold' }))).toBe(false);
    expect(isGhost({ stage: STAGE.roof }, THING_STAGE.object)).toBe(true);
    expect(isGhost({ stage: STAGE.review }, STAGE.routing)).toBe(false);
  });
  it('links belong to the connections stage and routes to the routing stage', () => {
    expect(linkStage({ routed: false })).toBe(STAGE.connections);
    expect(linkStage({})).toBe(STAGE.routing);
    expect(isGhost({ stage: STAGE.connections }, linkStage({}))).toBe(true);
    expect(isGhost({ stage: STAGE.connections }, linkStage({ routed: false }))).toBe(false);
  });
});
