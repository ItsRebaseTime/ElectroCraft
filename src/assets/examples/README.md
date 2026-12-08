# Example projects

Every `.ec` file in this folder is an **example project that ships with the app**: three homes and the equipment catalogue. They are in the
examples menu (the download button in the toolbar, *Example projects...* in the phone menu) under a name made from the file name
(`old-house.ec` is "Old house"), and each is bundled as a chunk of its own that is loaded only when it is opened.

* **The default example** is what the app opens on a first start (when the browser has no autosaved work). It is the file named in
  `DEFAULT_EXAMPLE` in [src/io/examples.ts](../../io/examples.ts): `apartment.ec`. If that file is missing the first example in the
  menu is used.
* **Opening one from a link:** `?example=<file name without .ec>`, e.g. `https://.../?example=old-house` (it wins over the autosaved work).
* **The homes are built by code**, not drawn by hand: [src/model/examples](../../model/examples) draws the walls, doors, windows, furniture
  and roof of each home in metres and then runs the stages of the workflow on it like a user would (suggest and accept the devices,
  connect, route, fill the panels). `WRITE_EXAMPLES=1 npx vitest run src/model/examples` writes the `.ec` files; the tests in the same folder check
  what is in them: nothing open in the review, no furniture where it cannot stand, every cable and pipe routed, every habitable room heated
  and by one kind of heating. `npm test` also checks that every file loads without warnings, that its wires end at terminals that exist and
  that the floor plans and panels agree.
* The documentation screenshots (`node e2e/screenshots.mjs` and `node e2e/screenshots-homes.mjs`) are taken from these files and from the retired examples kept in
  [e2e/fixtures](../../../e2e/fixtures) (the end-to-end tests start from those).

| file | what it shows |
| --- | --- |
| `apartment.ec` | the default: a one bedroom flat of 52 m2 (bedroom, bathroom, small kitchen, living room, hall) with radiators from a district heating unit, an electric hot water tank, a board and a media cabinet; everything routed inside the walls, under the floor and above the ceiling |
| `old-house.ec` | an old two storey brick house with a gable roof: a gas furnace in the utility room with its chimney through both floors and the roof, a two-pipe radiator system on both floors, a large kitchen with an island, dining room, four bedrooms, a bathroom with a bath and a shower room, a stair, a stack for the waste of the first floor |
| `modern-house.ec` | a highly efficient single storey house with a flat roof: 30 solar panels on racks with a hybrid inverter and batteries, an air to water heat pump with floor heating in every room as separate zones (a valve for each at the manifold), ventilation with heat recovery, a server room and a media panel, one large electrical panel, a garage with an EV charger, a home cinema, three bedrooms, a home office, a large bathroom, a large kitchen with an island |
| `equipment-catalogue.ec` | every built-in device and shipped module: a *Generic* panel (the basic devices in their pole configurations, the module library, N / PE bars and a patch panel), a *Generic US* load center, and one panel per manufacturer folder of the module library (*Shelly*); a **Showroom** floor plan with every piece of furniture and equipment in one large room (rows by category, each named); and a **Plumbing components** plumbing panel with every plumbing device in rows by group. The two are made by `catalogueShowroom.test.ts` (`WRITE_EXAMPLES=1 npx vitest run src/model/catalogueShowroom.test.ts`) and the tests fail when a furniture definition or a plumbing device is missing from them |

**The catalogue must stay complete.** (After adding furniture or a plumbing device, run the generator above.) `npm test` fails when a built-in device or a shipped module is missing from
`equipment-catalogue.ec`, or when a manufacturer folder has no panel of its own (a panel named like the folder, holding every module
of it). After adding a module or a manufacturer, open the catalogue, add the new devices (to the *Generic* panel, or to a new panel named
after the folder) and save it over the file.
