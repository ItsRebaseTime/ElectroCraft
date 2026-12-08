# Example projects

Every `.ec` file in this folder is an **example project that ships with the app**. They are in the examples menu (the download
button in the toolbar, *Example projects...* in the phone menu) under a name made from the file name (`us-sample-house.ec` is
"US sample house"), and each is bundled as a chunk of its own that is loaded only when it is opened.

* **The default example** is what the app opens on a first start (when the browser has no autosaved work). It is the file named in
  `DEFAULT_EXAMPLE` in [src/io/examples.ts](../../io/examples.ts): `apartment.ec`. If that file is missing the first example in the
  menu is used.
* **Opening one from a link:** `?example=<file name without .ec>`, e.g. `https://.../?example=us-sample-house` (it wins over
  the autosaved work).
* **Adding or changing one:** make the project in the app, **Save as** a `.ec` file into this folder (or overwrite one), and
  reload. No code changes; `npm test` checks that every file loads without warnings, that its wires end at terminals that exist and
  that the floor plans and panels agree.
* The pictures the floor plan examples were drawn on are in [docs/examples](../../../docs/examples) (`apartment-floorplan.png`,
  `floorplan-sample.png`); the picture is stored inside the project file, so they are only the sources.
* The documentation screenshots (`node e2e/screenshots.mjs`) are taken from these files; the end-to-end tests start from
  `sample-house.ec` (see `e2e/fixtures.mjs`), so keep that one as it is.

| file | what it shows |
| --- | --- |
| `apartment.ec` | the default: an apartment with a floor plan, every kind of outlet, a three-phase board and a media cabinet with a patch panel; its walls, doors and windows are traced from the picture, so the 2D / 3D switch shows the apartment as a building. Brought into the stage workflow by `exampleModern.test.ts` (`WRITE_EXAMPLES=1`): furniture in its rooms, a water heated living room floor and a film heated bathroom, and every cable and pipe routed inside the walls, under the floor and above the ceiling; it opens in free editing, on the panel |
| `house-floorplan.ec` | a smaller house of two floors with a floor plan, its walls, doors and windows traced for 3D, a plumbing panel and a stack for the waste; like the apartment it is furnished, heated and routed with the stage tools; it opens in free editing |
| `modern-house.ec` | a house made with the ten stages of the workflow (built by `exampleModern.test.ts` with `WRITE_EXAMPLES=1`): an arc wall, a water heated floor with a no-go hole and a film heated bathroom with its thermostat, 19 pieces of furniture, a ventilation unit with heat recovery with its supply and extract diffusers and wall hoods, a heat pump with Ethernet and its heating pipes, suggested devices accepted, the connections arranged and everything routed inside the walls, under the floor and above the ceiling; it opens in stage 10 (review) |
| `sample-house.ec` | a flat (single phase) and a workshop (three phase) |
| `us-sample-house.ec` | a US load center, split-phase |
| `equipment-catalogue.ec` | every built-in device and shipped module: a *Generic* panel (the basic devices in their pole configurations, the module library, N / PE bars and a patch panel), a *Generic US* load center, and one panel per manufacturer folder of the module library (*Shelly*); a **Showroom** floor plan with every piece of furniture and equipment in one large room (rows by category, each named); and a **Plumbing components** plumbing panel with every plumbing device in rows by group. The two are made by `catalogueShowroom.test.ts` (`WRITE_EXAMPLES=1 npx vitest run src/model/catalogueShowroom.test.ts`) and the tests fail when a furniture definition or a plumbing device is missing from them |
| `multi-section-board.ec` | two enclosures side by side with N and PE bars |
| `custom-module.ec` | a project with a custom module |
| `relay-circuits.ec`, `relay-indicator.ec` | relay and impulse relay modules in demo circuits |

**The catalogue must stay complete.** (After adding furniture or a plumbing device, run the generator above.) `npm test` fails when a built-in device or a shipped module is missing from
`equipment-catalogue.ec`, or when a manufacturer folder has no panel of its own (a panel named like the folder, holding every module
of it). After adding a module or a manufacturer, open the catalogue, add the new devices (to the *Generic* panel, or to a new panel named
after the folder) and save it over the file.
