# Project file format (`.ec`)

A project is one plain JSON document, so it diffs well in version control. Open it in any text editor. Examples are in
[src/assets/examples](../src/assets/examples).

```jsonc
{
  "format": "homecraft",                       // files of an older version are not opened
  "version": 1,
  "name": "Sample house",
  "author": "",
  "revision": "A",
  "created": "2026-11-18T20:00:00.000Z",
  "modified": "2026-11-18T20:10:00.000Z",
  "settings": {
    "markingStandard": "iec81346",              // or "simple"
    "phaseColors": { "L1": "brown", "L2": "black", "L3": "grey" },        // EU conductor colours
    "usPhaseColors": { "L1": "black", "L2": "red", "L3": "blue" }         // US panels
  },
  "panels": [ /* Panel */ ],
  "modules": [ /* CustomModule, see below */ ],
  "connectors": [ /* ConnectorDef, see below */ ],  // optional: the user's own connector parts
  "plumbingPanels": [ /* PlumbPanel, see Plumbing */ ] // optional
}
```

## Panel

```jsonc
{
  "id": "p1abc", "name": "Flat board", "floor": "Ground floor", "room": "Hallway", "code": "DB1", "notes": "",
  "region": "eu",                                // "eu" (DIN rails, default) or "us" (load center)
  "usPhases": 2,                                 // US only: 2 = split-phase bus, 3 = three-phase bus
  "sections": [ { "id": "main", "name": "Section 1" } ], // optional, EU: enclosures side by side. A rail picks one with "section"
  // a section in "sections" may have "innerWidth" (mm): the internal width of its enclosure when wider than the rails need
  "rails": [ { "id": "r1", "modules": 12 } ],    // EU: DIN rail length in modules of 18 mm. US: two rails = the two columns, "modules" = spaces per column. "kind": "plate" makes it a perforated mounting plate (EU): its devices use "slot" (x, modules) and "plateY" (mm from the plate top)
  "items": [ /* Item */ ],
  "wires": [ /* Wire */ ],
  "combs": [ { "id": "c1", "railId": "r1", "slot": 0, "modules": 3, "phases": 3, "side": "top" } ],   // optional (EU)
  "rowLinks": [ { "id": "k1", "railId": "r1", "slot": 0, "count": 3, "side": "top" } ]   // optional (EU)
}
```

`combs` are comb bars: `slot` is the first module on the rail, `modules` the length, `phases` 1 to 4 (1 = one conductor, otherwise the pins take turns) and `side` `top` (line) or `bottom` (load). They join the poles of the `mcb`, `rcbo`, `rcd` and `isolator` devices under them (the line pins take the phases in turn, all neutral pins are one conductor). Both may carry `def`, the id of the connector part they are made from (see `connectors` below), and `"neutral": false` for a part that does not join the neutral poles (the default is to join them: a pin on every pole of the devices, neutral to neutral). `rowLinks` are row connectors: `railId` is the upper rail, `slot` the first module (column) and `count` (1 to 4) the contacts and `side` `top` (default) or `bottom`; they join the top (or bottom) terminals of the devices on that rail to the same terminals of the devices in the same columns on the rail below it in the same section.

## Item (a device)

```jsonc
{
  "id": "i123", "defId": "mcb",                 // defId = id of an equipment definition
  "railId": "r1", "slot": 2,                    // rail items: rail and position. DIN: modules (a multiple of 0.5, or the end of a neighbour: a 19 mm device sits right against the next one). US: breaker space row (whole numbers)
  "x": 0, "y": 0,                               // free items (supply, loads): position in mm
  "poleConfig": "1P+N",
  "params": { "In": 16, "curve": "B", "Icn": 6000, "Un": 230 },   // parameters defined by the equipment
  "on": true,                                   // lever / supply state
  "bar": { "section": "main", "edge": "top" },    // optional: a N / PE bar fixed to the top or bottom edge of a section instead of a rail (then no railId / slot)
  "marking": "LIGHT-1",                         // optional; omit for an automatic marking
  "description": "Lighting", "manufacturer": "", "model": "", "note": ""
}
```

Terminal blocks use `params.count` (number of terminals) and `params.bridges` (`"0,2"` joins terminals 1-2 and 3-4).

## Wire

```jsonc
{
  "id": "w1",
  "from": { "item": "i123", "terminal": "B0" },  // DIN poles: T0, B0, T1, B1...; others: L1, N, PE...
  "to":   { "item": "i456", "terminal": "L1" },
  "color": "auto",                               // or brown, black, grey, blue, gnye, red, white, orange, yellow, violet, pink, turquoise
  "nodes": null,                                 // null = automatic route, otherwise [{ "x": 120, "y": 80 }, ...] bend points in mm
  "section": 2.5,                                // mm²
  "awg": "12",                                   // US panels: wire gauge
  "label": "W1"                                  // optional
}
```

## Custom module (device module)

Every device a project adds is a **device module**: an identity, the definition of a device and its art (no SVG). The fields of the
definition and of the art are described in [equipment-assets.md](equipment-assets.md); in the file:

```jsonc
{
  "id": "mod-k3j2h1", "name": "Fused distribution block", "description": "", "designation": "Q",
  "device": {
    "category": "custom", "role": "module", "icon": "module", "mount": "din", "poleMode": "none",
    "params": [ { "key": "In", "label": "Rated current", "type": "number", "default": 40 } ],
    "module": {                                   // role "module": internal connections
      "groups": [ ["T0_0", "B0_0"] ],
      "switches": [ { "id": "ksel", "name": "SEL", "no": ["T0_0", "B0_0"], "nc": ["T0_0", "B0_1"] } ],
      "inputs": [ { "id": "kcoil", "name": "COIL", "terminal": "T0_1", "ref": "B0_2", "mode": "momentary", "targets": ["ksel"] } ]
    },
    "art": {
      "tile": { "w": 18, "h": 90 },
      "configs": { "default": { "w": 72, "h": 90, "d": 66, "front": { "points": [ ... ] }, "left": { "points": [ ... ] }, "top": { "points": [ ... ] } } },
      "faces": { "front": { "fill": "#dfe6ee", "stroke": "#69747f", "strokeWidth": 0.6, "shapes": [ { "id": "s1", "kind": "rect", "name": "Label plate", "x": 6, "y": 15, "w": 60, "h": 12, "fill": "#2a3340", "repeat": "once", "show": "" } ] }, "back": { ... }, "left": { ... }, "right": { ... }, "top": { ... }, "bottom": { ... } }
    }
  }
}
```

Terminals are `terminal` shapes of the front face (`"terminal": { "name": "T0_0", "dir": "up", "label": "1", "net": "" }`). Optional device
fields: `network` (a network switch: `{ widthMm, depthMm, heightMm, color, ports: [{ id, label, kind: "rj45" | "sfp", speed, x, row?, poe?, poeIn? }], back, power }`;
its ports are terminals of the art), `mounting` (`plate` | `both` = may also sit on a mounting plate), `stateful`, `tripsOnOverload`, `summary`,
`region`, `tileAxis`, `mirrorTerminals`, `noStrip`. Placed copies are ordinary items whose `defId` is the module's `id`; their `switchStates`
(`{ "ksel": true }`) tell which switches are actuated (default released) and an optional `inputModes` (`{ "kcoil": "toggle" }`) overrides the
`mode` of an input for that one copy. Items on a plate may have `rot` (90, 180, 270) and `stackOn` (the id of the device under it); floor plan
network outlets may have `poeWatts`. The built-in devices are device modules shipped with the app.

### Floor plans

`floorPlans` (optional) is a list of floor plans. Each has an `id`, a `name`, the drawing size `w` and `h`, `pxPerM` (pixels per
metre, 0 = not set), an optional `image` (`{ "data": "data:image/jpeg;base64,...", "w": 1400, "h": 900 }`, a PNG, JPEG or WebP data
URL scaled down to at most about 2000 px) and three lists, all in drawing pixels:

```jsonc
{
  "id": "f1", "name": "Ground floor", "w": 1400, "h": 900, "pxPerM": 100, "image": { "data": "...", "w": 1400, "h": 900 },
  "layers": [ { "id": "floor", "name": "Floor" }, { "id": "walls", "name": "Walls" }, { "id": "ceiling", "name": "Ceiling" } ],  // bottom to top
  "shapes": [ { "id": "s1", "type": "rect", "x": 725, "y": 65, "w": 230, "h": 330, "stroke": "#2563eb", "strokeWidth": 4, "fill": "#3b82f6", "fillOpacity": 0.14, "layer": "floor" } ],
  "points": [ { "id": "p1", "kind": "socket", "x": 300, "y": 200, "label": "S1", "count": 3, "watts": 150, "layer": "walls", "phases": 1, "note": "" } ],
  "panels": [ { "id": "m1", "panelId": "p1abc", "x": 600, "y": 500 } ],          // a panel of the project placed on the plan
  "circuits": [ {
    "id": "c1", "name": "Kitchen sockets", "medium": "power", "topology": "chain", "cable": "3x2.5 mm²", "color": "#e8710a", "layer": "walls",
    "nodes": [ { "point": "p1" }, { "x": 300, "y": 400 }, { "point": "p2" } ],      // outlets and bends, in order
    "run": [ { "x": 300, "y": 400 } ],                                            // chains: bends between the outlet the panel cable arrives at and the panel
    "bends": { "p4": [ { "x": 300, "y": 400 } ] },                                // stars: bends of each outlet's own cable to the panel (instead of "run")
    "hub": "p9",                                                                  // audio circuits: the speaker device (an outlet of kind speaker) at the other end of the cables, instead of "panel"
    "panel": "m1", "entry": "top", "feed": "p2",                                                  // the marker the cable ends at, the connection point of the panel it enters ("top" | "bottom"; default: top for lighting, else bottom; "entryAuto": true marks one the optimizer chose), and (chains) the outlet it connects at; default: the last outlet
    "watts": 2300, "phases": 1                                                    // power only; both optional (default: the sum of the outlets, and the most phases of the outlets)
  } ]
}
```

`shapes` are drawn above the picture and below the cables: `type` is `rect`, `ellipse`, `line` or `text`; for a rectangle or ellipse `x`, `y` is the top-left corner and `w`, `h` the size (positive); for a line `x`, `y` is the start and `w`, `h` the vector to the end (it may be negative); a text has `text` and `fontSize` and its colour is `stroke`; `fill` is a `#rrggbb` colour or `none`. `phases` (2 or 3, default 1; sockets only; files with the old `appliance` kind load as sockets with the same load) is the number of phases of an outlet. `count` (optional, 1 to 12, default 1) is how many of the outlet are at that place (sockets in a row, ports of a data outlet); `watts` is the load of each one. `kind` is one of `socket`, `light`, `switch`, `network`, `wifi`, `camera`, `tv`, `speaker` (also the device at the far end of a speaker cable; files with the old `amp` audio receiver load as a speaker with a `count` of its channels), `fiber`, `phone`, `other`;
`medium` is `power`, `network`, `coax`, `audio`, `fiber`, `phone` or `other`; `topology` is `chain` (outlet to outlet) or `star` (one cable per
outlet to the panel). Only `power` and `other` can be chains: network, coax, audio, fibre and telephone circuits are always stars with one
cable per port (a file that says otherwise is read as a star). An outlet belongs to at most one circuit and a circuit carries one
medium. Older files with a `socket2` (double socket) kind load as a socket with a count of 2. Files from before layers get the three default layers, with each outlet on the usual layer of its kind. **Routes inside the building** (`route` of a pipe, `legs` of a circuit: one route per stretch of cable) are lists of pieces: `k: "w"` in a wall (`wall` is a wall id, or `id~n` for the n-th chord of a curved wall; points are [distance along the wall from its start in plan px, height above the floor in mm]), `k: "f"` under the floor and `k: "c"` above the ceiling (points are plan px). An item without `routed: false` and with a route is routed; `routed: false` means only a link (a route in the file is then ignored). A route with a missing wall or a damaged piece makes the item a link again on load. A plan can have any number of panel
markers; each circuit's `panel` names one of them. Cables are drawn and measured
orthogonally (horizontal, then vertical, between consecutive nodes).

In a chain, `nodes` holds the outlets and the bends between them; the bends of the cable between the outlet it arrives at and the panel are
in `run`, ordered from the outlet (older files with bends after the last outlet in `nodes` are read that way).

**Walls and 3D.** A plan can also have `walls`, `openings`, `rooms` and a few numbers for the 3D view; all are optional and
files without them open as before. Lengths of walls and openings are millimetres, positions are drawing pixels.

```jsonc
{
  "ceilingHeightMm": 2500, "elevationMm": 0,                       // ceiling height; height of this floor above the ground (stacks plans into a building)
  "offsetMm": { "x": 0, "z": 0 },                                   // where the plan sits in the building (east / south of its origin)
  "wallDefaults": { "thicknessMm": 150, "heightMm": 2500 },        // what new walls get
  "walls": [ { "id": "w1", "x1": 200, "y1": 200, "x2": 700, "y2": 200, "thicknessMm": 150, "heightMm": 2500, "baseMm": 0, "bulge": 0.3, "color": "#e8e4dc", "layer": "walls" } ],   // bulge: a curved wall, how far its middle bulges left of the way it goes (fraction of the chord)
  "openings": [ { "id": "o1", "wallId": "w1", "kind": "door", "t": 0.45, "widthMm": 900, "heightMm": 2100, "sillMm": 0, "swing": "right" } ],  // kind: door | window | opening; t = 0..1 along the wall (the middle of it)
  "rooms": [ { "id": "r1", "x": 450, "y": 400, "name": "Kitchen" } ]   // a name pinned to a point inside a room; the rooms themselves are found from the walls
}
```

`layers[].elevationMm` is the height of a layer above the floor (missing: 0, and the ceiling layer at `ceilingHeightMm`).
`points[].heightMm` is the height of an outlet above the floor (missing: the height of its layer, else the usual one of its kind).
`panels[]` (markers) may have `layer`, `heightMm` (bottom of the enclosure above the layer, default 1000) and `rot` (degrees).
Heights and thicknesses are clamped when a file is read, and an opening whose wall is missing is dropped.

A circuit that ends at a panel is mirrored in that panel by an item with a `link` (`{ "circuit": "c1" }`, plus `"point": "p1"` for
the per-outlet cables of a star circuit, and `"port": 0` ... for each port of a data outlet with a count): a `load` for power, a `floor_port` for the other media. The app creates, updates and
removes these items when the plan changes; the wires you draw to them are kept.

### Plumbing

A floor plan may have a `plumbing` object:

```jsonc
"plumbing": {
  "fixtures": [ { "id": "x1", "kind": "shower", "x": 745, "y": 485, "label": "SH1", "flowLpm": 9 } ],
  "nodes":    [ { "id": "n1", "kind": "junction", "service": "cold", "x": 840, "y": 745 } ],   // junction | valve | meter | check | cleanout | exit (waste exit, waste only)
  "pipes":    [ { "id": "pp1", "service": "cold", "material": "pex-al", "dn": 26,                // dn = outer diameter in mm
                  "a": { "marker": "pm1" }, "b": { "fixture": "x1", "service": "cold" },        // ends: fixture + service, node, or marker
                  "bends": [ { "x": 938, "y": 745 } ],                                       // the route seen from above (derived from `route` when there is one)
                  "route": [ { "k": "w", "wall": "w3", "p": [[120, 1400], [120, 100]] }, { "k": "f", "p": [[210, 300], [650, 300]] } ] } ],  // a route inside the building
  "markers":  [ { "id": "pm1", "panelId": "wp1", "x": 960, "y": 790 } ]                        // a plumbing panel on this plan
}
```

`plumbingPanels` holds the boards: `devices` (`kind`, `x`, `y`, optional `rot`, `params`, `on`, `label`; a `link: { "pipe": "pp1" }`
marks the end of a plan pipe, kept by the app) and `pipes` (`service`, `material`, `dn`, `from` / `to` as `{ "device", "port" }`). A powered
device is mirrored in an electrical panel by a `load` item whose `link.circuit` is `plumb:<device id>`. Unknown kinds, materials that do
not carry the service, and pipes to missing ends are dropped on load. See [Plumbing](plumbing.md).

### Section bars and patch panels

An item with a `bar` (`{ "section": "main", "edge": "top" | "bottom" }`) is fixed to the edge of a panel section instead of a rail: a `bus`
bar (`params.role` `N` or `PE`) or a `keystone` **patch panel** with `params.rows` (1 to 4) and `params.cols` (1 to 24). A patch panel has one
terminal per jack, `P<row>_<col>` (0-based), never joined to another; its artwork is generated for the size.

### Connector parts (`connectors`)

The user's own variations of the comb bars and row connectors (the built-in parts, `comb-1p` to `comb-4p` and `row-1p` to `row-4p`,
live in the app and are not stored):

```jsonc
{ "id": "cn1", "name": "Long comb", "description": "", "kind": "comb",   // or "row"
  "phases": 3, "length": 12,       // comb: phases 1-4, length of a new bar in modules
  "contacts": 3, "side": "top",    // row connector: contacts 1-4, "top" (top to top) or "bottom"
  "neutral": true,                 // also joins the neutral poles of 1P+N / 3P+N devices
  "color": "#f1f3f5", "pinColor": "#c8793c" }
```

### Module files (`.ecm`)

`{ "format": "homecraft-modules", "version": 3, "modules": [ CustomModule, ... ] }`. Importing also accepts a whole
`.ec` project and takes its `modules`. Version 3 replaced the SVG artwork by outlines, faces and shapes; files of earlier versions are
refused (the app is in beta, there is no migration).

## Compatibility

* Files with a newer `version` than the app understands are refused with a message.
* Equipment ids the app does not know are skipped with a warning; wires to missing devices are dropped.
* Missing optional fields get defaults, so hand-written files can be short. Older files without `region`, `modules` or
  `usPhaseColors` open as EU panels without modules.
* Coordinates are millimetres: `x = 0` is the enclosure's left edge, `y = 0` the top of the first rail row, and `y` grows downward.


## Roof

`roof` (optional): `{ nodes, faces, lengths, thicknessMm, overhangMm, parapetMm?, image? }`. A **node** is a corner: `{ id, x, y, h, fixed? }` with `x` east and `y` south in mm in the frame of the building (the same as the offsets of the floor plans), `h` its height above the eaves in mm (`fixed`: typed by the user, the solver keeps it). A **face** is a roof surface: `{ id, name?, nodes: [ids in order], pitchDeg?, flat? }`. A **length** is a real measure: `{ id, a, b, mm, hidden? }`, the true length of an edge of a face, or (`hidden`) a distance between two corners that is not seen from above. The heights of the corners that are not `fixed` are solved from the pitches, flat faces and lengths (least squares). `image` is `{ data, w, h, pxPerM, x, y }`: a picture of the roof (a data URL) with its scale and the place of its top left corner in mm. The height of the eaves is the floor of the highest floor plan plus its ceiling and the slab.

## Solar

`solar` (optional, needs a `roof`): `{ site, panels, strings, micros }`. `site` is `{ lat, lon, northDeg, albedo, utcOffsetH?, sky? }`: degrees north and east, the compass bearing of the top of the plan (0 = the top of the plan is north), the reflection of the ground (0 to 1), the clock's hours east of UTC (missing: from the longitude) and the share of the clear-sky light that arrives (missing: 1). A **panel** is `{ id, face, x, y, model, landscape?, tiltDeg?, facing? }`: the roof face it lies on, where its middle is on the plan (mm, like the roof corners) and a model of the program's library (`mono-410`, `mono-450`, `mono-520`, `black-380`); on a flat roof `tiltDeg` and `facing` (degrees clockwise from the top of the plan) give the rack. A **string** is `{ id, panels: [ids in series order], inverter: <id of a floor plan object>, mppt }`; a **micro** is `{ id, model: micro-1 | micro-2 | micro-4, panels, acTo?: <object id> }`. Inverters, batteries and AC boxes are ordinary floor plan objects (`solar-inverter-string`, `solar-inverter-hybrid`, `solar-battery`, `solar-ac-box`), their ratings are their parameters.

## Stage

`stage` (optional, 1 to 12: 1 floor plan, 2 roof, 3 HVAC, 4 furniture, 5 plumbing devices, 6 plumbing panel, 7 electrical devices, 8 electrical panel, 9 solar, 10 connections, 11 routing, 12 review): the stage of the guided workflow the user is at. Missing means free editing.

`visibility` (optional): what is shown, faded or hidden, for each stage: `{ "3": { "obj": { "<planId>/walls": "show" }, "layer": { "<planId>/<layerId>": "hide" } } }`; the key is the stage number (`0` = free editing) and only what differs from the defaults of the stage is saved (the things the stage makes and the cables are shown, the rest faded). Values are `show`, `fade` or `hide`.

Plumbing: `service` can also be `heat` (floor heating, supply and return pipes of water zones) and a node can be `kind: "port"` (with `zone` and `port: "in" | "out"`): the connection of a water zone, made and moved by the program from the zone's `ports`.

Zones: `filmWidthMm`, `filmCutMm` and `filmEdge` (film zones: the roll width, the length film is cut in, and the index of the edge the film is connected at) are optional; the loop of pipe or cable and the strips of film are worked out from the zone, not stored.

Furniture: `light` on a definition (`{watts, y, x?, z?}`, formulas in mm from the left, bottom and back of the piece) makes it a lamp. `fixed` on a definition or on an object (optional): built in, floor heating is not laid under it. An object's value wins over its definition's.
