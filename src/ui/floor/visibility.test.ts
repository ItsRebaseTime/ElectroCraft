import { describe, expect, it } from 'vitest';
import { parseProject, serializeProject } from '../../model/project';
import { useStore } from '../../store/store';
import { STAGE } from '../../model/stageNo';
import { defaultVis, objVisibility, useFloorUI } from './floorState';

describe('visibility per stage', () => {
  it('fades what other stages made, never the cables, and shows everything in free editing', () => {
    expect(defaultVis('walls', STAGE.floor)).toBe('show'); // made in this stage
    expect(defaultVis('walls', STAGE.plumbing)).toBe('fade'); // an earlier stage
    expect(defaultVis('objects', STAGE.furniture)).toBe('show');
    expect(defaultVis('objects', STAGE.plumbingPanel)).toBe('fade');
    expect(defaultVis('suggestions', STAGE.plumbing)).toBe('show');
    expect(defaultVis('suggestions', STAGE.electrical)).toBe('show');
    expect(defaultVis('suggestions', STAGE.connections)).toBe('fade');
    expect(defaultVis('kind:socket', STAGE.electrical)).toBe('show');
    expect(defaultVis('kind:socket', STAGE.plumbing)).toBe('fade');
    expect(defaultVis('medium:power', STAGE.furniture)).toBe('show');
    expect(defaultVis('obj:c1', STAGE.furniture)).toBe('show');
    expect(defaultVis('walls', 0)).toBe('show');
  });

  it('is remembered for each stage in the project file', () => {
    const st = useStore.getState();
    st.mutate((d) => {
      d.stage = STAGE.plumbing;
      delete d.visibility;
    }, false);
    useFloorUI.getState().loadVisibility(useStore.getState().project);
    expect(objVisibility(useFloorUI.getState(), 'p', 'walls')).toBe('fade');
    useFloorUI.getState().setObjVis('p', 'walls', 'show');
    useFloorUI.getState().setObjVis('p', 'objects', 'hide');
    expect(useStore.getState().project.visibility?.[String(STAGE.plumbing)]?.obj).toEqual({ 'p/walls': 'show', 'p/objects': 'hide' });
    // back to the default removes the entry
    useFloorUI.getState().setObjVis('p', 'objects', 'fade');
    expect(useStore.getState().project.visibility?.[String(STAGE.plumbing)]?.obj).toEqual({ 'p/walls': 'show' });
    // another stage has its own settings
    st.mutate((d) => void (d.stage = STAGE.electrical), false);
    useFloorUI.getState().loadVisibility(useStore.getState().project);
    expect(objVisibility(useFloorUI.getState(), 'p', 'walls')).toBe('fade');
    // the file keeps them
    const back = parseProject(serializeProject(useStore.getState().project)).project;
    expect(back.visibility?.[String(STAGE.plumbing)]?.obj?.['p/walls']).toBe('show');
    st.mutate((d) => void (d.stage = STAGE.plumbing), false);
    useFloorUI.getState().loadVisibility({ ...back, stage: STAGE.plumbing });
    expect(objVisibility(useFloorUI.getState(), 'p', 'walls')).toBe('show');
  });
});
