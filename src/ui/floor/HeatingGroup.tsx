import { INSULATION, insulationOf, roomHeat, type Insulation } from '../../model/heating';
import { useStore } from '../../store/store';
import type { FloorPlan } from '../../model/types';
import { Icon } from '../Icon';

/** Stage HVAC: how well the building is insulated, and for each room the heat it needs against what the radiators and floor heating give. */
export function HeatingGroup({ plan }: { plan: FloorPlan }) {
  const project = useStore((s) => s.project);
  const rooms = roomHeat(project, plan).filter((r) => r.habitable);
  return (
    <div className="group" data-testid="heating">
      <div className="group-head static">
        <Icon name="zone" size={16} /> Heating of the rooms
      </div>
      <label className="field" style={{ margin: '2px 8px' }}>
        <span>Insulation</span>
        <select
          value={insulationOf(project)}
          onChange={(e) =>
            useStore.getState().mutate((d) => {
              d.settings.insulation = e.target.value as Insulation;
            })
          }
        >
          {(Object.keys(INSULATION) as Insulation[]).map((k) => (
            <option key={k} value={k}>
              {INSULATION[k].label} ({INSULATION[k].wPerM2} W/m²)
            </option>
          ))}
        </select>
      </label>
      {rooms.length ? (
        <table className="meta" style={{ margin: '2px 8px', fontSize: 12, width: 'calc(100% - 16px)' }}>
          <tbody>
            <tr>
              <th align="left">Room</th>
              <th align="right">Needs</th>
              <th align="right">Gives</th>
            </tr>
            {rooms.map((r) => (
              <tr key={r.name} style={{ color: r.givenW < r.loadW * 0.8 ? '#b91c1c' : undefined }}>
                <td>{r.name}</td>
                <td align="right">{r.loadW} W</td>
                <td align="right">{r.givenW} W</td>
              </tr>
            ))}
          </tbody>
        </table>
      ) : (
        <p className="meta" style={{ margin: '2px 8px' }}>Draw the walls of the rooms first.</p>
      )}
    </div>
  );
}
