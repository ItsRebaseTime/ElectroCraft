import { attention, checklist, STAGES, stageInfo, type Stage } from '../../model/workflow';
import { useStore } from '../../store/store';
import { ask } from '../dialogs';
import { Icon } from '../Icon';
import { useFloorUI } from '../floor/floorState';

/** Go to a stage (or leave the guide with null). The stage is saved in the project; going back never removes later work. */
export function goToStage(stage: Stage | null) {
  const st = useStore.getState();
  st.mutate((d) => {
    if (stage) d.stage = stage;
    else delete d.stage;
  }, false);
  if (stage) useFloorUI.getState().setView('floor');
  // what was selected may belong to a later stage now
  useFloorUI.getState().select({ kind: null, id: null });
}

/** The seven stages across the top, with what the current one asks for, and Back / Continue. */
export function StageBar() {
  const project = useStore((s) => s.project);
  const stage = project.stage;
  const info = stage ? stageInfo(stage) : null;
  const items = stage ? checklist(project, stage) : [];
  const stale = stage ? attention(project, stage) : [];
  const next = async () => {
    if (!stage || stage >= 7) return;
    const open = items.filter((i) => !i.done);
    if (open.length && !(await ask(`Not done yet: ${open.map((i) => i.text.toLowerCase()).join('; ')}. Continue anyway? You can come back at any time.`, 'Continue'))) return;
    goToStage((stage + 1) as Stage);
  };
  return (
    <nav className="stagebar" aria-label="Stages">
      <ol>
        {STAGES.map((s) => {
          const done = checklist(project, s.no).every((i) => i.done);
          return (
            <li key={s.no}>
              <button className={`stage ${stage === s.no ? 'on' : ''} ${done ? 'done' : ''}`} aria-current={stage === s.no ? 'step' : undefined} title={s.hint} onClick={() => goToStage(s.no)}>
                <span className="stage-no">{done && stage !== s.no ? <Icon name="check" size={12} /> : s.no}</span> {s.name}
              </button>
            </li>
          );
        })}
      </ol>
      {stage && info ? (
        <div className="stage-guide">
          <span className="stage-hint">{info.hint}</span>
          <span className="stage-items">
            {items.map((i) => (
              <span key={i.text} className={`stage-item ${i.done ? 'done' : ''}`}>
                {i.done ? '✓' : '○'} {i.text}
              </span>
            ))}
          </span>
          {stale.length > 0 && (
            <button className="small stage-attn" title={stale.slice(0, 5).map((c) => c.text).join('\n')} onClick={() => goToStage(stale[0].stage as Stage)}>
              {stale.length} open from earlier stages
            </button>
          )}
          <span className="spacer" />
          <button className="small" disabled={stage <= 1} onClick={() => goToStage((stage - 1) as Stage)}>Back</button>
          <button className="small primary" disabled={stage >= 7} onClick={() => void next()}>Continue</button>
          <button className="small" title="Show every tool again and hide this guide" onClick={() => goToStage(null)}>Free editing</button>
        </div>
      ) : (
        <div className="stage-guide">
          <span className="stage-hint">Free editing: every tool is shown. Pick a stage for a guided order.</span>
        </div>
      )}
    </nav>
  );
}
