import { useEffect, useRef, useState } from 'react';
import { newProject, openProject, saveProject } from '../io/projectIO';
import { ExamplesList } from './ExamplesList';
import { emptyRuntime } from '../model/sim';
import { useStore, type Tool } from '../store/store';
import { Icon } from './Icon';
import { useLayoutMode } from './layout';
import { ModulesMenuItems } from './modules/ModulesMenu';
import { ViewOptionsList } from './ViewOptions';
import { FloorTools } from './floor/FloorPalette';
import { PlumbTools } from './plumbing/PlumbPalette';
import { useFloorUI } from './floor/floorState';
import { showsExport, showsModules } from '../model/workflow';
import { useView3D } from './view3d/view3dState';
import { useSolarUI } from './solar/solarState';

function Menu({ icon, label, children }: { icon: string; label: string; children: React.ReactNode }) {
  const [open, setOpen] = useState(false);
  const [pos, setPos] = useState({ top: 0, right: 0 });
  const ref = useRef<HTMLDivElement>(null);
  useEffect(() => {
    if (!open) return;
    const close = (e: MouseEvent) => {
      if (!ref.current?.contains(e.target as Node)) setOpen(false);
    };
    window.addEventListener('mousedown', close);
    return () => window.removeEventListener('mousedown', close);
  }, [open]);
  return (
    <div className="menu" ref={ref}>
      <button
        className={open ? 'on' : ''}
        aria-expanded={open}
        onClick={(e) => {
          // the toolbar clips overflow (it scrolls on narrow windows), so the popup is positioned in window coordinates
          const r = e.currentTarget.getBoundingClientRect();
          setPos({ top: r.bottom + 6, right: Math.max(8, window.innerWidth - r.right) });
          setOpen(!open);
        }}
      >
        <Icon name={icon} size={18} /> {label} <Icon name="down" size={16} />
      </button>
      {open && (
        <div className="menu-pop" style={{ top: pos.top, right: pos.right }}>
          {children}
        </div>
      )}
    </div>
  );
}

function LayoutSwitch() {
  const mode = useLayoutMode((st) => st.mode);
  const setMode = useLayoutMode((st) => st.setMode);
  return (
    <span className="seg small">
      {(['auto', 'desktop', 'mobile'] as const).map((m) => (
        <button key={m} className={mode === m ? 'on' : ''} aria-pressed={mode === m} onClick={() => setMode(m)}>
          {m === 'auto' ? 'Auto' : m === 'desktop' ? 'Desktop' : 'Mobile'}
        </button>
      ))}
    </span>
  );
}

export function Toolbar() {
  const tool = useStore((s) => s.tool);
  const sim = useStore((s) => s.sim);
  const past = useStore((s) => s.past.length);
  const future = useStore((s) => s.future.length);
  const dirty = useStore((s) => s.dirty);
  const fileName = useStore((s) => s.fileName);
  const project = useStore((s) => s.project);
  const { setTool, setSim, undo, redo, setExportOpen } = useStore.getState();
  const view = useFloorUI((s) => s.view);
  const solarMode = useSolarUI((s) => s.mode);
  const stage = useStore((s) => s.project.stage);
  const setView = useFloorUI((s) => s.setView);
  const is3D = useView3D((s) => s.on);
  const setOn3D = useView3D((s) => s.setOn);

  const toolBtn = (t: Tool, icon: string, label: string, key: string) => (
    <button className={`tool ${tool === t ? 'on' : ''}`} title={`${label} (${key})`} aria-pressed={tool === t} onClick={() => setTool(t)}>
      <Icon name={icon} />
    </button>
  );

  return (
    <header className="toolbar">
      <div className="brand">
        <svg width="26" height="26" viewBox="0 0 64 64" aria-hidden>
          <rect width="64" height="64" rx="12" fill="#1d4ed8" />
          <path d="M36 8 16 36h13l-4 20 23-30H34z" fill="#fde047" />
        </svg>
        <div className="brand-text">
          <strong>HomeCraft</strong>
          <span title={fileName ?? 'Not saved yet'}>
            {project.name}
            {dirty ? ' *' : ''}
          </span>
        </div>
      </div>

      <div className="group">
        <button title="New project" onClick={newProject}>
          <Icon name="new" />
        </button>
        <button title="Open project (Ctrl+O)" onClick={openProject}>
          <Icon name="open" />
        </button>
        <button title="Save project (Ctrl+S)" onClick={() => saveProject(false)}>
          <Icon name="save" />
        </button>
        <button title="Save as..." onClick={() => saveProject(true)}>
          <Icon name="saveAs" />
        </button>
        <Menu icon="download" label="">
          <div className="menu-heading">Examples</div>
          <ExamplesList onPick={() => document.body.dispatchEvent(new MouseEvent('mousedown', { bubbles: true }))} />
        </Menu>
      </div>

      <div className="group">
        <button title="Undo (Ctrl+Z)" disabled={!past} onClick={undo}>
          <Icon name="undo" />
        </button>
        <button title="Redo (Ctrl+Shift+Z)" disabled={!future} onClick={redo}>
          <Icon name="redo" />
        </button>
      </div>

      {!stage && (
      <span className="seg small view-switch" role="group" aria-label="Workspace">
        <button className={view === 'panel' ? 'on' : ''} aria-pressed={view === 'panel'} onClick={() => setView('panel')}>
          <Icon name="grid" size={16} /> Panel
        </button>
        <button className={view === 'floor' ? 'on' : ''} aria-pressed={view === 'floor'} onClick={() => setView('floor')}>
          <Icon name="floor" size={16} /> Floor plan
        </button>
        <button className={view === 'plumbing' ? 'on' : ''} aria-pressed={view === 'plumbing'} onClick={() => setView('plumbing')}>
          <Icon name="pipe" size={16} /> Plumbing
        </button>
      </span>
      )}

      <span className="seg small view-switch" role="group" aria-label="Dimension">
        <button className={!is3D ? 'on' : ''} aria-pressed={!is3D} onClick={() => setOn3D(false)}>
          2D
        </button>
        <button className={is3D ? 'on' : ''} aria-pressed={is3D} title="Show the workspace in 3D" onClick={() => setOn3D(true)}>
          <Icon name="cube" size={16} /> 3D
        </button>
      </span>

      <div className="group">
        {is3D || view === 'roof' || (view === 'solar' && solarMode === 'roof') ? null : view === 'plumbing' ? (
          <>
            <PlumbTools />
          </>
        ) : view === 'floor' || view === 'solar' ? (
          <FloorTools />
        ) : (
          <>
            {toolBtn('select', 'select', 'Select / move', 'V')}
            {toolBtn('wire', 'wire', 'Wire tool: click terminals, click empty space for bends', 'W')}
            {toolBtn('pan', 'pan', 'Pan', 'H')}
          </>
        )}
      </div>

      <div className="group">
        <button title="Zoom out" onClick={() => window.dispatchEvent(new CustomEvent('ec-zoom', { detail: 1 / 1.25 }))}>
          <Icon name="zoomOut" />
        </button>
        <button title="Zoom in" onClick={() => window.dispatchEvent(new CustomEvent('ec-zoom', { detail: 1.25 }))}>
          <Icon name="zoomIn" />
        </button>
        <button title="Fit panel to window (F)" onClick={() => window.dispatchEvent(new Event('ec-fit'))}>
          <Icon name="fit" />
        </button>
      </div>

      {view === 'panel' && !is3D && (
      <div className="group sim">
        <button className={`power ${sim.enabled ? 'on' : ''}`} title="Simulate power: shows live wires, current flow and lit indicators" aria-pressed={sim.enabled} onClick={() => setSim({ enabled: !sim.enabled })}>
          <Icon name="power" /> {sim.enabled ? 'Power on' : 'Simulate'}
        </button>
        {sim.enabled && (
          <>
            <label className="check" title="Breakers and fuses open when current exceeds about 1.45 x In">
              <input type="checkbox" checked={sim.autoTrip} onChange={(e) => setSim({ autoTrip: e.target.checked })} /> Auto-trip
            </label>
            <button
              title="Re-arm all tripped devices and reset latched module inputs"
              disabled={!sim.tripped.length && !Object.keys(sim.runtime.latched).length && !Object.values(sim.runtime.momentary ?? {}).some(Boolean)}
              onClick={() => setSim({ tripped: [], runtime: emptyRuntime() })}
            >
              <Icon name="reset" /> {sim.tripped.length || ''}
            </button>
          </>
        )}
      </div>
      )}

      <div className="spacer" />

      {showsModules(stage) && (
        <Menu icon="module" label="Modules">
          <ModulesMenuItems variant="menu" onDone={() => document.body.dispatchEvent(new MouseEvent('mousedown', { bubbles: true }))} />
        </Menu>
      )}
      <Menu icon="eye" label="View">
        <ViewOptionsList />
        <div className="menu-heading">Layout</div>
        <div className="menu-pad">
          <LayoutSwitch />
        </div>
      </Menu>
      {showsExport(stage) && (
        <button className="primary" onClick={() => setExportOpen(true)}>
          <Icon name="pdf" /> Export PDF
        </button>
      )}
    </header>
  );
}
