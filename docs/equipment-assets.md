# Equipment assets

Every device, built-in or your own, is a **device module**: a module (`.ecm`) file whose `device` section holds the
definition (role, mounting, pole configurations, parameters) and the artwork as SVG. The built-in devices are the files in
[`src/assets/modules/base/`](../src/assets/modules/base), one per device. The same fields are edited in the app with
**Modules > Design a new device...** (or *Copy to project to edit...* on any placed device), which has a live preview, a
parameter editor and an SVG source box; see the [user guide](user-guide.md#designing-a-device).

To change or add a built-in device: design it in the app, **Export** it, and put the file in `src/assets/modules/base/`
with a **permanent id** (saved projects store it as `defId`). Drop in the file and rebuild, or save while `npm run dev` is
running, and the device appears in the palette. The artwork is generic and original; replace it with your own to match a
specific manufacturer's look.

A device module file looks like this (the `svg` is stored one line per array item so it reads and diffs well):

```jsonc
{ "format": "electrocraft-modules", "version": 1, "modules": [ {
  "id": "mcb", "name": "Circuit breaker (MCB)", "description": "...", "designation": "F",
  "device": { /* the fields of the definition below */ "svg": [ "<svg ...>", "  ...", "</svg>" ] }
} ] }
```

Module files can come from anywhere, so the artwork is **restricted to drawing elements** (`svg g rect circle ellipse path
line polyline polygon text tspan defs linearGradient radialGradient stop clipPath title desc`); scripts, links, event
handlers and external `url()` references are removed on load.

## SVG conventions

The `viewBox` is in millimetres. DIN devices are normally 90 mm tall; one module is 18 mm wide.
For DIN devices the viewBox width is the width of **one pole**; the app repeats the pole tiles
(`data-scope="pole"`) for as many poles as are selected, so a 3P+N breaker is four tiles wide.

| attribute | meaning |
| --- | --- |
| `data-layer="name"` | free-form layer name, for humans and editors |
| `data-scope="pole"` | drawn once per pole (tile = the viewBox). Default scope is `device` (drawn once). |
| `data-stretch="x"` | a `device` layer scaled horizontally to span all poles (use fills, not strokes) |
| `data-show="expr"` | the element is drawn only while the expression is true |
| `data-center-x="true"` | `<text>` is centred across the full device width |
| `data-terminal="top"` / `"bottom"` | wire connection point of a pole (use a `<circle>`; no transforms on it) |
| `data-terminal="L1"` etc. | named terminal on a device-scope / free item, with optional `data-dir="up\|down"` |

### Visibility expressions (`data-show`)

Comma-separated AND list. Each term is `flag`, `!flag`, or `param==value`, `param!=value`, `param>=n`, `param<=n`, `param>n`, `param<n`.

Flags: `on` (lever/switch closed), `tripped`, `powered` (device carries current), `lit` (any lamp lit),
`live` (any pole live), `pole-n` (this pole is a neutral pole), `pole-live`, `pole-lit`, `pole-first`, `pole-last`.
Any device parameter can be used by its key, e.g. `kind==lamp`, `phases>=3`, `role==PE`.

### Text and attribute tokens

`{{In}}`, `{{curve}}` ... insert a parameter value. `{{Icn#label}}` inserts the label of a select option,
`{{color#hex}}` its colour. Computed tokens: `{{current}}` (simulated A), `{{marking}}`.
Tokens also work inside attributes, e.g. `fill="{{role#hex}}"`.

Layers with `data-show` are what drives animation: the simulator flips `on`, `tripped`, `powered` and `lit`
and the matching layers appear/disappear. Add `class="anim-spin"` or `class="anim-pulse"` for the built-in loops.

## Terminal blocks and comb bridges

Devices with `role: "terminal"` support comb bridges between neighbouring terminals. They are stored in the
hidden `bridges` parameter (`"0,2"` = bridge terminals 1-2 and 3-4) and drawn by the app, not by the SVG, so
any terminal-block artwork gets them for free.

## The definition (the `device` section)

```jsonc
{                                    // module level: "id" (unique, stored in projects), "name", "description" and
                                     // "designation" (IEC 81346 letter code: F, Q, K, X, H, P, E, G, S, XS); then "device":
  "category": "protection",          // palette group: sources | protection | switching | connection | indication | sockets | loads
  "role": "protection",              // how the simulator treats it, see below
  "icon": "breaker",                 // key in src/ui/Icon.tsx
  "svg": ["<svg ...>", "..."],       // the artwork
  "mount": "din",                    // "din" (sits on a rail) or "free" (placed anywhere: supply, loads)
  "poleMode": "config",              // "config" = pick from poleConfigs, "count" = free number of terminals, "none" = fixed layout
  "poleConfigs": ["1P", "1P+N", "2P", "3P", "3P+N"],
  "stateful": true,                  // has an on/off lever
  "tripsOnOverload": true,
  "summary": "{curve}{In}",          // short text used on label strips
  "params": [
    { "key": "In", "label": "Rated current", "type": "select", "group": "rating", "default": 16,
      "options": [{ "value": 6, "label": "6 A" }, { "value": 10, "label": "10 A" }] },
    { "key": "P", "label": "Power", "type": "number", "unit": "W", "min": 0, "max": 50000, "step": 50, "default": 1000 }
  ]
}
```

Parameter `type` is `select`, `number`, `text` or `boolean`. `group` (`config` or `rating`) decides the section in the
properties panel, `show` hides a parameter unless an expression holds (`"phases>=2"`), and a select option can carry a
`hex` colour for `{{param#hex}}` tokens.

### Size and sides for the 3D view

```jsonc
"dims": { "depthMm": 59, "source": "Shelly datasheet (Pro 4PM: 96 x 53 x 59 mm)" },   // front to back; designed-face modules have "dims" at module level
"views": { "left": ["<svg ...>"], "top": ["<svg ...>"] }                                // optional drawings of the other sides
```

The width and height of a device come from its artwork (the front view); **`dims.depthMm`** is its depth (5 to 600 mm; without it a
typical depth for the kind of device is used, 65 mm for a modular DIN device). `source` says where the number comes from.

In 3D a device is **carved from the outlines of its sides**: a point belongs to the device when it lies inside the outline of every
side that is given. `views` can have `back`, `left`, `right`, `top` and `bottom`, each an SVG with a `viewBox` in millimetres, seen
from outside (`left` / `right` / `back`: the depth or width by the height; `top` / `bottom`: the width by the depth, `top` with the
front edge at the bottom of the drawing). Anything drawn is solid and the transparent rest is carved away; the drawing is also the
texture of that side. Back, top and bottom are one pole wide and repeat for several poles. The front is the artwork itself and is
never carved.

Sides that are not drawn are made automatically, by **family**, with a profile read from product photos and textures in the colour
of the device's front (the biggest rectangle of its artwork):

| family | which devices | outline | texture details |
| --- | --- | --- | --- |
| modular | breakers, contactors, switches, isolators | full height at the back, a 45 mm front step, the groove for the 35 mm rail | rail channel and spring clip at the back, terminal screw openings on top and bottom |
| cased | meters, Shelly and Waveshare units in a DIN case | the front panel stands proud (47.3 mm for Waveshare), the terminal sections are set back | the same, and vent slits |
| railbox | wide rail-mount boxes (Waveshare 8DI-8RO, 6CH) | a body with the terminal strip standing out along the bottom edge, flat mounting ears at both ends of long ones | ribbed sides, label strip, green terminal blocks |
| slab | network switches | a rounded slab as thick as the case is high | grille underneath, rubber feet |
| bar | plate-mounted power supplies and controllers | a rounded case | the label on top |
| box | supplies, loads, bars, patch panels, US breakers | a plain box | none |

**The faceplate fits the slot of the cover.** A real panel has a plastic front cover with a 45 mm slot for the faceplates of every
rail, centred on the rail. So every stepped device (modular and cased) has a faceplate of exactly that height (47.3 mm for the
Waveshare units) with a shoulder of the same height above and below it, whatever its terminals are; the fronts of the shoulders are
43 mm from the rail face, just behind the cover, and what is deeper passes through the slot. The family is decided by the width of
**one pole**, so a 3P+N meter is as stepped as a 1P one. The drawing is fitted to this: the content between the terminal rows (a
face plate, display, receptacle, buttons, labels) is mapped onto the faceplate and the terminal rows onto the shoulders, whatever
the proportions of the artwork. The **Cover** switch of the 3D panel view shows the cover with its slots, to check the fit. Tests
check every device in every pole configuration. Switch ports are drawn on the face they are on (the front edge of the plan view
is the bottom face of a flat switch).

A module's own `views` always win over these. The **3D** section in the device designer sets the depth and loads the SVG of each side, and the preview next to the artwork has a **3D** button that shows the device carved from them as you edit.

**Roles** tell the simulator what a device does:

| role | behaviour |
| --- | --- |
| `source` | energises its terminals `L1`, `L2`, `L3` (by phase count), `N`, `PE` while it is on |
| `load` | draws current between its `L1`/`L2`/`L3` terminals and `N`; uses params `P`, `cosphi`, `phases` |
| `protection`, `switch` | each pole conducts top to bottom while the lever is on and the device has not tripped |
| `meter`, `terminal` | pole-wise pass-through that is always closed (a meter shows its current) |
| `bus` | all its terminals are one conductor (N/PE bars) |
| `patch` | a grid of separate jacks (the keystone patch panel); the app draws it for the chosen rows and columns, it cannot be drawn in an SVG file |
| `indicator` | a lamp per pole between the top (phase) and bottom (neutral) terminal |

**Terminal names.** On DIN devices the SVG marks one `top` and one `bottom` terminal per pole; the app names them
`T0`, `B0`, `T1`, `B1`... Free devices and device-scope terminals use the names in the SVG (`L1`, `N`, `PE`...), which
must match what the role expects (see the table).

## US devices, tiling axis and mirroring

DIN devices repeat their pole tile **along x**. US breakers repeat it **along y** (a 2-pole breaker is two 20 mm tiles
stacked in two breaker spaces), which is set with `"tileAxis": "y"`; a stretched layer then uses `data-stretch="y"`.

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
Terminals may point `up`, `down`, `left` or `right` (`data-dir`). Pole-scope terminals other than `top` / `bottom` get the
tile index appended to their name (`load` becomes `load0`, `load1`).

## Designed-face modules

Modules designed with the shape tools (the *Design a new module* kind) are turned into the same two things: the app generates the SVG (body, your shapes as layers with
`data-show`, switch lever layers, terminals with `data-label` markings) and a definition with `role: "module"`, then
registers them next to the built-in devices. For each internal switch the art contains a clickable widget
(`data-switch="<id>"`) whose layers use the per-switch flags `sw-<id>` (actuated) and `swc-<id>` (a contact of the switch is conducting). A switch marked hidden gets no widget but keeps its flags. Inputs add the flag `in-<id>` (the input is energised). Nothing is written to `src/assets`; the design lives in the project file.
