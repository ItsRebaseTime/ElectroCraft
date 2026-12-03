# Architecture

HomeCraft is a client-side TypeScript application. There is no server: the website is static files, and the desktop
app is the same files in a Tauri window.

| Concern | Choice |
| --- | --- |
| UI | React 19, plain CSS |
| Build | Vite |
| State | zustand with snapshot undo/redo |
| Drawing | SVG (React renders it) |
| PDF | jsPDF + svg2pdf.js (vector), Liberation Sans embedded |
| Icons | Material Design Icons (`@mdi/js`) |
| Desktop | Tauri 2 (`src-tauri/`) |
| Tests | vitest (unit), Selenium + Firefox (browser) |

## Source layout

```
src/
  model/        pure TypeScript, no React: the heart of the app
    types.ts      data model (Project > Panel > Item / Wire / Rail)
    defs.ts       loads the module files (built-in devices, module library), pole configurations
    deviceArt.ts  the art of a device: outlines (lines and quarter arcs), faces, shapes, terminals, validation
    artEdit.ts    editing operations of the device editor: mirrored outlines, corners, shapes, per-configuration sizes
    asset.ts      the drawable asset of a device (size, terminals, art) read from its art
    expr.ts       data-show expressions and {{tokens}} used by assets
    geometry.ts   layout: where every device and terminal is, rail snapping
    routing.ts    automatic orthogonal wire routing
    cables.ts     the cables of floor plan devices: their path to the enclosure, the wire ends inside it (the device's terminals are moved there)
    wiring.ts     panel wiring operations: unroute all, route N / PE along a side, place the floor plan devices in a grid
    sim.ts        conductor identity, energised wires, currents, trips
    marking.ts    automatic IEC 81346 / simple markings
    colors.ts     wire colours and the conductor colour convention
    customModule.ts  device modules: definition + art, switches and inputs, validation, .ecm files
    comb.ts       comb bars and row connectors: which terminals they join, columns, snapping, the physical-fit rules
    connectors.ts the connector parts (built-in and the project's own variations)
    floor.ts      floor plans: outlets, circuits, cable paths and lengths, validation of loaded plans
    floorSync.ts  keeps the panels in step with the floor plans (a load or cable item per circuit)
    walls.ts      walls, doors and windows: drawing helpers, snapping, room detection (planar faces of the wall graph)
    floor3d.ts    what the 3D floor plan is made of: layer heights, wall pieces around openings, section cuts
    cableLayout.ts  how cables are drawn in 2D: lanes for different chains, hops at crossings (cableLayout3d.ts: the same in 3D)
    optimize.ts   the cable optimizer: feed outlet, corner of every stretch, detour bends; measured with route3d
    stairs.ts     stairs between floors: openings (rectangle / circle), steps, the openings in the floor and ceiling of a plan
    route3d.ts    cables in 3D (also `detour`: keeps out of door / window spans and stair holes): climb the wall faces, go around doors and windows (grid search with a bend penalty)
    wallLayout.ts the walls of a room unfolded into elevations (what is on each wall)
    walk.ts       where a person may walk: walls stop them, doors and openings let them through
    carve.ts      devices carved from the outlines of their sides (voxels, greedy quads, per-face texture coordinates)
    plumbing.ts   pipe materials (metric), fixtures, the pipe network of a plan: junctions, splitting, demand
    plumbDevices.ts  devices of a plumbing panel: ports, passages, powered devices, connecting
    plumbSim.ts   water in a plumbing panel: wet ports, flow per pipe and device, problems
    plumbSync.ts  pipe ends of the plans in the panels, loads of powered devices in the electrical panels
    plumbBom.ts   the parts list: pipe, bends, tees, reducers, adapters
    plumbRoute3d.ts / plumbRiser.ts  pipes in 3D, one panel for a whole building
    project.ts    create / validate / migrate project files
    sample.ts     the built-in sample project
  render/       SVG drawing, shared by the editor and the exports
    PanelDiagram.tsx  enclosure, rails, devices, label strips, wires, handles
    deviceView.tsx    draws the shapes of a device's front face as SVG, applying show conditions by state
    labels.ts         text for label strips
    exportSvg.tsx     static SVG of a panel (used by PDF and SVG export)
    WallLayout.tsx    the wall elevations and plan view of a room (used by the wall layout PDF)
  render3d/     three.js scenes (panel, floor plan) and device solids; loaded lazily, the flat editor never needs three.js
  store/        zustand store + pure editing operations (actions.ts)
  io/           file open/save (browser or Tauri), PDF builder, project open/save commands, the example projects, floor plan picture import
  ui/plumbing/  the Plumbing workspace: plan editor, panel editor, palette, properties
  ui/           React components: editor canvas, toolbar, palette, properties, dialogs
    layout.ts       user-agent based choice between desktop and phone layout
    MobileApp.tsx   phone layout: bottom navigation, sheets, selection bar
    modules/        the device editor (outlines, shapes, logic, preview), import/export dialogs, module operations
    connectors/     the Connectors group state (armed part, drag), the connector designer and the part previews
    floor/          floor plan workspace: canvas, outlet and panel palette, properties, state, walls layer
    view3d/         the 3D mode: the viewport (camera, picking, walking), the panel and floor plan views, state
  assets/examples/    the example projects shipped with the app (.ec files; the default opens on a first start)
  assets/modules/base/  the built-in devices, one device module (.ecm) each (see equipment-assets.md)
  assets/modules/       the module library: .ecm files shipped with the app (see module-library.md)
```

## 3D

The 3D mode is a second renderer over the same data: `ui/view3d/` holds the viewport and the panel / floor plan views (lazy chunks),
`render3d/` builds three.js scenes from numbers computed in `model/` (so they are tested without WebGL). `view3d/view3dState.ts` is
view-only state (toggles, section height) and is never saved or part of undo. Edits are always made in the 2D editors.

## Data flow

```
 Project JSON (store)
      │  layoutPanel          positions of devices, terminals, rails, enclosure
      ▼
   Layout ──► computeRoutes ──► wire polylines
      │
      └────► simulate ───────► wire potentials, currents, lit lamps, trips
                      │
 autoMarkings ────────┤
                      ▼
               <PanelDiagram>  ──►  editor canvas (interactive, animated)
                      │
                      └─ renderToStaticMarkup ─► SVG string ─► svg2pdf ─► PDF page
```

The key idea is that **`PanelDiagram` is the only place a panel is drawn**. The editor mounts it with interaction
handlers and animation; the exports render the very same component to a static SVG string, so what you see is what is
printed. All of `model/` is pure functions on plain data, which is why it is covered by fast unit tests.

### Floor plans and panels

`project.floorPlans` holds the plans. `store.mutate` runs `syncFloorLinks` after every edit, so the panels always match the
circuits that end at them: each circuit gets items (`Item.link` names the circuit and outlet) that the user wires like any other
device, and items whose circuit is gone are removed with their wires. The images are shared between history snapshots, not copied.

## Panel types

`geometry.ts` lays out both panel types. **EU** panels have DIN rows (a row is 90 mm of device plus label strip, rows are
180 mm apart, wires use the gutters between rows). **US** load centers (`panel.region === 'us'`) have two vertical columns of
20 mm breaker spaces beside a central bus; breakers exit sideways, so `routing.ts` adds **side channels** outside the
enclosure and a lane per wire, next to the gutters above and below the panel. Placement (`findSlot`), markings and the
editor's drag logic branch on the panel type; the simulator treats the bus as nodes (see [simulation.md](simulation.md)).

## Device modules

A device is plain data: `buildModuleDef()` turns a module into an equipment definition and its art, and `syncCustomModules()`
registers them in the same registry as the built-in devices whenever the project changes (the store calls it on load, edit, undo and
redo, and it only rebuilds when the modules actually changed). Everything downstream, the palette, layout, simulation, rendering and
PDF, therefore needs no special case beyond the simulator's `module` role.

## Layout detection and touch

`ui/layout.ts` resolves the layout from an explicit choice (`?layout=`, saved setting), then the user agent
(`navigator.userAgentData.mobile` or a phone pattern), then the window width. The editor canvas uses pointer events: one
pointer is a mouse or one finger, two active pointers switch to pinch-zoom and pan, a right-button drag pans, and double taps
are detected by hand because not every mobile browser sends `dblclick`. On coarse pointers, terminals and handles get larger
hit areas (`touchHit`).

## Equipment assets

The art of a device (`deviceArt.ts`) is data: an outline per configuration for the front, left and top faces (the other three are
mirrors), a colour per face and a list of shapes per face. `asset.ts` reads a device's size and terminals from it. `DeviceView` then
draws the front face: shapes with `repeat: pole` are repeated per pole tile, stretched shapes are scaled across the device, and any
shape with a `show` condition is evaluated against the device's state (on, tripped, powered, lit...) and parameters. The 3D view
carves the device from the six silhouettes and textures each face from its shapes (`render3d/deviceModel.ts`). A new device is a
module file and needs no code. See [equipment-assets.md](equipment-assets.md).

## Layout and routing

* Units are millimetres. A module is 18 mm, DIN devices are 90 mm tall, and rows are spaced 180 mm apart.
* An automatic wire is routed by a cheapest-path search on a grid (a line every 8 mm plus a line through every stub end,
  `src/model/routing.ts`): the wire leaves its terminal along the terminal's direction, and length, bends, crossings of other
  wires, running along another wire and passing behind a device all cost. Short wires are routed first, so the long ones go
  around them. There are no fixed channels or lanes.
* A manual route is `[terminal, stub, ...bend points, stub, terminal]`. Dragging a segment edits its two bend points;
  hand-drawn bends are made orthogonal by inserting elbows.

## State and undo

The store holds the project, selection, tool, per-panel viewport and simulation state. Every edit goes through
`mutate(fn)`, which clones the project, applies the change and pushes the previous snapshot on the undo stack.
Dragging calls `checkpoint()` once and then mutates without recording, so a drag is a single undo step. The project is
autosaved to `localStorage` (debounced) as a safety net.

## Files and the desktop app

`io/files.ts` hides where files go: the File System Access API in Chromium browsers, download / upload elsewhere, and
native dialogs through the Tauri dialog and fs plugins when running in the desktop shell. The front end does not need
Tauri to run; those plugins are loaded lazily only inside the desktop app.
