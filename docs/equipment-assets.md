# Equipment assets

Every device, built-in or your own, is a **device module**: a module (`.ecm`) file whose `device` section holds the definition
(role, mounting, pole configurations, parameters) and its **art**: outlines, face colours and shapes, all as data. There is no SVG
anywhere in a device. The built-in devices are the files in [`src/assets/modules/base/`](../src/assets/modules/base), one per
device. The same data is edited in the app with **Modules > Design a new device...** (or *Copy to project to edit...* on any
placed device); see the [user guide](user-guide.md#designing-a-device).

To change or add a built-in device: design it in the app, **Export** it, and put the file in `src/assets/modules/base/` with a
**permanent id** (saved projects store it as `defId`). Drop in the file and rebuild, or save while `npm run dev` is running, and
the device appears in the palette. The art is generic and original; replace it with your own to match a specific manufacturer.

```jsonc
{ "format": "electrocraft-modules", "version": 3, "modules": [ {
  "id": "mcb", "name": "Circuit breaker (MCB)", "description": "...", "designation": "F",
  "device": { /* the definition (below) */ "art": { /* the art (below) */ } }
} ] }
```

Files written by older versions (SVG artwork) are not read; the format is still in beta.

## The art

A device has **six faces** (front, back, left, right, top, bottom) and one **outline** per configuration for three of them.

```jsonc
"art": {
  "tile": { "w": 18, "h": 90 },          // one pole: poles repeat this tile along x (along y for US breakers)
  "configs": {                            // one entry per pole configuration: "default" or "1P", "1P+N", "2P" ... (else the nearest one is widened)
    "1P": { "w": 18, "h": 90, "d": 66,    // width, height, depth in mm
            "front": { "points": [ { "x": 0, "y": 0 }, ... ] },     // closed polygons; a point may have "arc": 1 | -1
            "left":  { "points": [ ... ] },                         // side view: depth across, height down
            "top":   { "points": [ ... ] } }                        // plan view: width across, depth down (front edge at the bottom)
  },
  "faces": {                              // colour and shapes of each face
    "front": { "fill": "#e8ebef", "stroke": "#69747f", "strokeWidth": 0.6, "shapes": [ ... ] },
    "back": { ... }, "left": { ... }, "right": { ... }, "top": { ... }, "bottom": { ... }
  }
}
```

**Outlines** are closed polygons of straight lines and **quarter arcs** (a point with `arc: 1` or `-1` makes the edge to the next point a 90 degree arc;
+1 bulges to the right of the direction of travel, -1 to the left, in screen coordinates with y down). Only `front`, `left` and `top` are drawn;
the others are **mirrors**: the right outline is the left one flipped, the back one the front one flipped, the bottom one the top one flipped. Change one and its
mirror changes with it. Every configuration has its own outlines, so a 4P breaker can be wider and have its own shape; a configuration that is not drawn is made
from the nearest drawn one and widened.

**Shapes** (`faces.<face>.shapes`) are drawn in millimetres on the face, in order:

| field | meaning |
| --- | --- |
| `kind` | `rect`, `circle`, `text`, `line`, `polygon` or `terminal` |
| `x`, `y`, `w`, `h`, `r`, `points` | geometry (`points` = flat x,y list of a polygon); `rotate` turns it about its centre |
| `fill`, `stroke`, `strokeWidth`, `opacity` | looks; a colour may be a token `{{param#hex}}` (the colour of the chosen option) |
| `text`, `fontSize`, `anchor`, `bold` | for `text`; the text may contain tokens |
| `repeat` | `once` (drawn once), `pole` (once per pole, at the tile position) or `stretch` (scaled across all poles) |
| `show` | a visibility expression (below) |
| `activeWhen`, `activeFill` | the shape takes `activeFill` while the expression holds (lamps, LEDs) |
| `anim`, `animX`, `animY` | `pulse` or `spin` (about the point `animX`, `animY`) |
| `terminal` | for `kind: "terminal"`: `{ name, dir: up | down | left | right, label, net }` |

The front face is what the flat editor draws; all six are what the 3D view shows. Texture work (rail grooves, vents, labels, screw
openings) is done with shapes on the faces, not with images.

### Visibility expressions (`show`)

Comma-separated AND list. Each term is `flag`, `!flag`, or `param==value`, `param!=value`, `param>=n`, `param<=n`, `param>n`, `param<n`.

Flags: `on` (lever/switch closed), `tripped`, `powered` (device carries current), `lit` (any lamp lit),
`live` (any pole live), `pole-n` (this pole is a neutral pole), `pole-live`, `pole-lit`, `pole-first`, `pole-last`.
Any device parameter can be used by its key, e.g. `kind==lamp`, `phases>=3`, `role==PE`. Modules add `sw-<id>` (switch actuated),
`swc-<id>` (its contact conducts) and `in-<id>` (input energised).

### Text and colour tokens

`{{In}}`, `{{curve}}` ... insert a parameter value. `{{Icn#label}}` inserts the label of a select option, `{{color#hex}}` its colour.
Computed tokens: `{{current}}` (simulated A), `{{marking}}`, `{{description}}`.

## Terminal blocks and comb bridges

Devices with `role: "terminal"` support comb bridges between neighbouring terminals. They are stored in the hidden `bridges`
parameter (`"0,2"` = bridge terminals 1-2 and 3-4) and drawn by the app, so any terminal-block art gets them for free.

## The definition (the `device` section)

```jsonc
{                                    // module level: "id" (unique, stored in projects), "name", "description" and
                                     // "designation" (IEC 81346 letter code: F, Q, K, X, H, P, E, G, S, XS); then "device":
  "category": "protection",          // palette group: sources | protection | switching | connection | indication | sockets | loads
  "role": "protection",              // how the simulator treats it, see below
  "icon": "breaker",                 // key in src/ui/Icon.tsx
  "mount": "din",                    // "din" (sits on a rail), "free" (placed anywhere) or "us"
  "poleMode": "config",              // "config" = pick from poleConfigs, "count" = free number of terminals, "none" = fixed layout
  "poleConfigs": ["1P", "1P+N", "2P", "3P", "3P+N"],
  "stateful": true,                  // has an on/off lever
  "tripsOnOverload": true,
  "summary": "{curve}{In}",          // short text used on label strips
  "module": { "groups": [], "switches": [], "inputs": [] },   // role "module" only: see below
  "params": [
    { "key": "In", "label": "Rated current", "type": "select", "group": "rating", "default": 16,
      "options": [{ "value": 6, "label": "6 A" }, { "value": 10, "label": "10 A" }] },
    { "key": "P", "label": "Power", "type": "number", "unit": "W", "min": 0, "max": 50000, "step": 50, "default": 1000 }
  ],
  "art": { ... }
}
```

Parameter `type` is `select`, `number`, `text` or `boolean`. `group` (`config` or `rating`) decides the section in the properties panel,
`show` hides a parameter unless an expression holds (`"phases>=2"`), and a select option can carry a `hex` colour for `{{param#hex}}` tokens.

## Size, outlines and the 3D view

The width, height and depth of a device are those of its configuration (`w`, `h`, `d`). In 3D a device is **carved from the outlines of its
sides**: a point belongs to the device when it lies inside the silhouette of every side, and each face carries the texture of its shapes.
The flat 2D view draws the front face.

The shipped devices were drawn by **family**, with profiles read from product photos:

| family | which devices | outline | texture details |
| --- | --- | --- | --- |
| modular | breakers, contactors, switches, isolators | full height at the back, a 45 mm front step, the groove for the 35 mm rail | rail channel and spring clip at the back, terminal screw openings on top and bottom |
| cased | meters, Shelly and Waveshare units in a DIN case | the front panel stands proud (47.3 mm for Waveshare), the terminal sections are set back | the same, and vent slits |
| railbox | wide rail-mount boxes (Waveshare 8DI-8RO, 6CH) | a body with the terminal strip standing out along the bottom edge, flat mounting ears at both ends of long ones | ribbed sides, label strip, green terminal blocks |
| slab | network switches | a rounded slab as thick as the case is high | grille underneath, rubber feet |
| bar | plate-mounted power supplies and controllers | a rounded case | the label on top |
| box | supplies, loads, bars, patch panels, US breakers | a plain box | none |

**The faceplate fits the slot of the cover.** A real panel has a plastic front cover with a 45 mm slot for the faceplates of every rail,
centred on the rail. So every stepped device (modular and cased) has a faceplate of exactly that height (47.3 mm for the Waveshare
units) with a shoulder of the same height above and below it; the fronts of the shoulders are 43 mm from the rail face, just behind
the cover, and what is deeper passes through the slot. The **Cover** switch of the 3D panel view shows the cover with its slots, to
check the fit. Tests check every device in every pole configuration.

**Roles** tell the simulator what a device does:

| role | behaviour |
| --- | --- |
| `source` | energises its terminals `L1`, `L2`, `L3` (by phase count), `N`, `PE` while it is on |
| `load` | draws current between its `L1`/`L2`/`L3` terminals and `N`; uses params `P`, `cosphi`, `phases` |
| `protection`, `switch` | each pole conducts top to bottom while the lever is on and the device has not tripped |
| `meter`, `terminal` | pole-wise pass-through that is always closed (a meter shows its current) |
| `bus` | all its terminals are one conductor (N/PE bars) |
| `patch` | a grid of separate jacks (the keystone patch panel); the app draws it for the chosen rows and columns |
| `indicator` | a lamp per pole between the top (phase) and bottom (neutral) terminal |

**Terminal names.** A terminal is a `terminal` shape on the front face. On DIN devices a terminal named `top` or `bottom` that repeats
per pole is named `T0`, `B0`, `T1`, `B1`... by the app; other terminals keep the name they have (`L1`, `N`, `PE`, `T0_1`...), which
must match what the role expects (see the table). `patch` is drawn by the app for the chosen rows and columns.

## US devices, tiling axis and mirroring

DIN devices repeat their pole tile **along x**. US breakers repeat it **along y** (a 2-pole breaker is two 20 mm tiles
stacked in two breaker spaces), which is set with `"tileAxis": "y"`; a stretched shape then stretches along y.

| definition field | meaning |
| --- | --- |
| `"mount": "us"` | the device sits in a breaker space of a US load center (`railId` = column, `slot` = row) |
| `"region": "eu" \| "us" \| "all"` | which panel types offer the device in the palette (default `eu`) |
| `"tileAxis": "x" \| "y"` | direction the pole tiles repeat |
| `"mirrorTerminals": true` | terminals are drawn for the left column; the right column mirrors them (and `side-right` replaces `side-left`) |
| `"noStrip": true` | the art carries its own text; no label strip is drawn |
| `role: "us_breaker"` | load terminals `load0`, `load1`... are fed from the panel bus by the breaker's row |
| `role: "us_main"` | line terminals `line0`... feed the bus |

Extra visibility flags: `side-left` and `side-right`. Extra tokens: `{{description}}` (shortened) next to `{{marking}}`.
Terminals may point `up`, `down`, `left` or `right`. Per-pole terminals other than `top` / `bottom` get the
tile index appended to their name (`load` becomes `load0`, `load1`).

## Modules with internal logic (`role: "module"`)

A device with `role: "module"` carries `device.module`: `groups` (lists of terminal names that are one conductor), `switches`
(`{ id, name, no: [terminals], nc: [terminals] }`: contacts that join their terminals while the switch is actuated (NO) or released (NC);
with both lists the common terminal changes over) and `inputs` (`{ id, name, terminal, ref, mode, targets }`: a coil or sense input that
operates switches; `mode` is `momentary`, `toggle`, `set` or `reset`). A switch gets a clickable control on the placed device and the flags
`sw-<id>` / `swc-<id>`; an input gets `in-<id>`. Terminals are the terminal shapes of the front face.
