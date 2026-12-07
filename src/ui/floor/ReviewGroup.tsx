import { CSV_FILE, saveFile } from '../../io/files';
import { partsCsv, partsList, reviewPlan, type StageNo } from '../../model/review';
import { useStore } from '../../store/store';
import type { FloorPlan } from '../../model/types';
import { Icon } from '../Icon';
import { useFloorUI } from './floorState';

const STAGE: Record<StageNo, string> = { 1: 'Floor plan', 2: 'HVAC', 3: 'Furniture', 4: 'Plumbing devices', 5: 'Plumbing panel', 6: 'Electrical devices', 7: 'Electrical panel', 8: 'Connections', 9: 'Routing' };

/** Stage 10: what is still open on this floor plan (click to find it) and the parts list as a CSV table. */
export function ReviewGroup({ plan }: { plan: FloorPlan }) {
  const project = useStore((s) => s.project);
  const ui = useFloorUI();
  const checks = reviewPlan(project, plan);
  const errors = checks.filter((c) => c.level === 'error').length;
  const exportCsv = async () => {
    const st = useStore.getState();
    const rows = partsList(st.project);
    const saved = await saveFile(`${st.project.name.trim().replace(/[\\/:*?"<>|]+/g, '-') || 'project'} - parts.csv`, partsCsv(rows), CSV_FILE);
    if (saved) st.notify(`Exported ${rows.length} rows to ${saved}`);
  };
  return (
    <div className="group" data-testid="review">
      <div className="group-head static">
        <Icon name="check" size={16} /> Review <span className="meta count">{checks.length || ''}</span>
      </div>
      {!checks.length ? (
        <p className="meta" style={{ margin: '2px 8px' }}>Nothing open on this floor plan.</p>
      ) : (
        <>
          <p className="meta" style={{ margin: '2px 8px' }}>
            {errors ? `${errors} problem${errors === 1 ? '' : 's'}, ` : ''}
            {checks.length - errors} to look at. Click one to find it.
          </p>
          {checks.map((c) => (
            <button key={c.id} className="entry check-row" data-level={c.level} disabled={!c.select} onClick={() => c.select && ui.select({ kind: c.select.kind, id: c.select.id })} title={`Stage ${c.stage}: ${STAGE[c.stage]}`}>
              <span className="entry-name">
                <span className="meta">{c.level === 'error' ? '!' : '-'} {STAGE[c.stage]}: </span>
                {c.text}
              </span>
            </button>
          ))}
        </>
      )}
      <div className="row gap-s" style={{ margin: '6px 8px', flexWrap: 'wrap' }}>
        <button className="small" onClick={() => void exportCsv()} title="Outlets, cables in metres as routed, pipes and fittings, furniture and heating zones as a table">
          Export parts list (CSV)
        </button>
      </div>
    </div>
  );
}
