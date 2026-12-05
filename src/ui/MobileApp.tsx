import { StageBar } from './workflow/StageBar';
import { lazy, Suspense, useState, type ReactNode } from 'react';
import { getDef } from '../model/defs';
import { markingOf } from '../model/marking';
import { LINKED_ITEM_MESSAGE, duplicateItems, removeItems, removeWires } from '../store/actions';
import { newProject, openProject, saveProject } from '../io/projectIO';
import { ExamplesList } from './ExamplesList';
import { selectActivePanel, useStore } from '../store/store';
import { useDiagram } from './DiagramContext';
import { Editor } from './Editor';
import { Icon } from './Icon';
import { useLayoutMode } from './layout';
import { Palette } from './Palette';
import { ProjectTree } from './ProjectTree';
import { Properties } from './Properties';
import { ViewOptionsList } from './ViewOptions';
import { FloorEditor } from './floor/FloorEditor';
import { useView3D } from './view3d/view3dState';

const Panel3D = lazy(() => import('./view3d/Panel3D'));
const Floor3D = lazy(() => import('./view3d/Floor3D'));
import { FloorPalette, FloorTools } from './floor/FloorPalette';
import { FloorProperties } from './floor/FloorProperties';
import { useFloorUI } from './floor/floorState';
import { ModulesMenuItems } from './modules/ModulesMenu';

type SheetName = 'panels' | 'equipment' | 'props' | 'menu' | null;

function Sheet({ title, onClose, children }: { title: string; onClose: () => void; children: ReactNode }) {
  return (
    <div className="sheet-backdrop" onClick={onClose}>
      <div className="sheet" role="dialog" aria-label={title} onClick={(e) => e.stopPropagation()}>
        <div className="sheet-head">
          <h2>{title}</h2>
          <button className="icon-btn" aria-label="Close" onClick={onClose}>
            <Icon name="close" size={22} />
          </button>
        </div>
        <div className="sheet-body">{children}</div>
      </div>
    </div>
  );
}

function SelectionBar({ onEdit }: { onEdit: () => void }) {
  const selection = useStore((s) => s.selection);
  const panel = useStore(selectActivePanel);
  const { mutate, select, notify } = useStore.getState();
  const { markings } = useDiagram();
  if (!selection.kind) return null;
  let label = '';
  if (selection.kind === 'item') {
    const it = panel.items.find((i) => i.id === selection.ids[0]);
    const def = it && getDef(it.defId);
    label = it && def ? `${markingOf(it, markings) || ''} ${def.name}`.trim() : '';
  } else if (selection.kind === 'wire') label = 'Wire';
  else label = 'DIN rail';
  return (
    <div className="selbar">
      <span className="selbar-label">{label}</span>
      <button onClick={onEdit}>
        <Icon name="edit" size={18} /> Edit
      </button>
      {selection.kind === 'item' && (
        <button
          aria-label="Duplicate"
          onClick={() => {
            let ids: string[] = [];
            mutate((d) => {
              ids = duplicateItems(d.panels.find((p) => p.id === panel.id)!, selection.ids);
            });
            if (ids.length) select({ kind: 'item', ids });
            else notify('No free space next to the device.', 'error');
          }}
        >
          <Icon name="copy" size={18} />
        </button>
      )}
      <button
        className="danger"
        aria-label="Delete"
        onClick={() => {
          let kept = 0;
          mutate((d) => {
            const pn = d.panels.find((p) => p.id === panel.id)!;
            if (selection.kind === 'item') kept = removeItems(pn, selection.ids);
            else if (selection.kind === 'wire') removeWires(pn, selection.ids);
          });
          if (kept) notify(LINKED_ITEM_MESSAGE, 'error');
          else select({ kind: null, ids: [] });
        }}
      >
        <Icon name="trash" size={18} />
      </button>
    </div>
  );
}

/** Phone layout: full-screen canvas, bottom navigation, and sheets for panels, equipment, properties and the menu. */
export function MobileApp({ onExport }: { onExport: () => void }) {
  const [sheet, setSheet] = useState<SheetName>(null);
  const [view, setView] = useState(false);
  const [examples, setExamples] = useState(false);
  const floor = useFloorUI((s) => s.view) === 'floor';
  const setWorkspace = useFloorUI((s) => s.setView);
  const is3D = useView3D((s) => s.on);
  const setOn3D = useView3D((s) => s.setOn);
  const floorSelected = useFloorUI((s) => s.selection.kind);
  const project = useStore((s) => s.project);
  const panel = useStore(selectActivePanel);
  const tool = useStore((s) => s.tool);
  const sim = useStore((s) => s.sim);
  const past = useStore((s) => s.past.length);
  const future = useStore((s) => s.future.length);
  const dirty = useStore((s) => s.dirty);
  const selection = useStore((s) => s.selection);
  const { setTool, setSim, undo, redo } = useStore.getState();
  const setMode = useLayoutMode((s) => s.setMode);
  const close = () => {
    setSheet(null);
    setView(false);
    setExamples(false);
  };
  const run = (fn: () => void | Promise<void>) => () => {
    close();
    void fn();
  };

  return (
    <div className="m-app">
      <div className="m-head">
      <header className="m-top">
        <button className="icon-btn big" aria-label="Menu" onClick={() => setSheet('menu')}>
          <Icon name="menu" size={24} />
        </button>
        <div className="m-title">
          <strong>
            {project.name}
            {dirty ? ' *' : ''}
          </strong>
          <span>
            {panel.code ? `${panel.code} ` : ''}
            {panel.name}
          </span>
        </div>
        <button className="icon-btn big" aria-label="Undo" disabled={!past} onClick={undo}>
          <Icon name="undo" size={22} />
        </button>
        <button className="icon-btn big" aria-label="Redo" disabled={!future} onClick={redo}>
          <Icon name="redo" size={22} />
        </button>
        <button className={`icon-btn big power ${sim.enabled ? 'on' : ''}`} aria-label="Simulate" aria-pressed={sim.enabled} onClick={() => setSim({ enabled: !sim.enabled })}>
          <Icon name="power" size={24} />
        </button>
      </header>
      {floor && <StageBar />}
      </div>

      <div className="m-canvas">
        {is3D ? (
          <Suspense fallback={<div className="view3d-fail">Loading 3D view…</div>}>{floor ? <Floor3D /> : <Panel3D />}</Suspense>
        ) : floor ? (
          <FloorEditor />
        ) : (
          <Editor />
        )}
        <div className="m-tools">
          {floor ? (
            <FloorTools />
          ) : (
            (
              [
                ['select', 'select', 'Select'],
                ['wire', 'wire', 'Wire'],
                ['pan', 'pan', 'Pan'],
              ] as const
            ).map(([t, icon, label]) => (
              <button key={t} className={`tool ${tool === t ? 'on' : ''}`} aria-label={label} aria-pressed={tool === t} onClick={() => setTool(t)}>
                <Icon name={icon} size={24} />
              </button>
            ))
          )}
          <button className="tool" aria-label="Fit to screen" onClick={() => window.dispatchEvent(new Event('ec-fit'))}>
            <Icon name="fit" size={24} />
          </button>
        </div>
        {!floor && <SelectionBar onEdit={() => setSheet('props')} />}
      </div>

      <nav className="m-nav">
        <button className={sheet === 'panels' ? 'on' : ''} onClick={() => setSheet('panels')}>
          <Icon name="grid" size={24} /> Panels
        </button>
        <button className={sheet === 'equipment' ? 'on' : ''} onClick={() => setSheet('equipment')}>
          <Icon name="plus" size={24} /> Add
        </button>
        <button className={sheet === 'props' ? 'on' : ''} onClick={() => setSheet('props')}>
          <Icon name="tune" size={24} /> Edit{(floor ? floorSelected : selection.kind) ? ' •' : ''}
        </button>
        <button onClick={onExport}>
          <Icon name="pdf" size={24} /> PDF
        </button>
      </nav>

      {sheet === 'panels' && (
        <Sheet title="Panels" onClose={close}>
          <div onClick={(e) => (e.target as HTMLElement).closest('.panel-row') && setTimeout(close, 0)}>
            <ProjectTree />
          </div>
        </Sheet>
      )}
      {sheet === 'equipment' && (
        <Sheet title={floor ? 'Floor plan' : 'Add equipment'} onClose={close}>
          {floor ? <FloorPalette onPicked={close} /> : <Palette onAdded={close} />}
        </Sheet>
      )}
      {sheet === 'props' && (
        <Sheet title="Properties" onClose={close}>
          {floor ? <FloorProperties /> : <Properties />}
        </Sheet>
      )}
      {sheet === 'menu' && (
        <Sheet title="Menu" onClose={close}>
          <div className="m-menu">
            {examples ? (
              <>
                <button className="m-menu-item" onClick={() => setExamples(false)}>
                  <Icon name="right" size={20} /> Back
                </button>
                <ExamplesList className="m-menu-item" iconSize={22} onPick={close} />
              </>
            ) : view ? (
              <>
                <button className="m-menu-item" onClick={() => setView(false)}>
                  <Icon name="right" size={20} /> Back
                </button>
                <ViewOptionsList />
              </>
            ) : (
              <>
                <button className="m-menu-item" onClick={() => (setOn3D(!is3D), close())}>
                  <Icon name="cube" size={22} /> {is3D ? 'Back to 2D' : '3D view'}
                </button>
                <button className="m-menu-item" onClick={() => (setWorkspace(floor ? 'panel' : 'floor'), close())}>
                  <Icon name={floor ? 'grid' : 'floor'} size={22} /> {floor ? 'Panel planner' : 'Floor plan'}
                </button>
                <button className="m-menu-item" onClick={run(newProject)}>
                  <Icon name="new" size={22} /> New project
                </button>
                <button className="m-menu-item" onClick={run(openProject)}>
                  <Icon name="open" size={22} /> Open project
                </button>
                <button className="m-menu-item" onClick={run(() => saveProject(false))}>
                  <Icon name="save" size={22} /> Save
                </button>
                <button className="m-menu-item" onClick={run(() => saveProject(true))}>
                  <Icon name="saveAs" size={22} /> Save as...
                </button>
                <button className="m-menu-item" onClick={() => setExamples(true)}>
                  <Icon name="download" size={22} /> Example projects...
                </button>
                <button className="m-menu-item" onClick={() => setView(true)}>
                  <Icon name="eye" size={22} /> View options
                </button>
                <ModulesMenuItems onDone={close} />
                <button className="m-menu-item" onClick={run(onExport)}>
                  <Icon name="pdf" size={22} /> Export PDF
                </button>
                <button className="m-menu-item" onClick={() => (setMode('desktop'), close())}>
                  <Icon name="desktop" size={22} /> Use desktop layout
                </button>
              </>
            )}
          </div>
        </Sheet>
      )}
    </div>
  );
}
