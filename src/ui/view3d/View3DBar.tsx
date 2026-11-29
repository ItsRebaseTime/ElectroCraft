import type { ReactNode } from 'react';
import { Icon } from '../Icon';
import type { ViewPreset } from './Viewport3D';
import { useView3D } from './view3dState';

const PRESETS: { id: ViewPreset; label: string }[] = [
  { id: 'front', label: 'Front' },
  { id: 'top', label: 'Top' },
  { id: 'iso', label: 'Isometric' },
];

/** Floating bar of the 3D view: camera presets, the toggles of the scene shown, measuring and a picture of the view. */
export function View3DBar({ preset, onPreset, children }: { preset: ViewPreset; onPreset: (p: ViewPreset) => void; children?: ReactNode }) {
  const measure = useView3D((s) => s.measure);
  const measured = useView3D((s) => s.measured);
  const set = useView3D((s) => s.set);
  return (
    <div className="view3d-bar">
      <span className="seg small" role="group" aria-label="Camera">
        {PRESETS.map((p) => (
          <button key={p.id} className={preset === p.id ? 'on' : ''} aria-pressed={preset === p.id} onClick={() => onPreset(p.id)}>
            {p.label}
          </button>
        ))}
      </span>
      {children}
      <button className={`small ${measure ? 'on' : ''}`} aria-pressed={measure} title="Click two points to measure the distance between them" onClick={() => set({ measure: !measure, measured: null })}>
        <Icon name="ruler" size={16} /> Measure
      </button>
      {measure && <span className="meta">{measured === null ? 'click two points' : `${(measured / 1000).toFixed(3)} m`}</span>}
      <button className="small" title="Save the view as a picture (PNG)" onClick={() => window.dispatchEvent(new Event('ec-shot'))}>
        <Icon name="picture" size={16} /> Picture
      </button>
    </div>
  );
}
