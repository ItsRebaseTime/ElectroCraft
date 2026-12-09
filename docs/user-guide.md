# User guide

This guide covers everything HomeCraft can do. If you just want to try it, the
[README](../README.md) has a two-minute tour.

## The screen

| Area | What it does |
| --- | --- |
| **Stage bar** | The twelve stages of the guided workflow, with the instruction of the current one, a checklist, **Back**, **Continue** and **Free editing** (see [The twelve stages](#the-twelve-stages)) |
| **Top toolbar** | New / open / save, undo / redo, **Panel / Floor plan** and **2D / 3D** switches, tools, zoom, **Simulate**, **View** options, **Export PDF** |
| **Left, top: Project** | Your floors and panels. Click a panel to open it. |
| **Left, bottom: Equipment** | Everything you can place. Search, click to add, or drag onto a rail. |
| **Centre** | The panel: enclosure, DIN rails, devices, wires |
| **Right** | Properties of whatever is selected (device, wire, rail), or of the panel and project when nothing is |

## Projects, floors and panels

A project holds any number of panels. Each panel has a **name**, a **code** (such as `DB1`, used as a marking prefix),
a **floor** and a **room**. The Project tree groups panels by floor.

* **+** next to *Project* adds a panel on the current floor; the folder button adds one on a new floor.
* Hover a panel to **duplicate** or **delete** it.
* Rename a panel, change its floor or room, or edit the DIN rails in the properties panel (click empty canvas to see it).
* **Mounting plates.** *Add mounting plate* (panel properties, under the rails of a section) puts a perforated galvanised plate in a
  row instead of a DIN rail, for devices that have no DIN clip and are screwed or cable-tied down. Devices go anywhere on it (drag,
  arrow keys move them 0.5 module / 5 mm), and several can stand side by side or stacked. Only devices whose *Mounting* is
  *Mounting plate* or *DIN rail or plate* are accepted (the Waveshare controllers; set it for your own modules in the module
  designer); breakers and other DIN devices stay on DIN rails. The plate is as wide as you set and 150 mm high. Plates in
  consecutive rows (no DIN rail between) form one perforated area, and a large device can lie across them. A device does not have to
  fit on the plate: it can reach over the edge or be larger than the plate, as long as its middle is on the plate and it stays
  inside the enclosure and clear of other devices. The enclosure is as wide as the longest rail; raise its **Internal width** (panel
  properties, under the rails of a section) to make room for wider devices.
* **Turn and stack.** Select a device on a plate and press **R** (clockwise) or **Shift+R** (anticlockwise), or use the *Turn*
  buttons in its properties: it turns in steps of 90 degrees with its terminals. Drop a device onto another one on the plate to
  stack it (one on top at most); the top one follows its base, *Unstack* in its properties puts it next to it again.
* **Network switches.** The **Ubiquiti** group of the equipment list has the compact UniFi switches (Lite, Pro, Pro XG,
  Enterprise, Ultra, Flex ...), all for mounting plates. Each port is a terminal on the front edge of the switch. Select a switch
  and an overlay shows its **front** (ports, PoE ports in amber, port numbers) and its **back** (power connectors), with its
  *Power* choice (internal supply, external adapter, PoE or USB-C input: the PoE budget follows it). Click a port in the overlay,
  then a jack of the patch panel (or any other terminal), to wire it. Give a network outlet on the floor plan its **PoE power**
  (properties of the outlet: access points and cameras start with 13 W and 8 W). The watts of every outlet that reaches a PoE port
  through the patch panel are shown next to the port, and the sum against the budget above the switch (red when it is over the
  budget or a port is asked for more than it can give). Port numbering and the position of the PoE ports are assumed where
  Ubiquiti's data sheets do not state them.
* **Rails:** each panel starts with two 12-module rails. Add more, change their length, or reorder them there.
  A rail cannot be shortened below the devices on it.
* **Sections:** *Add section* puts a second enclosure to the right of the first, with its own rails. Every section
  has its own number of rails and its own rail lengths, and the enclosure is as wide as its longest rail. Select a rail
  to move it to another section, or reorder it inside its section. A section can only be deleted while it holds no devices.
* **Bus bars:** each section offers *N top*, *PE top*, *N bottom* and *PE bottom*. A ticked bar is a real bus bar
  along that edge of the enclosure (N at the left, PE at the right); the enclosure grows to make room. Wire to it like
  to any other device, and use *edit* beside the checkbox to change its number of terminals. Unticking removes the bar
  and its wires.
* **Keystone patch panels:** *Keystone panel top* and *Keystone panel bottom* (below the bus bar choices) add a **patch panel**
  along that edge of the section: a grid of keystone jacks whose size you set with **rows** (1 to 4) and **columns** (1 to 24)
  right in the section settings. Every jack has two connection points (jacks are never joined with each other), numbered 1, 2, 3 ... row by row: the **floor plan** cable always goes to the bottom one (the cable boxes are below the enclosure) and a switch or other device to the top one. Each network port (a jack's connection point, a switch port, a floor plan cable) takes one cable only. A **fibre** cable can only end at an SFP / SFP+ port, straight or through a jack (Ethernet goes to any port).
  It sits next to the bus bars of the same edge (neutral bar, patch panel, earth bar from left to right) and the enclosure
  grows, and widens, to fit it. Reduce the size and the wires to jacks that disappear are removed. The cables that come from the
  floor plan (see *Floor plans*) are items of the panel; **select the patch panel** (*edit*) and press **Wire floor plan cables
  to free jacks** to wire every cable that has no wire yet to the next free jack, in reading order, coloured by what it carries
  (network blue, coax violet, fibre orange). Or draw the wires yourself.

![A media cabinet with a keystone patch panel and the floor plan cables wired into its jacks](images/patch-panel.png)

![Two sections side by side with N and PE bars](images/sections.png)

  A board of two sections has, for example, a main switch and RCD with N and PE bars along the top of the first section, and sixteen-module rails with bars along the bottom of the second.
  Adding or removing bars, rails or sections moves the supply and loads outside the enclosure out of the way.

## Floor plans

The **Floor plan** workspace (the *Panel / Floor plan* switch in the toolbar, or *Floor plan* in the phone menu) is where you
plan the whole building before you plan a panel. Load a picture of a floor plan, mark every outlet, connect them with cables
in groups, and bring the groups to the panels. Everything you connect appears in the panel planner, ready to be wired to the
modules of the panel.

![The example apartment: outlets in every room, circuits in bundles to the main board (DB1) and the media cabinet (MC)](images/floor-plan.png)

The pictures in this chapter show an earlier version of the example [apartment.ec](../src/assets/examples/apartment.ec): open it, or start from your own plan.

**1. Add a floor plan.** The picture button next to *Floor plan* on the left loads a PNG, JPEG or WebP picture (it is scaled
down to fit in the project file); the plus button adds an empty sheet. A project can hold any number of floor plans, for
example one per floor. In the properties you can replace or remove the picture and rename the plan.

**2. Set the scale.** With the ruler tool, click both ends of something whose length you know (a wall, a door), then type the
real distance. From then on every cable shows its length. You can also type the pixels per metre.

**3. Mark the outlets.** Pick a kind of outlet on the left and click the plan to place it; click again to place more.
The kinds are grouped by what they carry: **power** (socket, double socket, light, light switch; a fixed appliance such as a hob or an oven is a socket with its load in watts and a description in its note),
**network** (RJ45 outlet, Wi-Fi access point, camera), **TV / coax**, **audio** (speaker), **fibre**, **telephone** and **other**. The
Each is drawn with a **pictogram** of what it is (a socket, a ceiling light, a switch, an Ethernet jack, a Wi-Fi
symbol, a camera, a TV, a fibre ...) on a shape and colour that tell the kind of cable (circle: power, square: network, diamond: coax,
triangle: fibre, rounded: telephone and other), and gets a label (`S1`, `RJ3`, `TV2` ...) that you can change. Drag an outlet to move it, **Delete** removes it.

**Selecting several, copy and paste.** **Ctrl+click** (or Shift+click) adds an outlet to the selection or takes it out again, **Ctrl+drag**
on empty space selects the outlets in a box, and **Ctrl+A** selects all the visible ones. Drag any selected outlet to move them
all, **Delete** removes them, and the properties panel offers a layer for all of them. **Ctrl+C** copies the selection and
**Ctrl+V** pastes copies, centred on the pointer when it is over the plan (otherwise shifted a little more with every paste), with
fresh labels and the same kind, count, load, layer and note. The copies are selected, so you can drag them into place straight
away, and you can paste on another floor plan too (a layer the other plan does not have falls back to the usual one for the kind).
Cables are not copied: connect the copies with the cable tool. When nothing is selected the plan's properties have a *Paste* button.

![Six outlets of a bedroom selected with a Ctrl+drag box: copy them and paste them into the next room](images/floor-selection.png)

Every kind of outlet is a **single object with a count**: there is one *Socket*, and you say how many sockets are at that place
(1 to 12). Set *Count per outlet* on the left before placing, or change the *Count* of a placed outlet in its properties. The
count is drawn as that many symbols side by side (`S3 ×3` is three circles), and works the same for lights, switches, network
ports, TV ports and fibre ports. Power outlets have a connected load in watts **per socket / light** (a default per kind,
editable); the place's load is that times the count.

**Layers.** Objects live in **layers**, so you can plan the walls, the floor and the ceiling separately. A new floor plan starts with
*Floor*, *Walls* and *Ceiling*; under *Layers* on the left you can rename them, add more (*Add layer*), reorder them (the top of the
list is drawn on top) and delete them (their outlets and cables move to the layer below). Every layer has **Show / Fade / Hide**,
like the wire visibility of the panel view (the same controls are in the *View* menu while the floor plan is open): hidden layers
are not drawn and cannot be clicked, faded ones are drawn light. *New outlets go to* chooses the layer for what you place next;
*Automatic* uses the usual layer of each kind (lights, Wi-Fi access points and cameras on the ceiling, sockets, switches and data
ports on the walls). Change the layer of an outlet or a cable in its properties; a cable starts on the
layer of its first outlet. Layer visibility is a view setting and is not saved with the project; the layers and what is on them are.

**Visibility of the objects.** Besides the layers, every kind of object has its own Show / Fade / Hide: the **picture**, all the **shapes**, each **kind of outlet** (the
eye button on its row in the list on the left steps through shown, faded and hidden), each **kind of cable**, the **panels**, and
every **single outlet, cable or panel** (*On the plan* in its properties). The *View* menu lists all of them (layers, outlets,
cables, panels) with *Show everything*. An object is shown as hidden as the most hidden of its layer, its kind and itself. Hidden
objects are not drawn and cannot be clicked; the objects you hid one by one are listed in the plan's properties with a *Show*
button. Like the layers this is a view setting and is not saved.

![The ceiling layer in focus, the others faded](images/floor-layers.png)

**Shapes.** The shape tool (or *Shapes* in the list on the left) draws **rectangles, ellipses, lines and text** on the plan, for walls the
picture does not show, rooms and areas to mark, cable routes and notes. Pick a shape and **drag on the plan** to draw it (a click gives it the
usual size; a line that is nearly level or upright snaps to level or upright); a text is placed with a click and typed in the properties.
Select a shape to **move** it (drag, or several with Ctrl+click), **resize** it with the square handles at its corners or the ends of a line,
and set its outline colour and width, its fill colour and opacity (or no fill), its exact position and size (with the length in metres once the
scale is set), its **layer** and its visibility in the properties. **Ctrl+C / Ctrl+V** copy and paste shapes like outlets, **Delete** removes them.
Shapes are drawn above the picture and below the cables and outlets, in layer order. They are part of the project, but not of the panels.

![A shape on the plan: the wet area of the bathroom, selected, with its handles and properties](images/floor-shapes.png)

**The picture** has its own Show / Fade / Hide: the eye button next to *Picture* in the list on the left, *Picture* in the plan's properties, and
the *View* menu. Fade it to see your own drawing, the outlets and the cables better, or hide it to work on a blank sheet; the scale and everything
you drew stay where they are.

![The picture faded: the outlets, cables and the shape stand out](images/floor-picture.png)

**4. Place the panels.** Every panel of the project (electrical or media cabinet) can be placed on a plan, and **a plan can
have as many panels as you like**: a main board, sub-boards, a media cabinet. Click a panel in the list on the left, then click
the plan; the plus button next to *Panels* adds a new panel to the project and lets you place it right away. Its marker can be
moved like an outlet. **One panel for the whole building:** place the same panel on every floor it serves. The marker on the lowest
floor is the panel itself; the markers on the other floors are **risers** (dashed, labelled *riser*). The cables of an upper floor end
at its riser and run on, straight down or up and then across, to the panel's connection point on the lower floor; that run is drawn in
3D and counted in the cable length. Each circuit ends at one panel marker, chosen by clicking it or in the circuit's properties, and
appears only in that panel.

**Link first, route afterwards.** The cable tool only *links*: click the outlets in order and then the panel, and the connection is drawn as a straight **dashed line** in the plan and in 3D, without any bends. The button **Route N linked cables (and optimize)** in the *Cables* list (or the optimize button of the toolbar) then designs the best path for them in 3D: along the walls, around doors, windows and stair openings, to the nearer connection point of the panel. The route shows in 2D as well as in 3D. Select a cable and, in 3D, **drag the white balls on its bends** to adjust its path (in 2D the dots work as before; drag a middle dot to add a bend). Cables of older files are already routed.

**Top and bottom connection points.** A panel marker has two connection points, a top one (white triangle) and a bottom one (yellow triangle), one on each side of the marker along its wall; in 3D they are the top and the bottom of the enclosure, where the cable rises or drops to. Each circuit enters at one of them (*Enters the panel at* in its properties): automatic means the nearest one: the *Optimize cables* button tries both points for every circuit and keeps the shorter cable (the top for lighting and ceiling circuits, the bottom for everything else, unless the other is clearly shorter). A choice you make by hand is kept. This spreads the cables over both sides, and in the panel view the devices of the circuits stand above or below the enclosure accordingly.

**5. Connect the outlets in groups.** With the cable tool, click an outlet to start a **circuit**, click the next outlets to
add them, click empty space to put a bend in the cable, and finish by clicking a panel. An outlet that already has a circuit
continues that circuit when you click it. A circuit carries one kind of cable only (the app tells you when you mix them) and
has a name, a cable type (for power `3x1.5 mm²` to `5x10 mm²`, for data Cat5e to Cat7, RG6, OS2 ...), a colour and a panel.
How it is wired decides what appears in the panel:

* **Chain** (the default for power): one cable runs from outlet to outlet in order and then to the panel, like the sockets of one
  circuit. You can reorder the outlets in the properties. The cable from the panel arrives at the **outlet you clicked last**
  before clicking the panel (click an outlet of an existing circuit, then the panel, to connect at that outlet); the chain continues
  from there, in both directions if it is in the middle. *Connected at* in the circuit's properties changes it later. A power circuit has a phase count and a connected load, the sum of its
  outlets (load times count) unless you set it by hand. A power circuit can also be a star, with a cable from every outlet.
* **Star** (always for network, coax, fibre and telephone): **every port has its own cable** to the panel. These cannot be
  chained like AC power, so the app does not offer it; an outlet with a count of 2 brings two cables, and the cable count and
  length of the circuit include all of them.

**Phases.** Sockets (also those for fixed appliances) have a **Phases** setting (1, 2 or 3): a hob can be single-phase, two-phase or three-phase, and a
three-phase socket is a socket with three. A power circuit takes the **most phases of its outlets** (the *Phases* of the circuit offers
*Automatic* or 1, 2 or 3 to override it), and that is the number of phases of the load that appears in the panel, so the load has
the terminals L1, L2, L3 you need to wire it. Outlets in a star circuit each give their own load with their own phases. The plan shows
`2ph` or `3ph` next to the label of such an outlet.

![The circuit of a fixed appliance (the water heater socket of the example apartment) with its Phases and Load settings](images/floor-phases.png)

**Speaker cables.** A speaker cable has a **speaker device at both ends**: the speaker itself and a speaker device on the wall (where the
cable from a receiver or amplifier plugs in). Both are the *Speaker* outlet kind. Draw the cable with the cable tool: click the speaker, then
the speaker device at the other end. Every speaker has its own cable and its own wall device, as for network and fibre (a count of 2 on
either end is a stereo pair, two cables). *Ends at* in the circuit's properties can also bring the cables to a panel, for a speaker
distribution panel. A speaker cable between two devices puts nothing in the panels. (Files with an *audio receiver* load it as a speaker
device with a port for each channel.)

![The living room speakers end at the audio receiver](images/floor-audio.png)

Cables are drawn and measured along the walls (horizontally, then vertically; extra bends steer them), so lengths are realistic.
**Select a circuit** (click its cable, or its name in the plan's properties) to edit its route: every run shows a **+**; **drag the +**
to pull a new bend (a node) out of the cable and drop it where the cable should go, **drag a bend** (the round handles) to move it,
**double-click a bend** to remove it, and *Straighten* in the circuit's properties removes them all. This works for the cable between
the outlets of a chain, for the run to the panel, and for each outlet's own cable in a star.
They show the plan length only: add the drops to the outlets and the panel yourself. The summary in the properties of the plan
lists, per kind of cable, how many outlets are wired and the total length.

**6. Route them to the panel modules.** As soon as a circuit ends at a panel, that panel gets an item for it, below the
enclosure, named after the circuit:

* a **power circuit** becomes a **load** with the circuit's name, phases and connected load (and the cable and length in its
  notes), so you wire an MCB to it like to any load, and the simulation sees the current;
* a **network, coax, fibre or telephone circuit** becomes one **cable** item **per port** (an outlet `RJ3` with a count of 2 gives
  `Network: RJ3.1` and `Network: RJ3.2`) with a single port that you wire to a module of the panel, such as a terminal block you
  use as a patch field.

![The apartment board in the panel planner: a three-phase supply, main switch, RCD and a breaker for every circuit of the plan (the hob has a two-pole one)](images/floor-panel-planner.png)

The items follow the plan: renaming a circuit, changing its load or count, or moving an outlet into or out of it updates the
items (a lower count removes the extra port cables), and the wires you drew stay. If the circuit no longer ends at that panel (or is deleted, or its panel marker is removed), the item
and its wires are removed. Because of that these items cannot be deleted or duplicated in the panel planner; their properties
say where they come from and have a *Show on the floor plan* button. Undo and redo treat the plan and the panels together.

Notes: a circuit stays on one floor plan, so a cable between floors is two circuits (one per floor) joined in a panel. The
floor plan itself is not part of the panel PDF, but its rooms can be exported as wall layouts (see *Walls, doors and windows* and *3D*). On a phone the tools are in the column on the left, the kinds of outlet open
from *Add*, and the properties from *Edit*; names and labels appear when you zoom in.

### Lighting, frames and combo sockets

* **Lighting is yellow.** Lights, light switches and their cables are the *Lighting* kind of cable (yellow), separate from the sockets' *Power*.
  A light circuit carries only lights and switches.
* **Frames.** Select two or more sockets or switches and press **Row**, **Column** or **Grid** in the properties: they are built into one
  plate 71 mm apart (side by side along the wall, stacked, or in rows). Drag any one to move the whole frame; drop a single outlet next to
  a frame to add it. The members are still separate outlets, wired one by one, and every wiring rule applies to each.
* **Combo socket.** One unit with power, network, fibre and/or coax connections (set how many of each in its properties), for thermostats
  and smart-home devices. With the cable tool, choose the kind of cable in the palette and click the combo socket: it can be in one circuit
  of each kind.

### Walls, doors and windows

Draw the walls over the picture of the plan to get a 3D model and wall layouts.

* **Walls** (the wall button in the toolbar): click the corners; every click adds a wall from the last corner, clicking the last point
  again (or `Enter` / `Esc`) ends the run. Points snap to the ends of other walls and to horizontal / vertical lines. Set the scale of
  the plan first (*Scale*) so lengths and heights are real; the length of the wall being drawn is shown on it.
  New walls take the thickness and height from *Walls and 3D* in the plan's properties (150 mm and the ceiling height).
* **Select a wall** to change its thickness, height, the height of its bottom edge and its colour. Drag it to move it, drag the round
  handles to move an end (walls that meet there follow; hold `Alt` to move only this one). `Ctrl` / `Shift` selects several.
* **Doors and windows**: pick a size from the list (door 900 x 2100, window 1200 x 1200, a double door, a garage door, a balcony door ...)
  and click on a wall. Select one to set its **width**, **height**, **height from the floor** (the bottom edge: 0 for a door,
  900 for a typical window) and its position along the wall, or drag it along the wall or onto another wall. Doors have a side they
  open to, or slide. It is refused where another one already is.
* **Rooms** are found from the walls (every closed area). They are numbered; type a name next to the area under *Rooms* in the plan's
  properties. Lines and rectangles you already drew with the shape tool can be turned into walls (*Make walls from ...*).
* The layers have a **height** (mm above the floor) in the layer list: the floor and walls layers at 0, the ceiling layer at the
  ceiling height. An outlet's height is its own setting, else the height of its layer, else the usual height of its kind
  (sockets 300 mm, switches 1100 mm, lights and Wi-Fi at the ceiling).
* An outlet or device **snaps to a wall** when you drag it (or place it) close to a wall: it lands flush on the face of the wall, on the side it came from. Hold `Alt` to move it freely.
* A **dimension to a wall**: select an outlet and press *Add a dimension to a wall* under *Distances to walls* in its properties, then click a wall. The distance from the wall face is kept: move the wall and the device moves with it, drag the device and it slides along the wall, or type another distance (mm) in the list. The dimension is drawn on the plan in violet.
* **Stairs** (the stairs button in the toolbar, or *Stairs* in the list on the left): click the plan to place a **straight** or a **spiral** stair that leads up from this floor to the next one (the plan with the next higher *floor above ground*). Select it to change its kind, size (width and length, or radius), the direction it climbs or where the spiral starts and which way it turns, and the number of steps (by default one step per 175 mm of rise). A straight stair makes a **rectangular opening** in the floor above, a spiral stair a **round opening**; the floor above shows it dashed in amber, the 3D view cuts it out of the floor and the ceiling and draws the steps (and the pole of a spiral). Drag a stair to move it, `Delete` removes it.
* A **panel snaps to a wall** like a device does when you place or drag it close to one: it hangs on the face of the wall with its front turned into the room (`Alt` moves it freely).
* A panel on the plan has a **layer**, a **height** (bottom of the enclosure above that layer) and a **turn** for the 3D view.

### Curved walls and snapping

Select a wall and drag the yellow diamond in its middle sideways to bend it into an arc (drag it back to the middle line for a straight
wall), or type the bulge in the properties (*Curve*, with *Flip* for the other side). Doors and windows can sit on an arc. Drawing
snaps, in this order, to the end of a wall, the middle of a wall, the middle line of a wall (so a wall can end in the side of another),
a multiple of 15 degrees from the previous point, and the grid (Alt moves the end alone). Rooms, walking, cables and pipes follow the
curve (it is treated as a chain of short straight pieces). Dimension lines to curved walls are not supported.

### Floor heating zones and no-go areas

In the floor plan palette, *Floor heating and no-go areas* draws a zone: click its corners in order and press Enter (or click the first
corner) to close it. Kinds: electric heating **cable**, electric heating **film**, **water** heated floor, and a **no-go area** that
nothing heats and no pipe or cable is routed through. Zones can be drawn inside zones: a no-go area in a heated floor (its area is
taken out), a film patch in a floor with pipes. Zones cannot cross each other's edges. Pipes and cables may run under a film zone, but
not under the other heated zones or a no-go area. Electric zones get a **thermostat** on a wall near them (select it to move it along
the walls; it cannot be deleted on its own and goes with its zone). A water zone has a **supply (S) and a return (R)** that you can
drag anywhere along its edge. Select a zone to drag its corners, the dot between two corners to add one, or the whole zone.

### Furniture and appliances

*Furniture and appliances* in the floor plan palette lists about thirty pieces with usual real sizes (beds, sofa, wardrobe, tables,
kitchen cabinets, hob, oven, fridge, washing machine, sink, bath, shower, WC, basin, air conditioner, lamps, ceiling lights, spotlights,
LED strips ...). Click one, then the plan: near a wall it stands with its **back against the wall** and keeps it when the wall moves.
Select it to change its **width, depth and height** and the counts that make its shape: a sofa has sections that follow its width (2 m
gives three, 3.5 m four) until you set the number yourself (*Auto* goes back). Kitchen pieces (cabinets, sink unit, appliances) **snap together**: drop or drag one near the side of another (same kind of mounting, floor or wall) and it lines up flush beside it, back to back with the same turn, so a run of cabinets is quick to place; Alt drags freely. A kitchen **base cabinet** has a *Built-in appliance* choice (doors, dishwasher, oven or microwave) and the **tall cabinet** has *Built-in appliances* (none, oven, microwave, oven and microwave, or a fridge-freezer): the front of the appliance replaces the doors, and its power (and, for the dishwasher, water and drain) connections are suggested in the Devices stage only while it is chosen. Turn it by the handle in front of it (15 degree steps,
Alt for any angle) or in the properties. The 3D view builds each piece from its sizes, with cuts (sink bowl, bath tub) made as solid
geometry.

**Design your own** with *Modules > Design furniture...*: a piece is made of boxes and cylinders; each part can be added, cut out of
the parts before it (a sink: the counter minus a bowl) or intersected; sizes and places are formulas in the settings and in earlier
parts (`base.x2` is the right edge of the part `base`), and the *Snap to a part* buttons fill them in for you. Add settings with an
*auto* formula for counts that follow the size, and the connections the piece needs (sockets, network, water, drain) for the planner.
Pieces are saved in the project and can be exported and imported as `.ecf` files; *Edit the design* on a placed piece opens it (the
ones that come with the program are copied).

### Suggested devices

*Suggested devices* in the floor plan palette looks at every piece of furniture and, with *Also the usual things of each room* ticked,
at every room, and **outlines on the walls** where devices belong, in the colour of what they are (orange socket, yellow light and
switch, blue network, purple TV, green fibre, blue / red / brown cold, hot and waste). Each piece says what it needs: bedside sockets
and a switch beside the bed, sockets and an aerial behind the TV, taps and a drain behind a sink, a basin or a bath, the cooker
connection behind the hob. A lamp in the middle of a room gets its socket on the nearest wall. Each room gets a ceiling light (one per 12 m²,
unless the furniture has its own), a light switch at each door on the latch side at 1.1 m, and sockets about every 4 m, away from doors.
Devices keep clear of doors and windows.

Nothing is built until you accept: click an outline and press **Accept** (or **Reject**; Delete rejects too), or use **Accept all**.
Cold and hot of one piece become one faucet, a drain a siphon, sized for the appliance of the piece. Run it again after moving furniture:
suggestions follow, accepted devices move with their furniture, rejected ones stay out (*Bring back the rejected*), and suggestions nobody
asks for any more go. You still place the waste exit and the cold and hot supply yourself.

### Connect the devices

*Connect the devices > Arrange connections* draws the links between the placed devices and the panels, as dashed straight lines (nothing is
routed yet). The **lights and the switch** of each room go on one lighting circuit; the **ordinary sockets** of each room in one chain;
every **appliance** (hob, oven, fridge, dishwasher, washing machine, air conditioner, LED driver) and every floor heating **thermostat**
on a cable of its own; all the **network, TV and fibre** outlets of a kind to the media cabinet; power to the nearest main board.
**Pipes** form a branching tree: the drains toward the waste exit, cold and hot from the plumbing panel, a tee where a branch leaves a trunk,
sized by what is beyond them (a drain by its biggest fixture, a supply pipe for 1.5 m/s). It warns when the waste exit or the plumbing panel
is missing: you place those yourself, with the supply.

Look the links over. To correct one: select the wrong line and press Delete (or use the delete button in its properties), then choose the
cable or pipe tool and click the two devices. Running it again replaces only the links it made that are still links and that you have not
changed; routed cables and pipes, and circuits you edited, stay. *Clear automatic links* removes them.

### Route inside the building

*Route inside the building* turns the dashed links into real routes: **in the walls, under the floor and above the ceiling**, not on the
surface. The router works on a grid of places 100 mm apart in every wall (along it and up it), under the floor and above the ceiling; walls
join where they meet, a wall to the floor along its base and to the ceiling along its top; doors and windows (with 15 cm round them), stair
holes and no-go or heated zones are closed (to everything but the drains, which pass under heated floors). It goes in stages, from what can least bend to what can most:

1. **Drains first.** A drain only falls: it goes down a wall and along the floor, never up, never into the ceiling, never from the floor
   into a wall. The direction is the way the waste flows (from the fixtures through the junctions to the waste exit), not the heights of
   the ends of one pipe; the junctions and the exit lie on the floor layer, the lowest level, so from every fixture the height can only
   fall or stay level. A drain lies below the screed, so it passes under floor heating (water or cable zones); a no-go area and a stair
   hole still stop it. The Review reports a drain that rises (an error). It bends at 45° where it can and takes a 90° bend only when there is no other way (wall to floor is two 45° bends).
2. **Water pipes** (cold and hot) with as few bends as possible, under the floor and in the walls, never in the ceiling void.
3. **Cables from the thickest to the thinnest** (5 x 2.5 mm² before 3 x 1.5 mm², data last), in the walls and above the ceiling; the floor
   costs more. Routes keep off each other (a route that is there costs to cross).

A pipe or duct always lies wholly inside what it runs in: its size decides how deep it lies under the floor or above the ceiling, and a wall thinner than the pipe (plus 10 mm) is not used (a drain of 110 mm does not go into a 100 mm wall; it starts and ends in the floor).

*Auto-route* and *Unroute* are there for each kind (waste, cold, hot, power, lighting, network ...) and *Auto-route all* / *Unroute all*
ask first. Auto-route only routes what is still a link; routes that exist stay, like in a PCB router, and are in the way of the next ones.
Unroute takes a route back to a link. In 3D the walls turn see-through (*In the walls*) so the routes in them show. A cable or pipe
whose bend you move by hand in the plan is no longer a route inside the building. Heating pipes in water floor zones and speaker cables
are not routed yet.

### 3D

The **2D / 3D** switch in the toolbar shows the current workspace in 3D. The **Walls** box in the 3D bar shows or hides the walls (the *Walls* layer and the *Walls, doors and windows* row of the View menu also offer Fade); in walk mode the walls are always solid, even with *In the walls* on. Faded walls, ceilings and window glass do not block a click: it selects the first solid thing behind them (the wall itself when there is nothing behind). Drag to turn the view, wheel to zoom, drag with the middle button (the wheel pressed) or the right button to pan, like in 2D; the
*Front / Top / Isometric* buttons and *Fit* frame it. Clicking something selects it, so its properties appear on the right.

* **Panel in 3D:** the enclosure with its door and its plastic front cover with the 45 mm slots for the faceplates (both optional; the cover leaves mounting plates open), the DIN rails and mounting plates, and every device mounted in the enclosure as a solid with the art of all six faces. DIN devices have the stepped 45 mm front and the groove for the rail; devices with two terminal rows have them on steps. A patch panel along the bottom or top edge lies flat, its jacks looking up or down. Wires, the supply and the floor plan devices are not drawn in 3D, and the light is flat with a weak directional one, so no side is dark.
* **Floor plan in 3D:** walls with real heights and thicknesses, doors and windows cut into them (a door leaf, glass in a window),
  floors and ceilings of the rooms, room names and areas, the plan's picture on the floor, outlets at their heights and the panels
  where they hang. *Building* stacks all floor plans at their *floor above ground* heights. *Spread* pulls the layers apart,
  *Section* cuts the walls at a height so you can look into the rooms, and *Cut x* / *Cut y* slice the plan with vertical planes. *Panel detail* shows the real devices inside each panel on the plan. Each plan's *Offset east / south* (in its properties) aligns plans with pictures of different sizes in the building.
* **Measure** (in the 3D bar) shows the distance between two clicked points; **Picture** saves the view as a PNG.
* **Cables in 3D** follow the walls: from an outlet the cable climbs the wall to its run (the height of its layer, or the height of
  its outlets), stays on the wall face, goes **over, under or beside doors and windows** with the fewest bends, and ends at the top of
  the panel. Where it goes from one wall to another it goes through the wall. *In 3D: ... m* in the cable's properties is its length
  that way. The cables you draw in 2D are unchanged; the 3D route follows their path. A cable **never goes through a wall inside a door, window or opening** (it runs on along the wall to the nearest place beside it and goes through there), and a cable on the floor or the ceiling **goes round the openings of stairs**, so it does not run under a door or through a stair hole.
* **How cables are drawn**: every cable has a **black outline**. On the 2D plan a cable is drawn exactly along its route seen from above (cables in one wall lie on top of each other, and a crossing is not marked). In 3D no two cables run on top of each other (they take lanes side by side, with a small jog at the outlet) and where one crosses another it **makes a small arch over it**. This is only the drawing: lengths are measured on the real routes.
* **Speaker cables** cannot be chained: each speaker has its own wire to the speaker device at the other end (click the speaker, then that device). The optimizer also keeps a speaker's wire from passing through another speaker, so it never looks like a chain.
* **Optimize cables** (the magic-wand button in the floor plan toolbar, *Optimize all cables* under *Cables* on the left, or *Optimize this cable* in a cable's properties) re-routes the cables for the least cable in 3D without breaking any chain: every outlet stays in its circuit and the cable keeps its panel, but **the order of the outlets in a chain may change** when another order needs less cable (the shortest way through all of them is searched). It picks the outlet where the panel cable joins a chain (the chain then runs on both ways from there), the way each stretch turns its corner (all cables run at right angles), and adds the bends that take a cable around doors, windows, openings and stair holes, so the plan shows what the 3D view follows. Cables of other circuits are taken into account: a corner that would cross or run along another cable costs extra, so the optimizer prefers routes with the fewest crossings (all circuits are gone through twice, as each depends on how the others run). Every bend costs a little, so routes have few zigzags, and a cable through a door, window or opening is never accepted. In 3D a cable only stops at the outlets of its own circuit (passing another outlet no longer makes it dip), and the run of a circuit is at the median height of its outlets. Bends you added by hand are replaced. A cable is never left dearer than it was, except for the few extra decimetres a right-angled detour round a door costs. *Undo* brings the old routes back.
* **Walk** puts you at eye height (1.6 m) in the biggest room: `W A S D` or the arrow keys, `Shift` to run, drag to look, `Esc` to
  leave. Walls stop you; doors and openings let you through, windows do not.

### Wall layouts (PDF)

**Export PDF > Wall layouts** prints the rooms of a floor plan as wall elevations: every wall seen from inside the room at its real
size, with doors and windows (with their sizes and height from the floor), outlets with their labels and heights, panels and the
cables along the wall, and a plan view of the room. Choose the rooms (one, several or all), a page for each room or all rooms on one
page, and what to show: plan view, wall dimensions, openings and their sizes, outlets, labels and heights, cables and their names,
and each kind of cable and outlet (power, network ... ) separately.

* **Dimension lines** mark everything that stands on a wall: for every outlet and switch its height from the floor and its distance from the
  nearest end of the wall, for every window its height from the floor, its own height and its distance from the wall, for every door its
  distance from the wall, and the length and height of every wall. In the plan view every light gets its distance from the two nearest walls.
  Each group can be switched off.
* **The walls are fanned out like a box laid flat:** all the walls of the room side by side, left to right in the order they come round
  the room, at their real size; the **ceiling** is hinged on the top edge of the longest wall and the **floor** on its bottom edge, so the
  whole room is one drawing. The floor shows the outlets and devices on the floor, the ceiling its lights and ceiling devices with their
  distances from the walls. *Floor and ceiling* can be switched off.
* **Pipe ends:** pipes are mounted inside the wall and a fitting stands out of it for the valve, the mixer or the trap. The sheets mark these

![A wall layout sheet of the bathroom with the pipe ends and their dimensions](images/wall-layout-pipes.png)
  ends at the devices on each wall: a ring for a female thread, a full dot for a male one, a bigger circle for a waste socket, in the colour
  of the service (cold, hot, heating, waste, ventilation duct), with what is written next to it: the kind, the thread and the diameter
  (*Hot G 1/2" F Ø16*, *Waste Ø110*). A mixer (basin, sink, shower, bath) has its **hot end on the left and its cold end on the right as
  you face the wall, 150 mm apart** (G 1/2" wall elbows; a washing machine or a water heater takes G 3/4", a furnace or heat pump G 1", a sink
  trap a socket of 40 or 50 mm, a WC a socket of 110 mm). Switch the ends, their labels and each kind (cold, hot, heating, waste, ducts) on or
  off in the export dialog; the legend names the kinds on the sheet. Like the outlets, the pipe ends get **dimension lines**: the distance from the nearest end of the wall, the height from the floor, and the 150 mm between the hot and the cold end of a mixer (*Dimension lines: pipe ends*). The router brings the hot and the cold pipe to these two places, and the
  properties of a device and the parts list give the same fittings.
* **3D views of every room** and **of the whole floor** add pages with four pictures each (from two corners, from above and from the side;
  the walls are cut at 1.5 m so you can see in, and a room's page shows only that room).
* On a phone the export dialog scrolls and its **Cancel** and **Export** buttons stay in view.

## Plumbing

Pipes, fixtures and plumbing panels have their own workspace (**Plumbing** in the toolbar). It is described in [Plumbing](plumbing.md).

## Placing equipment

* **Ctrl+C** copies the selected devices (with their settings, without their wires) and **Ctrl+V** pastes them: a device goes to the
  free place on a rail closest to the mouse pointer; several copied devices keep their distances (modules apart, rails below).
* **Click** an entry in the palette to place it on the first free spot (on the selected rail, if you selected one).
  Or **drag** it onto a rail.
* Devices **snap to half-module positions** and never overlap. If a rail is full you get a message instead.
* **Move** by dragging. Arrow keys nudge by half a module. Hold **Shift** to select several devices.
* **Duplicate** with `Ctrl+D`, **delete** with `Delete`.
* The supply and loads are *external* items; they can be placed anywhere outside the enclosure.

### Poles, phases and ratings

Select a device to change it in the properties panel:

* **Poles / phases**: 1P, 1P+N, 2P, 3P, 3P+N (what is offered depends on the device). A bigger device needs more room
  on the rail; if it does not fit, the change is refused. Wires to poles that no longer exist are removed.
* **Ratings** where they make sense: rated current, trip curve (B/C/D/K/Z), breaking capacity, RCD sensitivity and type,
  voltage, load power, power factor.
* **Supply:** choose 1, 2 or 3 phases and the main fuse; the matching terminals appear.
* **Loads:** lighting, heater, motor, socket circuit, switch loop (the cable to a momentary switch, drawn with a switch symbol) or generic, 1 or 3 phase, with power and power factor.
* **State:** breakers, switches, fuse holders and the supply can be on or off. Off devices show their lever or carrier
  in the open position.
* **Product info:** manufacturer, model / article number and notes. These can appear on the label strips and in the
  equipment list of the PDF.

### Terminal blocks and comb bridges

Select a terminal block. Between each pair of neighbouring terminals a dashed slot appears: click it to insert a
**comb bridge**, click a bar to remove it. The properties panel has checkboxes per gap plus *Bridge all* /
*Remove all*. Bridged terminals are one conductor in the simulation. To bridge several terminals at once,
**press on a slot and drag** across the terminals: the comb gets as long as the drag (drag back to shorten it).

![Comb bridges on a terminal block](images/comb-bridges.png)

### Connectors: comb bars and row connectors

The **Connectors** group at the end of the equipment list holds the parts that join breakers, RCDs and isolators (`mcb`,
`rcbo`, `rcd`, `isolator`) on a DIN rail: **comb bars** and **row connectors**.

![The Connectors group of the equipment list](images/connectors.png)

* **Comb bar 1P to 4P** is the busbar with a pin per module, plugged into the terminals of devices standing next to each
  other. With 1P all the pins are one conductor; with 2P, 3P or 4P the pins take turns (L1, L2, L3, L1 ...), so one comb feeds a
  row of single pole breakers from three phases. The neutral pole of a 1P+N device gets no pin.
* **Row connector 1P to 4P** joins two rails: it takes the **top terminals** (or the **bottom terminals**) of the devices on one
  rail to the same terminals of the devices **in the same columns** on the rail below, one contact per module. Top to top carries
  the supply of one row on to the next, bottom to bottom joins the outgoing side. Where a column has a device on only one of
  the rails, no contact is made.

To use a part, **drag it from the list onto a device**: while you drag, the supported device nearest to the pointer is highlighted
and the part **snaps** to it when you drop (a comb bar starts there and is as long as the part says, 6 modules for the built-in
ones; a row connector starts there). You can also **select the devices on one rail** (Shift+click) and click the part: a comb
bar goes across the selection, a row connector starts at the first selected device. With nothing selected, clicking a part
waits for a click on a device. Esc cancels.

**Neutral.** The neutral poles of 1P+N and 3P+N devices take a pin too: all the neutral pins of a comb bar are one conductor
(the phases of the line pins take turns over the line poles only), and a row connector joins neutral to neutral in the same
column, drawn in blue. Switch *Neutral poles* off in the properties of a placed part, or in the designer, for a part that
joins the line poles only.

![A three phase comb bar across three breakers](images/comb-bar.png)

A row connector is drawn as thick insulated conductors, held together by two grey **brackets** when it has two or more contacts (the
brackets show that they are one part: they are not wires and carry nothing). A row connector is drawn in every column it covers, also where no device stands yet, and, like a wire, lies **below the devices until
you select it**. Only one arrangement fits physically when row connectors hang on the same module: **module / top-to-top connector / module /
bottom-to-bottom connector / module**. Anything else (two top-to-top ones in a row, a bottom-to-bottom above a top-to-top, ...) is refused,
and two row connectors cannot cover the same columns between the same two rails. When you place a row connector below a module that already has a top-to-top one, it is placed **bottom to bottom by itself** (and top to top above a bottom-to-bottom one).

**Drag a placed comb bar or row connector** to move it: along its rail (it snaps to whole modules and stays inside the rail), or to another rail (a
row connector only to a rail that has another rail below it, and never onto another connector or into an arrangement that does not fit). The move is one
undo step.

Click a placed bar or connector to change its part, phases or contacts, side, start and length, or to delete it. Joined
terminals are one conductor in the simulation.

![A row connector between the RCD and the breaker below it](images/row-connector.png)

**Your own variations.** The copy button of a part (or **New connector...**) opens the connector designer: name,
description, kind (comb bar or row connector), phases or contacts, the length of a new comb bar, the side of a row
connector, whether it joins the neutral poles, and the colours of the body and the pins. Saved parts are stored in the project, listed with edit, copy and delete
buttons, and can be picked for any placed bar or connector in its properties. Deleting a part leaves the bars made from it in
place, drawn as the built-in part.

![The connector designer](images/connector-designer.png)

## Wiring

**Drag from one terminal to another** to connect them. Terminals highlight when you hover them. Any number of wires
can share a terminal. Wiring the same two terminals twice is refused.

For wires with hand-placed bends, switch to the **wire tool** (`W`): click a terminal, click empty space for each bend
(bends snap to horizontal/vertical), then click the target terminal. `Esc` cancels.

![Editing a wire](images/wire-editing.png)

### Colours

* **Auto** (default): the colour follows what the wire is connected to, by the IEC 60446 convention:
  L1 brown, L2 black, L3 grey, neutral blue, protective earth green/yellow. You can change the L1/L2/L3 colours for the
  whole project (properties panel with nothing selected).
* Or pick any of twelve colours for a single wire. Select the wire to do this.
* A wire that joins two different potentials is drawn red with a dashed overlay, and a short-circuit warning appears.

### Showing and hiding conductors

In **View** (toolbar, or the menu on a phone) the **Wire visibility** section sets, per conductor (L1, L2, L3, neutral,
earth, other), whether its wires are **shown**, **faded** (reduced opacity) or **hidden**. The presets *Phases only*,
*Neutral only* and *Earth only* fade everything else. The same control is in the export dialog, so a printed diagram can
leave the earth wiring out. A selected wire is always drawn.

### Routing

Routes are automatic and orthogonal. A wire leaves its terminal in the direction of the terminal and takes the shortest way
to the other one with as few bends as possible, avoiding crossings of other wires and running along them; the shortest wires
are placed first and the longer ones go around them.

To adjust a route, **select the wire**:

* drag a **square handle** to shift a whole segment sideways,
* drag a **round handle** (bend point) to move it,
* **double-click** the wire to add a bend, **double-click** a bend point to remove it,
* **Reset to automatic** in the properties panel throws the manual route away.

Other wire properties: cross-section (shown in the PDF if you enable it) and a free-text label.

## Simulation

Press **Simulate**. Now:

* wires that carry voltage glow, and animated dashes show the **direction and size of the current**;
* **pilot lights**, lamps, heaters, motors and sockets show when they are powered;
* click a **breaker, switch, fuse holder or the supply** to flip it, and watch the rest of the panel react;
* breakers and fuses **trip on overload** (about 1.45 x In, fuses 1.6 x In). Re-arm a device from its properties,
  or all at once with the reset button in the toolbar. Untick **Auto-trip** to see overloads without tripping;
* **module inputs** (relay coils) act: energise a coil by closing the switch that feeds it and its contacts change. Toggling and
  latching inputs remember their position; the toolbar's reset button (next to Auto-trip) clears them and re-arms tripped
  devices. Starting the simulation always begins from the switch positions stored in the project;
* **warnings** appear at the top left of the canvas: short circuits, overloads, tripped devices. Click one to select
  the device or wire.

![Simulation](images/simulation.png)

The simulation handles 1, 2 and 3 phase supplies; a 3-phase motor draws balanced current on all three phases.

![Three-phase panel](images/three-phase.png)

See [simulation.md](simulation.md) for what is and is not modelled.

## Markings

Each device has a **marking**, the label that appears on its strip and in the equipment list.

* **Automatic** (default): reference designations from the device type, numbered in reading order (rail by rail, left to
  right): `-Q1` main switch, `-F1`, `-F2`... protection, `-K1` contactor, `-X1` terminal, `-H1` indicator, `-P1` meter,
  `-E1` load, `-G1` supply.
* **Manual**: type your own text in the *Marking* field. Devices with a manual marking are skipped when numbering, so
  the automatic ones close up around them. Click the reset arrow to go back to automatic.
* **Standard** (project setting): *IEC 81346 / 61346* (`-F1`) or *Simple* (`F1`).
* **Panel code prefix** (`+DB1-F1`) is optional and can be switched on for the PDF.

## What is shown on screen

**View** in the toolbar toggles what the label strips and drawing show: markings, descriptions, rated current,
protection data (curve, RCD data, breaking capacity, pole count), voltage, power, manufacturer, model, terminal numbers,
wire labels and cross-sections, rails, enclosure, and the supply and loads.

## Exporting

**Export PDF** opens the export dialog.

![Export dialog](images/export-dialog.png)

* **Panels:** this panel, the whole project, or a hand-picked selection.
* **Labels under devices:** which of the items above are printed. They start from your View settings.
* **Drawing:** wires, wire labels and cross-sections, terminal numbers, rails, enclosure outline, supply and loads.
* **Document:** cover page, title block (project, panel, floor / room, author, revision, date), conductor colour
  legend, equipment list, page numbers, paper size (A4 / A3) and orientation (automatic picks the one that lets the
  diagram be larger).
* **Export SVG** saves the first selected panel as a single scalable drawing instead.

![A page of the exported PDF](images/pdf-export.png)

The PDF is vector, so it stays sharp when zoomed or printed. Fonts are embedded and cover European characters.

## Saving and opening

* **Save** (`Ctrl+S`) writes a `.ec` file (see [project-file-format.md](project-file-format.md)). **Save as**
  (`Ctrl+Shift+S`) picks a new name.
* **Open** (`Ctrl+O`). In Chrome and Edge, Save overwrites the file you opened; in other browsers it downloads a new copy.
* Your work is also **autosaved in the browser**, so a reload does not lose it. This is only a safety net: use Save to
  keep a real file.
* The toolbar's download button opens one of the **example projects** that ship with the app (the apartment is what you see on
  a first start; on a phone it is *Example projects...* in the menu). `?example=<name>` in the address opens one directly. The example
  files are in [src/assets/examples](../src/assets/examples): put a `.ec` file there and it is an example too.

## Keyboard and mouse

| | |
| --- | --- |
| Zoom | mouse wheel (at the cursor), toolbar buttons |
| Pan | drag empty canvas, **drag with the right mouse button**, middle mouse, or hold `Space` and drag |
| Fit panel to window | `F` |
| Tools | `V` select, `W` wire tool, `H` pan |
| Undo / redo | `Ctrl+Z`, `Ctrl+Shift+Z` or `Ctrl+Y` |
| Duplicate / delete | `Ctrl+D`, `Delete` |
| Nudge selected device | arrow keys (left / right: half module) |
| Cancel | `Esc` |
| Wall tool: finish a run | click the last point again, `Enter` or `Esc` |
| 3D walk | `W A S D` / arrows, `Shift` run, drag to look, `Esc` leaves |
| Save / open | `Ctrl+S`, `Ctrl+O` (macOS: `Cmd`) |

## Phones and tablets

The app picks its layout from the browser's user agent: **phones get the touch layout**, everything else the desktop
layout (tablets included; the canvas supports touch there too). A window narrower than 700 px also gets the phone
layout. Override it with **View > Layout** (Auto, Desktop, Mobile), the *Use desktop layout* entry of the phone menu, or
`?layout=mobile` / `?layout=desktop` in the address.

In the phone layout:

* the bottom bar opens **Panels**, **Add** (equipment), **Edit** (properties of the selection) and **PDF**; the ☰ menu has
  files, view options, modules and the layout switch,
* **pinch** to zoom, **drag** the background to pan, **tap** to select, **double-tap** a wire to add a bend,
* to wire: **tap a terminal, then tap the target terminal** (use the wire tool for bends); terminals and handles are
  larger on touch screens,
* a bar above the bottom navigation shows the selection with **Edit**, **Duplicate** and **Delete**.

## Designing a device

**Modules > Design a new device...** opens the device editor (full screen on a phone). It is the one way to make a device, and every built-in
device is made with it. **Copy to project to edit...** (in the properties of a placed device, and on library entries) opens a copy of that
device instead. The editor has three tabs: **Shape and look**, **Device** and **Parameters**.

![The device editor](images/device-designer.png)

### Shape and look

A device has six faces: **Front, Back, Left, Right, Top, Bottom**. The flat 2D view of the app draws the front; the 3D view shows all six.

* **Outline mode** draws the silhouette of a face from straight lines and quarter circles. Pick **Left**, **Top** or **Front**: drag the
  round corner handles, click an edge to add a corner, select a corner and press *Delete* to remove it, switch an edge between straight
  and a 90 degree arc, or start from *Rectangle* / *Rounded*. **Right, Bottom and Back are the mirror images** of Left, Top and Front, so
  changing one changes its pair. With **Right angles** ticked (the default) a corner keeps its edges horizontal or vertical when you drag it, you can drag a straight horizontal or vertical edge sideways, and double-clicking an edge cuts a step into it. The *Size of this configuration* box holds the height and depth (the width is poles times the tile
  width). Every pole configuration (1P, 1P+N, 2P ...) has its **own outlines**; *Copy from configuration* copies them across.
* **Colour:** each face has a fill and an outline colour.
* **Shapes mode** adds **rectangles, circles, lines, text, polygons and terminals** to the selected face: pick a tool and click or drag on
  the drawing, drag to move, drag the square to resize. The shape panel has the position, size, colours, text and its **Repeat** (once,
  once per pole, or stretched across all poles), **Shown when** (always, on, off, tripped, carrying current ... or a switch or input of a
  module), **Change colour when** (indicator lights), **Animation** (pulse, spin) and rotation. Text may use tokens such as `{{In}}`,
  `{{Un}}`, `{{marking}}` and `{{curve}}`. Textures (rail grooves, vents, labels) are made from shapes too; no images are involved.
* **Terminals** are shapes: place one on the front face, name it, set its direction and label. A terminal named `top` or `bottom` that
  repeats once per pole becomes the `T0`, `B0`, `T1`... terminals of every pole.
* The **preview** next to the drawing has controls for the poles, the parameters and the *On / Tripped / Current* states, and a **3D**
  button that shows the device carved from the outlines.

### Device

* **General:** name, description, marking letter (an `X` gives `-X1`, `-X2`), palette group and icon.
* **Behaviour:** the **role** tells the simulator what the device is (protection, switch, meter, terminal block, bus bar, indicator lamp,
  load, supply, US breaker, US main, or a **module** with internal logic) and so which terminals it expects; **mounting** is DIN rail,
  free (like a supply or load) or US breaker space; *Offered in* picks European or US panels; *Poles repeat* sets whether pole tiles
  go along the rail or down a column. Tick *has an on/off state* for a lever, *trips* for breaker or fuse behaviour; the label text
  (tokens such as `{curve}{In}`) is what the label strip shows.
* **Poles:** *Fixed layout*, *Choose a configuration* (tick which of 1P, 1P+N, 2P, 3P, 3P+N, 4P are offered) or a *Free number of
  terminals* with a minimum, maximum and default (bus bars and terminal blocks).
* **Inside the module** (role *module*): which terminals are joined, the switches and the inputs, below.

### Parameters

Each parameter becomes a field in the properties panel. Choose its key, label, type (choice, number, text, yes/no), section
(configuration or rating), default, an optional *show only when* condition such as `phases>=2`, and for choices the options (value,
label and an optional colour for `{{param#hex}}` tokens). The simulator reads a fixed set of keys: `In`, `Un`, `P`, `cosphi`,
`phases`, `curve`, `IdN`, `type`, `Icn`, `Uc`, `feeder`, `role` and `count`.

### Switches, inputs and joined terminals of a module

* **Joined terminals:** groups of terminals that are one conductor (a bar, or top joined to bottom per column).
* **Switches:** a module can have any number of internal **switches**. Each has a name and a **changeover contact** made of two lists of
  terminals: the **NO contact** (normally open) joins its terminals while the switch is **actuated**, the **NC contact** (normally
  closed) joins its terminals while the switch is **released**. Fill only one list for a plain NO or NC contact (the badge shows
  **NO**, **NC**, or **CO** when both are used). The same terminal in both lists is a **common terminal**: actuating switches it from
  the NC terminal to the NO terminal. A tripped module opens all of its contacts. Shapes can follow a switch (*Shown when*), which is
  how you build indicator lights.
* **Inputs:** an input is a terminal that **operates switches when it is energised**, like the coil of a relay or contactor: choose the
  **input terminal**, an optional **return terminal** and the **switches it operates**. It is energised when its terminal carries a
  live phase (with a return terminal, also the neutral or another phase there). The mode decides what energising does:
  * **Follow the input:** the switch is actuated for as long as the input is energised (relay, contactor),
  * **Toggle on each rising edge:** every time the input becomes energised the switch changes position and stays (impulse relay),
  * **Set** / **Reset:** becoming energised actuates / releases the switch and it stays (the two coils of a latching relay).

On a placed module the properties panel lists every switch with a checkbox (actuated or released) and shows whether a contact is
closed. Every input has a drop-down for how **this device** reacts; the module's own mode is marked *(default)*. In simulation mode you can
**click a switch on the module** to flip just that switch.

![A placed module with its input modes](images/module-instance.png)

**Indicator lights:** *Change colour when* turns a shape into a light. While its condition holds (a switch actuated, an input
energised, tripped, carrying current ...) the shape is drawn with the **Active fill** instead of its normal fill.

![Change colour when, with the active fill](images/indicator-light.png)

### Saving, sharing and the library

**Save to project** stores the device inside the `.ec` file and adds it to the **Custom modules** group of the palette, where the pencil
edits it, the clone button copies it (*X copy*, *X copy 2* ...) and the bin deletes it (devices that use it are removed too). Changing a
saved device updates every placed copy; wires to connections that no longer exist are dropped.

**Export modules...** writes a `.ecm` file; **Import modules...** accepts a `.ecm` file or a whole `.ec` project and lets you choose
which to add (ids and names are made unique). Module files of earlier versions (with SVG artwork) are not read.

The app ships a **Module library** with ready-made modules (a fused distribution block, a pushbutton contact block, a changeover
selector, a control relay, an impulse relay) and the products of **Schneider** (Easy9 and Resi9 devices, Acti9 contactors, impulse relays
and meters), **Waveshare** (ESP32 / RP2350 relay, input and CAN / RS485 controllers), **Shelly** (the Pro series for the DIN rail, each
hardware revision a module of its own, so pick the one on the label), **Gledopto**, **Mean Well** and **Ubiquiti**. They are read-only; the copy
button turns one into an editable project module. A placed unit carries the manufacturer and model for the equipment list of the exports.
Units are not all a whole number of modules wide (a Shelly Pro 1 is 19 mm); such devices sit right against their neighbours on the rail.
The relay modules are in the equipment catalogue example (a control relay, an impulse relay, and a relay whose lamp changes colour while its coil is energised).

## Lights in 3D

In the 3D view of a floor with lights, **Lights off / on** switches all its lights on (and off again): each lit light is a warm point light at its lamp with shadows, so walls and furniture shade the rooms realistically, and the lamp glows. In **walk mode** the general light drops to 12% (the *Ambient* slider changes it; the orbit view has its own setting), so only the lights that are on light the rooms and you can test their coverage, and **clicking a light switch** with the mouse turns the lights it controls on or off: the lights of its room and those of the lighting circuit it is wired to. At most 10 lights can be on at once (every one throws shadows). Lamps of the furniture library light too (floor lamp, table lamp, ceiling light, pendant, spotlights, LED strip): ceiling lamps go on and off with the switches of their room, a floor lamp or table lamp is switched by clicking it in walk mode, and *Lights on* lights them all. A ceiling light that was suggested as a light device lights through that device, not twice. In the furniture designer, *Gives light (a lamp)* with its height and power makes your own piece a lamp.

## Zones

Choose a zone kind, click to put the first corner (a ring), click the next corners (lines are drawn between them), and click the first corner again to close the zone (Enter closes it too, Esc cancels). Double-click a corner of a zone to remove it.

## Floor heating pipes, speakers and moved things

A piece of furniture marked *Built in* (the checkbox of the piece, and of its definition in the designer) does not move and nothing is laid in the floor under it: the kitchen units, a bath, a shower and a WC of the library are built in.

A water heated zone has a supply and a return connection on its edge (drag them along the edge). They are connection points of the plumbing of the floor plan: **Arrange connections** pipes both to the nearest plumbing panel (orange *Floor heating* pipes), and **Auto-route** puts them under the floor after the drains and before the water pipes, keeping out of the zones. The loop inside a water or cable zone is drawn as one closed loop that does not cross itself and has as few bends as possible (long straight runs, the way the room is long), opened at the connection so that the way in and out run side by side, with a no-go area or any zone inside it, the stairs and stairwells, and built-in furniture (kitchen units and the appliances in them, a bath, a shower, a WC) left free; its length goes into the parts list. A film zone shows the strips as they are unrolled from the connection side (the thick line): each strip is the roll width wide and a multiple of the cut length long (set both in the zone's properties), and stops before a no-go area, stairs or built-in furniture; *Connect on the next side* turns the connection side. A plumbing panel has a **Heat source** device (boiler or heat pump) to feed the heating pipes through two manifolds. Speaker circuits are routed to their speaker device like any other cable. When something is moved so that a route no longer reaches it (an outlet, a fixture, a panel) or the wall a route ran in is gone, the route goes back to a dashed link; auto-route it again.

## The twelve stages

![The stage bar](images/stages.png)


The bar under the toolbar guides a project from the empty plan to the export: **1 Floor plan, 2 Roof, 3 HVAC, 4 Furniture, 5 Plumbing devices, 6 Plumbing panel, 7 Electrical devices, 8 Electrical panel, 9 Solar, 10 Connections, 11 Routing, 12 Review**. A new project starts in stage 1. Each stage is **one workspace with everything it needs at once**: the stage decides what is shown, and there are no workspace tabs to switch (only *Free editing* shows the Panel / Floor plan / Plumbing switch again). The left palette shows only the tools of the stage, with a short hint and what it asks for (ticked when done). **Continue** goes on, and asks first if the stage is not done; **Back** or a click on any stage goes back at any time. Going back removes nothing: what you did in later stages stays (not shown, in 2D and in 3D, until you get there again; what was made in earlier stages is always shown), and when you change walls, openings or furniture the suggested devices follow (moved suggestions move, accepted outlets move with them). A badge counts what is still open from earlier stages and jumps to the first.

**What a stage leaves out.** The window shows only what the stage uses. The toolbar has the tools of the stage (the wall, door, window, stair, shape and scale tools in stage 1, the equipment and the heating zones in 3, furniture in 4, outlets and the panel in 7, the cable tool in 10, optimize in 11). The **Project** list of panels and the **Modules** menu are for stage 8, the **Export PDF** button for stage 12 (and the electrical panel), adding or deleting floor plans and the layers for stage 1, the panels to place for stage 7 and the **Review** list for stage 12. *Free editing* shows everything.

**What is see-through.** In a stage the things that stage makes are solid, the cables and pipes are always solid, and what earlier stages made (walls, furniture, outlets ...) is faded so that the cables and pipes can be seen through the building, in 2D and in 3D; what later stages make is not shown. Every kind of thing can be set to Show, Fade or Hide in the **View** menu (and with the eye buttons of the palette), and the setting is kept **for each stage** in the project file; *Reset* goes back to the usual for the stage. Walking in 3D shows the walls, furniture and switches solid. Free editing shows everything solid.

- **2 Roof** is the roof of the building, from above and in 3D: see *Roof* below.
- **3 HVAC** is heating, cooling and ventilation, after the walls and before the furniture. Place the equipment from the *HVAC* list: air-to-water heat pumps (outdoor unit, and the indoor hydraulic unit), ventilation units with heat recovery (floor standing, or in the ceiling), ceiling diffusers and extract valves, wall grilles, wall fans and duct fans, the outside air intake and exhaust hoods, air conditioners (wall unit, ceiling cassette, outdoor unit) and panel radiators. The **floor heating zones** (cable, film, water, no-go) are drawn here too. *Suggest devices* outlines the connections each piece needs: the four ducts of a ventilation unit (fresh air, supply, extract, exhaust), the heating flow and return of a heat pump or radiator. Accepted ones are the starting points of the ducts and pipes made in *Connections*: supply and extract ducts form a tree from the ports of the unit (sized by how many diffusers lie beyond: Ø100 to 250 mm), heating pipes go from each connection to the plumbing panel. In *Routing* the ducts are laid in the ceiling void (spiral steel, smooth PVC/PP, flexible or insulated duct to choose from). A unit's power, condensate drain and, when it has one, its **Ethernet port** (the *Ethernet* choice of the piece: ventilation units, heat pumps and air conditioners) are suggested in the plumbing and electrical stages like any other need: the network outlet comes with the electrical suggestions and is connected to the media cabinet in *Connections*. **The air is worked out:** every end has an airflow in m³/h (a diffuser 30, a wall fan 60; change it in the properties of the connection: click its dot on the plan), the ventilation unit gives its airflow and pressure (set on the piece), and the ducts are sized so the air stays under 3.5 m/s. The properties of a duct show its flow, speed and pressure loss, and the Review warns about ducts over 5 m/s, a run the unit cannot push through, supply and extract out of balance by more than 10 %, and a unit that is too small. A **duct fan** has an in port (towards the rooms) and an out port (towards the unit): the rooms beyond it hang on its in port and the fan adds its pressure. Ducts can be round (spiral, smooth, flexible, insulated), **rectangular** (with a height) or **flat** (204 x 60 mm); the parts list counts the duct by size, the bends, tees and reducers, and a spigot with a clamp at each connection. The connections of the equipment are dots on the plan that can be selected, resized and removed. Heating pipes of heat pumps and radiators keep out of the floor heating and no-go zones. **Central radiator heating:** place radiators (panel radiators of type 11, 21, 22 or 33, column radiators by the section, towel radiators) in the rooms and a **furnace** (gas, oil or pellet, floor standing, or a wall hung boiler) with a **chimney** (flue shaft) beside it; on every floor the chimney continues, place one at the same spot on the floor above. On a plan without water floor heating, *Arrange connections* makes the radiators one two-pipe tree (a supply and a return, joined with tees) to the plumbing panel, and the pipes are sized by the heat they carry at a 20 K difference (under 0.8 m/s); the furnace is the heat source connected to the same panel. **Heating of the rooms** in the palette sets how well the building is insulated (110 W/m² for an old building down to 25 W/m² for a passive house) and lists for each room what it needs against what its radiators and floor heating zones give. The Review warns about a habitable room without heating while others have it, a heating that gives less than 80 % of the need, a furnace with no chimney within 3 m, a chimney that stops under a floor, and a furnace too small for the building.
- **4 Furniture** places furniture and appliances.
- **5 Plumbing devices** works on the plumbing plan, which also shows the walls, the furniture and the suggested water and drain connections: suggest, accept, clear or bring back the plumbing suggestions, click a suggestion to accept or reject it on the right, place the *Waste exit*, fixtures, junctions and the plumbing panel on the plan, and draw pipes by hand. The plan and the pipe tools are one view.
- **6 Plumbing panel** is the plumbing panel editor: the valves, manifolds, filters, meters and pumps. *Open the panel* on a panel on the plan comes here.
- **7 Electrical devices** is the floor plan with the outlet tools (sockets, switches, lights, network, TV, fibre), the electrical suggestions and the electrical panel to place on the plan.
- **8 Electrical panel** is the panel editor: the breakers, RCDs and other devices on the rails and the wires between them.
- **9 Solar** puts solar panels on the roof (see *Solar*).
- **10 Connections** and **11 Routing** work on the floor plan and see the cables and the pipes together.
- **12 Review** lists what is open and exports.

## Roof

![The roof from above, with its measures](images/roof.png)

![The roof in 3D](images/roof-3d.png)


The **Roof** stage (2) draws the roof of the building over the walls of the top floor, in 2D from above and in 3D.
* **From a shape:** *Roof from a shape* in the palette draws a flat, mono pitch, gable or hip roof over the outer walls with a pitch and an overhang. The heights follow from the pitch.
* **From a picture:** *Upload picture...* puts a top-down photo or drawing under the roof; the *Scale* tool sets its scale from a length you know (click both ends, type the real distance), and its position is in the properties. The *Surface* tool draws a roof surface by clicking its corners (corners snap to other corners and line up with them; click the first corner or press Enter to close it).
* **Real measures:** select a **surface** to set its pitch (degrees), make it flat, name it, and see its true area and the direction it runs off to (it is coloured by direction); select an **edge** to type its real length along the slope; select a **corner** to move it or type its height above the eaves. The eaves are at 0 and stay; the other heights are worked out from the pitches and lengths (least squares: measures that do not fit are reported, not hidden).
* **In 3D** click two corners (of different surfaces) and type the distance you measured between them: the dashed blue line is a measure that cannot be seen from above, and it decides the heights of those corners.
* A chimney of the top floor goes up through the roof, 0.6 m above it.

## Solar

![Solar panels with their strings, and the power at noon](images/solar.png)


The **Solar** stage (9) puts solar panels on the roof drawn in the Roof stage, wires them to inverters, places the house on the map and shows what the system gives at any time of the day and the year. It has two workspaces, switched at the top of the palette: **Roof** (panels and wires, from above or in 3D) and **Inverters on the floor plan** (the inverter, battery and AC box stand on the plan like furniture, in the *Solar* list; each gets its power and network connections suggested in the electrical stage like any appliance, which is the AC cable to the electrical panel).
* **Panels:** *Fill surface* fills a roof surface with rows of panels (choose the model, portrait or landscape, and the free edge); on a **flat roof** the panels stand on racks with a tilt and a direction, and the rows are spaced so that a row does not shade the next with the sun 20° high. *Panel* adds a single one; select to move (drag) or delete (Delete). Models: mono 380 to 520 W with their voltages, currents and temperature coefficients.
* **Wiring:** *String* wires panels in series, in the order clicked, to an input (MPPT) of a **string** or **hybrid** inverter (choose the inverter and the input in the palette, then *Finish string* or Enter); strings on the same input are in parallel. *Microinverter* puts a 1, 2 or 4 panel microinverter under the panels clicked and sends its AC to an AC box or a hybrid inverter. The checks list a string whose voltage is too high in the cold, too low in the heat or outside the voltage window of the input, too much current, a string over roof surfaces that face different ways (the shaded one holds back the rest: use microinverters), panels connected to nothing, microinverters on a branch bigger than 16 A, a battery without a hybrid inverter, and an inverter much smaller than its panels. The parts list gets the panels, the microinverters and the DC cable of every string.
* **Where the building is:** the latitude and longitude, how the plan is turned (the compass slider: 0 means the top of the plan is north), the time zone and the reflection of the ground. *Show an online map* (off by default; it loads the map tiles from openstreetmap.org only when you turn it on) shows the house outline at its real size and angle on a map, and a click on the map sets the place.
* **The moment:** pick a day and a time and every panel is coloured by what it gives (dark blue: nothing, green: its rating; a red ring: in the shade), in 2D and in 3D, where the sun stands in the sky. The right panel gives the sun's height and direction, the AC power, the curve of the day with its energy and, with *Calculate the year*, the energy of every month.
* **How it is worked out:** the sun position follows the NOAA solar equations; the light is a clear-sky model (the thin air at the horizon dims the sun) scaled by the *Weather* setting (clear sky, or an average year, which gives about 1000 kWh per kWp in central Europe); a tilted panel gets the direct light by its angle to the sun plus the sky and the reflection of the ground; the roof, the chimneys and the panels in front shade it; the cell temperature lowers the power; the weakest panel of a string sets its current; strings outside the voltage window give nothing; an inverter limits its output (and a hybrid inverter's battery takes what is above a base load of 400 W). It is an estimate for planning, not a forecast: there is no weather data in the program.

## Plumbing panel: real parts

![The plumbing devices with their pipe ends](images/plumbing-ends.png)


The plumbing panel is built like the real board. Its **size** (width x height x depth, mm) is set in the properties of the panel (standard sizes or your own); the board is drawn at that size, and a part that stands further out than the panel is deep gets a warning. Every device has its real size and a real connection on each port: a **thread** (ISO 228 "G" sizes, round = male, square = female), a **press end** for PEX, copper or stainless pipe, or a **drain socket**. Hover a port to see which.

- **Parts that fit snap together.** Drag a part next to one it screws into (same thread size, male into female): it snaps on, a joint is made, and the parts then move and turn as one (Alt + drag takes a part off, *Detach* in the properties does the same). The same works in the **3D view** of the panel (stage 4, 3D): drag the parts on the board.
- **Brass connectors** are in the palette: nipples (G 1/4" to 2", in the usual lengths from 30 to 300 mm: the length sets the distance between two devices), couplings, reducing bushes and sockets, unions, caps and plugs, and **press adapters** (brass thread to a PEX, copper or stainless pipe end).
- **Pipes go on press ends.** A pipe to a threaded port is refused with the reason: put a brass to press adapter on it first. **Fit adapters to the pipes** in the palette screws an adapter on every pipe that ends on a thread.
- **Big equipment is a floor plan object.** Water heaters, storage tanks, softeners and heat pumps do not fit in a panel: place them from *Climate* in the furniture of the floor plan (they come with their cold, hot, power and drain connections). The panel keeps what fits on a board: valves, manifolds, filters, meters, small pumps and vessels.
- **Manifolds** can have a valve on every outlet: *Manual valves* (a handwheel each) or *Electric valves* (a thermal actuator each, drawn as a load of about 2.5 W per outlet in the electrical panel, at 24 or 230 V). *Closed outlets* lists the outlet numbers that are shut: they pass no water in the simulation.
- **The waste exit** has a drain diameter (32 to 315 mm, usually 110) in its properties.

## Review and export

![The review](images/review.png)


The **Review** group of the floor plan palette (stage 12) lists what is still open on the floor plan, each with the stage it belongs to: no walls yet, a heating zone without thermostat, suggested devices not accepted or rejected, outlets not connected to a cable, cables that end at no panel, fixtures without a pipe, drains that reach no waste exit, and links that are not routed yet. Click an entry to select the thing in the plan. The list shrinks as you work; it does not stop you from exporting.

**Export parts list (CSV)** saves one table of the whole project: outlets by kind, cables by type with their metres as routed, pipes and fittings, furniture and appliances, and heating zones with their area. The **View** menu has Show / Fade / Hide for walls, heating zones, furniture and suggested devices next to the layers, outlet kinds and cable kinds.

## Wiring tools

The properties of a panel (nothing selected) have a **Wiring** section:

* **Unroute all** removes every wire of the panel (undo brings them back).
* **Bunch the wires** (N and PE, EU panels): the automatic router runs the wires of a type side by side, each in a lane of its own, along the **left** or **right** side of the panel instead of spreading them over it (by default N on the left and PE on the right; *Off* routes them freely). The type comes from what the wire carries, or from its ends (an N or PE terminal or bar) when it is not connected to a source yet.
* **Auto-route N** and **Auto-route PE** do this for the wires that are there now and fix their lanes (so they stay where they are when the panel changes). Wires that span more of the panel get the lanes nearer the edge so the lanes do not cross. The N or PE wire end of every floor plan device that has no wire yet is connected to a free spot on a bar of that kind first (the bars along the top or bottom edge of the panel, the one on the side the cable comes from if it has room; each end takes the nearest free spot). Wires you drew with bends of your own are replaced.
* **By cable entry** puts each device on the side of the connection point its cable enters at (see *Top and bottom connection points* in the floor plan chapter): lighting above the enclosure, everything else below, unless a circuit says otherwise.
* **Place above / below** puts the devices that come from the floor plan (the circuits) in a grid above or below the enclosure, as wide as the enclosure (a row that does not fit wraps into the next one, the gaps between the columns carry the cables). New floor plan devices are arranged in this grid automatically.

A wire leaves its terminal straight out of the device, to just beyond its edge, and bends only there, so terminals at different heights (the two rows of a Shelly Pro, for example) connect cleanly. A **floor plan device** (and the grid supply) has one **cable** that runs from it to the edge of the panel (a lone cable on a side enters at the far left, the middle or the far right, whichever is nearest to its device) (the wires inside it are not drawn). The cable ends inside the panel in its **wire ends**, one for each terminal of the device (L1, N, PE ...), coloured by conductor; you connect wires to those ends like to any terminal.

## US load centers

Add one with the **+** next to *Project* > **Load center (US)**. A project can mix DIN-rail and US panels; the palette
shows the equipment that belongs to the open panel.

![US load center](images/us-panel.png)

* **Layout:** two columns of breaker spaces either side of the bus, numbered the NEC way (left column odd, right column
  even, counting down). Bus phases alternate down the panel (A, B, A, B...), so a 2-pole breaker takes two spaces of one
  column and gets both legs. Set the spaces per column and the bus (split-phase or three-phase) in the panel properties.
* **Breakers:** plug-on 1-, 2- and 3-pole breakers with ratings from 15 to 100 A and the types Standard, AFCI, GFCI and
  AFCI/GFCI. They sit in the spaces (drag between spaces and columns), take their line side from the bus automatically,
  and you wire only the **load terminal**, which faces out of the panel.
* **Main breaker** (2 or 3 pole): wire the **utility service** to its top lugs; it feeds the bus.
* **Neutral and ground bars:** wire neutrals and equipment grounds to their terminals.
* **Utility service:** split-phase 120/240 V or three-phase 208Y/120 V, 100 to 400 A.
* **Loads:** 1 phase (120 V), **2 phase** (240 V line-to-line, e.g. ranges, dryers, air conditioners) or 3 phase (208 V).
  The load's voltage is automatic per panel type; type a voltage to override it.
* **Wires:** black (A), red (B), blue (C), white (neutral), green (ground); wire size in **AWG**. The colours of the phases
  can be changed in the project properties.
* **Markings:** breakers show their space numbers (`1`, `2,4`), the main shows `MAIN`, the bars `N` and `G`.
* **PDF:** a **panel schedule** page lists circuit, poles, breaker, description, wire gauge and the simulated load as a
  percentage of the breaker rating.

## URL options

Append these to the address to share or reproduce a view:
`#sim` (simulation on), `#panel=2`, `#z=2&x=-300&y=-100` (zoom and pan), `#select=item:3` (or `wire:N`, `rail:N`),
`#export` (open the export dialog), `#floor` (the floor plan workspace), `?layout=mobile|desktop`. The hash options can be combined with `&`.

## Troubleshooting

| Problem | Cause / fix |
| --- | --- |
| A circuit does not show up in the panel | The cable has to end at the panel: finish the circuit by clicking the panel marker (or choose the panel in the circuit's properties). |
| "No free space on the DIN rails" | Lengthen a rail, add a rail, or remove something. |
| Changing the poles of a device is refused | Not enough free modules to its right. Move neighbours or lengthen the rail. |
| Some wires disappeared after reducing poles | Wires to terminals that no longer exist are removed (you get a message). `Ctrl+Z` undoes it. |
| A pilot light does not light | Its top terminal must be on exactly one live phase and its bottom terminal on neutral, and the circuit must be energised. |
| A load shows "Not powered" | It needs both a live phase (`L1`) and neutral (`N`) connected through closed devices. A 3-phase load needs three different phases. |
| PDF text looks different from the screen | Intended: PDF text uses the embedded Liberation Sans font. |


## Mounting rules

Sockets, switches, outlets, lights and the ends of pipes follow rules, and the suggestions are placed by them: every one is on the face of a wall (never in the air), at least 100 mm from the end or corner of its wall and from the frame of a door or window, and clear of the other plates and pipe ends (a row of sockets is as wide as its count of plates); the lights of a ceiling are at least 400 mm apart and 150 mm from the walls (a socket by the data outlet of a ceiling unit only 150 mm). Accepting a suggestion slides the outlet along its wall to the nearest place that obeys them. The review lists what still breaks them (for example after you moved something by hand).
