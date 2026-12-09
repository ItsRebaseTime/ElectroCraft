# HomeCraft

**Plan a whole home step by step: walls, roof, heating, furniture, plumbing, electrics and solar. Then see it in 3D and print the documentation.**

HomeCraft is a free planner that takes you through a house in twelve stages. You draw the walls and the roof, place the heating
and the furniture, and the planner **suggests** the water and drain connections, the sockets, lights and data outlets from what
stands in each room. You accept what fits, it links everything to the plumbing and electrical panels and **routes every pipe, duct
and cable inside the walls, under the floor and above the ceiling**, following the rules of each (drains never rise, junctions join
at least two pipes, outlets keep away from corners and window frames). Panels are planned in detail too: DIN-rail equipment with a
live simulation, plumbing panels with manifolds and pumps. A solar stage puts panels on the roof, wires them to the inverters and
simulates the power through the day and the year. It runs in your browser or as a desktop app, and everything stays on your computer.

**[Try it in your browser](https://itsrebasetime.github.io/HomeCraft/)** (no install; it opens on an example apartment)

![HomeCraft editor](docs/images/overview.png)

## Plan a home in twelve stages

The bar at the top of the app lists the stages. Each one has a short instruction, a checklist and a **Continue** button; going back
never undoes later work, and **Free editing** unlocks every tool at any time. The shipped examples (an apartment, an old two storey
house with a gas furnace and radiators, a modern flat-roofed house with solar panels, batteries, a heat pump with floor heating and
a home cinema) were made with these stages by code, so everything in them is something you can do.

![The stage bar and the floor plan of the example apartment](docs/images/stages.png)

| Stage | What you do |
| --- | --- |
| 1 **Floor plan** | draw the walls, doors, windows, rooms and stairs, over a picture if you have one |
| 2 **Roof** | draw the roof from above (a picture or the outer walls) with real lengths and angles, then set its measures in 3D by clicking two corners and typing the distance |
| 3 **HVAC** | place a furnace with its chimney, a heat pump, radiators, ventilation, fans, air conditioners and floor heating zones; the planner shows the heat each room needs and gives |
| 4 **Furniture** | place the furniture and appliances; a layout check reports overlaps, walls and door swings |
| 5 **Plumbing devices** | accept the suggested water, drain and heating connections of every appliance, place the waste exit |
| 6 **Plumbing panel** | the board that feeds the house: valves, manifolds, filters, pumps, a water heater |
| 7 **Electrical devices** | accept the suggested sockets, lights, switches, network, TV and fibre outlets |
| 8 **Electrical panel** | the DIN-rail board: breakers, RCDs, relays, terminal blocks, wired and simulated |
| 9 **Solar** | panels on the roof, strings and microinverters, the house on a map, power by hour and by season |
| 10 **Connections** | the planner links every device to its panel (only links, drawn dashed) |
| 11 **Routing** | one click routes every link inside the building; what is routed stays |
| 12 **Review** | every open problem in one list, each one a click away from the thing it is about |

### Roof and solar

Draw the roof over the outer walls (flat, mono pitch, gable or hip) or trace a picture of it, and every surface gets its real pitch and
edge lengths. In 3D you click two corners and type the distance between them, and a least-squares solver keeps the whole roof consistent.

![The roof of the modern house from above](docs/images/roof.png)

![The roof in 3D](docs/images/roof-3d.png)

The solar stage fills a surface with panels, groups them in strings to a central or hybrid inverter or gives each one (or several) a
microinverter. Set the latitude and longitude (an online map is optional), turn the house to its real orientation and drag the time
of day and the date: the sun, the shade the roof casts, the clipping of the inverter and the string mismatch all show in the output.

![Solar panels on the roof with their strings and the power at noon](docs/images/solar.png)

### Heating and ventilation

A furnace (gas, oil or pellets), a heat pump or a district heating unit feeds a two-pipe radiator system; the furnace gets a chimney
through the floors and the roof. Floor heating zones (water or cable) get their own loop and valve at the manifold. The insulation
class of the building sets the heat each room needs, and a check says which rooms are cold.

![The old house with its furnace, radiators and the heat each room needs](docs/images/hvac-heating.png)

### Plumbing with real pipe ends

Every connection of an appliance is a **pipe end**: a circle in the colour of what flows (blue cold, red hot, orange heating, brown
waste) with an arrow in the direction of the flow (a water heater takes cold in and gives hot out). Ends are placed like the
sockets: the fitting stands out of the wall where the appliance stands, hot on the left and cold on the right, 150 mm apart, and the wall layouts
dimension them from the wall end and from the floor, with thread and diameter. Ends that belong to a piece of furniture cannot be moved by hand.

![The plumbing devices of the apartment with their pipe ends](docs/images/plumbing-ends.png)

![The apartment in 3D with pipes, junctions and the ends at the wall](docs/images/plumbing-3d.png)

![A wall layout sheet of the bathroom with the pipe ends: type, thread, diameter and their dimensions](docs/images/wall-layout-pipes.png)

### Routing by the rules

Routing puts every pipe, duct and cable in the walls, under the floor or above the ceiling. A drain never rises along its flow (the
check follows every fixture to the waste exit), drains pass under floor heating, a junction joins two pipes or more, and outlets, lights
and pipe ends keep their distance from wall edges, door and window frames and each other (see *Mounting rules* in the user guide).

![The modern house routed, in 3D](docs/images/routing-3d.png)

![The review lists every open problem](docs/images/review.png)

### The catalogue

The **equipment catalogue** example holds every device, a **Showroom** floor plan with every piece of furniture and equipment in one
large room, and a **Plumbing components** panel with every plumbing part.

![The showroom of the catalogue](docs/images/catalogue-room.png)


## What you can do

### Lay out the board

Place equipment on DIN rails; it snaps to the module grid and never overlaps. Choose poles and phases (1P, 1P+N, 2P, 3P,
3P+N) and set ratings: current, trip curve, RCD sensitivity and type, voltage, load power. Every device is plain data (outlines, faces and shapes)
file, so you can restyle or add your own.

![Equipment catalogue](docs/images/equipment.png)

The **equipment catalogue** example (download button in the toolbar) holds every built-in device: a *Generic* panel, a *Generic US* load center and one panel for each manufacturer of the module library, starting with *Shelly* (also *Schneider*, *Ubiquiti*, *Gledopto*, *Mean Well* and *Waveshare*).

![The Shelly panel of the catalogue](docs/images/catalogue-shelly.png)

Terminal blocks take **comb bridges**: click between two terminals (or drag across several) to bridge them, just like on the real thing. Breakers, RCDs and isolators take parts from the **Connectors** group of the equipment list: **comb bars** (1 to 4 phases) and **row connectors** (1 to 4 contacts, top to top or bottom to bottom) between two rails, which you drag onto a device (they snap to it) and which also join the neutral poles. You can design your own variations.

### Several enclosures side by side, with N and PE bars

A panel can be made of **sections**: enclosures standing next to each other, each with its **own number of rails and its
own rail lengths**. Wires run between the sections like inside one. Every section can also get **N and PE bus bars along
its top and/or its bottom edge** with one tick each; the enclosure grows to make room, and the bars are wired like any
other device.

![Two sections side by side with N and PE bars](docs/images/sections.png)



### Wire it up

Drag from terminal to terminal. Wire colours follow the conductor automatically (L1 brown, L2 black, L3 grey,
neutral blue, earth green/yellow; black/red/blue/white/green in US panels), or pick any colour yourself. Per conductor you
can show, **fade** or hide wires, to see the phases without the neutral and earth clutter. Routing is automatic and tidy; drag a segment or add
bend points to take control.

![Editing a wire](docs/images/wire-editing.png)

Wires leave a terminal straight out of the device and bend only outside it, so terminals at different heights (the two rows of a Shelly
Pro) connect cleanly. The automatic router **bunches the neutral and earth wires** along the left or right side of the panel, each in a
lane of its own, and keeps every route inside the enclosure. **Auto-route N / PE** also connects the neutral and earth wire ends of the
floor plan devices to free spots on the bus bars, and **Unroute all** removes every wire of a panel.

The devices that come from the floor plan, and the grid supply, stand in a **grid** above or below the panel (as wide as the enclosure) and
each has **one cable** to the edge of the panel. The cable ends inside the panel in its **wire ends** (L1, N, PE ... coloured by
conductor), which you wire like any terminal. Selecting a device, its cable or a wire into it outlines the whole run.

![Floor plan devices with their cables, N and PE wires bunched on the sides](docs/images/panel-cables.png)

### See it working

Turn on **Simulate**: live wires glow, animated dashes show the direction and amount of current, pilot lights and loads
light up, and clicking a breaker flips it. Overloads trip breakers and fuses; short circuits are flagged. Works for 1, 2
and 3 phase supplies.

![Live simulation](docs/images/simulation.png)

![Three-phase panel](docs/images/three-phase.png)

### Plan the whole house on a floor plan

Before the panel, draw the building: load a **picture of your floor plan**, set its scale, and mark every socket, light,
fixed appliance (a socket with its load), **network** outlet, **TV / coax** port and **fibre** line. Each outlet is one object with a **count** (a socket of 3 is
drawn as three circles). Connect the outlets with cables **in groups**: power can be chained from outlet to outlet, while network,
coax and fibre ports always get **a cable each**. Bring each group to one of the **electrical or media panels** you placed on the plan
(there can be several) and see the cable lengths. Every circuit that reaches a panel **appears in that panel's planner** (a load for a power circuit, one
cable per outlet for data), ready to be wired to the MCBs, terminal blocks and other modules, and it stays in sync when you change the plan.

![A floor plan with outlets, circuits and two panels](docs/images/floor-plan.png)

![The panel planner with the circuits of the floor plan wired to the modules](docs/images/floor-panel-planner.png)

### Plumbing

Add **cold, hot, waste and heating pipes** to the floor plans: the planner suggests the connections of every basin, shower, WC, washing machine and radiator from the furniture, you can draw pipes from
connection to connection and **split them with junctions** to branch, with metric pipes in PEX, PEX-Al-PEX, PP-R, copper, stainless
steel, PVC, PE, cast iron and more, each with its joints. Put **valves and meters** (cold, hot and waste) in the line. Bring every pipe
to a **plumbing panel**, a board with the supply and the waste, valves, manifolds, bends of any angle, adapters, filters, softeners,
electromagnetic descalers, flow meters, pumps, a water heater and **electric valves that become loads in the electrical panel**.
**Show the water** to see what flows where, and get a **parts list** with the fittings the drawing needs. The panel of a multi-storey
house is one: the other floors have risers. See [Plumbing](docs/plumbing.md); the old house example has it.

### See it in 3D

Draw **walls** over the picture, set their height and thickness, and put **doors and windows** on them (width, height, height from
the floor). The **2D / 3D** switch then shows the plan as a building: floors and ceilings, outlets at their heights, panels where
they hang, and cables that climb the walls and go around doors and windows. Layers have heights, several floors stack into a
building, a section cuts the walls open, and you can **walk through** the rooms. The panel planner has a 3D view too: the enclosure
and what is mounted in it, every device carved from its sides with the details of all six faces, a patch panel lying flat at the top or
bottom, and an optional front cover that leaves mounting plates open.

![A panel in 3D](docs/images/panel-3d.png)
 **Export PDF > Wall layouts** prints each room's walls with their openings, outlets and cables, with **dimension lines** for everything
that stands on a wall (heights from the floor, distances from the corners, windows and doors, lights from two walls), optionally with the
the walls **fanned out in a row like a box laid flat** (the ceiling and the floor hinged on one wall) and with **3D views** of every room and of the whole floor.

![A wall layout page: the four walls in a row with the ceiling above and the floor below, with dimension lines](docs/images/wall-layout.png)

Cables are drawn with a **black outline**, no two cables on top of each other (those of one chain too) and with an arch where one crosses another, in 2D and in 3D; speaker cables always run one wire per speaker, between a speaker device at each end.

**Optimize cables** re-routes every circuit for the least cable in 3D and the fewest crossings with other cables (every outlet stays in its circuit, but the order of a chain may change; the panel feed point, the corners and the detours round doors, windows and stairs are chosen).

**Stairs** (straight or spiral) lead from one floor to the next: the floor above gets a rectangular or round opening, the 3D view draws the steps, and cables keep out of door and window spans and of the stair openings.

Outlets, devices and panels **snap to walls** when you drag them close, and a **dimension to a wall** keeps a device at a set distance from the
wall face when the wall or the device moves.

![A dimension from a socket to a wall](docs/images/floor-dimension.png)

Draw shapes over the picture (rectangles, ellipses, lines and notes, in layers), and fade or hide the picture itself. Select several outlets (Ctrl+click or a box), copy them with Ctrl+C and paste them with Ctrl+V, here or on another floor plan. Speakers are floor plan objects too: a speaker cable has a speaker device at each end, the speaker and one on the wall.

Every cable can be reshaped by dragging its bends and pulling new nodes out of it, and every kind of outlet, cable and panel (or single object) can be shown, faded or hidden. The panel planner has **keystone patch panels** along the top or bottom of a section (rows and columns of jacks, with the bus bar choices) and wires the network ports of the plan into them.

Outlets and cables live in **layers** (floor, walls, ceiling by default; add, name and remove your own) that can be shown, faded or
hidden like the wires in the panel view.

![The ceiling layer in focus](docs/images/floor-layers.png)

The example **apartment** ([apartment.ec](src/assets/examples/apartment.ec); it is the project the app opens on a first start) is a one bedroom flat that was made with the stages: radiators from a district heating unit, outlets suggested from its furniture, every circuit wired to a breaker, every cable and pipe routed inside the walls. It has every kind of outlet in a logical place: the lights of each room on a chain of their own, switched through an impulse relay in the board by a momentary switch inside the room at the door (on the side away from the hinges), sockets, a two-phase hob, an oven, a dishwasher and a washing machine, network, TV and fibre ports, a Wi-Fi access point, a living room receiver with four speakers, and the circuits wired to a three-phase main board and a media cabinet with a patch panel.

![Selecting several outlets with a Ctrl+drag box, ready to copy and paste](docs/images/floor-selection.png)

![The circuit of a fixed appliance with its Phases and Load settings](docs/images/floor-phases.png)

![The apartment board in the panel planner: every circuit of the floor plan is a load wired to its breaker](docs/images/floor-panel-planner.png)

The [old house](src/assets/examples/old-house.ec) (two storeys, a gas furnace with a chimney, radiators everywhere, four bedrooms and two bathrooms) and the [modern house](src/assets/examples/modern-house.ec) (flat roof with solar panels and batteries, a heat pump with floor heating in every room, a server room, a cinema) are larger examples of the same workflow.

### Organise a whole building

A project holds any number of panels, grouped by **floor and room**. Every device gets an automatic **IEC 81346**
marking (`-F1`, `-Q1`, `-X2`...), or your own text. Projects are saved as small, readable `.ec` files.

### Design your own devices

Missing a device? Open the **device editor** (**Modules > Design a new device...**). Draw the **outline** of the device with straight
lines and quarter circles for its left, top and front (the right, bottom and back are mirrors, so changing one changes its pair; every
pole configuration has its own outlines), choose a **colour for each of the six faces** and add **shapes** (rectangles, circles, lines,
text, polygons and connection points) to any face. Shapes can repeat per pole, follow the state of the device (on, tripped, carrying
current, a switch or input) and **change colour** like a lamp. The same data gives the flat 2D picture (the front face) and the 3D solid,
and no images or SVG are involved: textures are shapes too.

Then set what the device *is*: pole configurations that set the width and terminals (1P to 3P+N, or a free number of terminals), parameters
with options, a simulation role (protection, switch, meter, bus bar, lamp, load, supply, US breaker, or a **module** with internal logic),
and DIN, free or US mounting. A module can have **several internal switches** with normally-open and/or normally-closed contacts (or a
changeover) and **inputs** (relay coils) that operate them, following, toggling or latching, so you can build relays, contactors and
impulse relays that react in the simulation. Devices are saved inside the project and can be exported to a `.ecm` file and imported into
any other project. All built-in devices are device modules (`.ecm` files in `src/assets/modules/base`), so any of them can be copied
and changed. A **module library** ships with the app (a fused distribution block, a pushbutton contact block, a changeover selector, a
control relay and an impulse relay), and manufacturer folders add real products with their true widths and terminals: **Schneider Electric**
Easy9 / Resi9 home devices, the **Shelly Pro** series, the **Waveshare** industrial ESP32 controllers, **Gledopto**, **Mean Well** and
**Ubiquiti**. Adding one is just dropping a `.ecm` file into a folder ([how](docs/module-library.md)).

![The device editor](docs/images/device-designer.png)

**Clone** any module (pencil, clone and bin buttons in the palette, or *Clone as new module...* on a placed one) to start
a variation from it. How an input actuates its switches (follow, toggle, set, reset) is the module's default, and can be
**overridden per placed device**, so two copies of the same relay can react differently.

![A placed module: input mode per device, clone button](docs/images/module-instance.png)

### European and US panels

Add a **DIN-rail panel (EU)** or a **load center (US)** to the same project. US panels have two columns of breaker
spaces on either side of the bus, plug-on 1-, 2- and 3-pole breakers (standard, AFCI, GFCI), a main breaker, neutral and
ground bars, 120/240 V split-phase or 208Y/120 V service, black/red/blue/white/green conductors in AWG sizes, NEC circuit
numbers, and a **panel schedule** in the PDF.

![US load center](docs/images/us-panel.png)

### Works on your phone

On a phone the editor switches to a touch layout: pinch to zoom, drag to pan, tap to select, with the equipment, panels
and properties in slide-up sheets. On a desktop, drag with the right mouse button to move the view.

<p>
  <img src="docs/images/mobile.png" alt="Phone layout" width="260">
  <img src="docs/images/mobile-properties.png" alt="Phone properties sheet" width="260">
  <img src="docs/images/mobile-sections.png" alt="Sections and bus bars on a phone" width="260">
  <img src="docs/images/mobile-floor.png" alt="The floor plan on a phone" width="260">
</p>

### Print the documentation

Export one panel, a selection or the whole project to a **vector PDF** with a title block, conductor legend and
equipment list. You choose what appears under each device: markings, descriptions, current, protection data, voltage,
power, manufacturer, model.

![PDF export options](docs/images/export-dialog.png)

![An exported PDF page](docs/images/pdf-export.png)

## Get started

You need [Node.js](https://nodejs.org/) 20.19 or newer (22 recommended).

```bash
git clone https://github.com/ItsRebaseTime/HomeCraft.git
cd HomeCraft
npm install
npm run dev
```

Open **http://localhost:5173**. The app starts with an example apartment; the toolbar's download menu has the other examples and the US house. In the electrical panel stage press **Simulate** and click the main switch to see the panel go dead.

**Host it as a website:** `npm run build`, then upload the `dist/` folder to any static web host. No server needed.
This repository publishes itself to GitHub Pages on every push to `main` (see `.github/workflows/pages.yml`).

**Desktop app:** a Tauri wrapper is included. See [docs/development.md](docs/development.md#desktop-build).

## A two-minute tour

0. **Or start from a home.** Open an example and walk through the stages with **Continue**, or press **Free editing** and use any tool.
1. **Add equipment.** Click entries in the palette on the left, or drag them onto a rail. Select a device to change its
   poles and ratings on the right.
2. **Wire it.** Drag from a terminal to another terminal. Click a wire to change its colour or route.
3. **Check it.** Press **Simulate**, flip breakers, watch the warnings.
4. **Label it.** Leave markings automatic or type your own. Use **View** to choose what is shown.
5. **Export it.** **Export PDF**, pick the panels and what to print.
6. **Save it.** `Ctrl+S` writes a `.ec` file. Your work is also kept in the browser in case you close the tab.

The app opens the example **apartment** on a first start; the download button in the toolbar opens the other examples. They are the `.ec` files in [src/assets/examples](src/assets/examples): drop a project there and it is an example too.

## Good to know

* **It is a planning and documentation aid.** The simulation follows connectivity and load currents, but does not model
  RCD earth faults, contactor coils, voltage drop or cable ratings. Always follow the wiring regulations that apply to
  you, and have installations checked by a qualified electrician.
* Everything runs locally in your browser; nothing is uploaded.
* The equipment artwork is generic and original.

## Documentation

| | |
| --- | --- |
| [User guide](docs/user-guide.md) | every feature, shortcuts, troubleshooting |
| [Examples](src/assets/examples) | the example projects that ship with the app (the apartment is the default), and how to add one |
| [Equipment assets](docs/equipment-assets.md) | add or restyle devices: device modules: outlines, faces and shapes |
| [Module library](docs/module-library.md) | ship custom modules with the app as `.ecm` files |
| [Plumbing](docs/plumbing.md) | pipes, materials, plumbing panels, parts list |
| [Simulation model](docs/simulation.md) | what is computed and what is not |
| [Project file format](docs/project-file-format.md) | the `.ec` format |
| [Architecture](docs/architecture.md), [Development](docs/development.md) | for contributors |

## License

HomeCraft is free software under the **GNU Affero General Public License v3.0 or later** (`AGPL-3.0-or-later`),
see [LICENSE](LICENSE). If you run a modified version as a network service, the AGPL asks you to offer your users the
source of your version. Your own projects and exported PDFs belong to you.

Copyright (C) 2026 the HomeCraft authors.

Third-party material: icons from [Material Design Icons](https://pictogrammers.com/library/mdi/) (Apache-2.0), the
Liberation Sans font (SIL OFL 1.1, [licence](public/fonts/LICENSE-Liberation.txt)), and permissively licensed npm
packages (React, zustand, jsPDF, svg2pdf.js, Vite, Tauri and others).
