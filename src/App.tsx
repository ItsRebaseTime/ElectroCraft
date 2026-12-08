import { lazy, Suspense, useEffect } from 'react';
import { newProject, openProject, saveProject } from './io/projectIO';
import { useStore } from './store/store';
import { DiagramProvider } from './ui/DiagramContext';
import { ConfirmHost, ToastHost } from './ui/dialogs';
import { Editor } from './ui/Editor';
import { FloorEditor } from './ui/floor/FloorEditor';
import { FloorPalette } from './ui/floor/FloorPalette';
import { FloorProperties } from './ui/floor/FloorProperties';
import { useFloorUI } from './ui/floor/floorState';
import { useView3D } from './ui/view3d/view3dState';
import { ExportDialog } from './ui/ExportDialog';
import { Palette } from './ui/Palette';
import { RoofEditor } from './ui/roof/RoofEditor';
import { RoofPalette } from './ui/roof/RoofPalette';
import { RoofProperties } from './ui/roof/RoofProperties';
import { SolarEditor } from './ui/solar/SolarEditor';
import { SolarPalette } from './ui/solar/SolarPalette';
import { SolarProperties } from './ui/solar/SolarProperties';
import { useSolarUI } from './ui/solar/solarState';
import { PlumbPalette } from './ui/plumbing/PlumbPalette';
import { PlumbProperties } from './ui/plumbing/PlumbProperties';
import { PlumbPlanEditor } from './ui/plumbing/PlumbPlanEditor';
import { PlumbPanelEditor } from './ui/plumbing/PlumbPanelEditor';
import { usePlumbUI } from './ui/plumbing/plumbState';
import { ProjectTree } from './ui/ProjectTree';
import { Properties } from './ui/Properties';
import { Toolbar } from './ui/Toolbar';
import { showsTree } from './model/workflow';
import { StageBar, showWorkspace } from './ui/workflow/StageBar';
import { useResolvedLayout } from './ui/layout';
import { MobileApp } from './ui/MobileApp';
import { ConnectorEditor } from './ui/connectors/ConnectorEditor';
import { ModuleEditor } from './ui/modules/ModuleEditor';
import { ModuleDialogs } from './ui/modules/ModulesMenu';
const FurnitureEditor = lazy(() => import('./ui/furniture/FurnitureEditor'));
import { useFurnitureUI } from './ui/furniture/furnitureState';

const Panel3D = lazy(() => import('./ui/view3d/Panel3D'));
const Floor3D = lazy(() => import('./ui/view3d/Floor3D'));
const PlumbPanel3D = lazy(() => import('./ui/view3d/PlumbPanel3D'));
const Roof3D = lazy(() => import('./ui/view3d/Roof3D'));
const Solar3D = lazy(() => import('./ui/view3d/Solar3D'));

export default function App() {
  const name = useStore((s) => s.project.name);
  const dirty = useStore((s) => s.dirty);
  const layoutKind = useResolvedLayout();
  const view = useFloorUI((s) => s.view);
  const is3D = useView3D((s) => s.on);
  const plumbMode = usePlumbUI((s) => s.mode);
  const solarMode = useSolarUI((s) => s.mode);
  // the solar stage works on the roof, or on the floor plan where the inverters stand
  const solarOnPlan = view === 'solar' && solarMode === 'plan';
  const solarOnRoof = view === 'solar' && solarMode === 'roof';
  const furnitureOpen = useFurnitureUI((s) => s.open);
  const stage = useStore((s) => s.project.stage);
  const created = useStore((s) => s.project.created);
  // a project in a stage opens the one workspace of its stage (floor plan, plumbing on the plan, a panel); the phone only has the floor plan
  useEffect(() => {
    if (!stage) return;
    if (layoutKind === 'mobile') useFloorUI.getState().setView('floor');
    else showWorkspace(stage);
  }, [stage, created, layoutKind]);
  // what is shown, faded or hidden is kept per stage in the project
  useEffect(() => {
    useFloorUI.getState().loadVisibility(useStore.getState().project);
  }, [stage, created]);
  const plumbSelected = usePlumbUI((s) => s.selection.kind);
  const floorSelected = useFloorUI((s) => s.selection.kind);

  useEffect(() => {
    document.title = `${name}${dirty ? ' *' : ''} - HomeCraft`;
  }, [name, dirty]);

  useEffect(() => {
    const onKey = (e: KeyboardEvent) => {
      const mod = e.ctrlKey || e.metaKey;
      if (!mod) return;
      const k = e.key.toLowerCase();
      if (k === 's') {
        e.preventDefault();
        void saveProject(e.shiftKey);
      } else if (k === 'o') {
        e.preventDefault();
        void openProject();
      } else if (k === 'n' && e.altKey) {
        e.preventDefault();
        void newProject();
      }
    };
    const onBeforeUnload = (e: BeforeUnloadEvent) => {
      if (useStore.getState().dirty) {
        e.preventDefault();
        e.returnValue = '';
      }
    };
    window.addEventListener('keydown', onKey);
    window.addEventListener('beforeunload', onBeforeUnload);
    return () => {
      window.removeEventListener('keydown', onKey);
      window.removeEventListener('beforeunload', onBeforeUnload);
    };
  }, []);

  return (
    <DiagramProvider>
      {layoutKind === 'mobile' ? (
        <MobileApp onExport={() => useStore.getState().setExportOpen(true)} />
      ) : (
        <div className="app">
          <Toolbar />
          <StageBar />
          <div className="main">
            <aside className="left">
              {showsTree(stage) && <ProjectTree />}
              {view === 'plumbing' ? <PlumbPalette /> : view === 'floor' ? <FloorPalette /> : view === 'roof' ? <RoofPalette /> : solarOnRoof ? <SolarPalette /> : solarOnPlan ? <FloorPalette /> : <Palette />}
            </aside>
            <main>
              {is3D ? (
                <Suspense fallback={<div className="view3d-fail">Loading 3D view…</div>}>{view === 'panel' ? <Panel3D /> : view === 'plumbing' && plumbMode === 'panel' ? <PlumbPanel3D /> : view === 'roof' ? <Roof3D /> : solarOnRoof ? <Solar3D /> : <Floor3D />}</Suspense>
              ) : view === 'plumbing' ? (
                plumbMode === 'plan' ? <PlumbPlanEditor /> : <PlumbPanelEditor />
              ) : view === 'floor' ? (
                <FloorEditor />
              ) : view === 'roof' ? (
                <RoofEditor />
              ) : solarOnRoof ? (
                <SolarEditor />
              ) : solarOnPlan ? (
                <FloorEditor />
              ) : (
                <Editor />
              )}
            </main>
            <aside className="right">{view === 'roof' ? <RoofProperties /> : solarOnRoof ? <SolarProperties /> : solarOnPlan ? <FloorProperties /> : view === 'plumbing' ? (!plumbSelected && floorSelected === 'suggestion' ? <FloorProperties /> : <PlumbProperties />) : view === 'floor' ? <FloorProperties /> : <Properties />}</aside>
          </div>
        </div>
      )}
      <ExportDialog />
      <ModuleEditor />
      <ConnectorEditor />
      <ModuleDialogs />
      {furnitureOpen && (
        <Suspense fallback={null}>
          <FurnitureEditor />
        </Suspense>
      )}
      <ConfirmHost />
      <ToastHost />
    </DiagramProvider>
  );
}


