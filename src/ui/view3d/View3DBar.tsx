import type { ReactNode } from 'react';
import type { ViewPreset } from './Viewport3D';

const PRESETS: { id: ViewPreset; label: string }[] = [
  { id: 'front', label: 'Front' },
  { id: 'top', label: 'Top' },
  { id: 'iso', label: 'Isometric' },
];

/** Floating bar of the 3D view: camera presets and the toggles of the scene shown. */
export function View3DBar({ preset, onPreset, children }: { preset: ViewPreset; onPreset: (p: ViewPreset) => void; children?: ReactNode }) {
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
    </div>
  );
}
