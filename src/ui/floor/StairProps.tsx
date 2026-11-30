import type { FloorStair } from '../../model/types';
import { planAbove, stairRise, stepsOf } from '../../model/stairs';
import type { FloorPlan, Project } from '../../model/types';
import { useStore } from '../../store/store';
import { Field, NumberField } from '../fields';
import { Icon } from '../Icon';

const edit = (planId: string, id: string, fn: (s: FloorStair) => void) =>
  useStore.getState().mutate((d: Project) => {
    const s = d.floorPlans.find((x) => x.id === planId)?.stairs?.find((q) => q.id === id);
    if (s) fn(s);
  });

/** One stair: straight or spiral, its size, its direction and its steps. */
export function StairProps({ plan, id }: { plan: FloorPlan; id: string }) {
  const project = useStore((s) => s.project);
  const s = (plan.stairs ?? []).find((q) => q.id === id);
  if (!s) return null;
  const above = planAbove(project.floorPlans, plan);
  const rise = stairRise(project.floorPlans, plan);
  const n = stepsOf(s, rise);
  const set = (fn: (q: FloorStair) => void) => edit(plan.id, id, fn);
  return (
    <div className="props">
      <h3>
        <Icon name="stairs" /> {s.kind === 'spiral' ? 'Spiral stair' : 'Straight stair'}
      </h3>
      <p className="meta">
        {above ? `Leads up to ${above.name}, ${(rise / 1000).toFixed(2)} m higher.` : `There is no floor above: add a floor plan and give it a higher floor level in 3D. The stair climbs ${(rise / 1000).toFixed(2)} m.`} {n} steps of {Math.round(rise / n)} mm.
      </p>
      <Field label="Kind" hint="a spiral stair has a round opening">
        <select value={s.kind} aria-label="Kind of stair" onChange={(e) => set((q) => void (q.kind = e.target.value === 'spiral' ? 'spiral' : 'straight'))}>
          <option value="straight">Straight (rectangular opening)</option>
          <option value="spiral">Spiral (round opening)</option>
        </select>
      </Field>
      {s.kind === 'straight' ? (
        <>
          <Field label="Width" hint="mm">
            <NumberField value={s.widthMm} min={400} max={5000} step={50} onCommit={(v) => set((q) => void (q.widthMm = v))} />
          </Field>
          <Field label="Length" hint="mm, of the whole flight">
            <NumberField value={s.lengthMm} min={600} max={12000} step={100} onCommit={(v) => set((q) => void (q.lengthMm = v))} />
          </Field>
          <Field label="Direction" hint="degrees: 0 climbs to the east, 90 to the south">
            <NumberField value={s.angle} min={-360} max={360} step={90} onCommit={(v) => set((q) => void (q.angle = v))} />
          </Field>
        </>
      ) : (
        <>
          <Field label="Radius" hint="mm, also the radius of the round opening">
            <NumberField value={s.radiusMm} min={500} max={3000} step={50} onCommit={(v) => set((q) => void (q.radiusMm = v))} />
          </Field>
          <Field label="Turns" hint="going up, seen from above">
            <select value={s.turn} aria-label="Direction of the turn" onChange={(e) => set((q) => void (q.turn = e.target.value === 'cw' ? 'cw' : 'ccw'))}>
              <option value="ccw">Counter-clockwise</option>
              <option value="cw">Clockwise</option>
            </select>
          </Field>
          <Field label="Starts at" hint="degrees">
            <NumberField value={s.angle} min={-360} max={360} step={15} onCommit={(v) => set((q) => void (q.angle = v))} />
          </Field>
        </>
      )}
      <Field label="Steps" hint="0 = as many as the height needs">
        <NumberField value={s.steps ?? 0} min={0} max={60} step={1} onCommit={(v) => set((q) => void (v >= 2 ? (q.steps = Math.round(v)) : delete q.steps))} />
      </Field>
    </div>
  );
}
