# Plumbing

HomeCraft plans the water of a house the way it plans the electrics: fixtures and pipes on the floor plans, and a **plumbing
panel** (a manifold board) where everything arrives. Pipes are metric (outer diameter in mm). Open the **Plumbing** workspace in the
toolbar; the left list switches between **Plan pipes** and **Plumbing panel**.

## On the plan

* **Devices:** the plan has only three kinds, the points where pipes end: a **valve** (one supply, cold or hot), a **faucet** (cold and
  hot, or cold only) and a **siphon** (the trap, for the waste). Their connections are drawn as small coloured dots: cold (blue, left),
  hot (red, right) and waste (brown, bottom). Say what is **connected to** a device (wash basin, kitchen sink, shower, bath, WC, bidet,
  urinal, washing machine, dishwasher, utility sink, outdoor tap, floor drain, or *Other*): the usual pipe diameter, valve (or trap)
  type, flow and height follow, new pipes to the device take that diameter, and the pipes already there are resized when the appliance
  is changed. Each of them can be set by hand in the properties for an unusual appliance. The valves, taps and traps are in the parts
  list. A basin is a faucet and a siphon placed under it; files from before this are converted that way.
* **Pipes: link first, route afterwards.** Choose the service (cold, hot, waste), the material and the diameter, pick the **Pipe**
  tool, click a free connection and then the connection, junction, plumbing panel or **pipe** it goes to. This only *links*: a thin
  dashed straight line, in 2D and in 3D. A pipe that is started or ended on a pipe splits it with a **junction**, so a pipe can branch as
  many times as needed: that is how one trunk feeds a whole bathroom. The button **Route N linked pipes** then designs the paths: right
  angles, few bends, walls crossed as rarely as possible, and branches running along the pipes of the same service that are already
  there. The **drains are routed first** (fed by gravity, they take the straight ways), and a drain never crosses a drain. Select a pipe to drag its bends (a middle dot adds one); in 3D, select it and drag
  the white balls on its bends.
* **Junction, valve, meter, check valve, clean-out:** click a pipe with one of these tools to put it in the line. A valve opens
  and closes with a double-click. Meters exist for cold water, hot water and for waste (a flow meter in a drain).
* **Crossings:** pipes (and the cables) never pass through each other: where two cross they **loop over**, as the wires do, in 2D and
  in 3D (the plumbing view shows the cables faintly and the electrical view the pipes). A drain never goes over: it cannot go up and
  over, so the thinner pipe or the cable goes over it.
* **Waste exit:** where the waste leaves the building (the sewer, a septic tank, a soakaway). It is its own point on the plan and needs
  no plumbing panel: pipe the drains straight to it. A plumbing panel may also take waste, as an option: a waste pipe from the panel to
  the exit (or to a junction on another drain) is the waste leaving the panel, and the water simulation treats its connection in the
  panel as a drain (set *Waste leaves the panel here* on it when it does not go to an exit). The overview warns of a fixture whose
  waste goes neither to an exit nor to a panel.
* **A stack between floors:** a waste exit on an upper floor can hand its waste on to the exit of a lower floor (the *Goes on down to* field
  of the exit): the 3D view and the parts list then carry a stack (pipe and two bends) straight down along the wall to it.
* **Plumbing panels:** add one with the plus next to *Plumbing panels*, then click the plan. The supply and the waste can be in
  different places of the house: use several panels. A panel can stand on several floors; the one on the lowest floor is the panel, the
  markers on the others are **risers** (dashed): the pipes of that floor run on, down or up, to it, and the parts list counts that
  run.

Pipes must match their connection (a waste pipe cannot go to a cold connection), and a connection takes one pipe: branch with a
junction instead.

## Pipe ends at the devices

Every connection of a device has an **end**: where the pipe comes out of the wall (see *Wall layouts* in the user guide). The end says what stands
out of the wall (a female wall elbow for a valve or a mixer, a male nipple for a water heater or a furnace, a waste socket, a duct spigot), its thread
(G 1/2" for a 16 mm pipe, G 3/4" for 20 mm and for washing machines and water heaters, G 1" for 26 mm and for furnaces and heat pumps) and its
diameter, and where it is: a **mixer** (hot and cold of one faucet) has its hot end 75 mm to the left and its cold end 75 mm to the right of the
middle of the device as you face the wall (150 mm apart, the EU habit). The routes of the hot and the cold pipe start at these two places, the
fittings are in the parts list, and the wall layout sheets can show them with their dimensions. You do not have to place them: when the water and drain connections of a piece of furniture are suggested (the plumbing stage), the hot and the cold of a mixer come 150 mm apart, hot on the left, around the middle of the piece, each with the fitting (thread and diameter) in its note; accepting them makes the device with these ends, and the sheets dimension them from the wall.

## Materials and joints

| Supply (cold / hot) | Waste |
| --- | --- |
| PEX-a, PEX-Al-PEX multilayer, PE-RT, PP-R, copper (EN 1057), stainless steel 316L, PVC-C; cold only: PVC-U pressure, PE 100 | PVC-U waste (EN 1329), PP push-fit (HT), HDPE, cast iron SML, PVC-U sewer SN4 |

Each material lists its outer diameters and its joints: press, compression, crimp, solder, socket fusion, electrofusion, solvent
weld, push-fit, threaded (BSP), flanged, rubber-ring socket and no-hub clamp.

## Parts list

The properties panel lists everything the drawing needs, with a CSV download: pipe by material and diameter (lengths from the plan
scale), **bends** of every angle found in the routes (15, 22.5, 30, 45, 60 and 90°), **tees** (a **wye 45°** on a drain), crosses,
**reducers** where a branch is smaller, **transition adapters** where a branch is another material, connections to fixtures and to
the panel, valves and meters, and the devices of the plumbing panels.

## The plumbing panel

Every pipe of the plans that ends at a panel appears in it as a **pipe from the plan** device; connect its port to the devices of
the panel. Click a port, then another port, to join them with a pipe (its service follows the ports; its material and diameter are
the ones chosen on the left). Double-click a valve to open or close it, **R** turns a device.

| Group | Devices |
| --- | --- |
| Supply and drain | water supply (mains, well, rain tank, booster), waste outlet (sewer, septic tank, pump pit, soakaway) |
| Valves | ball valve, check valve, backflow preventer, pressure reducing valve, **electric valve** (motorised or solenoid), thermostatic mixing valve, 3-way diverter |
| Collectors | manifold (2 to 12 outlets), waste header |
| Bends and fittings | bend (90, 60, 45, 30, 22.5, 15°), tee, wye, cross, reducer, adapter (pipe to pipe or to a BSP thread), union / coupling, end cap |
| Filters and treatment | sediment, carbon and self-cleaning filters, Y-strainer, UV steriliser, water softener, **electromagnetic descaler**, dosing unit |
| Meters and sensors | cold, hot and waste meters, electronic flow sensor, pressure gauge |
| Heating and pumps | water heater, booster pump, circulation pump, expansion vessel, storage tank |
| Waste | trap, clean-out, backwater valve, grease separator, sewage lift pump |

**Show the water** lights the pipes that have water from a supply and animates them. The demand of each arriving pipe (what the
fixtures beyond it use, reduced as it gets unlikely that all run at once) is traced through the open valves to a supply, or for
waste to an outlet or to a waste pipe that leaves the panel, and added to every pipe and device on the way: meters show what passes them. The panel warns about a pipe
nobody supplies or drains (a closed valve, a switched-off heater), a port with no pipe, and a supply pipe that is too thin (over
2 m/s). Pressure drop is not calculated.

### Powered devices and the electrical panel

Electric valves, pumps, the heater, the descaler, the softener, the UV unit and the waste meter need power. Each one is a **load
in an electrical panel** (the one named in its properties, else the first), kept in step like the loads made from the floor plan:
move or delete the plumbing device and the load follows; wire it in the electrical panel. A 24 V valve needs a power supply, which you
add there. An electric valve is open while it has power (or, set to *normally open*, while it has not).

## In 3D

In 3D the pipes never hang in the air, like the cables: away from walls a pipe lies on the floor (or the ceiling, for a run that
high); where it passes a wall it follows the wall face at the height of its service, one pipe radius off it; it rises to the
connection of a fixture, and the panel hangs on its wall. Junctions, valves and exits sit on the wall face too.

The 3D view shows fixtures as blocks, pipes as tubes the width of their diameter (cold at 35 cm, hot at 50 cm, waste near the floor)
with drops to the connections, junctions as balls, and the plumbing panels. Risers run between the floors.

## Files

Plumbing is saved in the project: `floorPlans[].plumbing` (`fixtures`, `nodes`, `pipes`, `markers`) and `plumbingPanels`. See the
[project file format](project-file-format.md).
