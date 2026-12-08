// Core data model. Everything in a project file (.ec) is plain JSON built from these types.

export interface Vec {
  x: number;
  y: number;
}

export type ParamValue = string | number | boolean;
export type Potential = 'L1' | 'L2' | 'L3' | 'N' | 'PE';
export type MarkingStandard = 'iec81346' | 'simple';

export type Category =
  | 'protection'
  | 'switching'
  | 'connection'
  | 'indication'
  | 'sockets'
  | 'sources'
  | 'loads'
  | 'custom'
  | 'library';

/** How the simulator treats a device. */
export type Role =
  | 'source' // energises its terminals (grid supply)
  | 'load' // consumes current between line and neutral terminals
  | 'protection' // pole-wise pass-through, can trip
  | 'switch' // pole-wise pass-through, manual on/off
  | 'meter' // pole-wise pass-through, reports current
  | 'terminal' // pole-wise pass-through, always closed
  | 'bus' // all terminals joined together
  | 'patch' // keystone patch panel: a grid of jacks, none of them joined
  | 'indicator' // lamp between phase (top) and neutral (bottom) terminal
  | 'module' // user-designed module: terminals sharing a net are joined inside
  | 'us_breaker' // plug-on breaker: its load terminal is fed from the panel bus by position (alternating phases)
  | 'us_main'; // main breaker: service entrance lugs feed the panel bus

export interface SelectOption {
  value: string | number;
  label?: string;
  /** Optional colour used by asset tokens such as {{color#hex}}. */
  hex?: string;
}

export interface ParamDef {
  key: string;
  label: string;
  type: 'select' | 'number' | 'text' | 'boolean';
  options?: (string | number | SelectOption)[];
  unit?: string;
  default: ParamValue;
  min?: number;
  max?: number;
  step?: number;
  /** Only show this parameter while the expression holds, e.g. "phases>=2". */
  show?: string;
  group?: 'config' | 'rating';
}

// ---------------------------------------------------------------- device art (outlines, faces and shapes, stored as JSON)

export type FaceName = 'front' | 'back' | 'left' | 'right' | 'top' | 'bottom';
export const FACE_NAMES: FaceName[] = ['front', 'back', 'left', 'right', 'top', 'bottom'];

/**
 * A vertex of an outline. The edge from it to the next vertex is a straight line, or a quarter circle (`arc`): +1 has its centre
 * on the left of the direction of travel (the arc bulges to the right), -1 on the right (it bulges to the left). Coordinates are
 * mm in the drawing of the face (u to the right, v down).
 */
export interface OutlinePoint {
  x: number;
  y: number;
  arc?: 1 | -1;
}
export interface Outline {
  points: OutlinePoint[];
}

/**
 * The outlines of a device in one configuration (a pole configuration such as `3P+N`, a number of terminals, or `default`) and its
 * size. Only left, top and front are drawn; right, bottom and back are their mirror images.
 * left: depth (u, back to front) x height; top: width x depth (v = depth from the front edge); front: width x height.
 */
export interface ConfigOutlines {
  w: number;
  h: number;
  d: number;
  left: Outline;
  top: Outline;
  front: Outline;
}

export type ShapeKind = 'rect' | 'circle' | 'text' | 'line' | 'polygon' | 'terminal';
/** once: where it is on the device; pole: repeated for every pole (at the pitch of one tile); stretch: scaled over all poles. */
export type ShapeRepeat = 'once' | 'pole' | 'stretch';

/** A shape on a face. Coordinates are mm in the drawing of the face. */
export interface DeviceShape {
  id: string;
  name: string;
  kind: ShapeKind;
  /** rect: top-left corner; circle, terminal: centre; text: the anchor point (on the baseline); line: the start. */
  x: number;
  y: number;
  /** rect: size; line: the vector to its end. */
  w: number;
  h: number;
  /** polygon: its corners as x, y, x, y ... relative to (x, y). */
  points: number[];
  /** circle, terminal: radius; rect: corner radius. */
  r: number;
  fill: string;
  stroke: string;
  strokeWidth: number;
  opacity: number;
  text: string;
  fontSize: number;
  anchor: 'start' | 'middle' | 'end';
  bold: boolean;
  /** Text: rotation in degrees about its anchor. */
  rotate: number;
  repeat: ShapeRepeat;
  /** Shown only while this holds: `on,!tripped,lit,kind==lamp ...` (see expr.ts). */
  show: string;
  /** While this holds the fill is `activeFill` (an indicator light). */
  activeWhen: string;
  activeFill: string;
  /** A looping animation of a shape in the flat view while it is shown (a load that is running). */
  anim: '' | 'pulse' | 'spin';
  /** A spinning shape turns about this point (mm, in the drawing of the face); 0, 0 = its own centre. */
  animX: number;
  animY: number;
  /** A connection point (kind terminal): its name (`top` / `bottom` for the poles of a DIN device), the way a wire leaves, the label. */
  terminal?: { name: string; dir: 'up' | 'down' | 'left' | 'right'; label: string; net: string };
}

export interface FaceArt {
  /** Colour of the face and of its outline. */
  fill: string;
  stroke: string;
  strokeWidth: number;
  shapes: DeviceShape[];
}

export interface DeviceArt {
  /** One pole tile (a fixed device: the whole device) in mm: the pole shapes repeat at this pitch. */
  tile: { w: number; h: number };
  /** By pole configuration (`1P`, `3P+N` ...), terminal count (`4`) or `default`. */
  configs: Record<string, ConfigOutlines>;
  faces: Record<FaceName, FaceArt>;
}

export interface EquipmentDef {
  id: string;
  /** The manufacturer of a shipped module (the name of its folder in the module library). */
  vendor?: string;
  name: string;
  description?: string;
  category: Category;
  role: Role;
  /** IEC 81346 / 61346 letter code used for automatic markings (F, Q, K, X, H, P ...). */
  designation: string;
  /** Key into the icon table (Material Design Icons). */
  icon: string;
  /** din = on a DIN rail (EU), us = in a US load-center breaker space, free = placed anywhere. */
  mount: 'din' | 'free' | 'us';
  /** Where a rail-mounted device can go: a DIN rail (default), a perforated mounting plate, or both. */
  mounting?: 'din' | 'plate' | 'both';
  /** Which panel types offer this device (default eu). */
  region?: 'eu' | 'us' | 'all';
  /** Poles repeat along x (default, DIN) or y (US breakers, stacked in spaces). */
  tileAxis?: 'x' | 'y';
  /** Terminals sit on the left of the art; mirror them to the right for the right-hand column / params.side = right. */
  mirrorTerminals?: boolean;
  /** The art carries its own text: no label strip under the device. */
  noStrip?: boolean;
  /** Not offered in the palette (the app creates it, e.g. from the floor plan). */
  hidden?: boolean;
  /** din only. 'config' = choose a pole configuration, 'count' = free number of poles/terminals, 'none' = fixed layout. */
  poleMode?: 'config' | 'count' | 'none';
  poleConfigs?: string[];
  count?: { min: number; max: number; default: number; label: string };
  params: ParamDef[];
  /** Device has a manual on/off state (lever, rotary knob, fuse carrier ...) */
  stateful?: boolean;
  /** Trips (or blows) when the simulated current exceeds the rating. */
  tripsOnOverload?: boolean;
  /** Label strip text, e.g. "{curve}{In}". */
  summary?: string;
  /** Network switches: ports, PoE and power options. */
  network?: NetworkInfo;
  /** Modules with internal connections: which terminals are joined, the switches and the inputs that operate them. */
  module?: ModuleLogic;
}

/** A data port of a network switch (the terminal of the same id is where its wire starts). */
export interface NetworkPort {
  id: string;
  label: string;
  kind: 'rj45' | 'sfp';
  /** Speed shown in the overlay, e.g. "1G", "2.5G", "10G". */
  speed: string;
  /** Centre along the width of the front panel, mm from the left. */
  x: number;
  /** Row of the front panel the port is in (0 = top; missing = 0). */
  row?: number;
  /** The port is on the back of the switch (`x` is then as seen from the back). */
  side?: 'back';
  /** PoE output on this port: standard (af = 15.4 W, at = 30 W, bt = 60 W) and the most it can deliver, in watts. */
  poe?: { std: 'af' | 'at' | 'bt'; maxW: number };
  /** The switch can be powered through this port (PoE input) from this power option. */
  poeIn?: boolean;
}

/** A connector on the back of a switch (power inlet, DC jack, USB-C, earth screw ...). */
export interface NetworkBack {
  kind: 'ac' | 'dc' | 'usbc' | 'ground' | 'reset';
  label: string;
  x: number;
}

/** How a switch is powered, and how much PoE power it can then give. */
export interface NetworkPower {
  id: string;
  label: string;
  /** internal PSU, external adapter, powered over PoE through a port, or USB-C. */
  source: 'internal' | 'external' | 'poe' | 'usbc';
  /** Total PoE output available with this power source (0 = none). */
  budgetW: number;
}

/** A network switch: footprint, ports (with PoE) and power options. Drawn from these numbers in the panel view and the overlay. */
export interface NetworkInfo {
  widthMm: number;
  depthMm: number;
  heightMm: number;
  /** Case colour. */
  color: string;
  ports: NetworkPort[];
  back: NetworkBack[];
  /** The first option is the default; the choice is stored in the device's `power` parameter. */
  power: NetworkPower[];
}

// ---------------------------------------------------------------- modules (stored in the project or shipped as .ecm files)

/**
 * How an input drives its target switches:
 * momentary = the switch is actuated while the input is energised; toggle = each time the input becomes energised the switch
 * changes position (and stays there); set / reset = the input becoming energised actuates / releases the switch (latching).
 */
export type InputMode = 'momentary' | 'toggle' | 'set' | 'reset';

/**
 * A module input (like a relay coil or a control input): when its terminal carries a live phase (and, if a return terminal is
 * chosen, the return terminal is on the neutral or another phase) the input is energised and operates the target switches.
 */
export interface ModuleInput {
  id: string;
  name?: string;
  /** The input terminal (a terminal id of the module). */
  terminal: string;
  /** Optional return terminal, like the second coil terminal; empty = none. */
  ref: string;
  mode: InputMode;
  /** Ids of the switches this input operates. */
  targets: string[];
}

/**
 * An internal switch of a module with a changeover contact: the `no` terminals (normally open contact) are joined while
 * the switch is actuated, the `nc` terminals (normally closed contact) while it is released. Either list can be empty;
 * a terminal in both lists is a common terminal.
 */
export interface ModuleSwitch {
  id: string;
  name?: string;
  no: string[];
  nc: string[];
}

/** What a module does inside: terminals that are joined (one list per internal net), switches, and the inputs that operate them. */
export interface ModuleLogic {
  groups: string[][];
  switches?: ModuleSwitch[];
  inputs?: ModuleInput[];
}

/** A device: what the simulator needs to know, and its art. */
export interface ModuleDevice {
  category: Category;
  role: Role;
  /** Key into the icon table. */
  icon: string;
  mount: 'din' | 'free' | 'us';
  mounting?: 'din' | 'plate' | 'both';
  region?: 'eu' | 'us' | 'all';
  tileAxis?: 'x' | 'y';
  mirrorTerminals?: boolean;
  noStrip?: boolean;
  hidden?: boolean;
  poleMode: 'config' | 'count' | 'none';
  poleConfigs?: string[];
  count?: { min: number; max: number; default: number; label: string };
  params: ParamDef[];
  stateful?: boolean;
  tripsOnOverload?: boolean;
  /** Label strip text, e.g. "{curve}{In}". */
  summary?: string;
  /** Network switches: ports, PoE and power options (the ports are terminals of the art). */
  network?: NetworkInfo;
  /** Modules with internal connections (role module). */
  module?: ModuleLogic;
  /** Outlines per configuration, a colour for every face and the shapes on them. */
  art: DeviceArt;
}

export interface CustomModule {
  id: string;
  name: string;
  description: string;
  /** Letter code for automatic markings (F, Q, K, X, H ...). */
  designation: string;
  device: ModuleDevice;
}

export interface Item {
  id: string;
  defId: string;
  /** DIN items: rail and horizontal position in modules (multiples of 0.5). */
  railId?: string;
  slot?: number;
  /** Devices on a mounting plate: distance in mm from the top edge of the plate (the horizontal position is `slot`). */
  plateY?: number;
  /** Free items (supply, loads): top-left position in mm. DIN items: derived. */
  x: number;
  y: number;
  poleConfig: string;
  params: Record<string, ParamValue>;
  on: boolean;
  /** Custom modules: which of the module's switches are actuated (default released). */
  switchStates?: Record<string, boolean>;
  /** Devices on a mounting plate: turned clockwise by this many degrees (missing = 0). */
  rot?: 90 | 180 | 270;
  /** Devices on a mounting plate: stacked on top of this device (at most one per device). */
  stackOn?: string;
  /** Custom modules: per-device override of how an input (by id) actuates its switches; missing = the module's own mode. */
  inputModes?: Record<string, InputMode>;
  /** Created from the floor plan: this item stands for a circuit (or one of its points) and is kept in sync with it. */
  link?: { circuit: string; point?: string; /** Data outlets: which of the outlet's ports (0-based) this cable is. */ port?: number };
  /** Section bar (EU): a N or PE bar fixed along the top or bottom edge of a section instead of sitting on a rail. */
  bar?: { section: string; edge: 'top' | 'bottom' };
  /** Manual marking. Empty/undefined = automatic. */
  marking?: string;
  description: string;
  manufacturer: string;
  model: string;
  note?: string;
}

export interface TerminalRef {
  item: string;
  terminal: string;
}

export interface Wire {
  id: string;
  from: TerminalRef;
  to: TerminalRef;
  /** 'auto' = colour by potential, otherwise a key from WIRE_COLORS. */
  color: string;
  /** null = automatic orthogonal route, otherwise user bend points between the two terminal stubs. */
  nodes: Vec[] | null;
  /** Conductor cross-section in mm². */
  section: number;
  /** US panels: wire gauge, e.g. "12" or "2/0". */
  awg?: string;
  label?: string;
}

/** An enclosure of a panel; sections stand side by side, each with its own rails. */
export interface Section {
  id: string;
  name: string;
  /** Internal width of the enclosure in mm when wider than its rails and bars need; missing = as wide as the longest rail. */
  innerWidth?: number;
}

export interface Rail {
  id: string;
  /** Section the rail belongs to; missing = the first section. */
  section?: string;
  /** Usable length in modules (18 mm each). */
  modules: number;
  /** `plate` = a perforated mounting plate instead of a DIN rail: devices without a DIN clip are screwed or tied down anywhere on it. */
  kind?: 'plate';
}

/**
 * A connector part (listed under Connectors in the equipment): a comb bar (busbar with a pin per module) or a row connector
 * (conductors between two rails). The built-in ones live in code, the user's own variations in the project.
 */
export interface ConnectorDef {
  id: string;
  name: string;
  description?: string;
  kind: 'comb' | 'row';
  /** Comb bar: 1 = one conductor, 2 to 4 = the pins take turns. */
  phases: 1 | 2 | 3 | 4;
  /** Comb bar: length in modules of a new bar. */
  length: number;
  /** Row connector: number of contacts, 1 to 4. */
  contacts: 1 | 2 | 3 | 4;
  /** Row connector: top to top (line side) or bottom to bottom (load side). */
  side: 'top' | 'bottom';
  /** Colour of the body (the insulation of a comb, the conductors of a row connector). */
  color: string;
  /** Colour of the pins. */
  pinColor: string;
  /** Also joins the neutral poles of 1P+N and 3P+N devices (neutral to neutral). */
  neutral: boolean;
}

/** A comb bar along the line or load side of neighbouring DIN devices on a rail (see comb.ts). */
export interface CombBar {
  id: string;
  railId: string;
  /** First module of the bar on the rail (0 = the start of the rail). */
  slot: number;
  /** Length in modules. */
  modules: number;
  /** 1 = one conductor, 2, 3 or 4 = the pins take turns. */
  phases: 1 | 2 | 3 | 4;
  side: 'top' | 'bottom';
  /** The connector part it is made from (a built-in or custom one); missing = the built-in one for its phases. */
  def?: string;
  /** Neutral poles get a pin too (default yes). */
  neutral?: boolean;
}

/** A row connector: 1 to 4 contacts joining the terminals of the devices on a rail to the same side (top to top, or bottom to bottom) of the devices right below, on the next rail. */
export interface RowLink {
  id: string;
  /** The upper rail; the connector goes to the rail below it in the same section. */
  railId: string;
  /** First module (column) of the connector on the rail. */
  slot: number;
  /** Contacts (columns) it joins, 1 to 4. */
  count: 1 | 2 | 3 | 4;
  /** Which terminals it joins: the line side (top to top) or the load side (bottom to bottom). */
  side: 'top' | 'bottom';
  /** The connector part it is made from; missing = the built-in one for its contacts. */
  def?: string;
  /** Neutral poles are joined too (default yes). */
  neutral?: boolean;
}

export interface Panel {
  id: string;
  name: string;
  floor: string;
  room: string;
  /** Short location code used as marking prefix, e.g. DB1. */
  code: string;
  rails: Rail[];
  /** EU: enclosures standing side by side. Missing = a single section. */
  sections?: Section[];
  items: Item[];
  wires: Wire[];
  /** EU: comb bars across neighbouring devices. */
  combs?: CombBar[];
  /** EU: row connectors between two rails. */
  rowLinks?: RowLink[];
  notes: string;
  /** eu (DIN rails, default) or us (load center with breaker spaces). */
  region?: 'eu' | 'us';
  /** US bus: 2 = split-phase, 3 = three-phase (phases alternate by row). */
  usPhases?: 2 | 3;
  /** EU: on which side of the panel the automatic router bunches the wires of a type (N, PE); missing = N left and PE right, `off` = spread. */
  bunch?: Partial<Record<'N' | 'PE', 'left' | 'right' | 'off'>>;
}

export interface ProjectSettings {
  markingStandard: MarkingStandard;
  phaseColors: Record<'L1' | 'L2' | 'L3', string>;
  /** Conductor colours of US panels (NEC practice: black, red, blue). */
  usPhaseColors: Record<'L1' | 'L2' | 'L3', string>;
  /** How well the building is insulated: the heat load per m2 of floor the heating checks use (missing = standard). */
  insulation?: 'old' | 'standard' | 'good' | 'passive';
}

export interface Project {
  format: 'homecraft';
  version: 2;
  name: string;
  author: string;
  revision: string;
  created: string;
  modified: string;
  settings: ProjectSettings;
  panels: Panel[];
  /** Modules designed in this project. */
  modules: CustomModule[];
  /** The user's own connector parts (comb bars and row connectors). */
  connectors?: ConnectorDef[];
  /** Floor plans with outlets, cables and the places of the panels. */
  floorPlans: FloorPlan[];
  /** Plumbing panels (manifold boards): valves, collectors, filters, meters ... between the supply, the waste and the pipes of the floor plans. */
  plumbingPanels?: PlumbPanel[];
  /** Pieces of furniture the user designed (the ones that come with the program are not saved). */
  furnitureDefs?: FurnitureDef[];
  /** The roof of the building: its surfaces with their real measures and heights (stage 2). */
  roof?: Roof;
  /** Solar panels on the roof, their wiring to the inverters and where the building is (stage 9). */
  solar?: SolarSystem;
  /** The stage of the guided workflow the user is at (1 floor plan ... 12 review); missing = free editing, no guide. */
  stage?: 1 | 2 | 3 | 4 | 5 | 6 | 7 | 8 | 9 | 10 | 11 | 12;
  /** What is shown, faded or hidden in each stage (key = the stage number, `0` = free editing). Only what differs from the defaults is saved: keys are `planId/layer` and `planId/object`. */
  visibility?: Record<string, { obj?: Record<string, 'show' | 'fade' | 'hide'>; layer?: Record<string, 'show' | 'fade' | 'hide'> }>;
}

// ---------------------------------------------------------------- roof

/** A corner of the roof: where it is on the plan (mm, in the frame of the building: east, south) and how high it is above the eaves. */
export interface RoofNode {
  id: string;
  x: number;
  y: number;
  /** Height above the eaves, mm. */
  h: number;
  /** The height was typed by the user (an eave node is 0): the solver keeps it. */
  fixed?: boolean;
}
/** A surface of the roof: a polygon of nodes, flat or pitched. */
export interface RoofFace {
  id: string;
  name?: string;
  nodes: string[];
  /** The angle of the surface with the horizontal, degrees, typed by the user; missing = what the heights give. */
  pitchDeg?: number;
  /** A flat roof: all its nodes are at the same height. */
  flat?: boolean;
}
/** A real length typed by the user: the true length (along the slope) of an edge of a face (`a` to `b`), or a distance between two nodes of different faces that is not seen on the plan. */
export interface RoofLength {
  id: string;
  a: string;
  b: string;
  mm: number;
  /** A line drawn in 3D between two nodes (it is not an edge of a face). */
  hidden?: boolean;
}
export interface Roof {
  /** A picture of the roof from above, with its scale (px per metre) and where its top left corner is (mm). */
  image?: { data: string; w: number; h: number; pxPerM: number; x: number; y: number };
  nodes: RoofNode[];
  faces: RoofFace[];
  lengths: RoofLength[];
  /** The roof covering: thickness (mm) and overhang beyond the walls (mm, used when drawing the roof from the walls). */
  thicknessMm: number;
  overhangMm: number;
  /** Flat roof: the height of the parapet above the roof, mm. */
  parapetMm?: number;
}

// ---------------------------------------------------------------- solar

/** Where the building is and how it stands: the sun position and the light follow from it. */
export interface SolarSite {
  /** Degrees north (+) / south (-), and east (+) / west (-). */
  lat: number;
  lon: number;
  /** The compass bearing of the top of the plan (clockwise from true north): 0 = the top of the plan is north. */
  northDeg: number;
  /** Reflection of the ground, 0 to 1. */
  albedo: number;
  /** Hours east of UTC for the clock time (missing = from the longitude). */
  utcOffsetH?: number;
  /** How much of the clear sky light arrives on average (weather): 1 = a clear sky, about 0.6 for a yearly average (missing = 1). */
  sky?: number;
}
/** A solar panel on a roof surface: where its middle is on the plan (mm, like the roof corners). On a flat roof it stands on a rack with its own tilt and direction. */
export interface SolarPanel {
  id: string;
  /** The roof face it lies on. */
  face: string;
  x: number;
  y: number;
  /** The model from the solar library. */
  model: string;
  /** Long side up the slope (portrait) or along it (landscape); missing = portrait. */
  landscape?: boolean;
  /** Flat roof rack: the tilt (degrees) and the direction the panel faces (degrees clockwise from the top of the plan). */
  tiltDeg?: number;
  facing?: number;
}
/** Panels in series on one input (MPPT) of a central inverter (a floor plan object); strings on the same input run in parallel. */
export interface SolarString {
  id: string;
  /** Panels in order. */
  panels: string[];
  /** The inverter: the id of its floor plan object. */
  inverter: string;
  /** Which input of the inverter (0, 1, ...). */
  mppt: number;
}
/** A microinverter under one or more panels; its AC output goes to the AC box or to the electrical panel. */
export interface SolarMicro {
  id: string;
  /** The model from the solar library (1, 2 or 4 panels). */
  model: string;
  panels: string[];
  /** The AC junction box or hybrid inverter (floor plan object) its AC cable ends at. */
  acTo?: string;
}
export interface SolarSystem {
  site: SolarSite;
  panels: SolarPanel[];
  strings: SolarString[];
  micros: SolarMicro[];
}

// ---------------------------------------------------------------- floor plans

/** What a cable carries. */
export type FloorMedium = 'power' | 'lighting' | 'network' | 'coax' | 'audio' | 'fiber' | 'phone' | 'other';

// ---------------------------------------------------------------- furniture and appliances

/** A parameter of a piece of furniture. `auto` is a formula for the value while the user has not set one (a sofa has `ceil(width / 900)` sections). */
export interface FurnParam extends ParamDef {
  auto?: string;
}

/**
 * A solid of a piece of furniture. Sizes and places are formulas (mm) in the parameters and in the parts before it (`base.x2` is the
 * right edge of the part called base). Frame of the piece: x to the right (0 to width), y up from its bottom (0 to height), z from its
 * back (0, the side that goes against a wall) to its front (depth). `x`, `y`, `z` are the corner of the part with the smallest values.
 */
export interface FurnPart {
  id: string;
  /** box; cylinder stands upright, its diameter is `w` (and `d`). */
  shape: 'box' | 'cylinder';
  x: string;
  y: string;
  z: string;
  w: string;
  h: string;
  d: string;
  /** add: a new solid; subtract: cut out of the solids before it; intersect: keep only what is inside it. */
  op: 'add' | 'subtract' | 'intersect';
  color: string;
  /** Only while the formula is not 0, e.g. `sections > 2`. */
  show?: string;
  /** Copies: `n` of them, each moved by (dx, dy, dz) from the one before (a row of seats, of drawers). */
  repeat?: { n: string; dx?: string; dy?: string; dz?: string };
}

export type NeedKind = 'power' | 'network' | 'coax' | 'fiber' | 'light' | 'switch' | 'cold' | 'hot' | 'waste' | 'heat' | 'air-fresh' | 'air-supply' | 'air-extract' | 'air-exhaust';

/** A connection the piece needs: where the device for it goes on the wall behind or beside it. */
export interface FurnNeed {
  id: string;
  kind: NeedKind;
  /** Along the width from the left edge, and the height above the floor: formulas, mm. */
  x: string;
  y: string;
  /** Which side of the piece the device is on: its back is against the wall, so `back` is the wall behind it. */
  side: 'back' | 'left' | 'right' | 'front' | 'top';
  count?: number;
  note?: string;
  /** A socket for an appliance (hob, oven, fridge ...): it gets its own cable to the panel instead of joining the sockets of the room. */
  dedicated?: boolean;
  /** Only while the formula is not 0 (e.g. `built == 1`: a built-in appliance is chosen). */
  show?: string;
}

export interface FurnitureDef {
  id: string;
  name: string;
  category: string;
  /** Always has width, depth and height (mm). */
  params: FurnParam[];
  parts: FurnPart[];
  needs: FurnNeed[];
  /** floor: stands on the floor; wall: hangs on a wall at `mountY`; ceiling: hangs from the ceiling. */
  mount?: 'floor' | 'wall' | 'ceiling';
  /** Height of its bottom above the floor for a wall mounted piece (formula). */
  mountY?: string;
  /** Plumbing appliance (a key of APPLIANCES) that is connected to it. */
  appliance?: string;
  /** The piece gives light (a lamp): where the light is in the piece (formulas, mm from the left, bottom and back; the middle of the footprint by default) and its power. */
  light?: { watts: number; y: string; x?: string; z?: string };
  /** Built in: it does not move and nothing is laid in the floor under it (floor heating keeps out). */
  fixed?: boolean;
  /** Comes with the program (not saved in the project). */
  builtin?: boolean;
}

/** A device the planner suggests on a wall (an outline in the colour of its kind) until the user accepts it. */
export interface DeviceSuggestion {
  id: string;
  /** What it is made from: `object:need` or `room:...`. A new run keeps the suggestion with the same key (and moves it). */
  key: string;
  kind: NeedKind;
  /** On the wall face (plan px), and the direction away from the wall into the room (unit vector); both 0 on a ceiling. */
  x: number;
  y: number;
  nx: number;
  ny: number;
  /** Height above the floor, mm; `ceiling` for a light in the ceiling. */
  heightMm: number | 'ceiling';
  count: number;
  label: string;
  note?: string;
  object?: string;
  need?: string;
  wall?: string;
  status: 'suggested' | 'accepted' | 'rejected';
  /** What accepting it made (so a new run can move it): the outlet, or the plumbing devices. */
  made?: { point?: string; fixtures?: string[] };
}

/** A piece of furniture or an appliance on a floor plan. */
export interface FloorObject {
  id: string;
  def: string;
  /** Centre of its footprint on the plan, px; `rot` turns it clockwise on the screen (0: the back is to the north). */
  x: number;
  y: number;
  rot: number;
  params?: Record<string, ParamValue>;
  label: string;
  /** Height of its bottom above the floor, mm (default: the usual one of its kind). */
  elevationMm?: number;
  layer?: string;
  /** The wall its back is against (the wall and the side of it). Moves with the wall. */
  attach?: { wall: string; side: 1 | -1 };
  /** Overrides `fixed` of its definition: built in (floor heating keeps out) or not. */
  fixed?: boolean;
}

/**
 * A piece of a route inside the building: in a wall (`w`: `wall` is the wall, points are [along the wall from its start in plan px, height
 * above the floor in mm]), under the floor (`f`) or above the ceiling (`c`) (points are plan px).
 */
export interface RouteSeg {
  k: 'w' | 'f' | 'c';
  wall?: string;
  p: [number, number][];
}

/** A place on the floor with its own rules: floor heating (electric wire, electric film, water pipes) or a no-go area kept free for pipes and cables. */
export interface FloorZone {
  id: string;
  /** heat-wire: heating cable; heat-film: heating film (pipes and cables may run under it); heat-water: water pipes in the floor; nogo: nothing heats here and nothing is routed through. */
  kind: 'heat-wire' | 'heat-film' | 'heat-water' | 'nogo';
  name: string;
  /** Corners of the zone in plan pixels, in order round it. */
  nodes: Vec[];
  /** The zone this one lies in (zones can be inside zones: a no-go area in a heated floor, a film patch in a pipe heated floor). */
  parent?: string;
  /** Electric zones: heating power per square metre of heated floor; water zones: pipe spacing, mm. */
  wattsPerM2?: number;
  pitchMm?: number;
  /** Film zones: width of a roll and the length it is cut in (film is cut at marked lines only), mm; the edge (index) the film is connected at and unrolled from. */
  filmWidthMm?: number;
  filmCutMm?: number;
  filmEdge?: number;
  /** Electric zones: the thermostat (an outlet on a wall near the zone: it can be moved but not deleted). */
  thermostat?: string;
  /** Water zones: where the supply and return pipes come to the zone, along its edge (edge i is between node i and the next), draggable. */
  ports?: { in: ZonePort; out: ZonePort };
}
export interface ZonePort {
  /** Index of the edge, and how far along it (0 to 1). */
  edge: number;
  t: number;
}

/** Outlets in one frame on a wall: side by side (h), stacked (v) or in rows (grid), 71 mm apart. */
export interface FloorGroup {
  id: string;
  layout: 'h' | 'v' | 'grid';
  /** Outlets per row (grid); a row has all of them (h), a column has one per row (v). */
  cols: number;
  /** The first member is the anchor; the others follow it in reading order. */
  members: string[];
  /** Unit vector along the wall the row runs on, in plan pixels. */
  dir: Vec;
}

export interface FloorPoint {
  id: string;
  /** Key of FLOOR_KINDS (socket, light, network, tv, fiber ...). */
  kind: string;
  x: number;
  y: number;
  /** Short label printed next to the symbol, e.g. S3 or RJ2. */
  label: string;
  /** How many of them are at this place (sockets in a row, ports of a data outlet ...); missing = 1. */
  count?: number;
  /** Power points: connected load in watts of each one. */
  watts?: number;
  /** Network outlets: PoE power in watts each port draws from the switch (a camera, access point ...). */
  poeWatts?: number;
  /** Sockets and appliances: single phase (missing), two or three phases. */
  phases?: 1 | 2 | 3;
  /** The layer (floor, walls, ceiling ...) the outlet is on. */
  layer?: string;
  /** 3D: height above the floor in mm; missing = the height of its layer, else the usual one of its kind. */
  /** Combo socket: how many connections of each kind are in the one unit (power, network, fibre, coax); it can be in one circuit of each. */
  combo?: Partial<Record<'power' | 'network' | 'fiber' | 'coax', number>>;
  /** A thermostat of a heating zone: moves along the walls but is not deleted on its own. */
  zone?: string;
  /** Made from a suggestion: the furniture and its need. */
  source?: { object?: string; need?: string };
  heightMm?: number;
  note?: string;
}

/** A panel (electrical or media cabinet) placed on a floor plan. */
export interface FloorPanelMarker {
  id: string;
  panelId: string;
  x: number;
  y: number;
  /** 3D: the layer the panel belongs to (its height follows the layer's); missing = the walls layer. */
  layer?: string;
  /** 3D: bottom of the enclosure above its layer, mm (missing = 1000). */
  heightMm?: number;
  /** 3D: turned by this many degrees about the vertical axis (0 = the front faces the bottom of the plan). */
  rot?: number;
}

/** One step of a cable's route: an outlet or a bend. */
export type FloorNode = { point: string } | { x: number; y: number };

/**
 * A group of outlets connected by one kind of cable and brought to a panel. `chain` runs the cable from outlet to outlet in
 * order (the way sockets of one circuit are wired); `star` gives every outlet its own cable to the panel (network, coax, fibre).
 */
export interface FloorCircuit {
  id: string;
  name: string;
  medium: FloorMedium;
  topology: 'chain' | 'star';
  cable: string;
  color: string;
  nodes: FloorNode[];
  /** The panel marker the cable ends at; none = not connected to a panel yet. */
  panel?: string;
  /** Speaker circuits: the speaker device (an outlet of kind speaker) at the other end of the cables, instead of a panel. */
  hub?: string;
  /** The layer the cable runs in; missing = the layer of its first outlet. */
  layer?: string;
  /** Chains: the outlet the panel cable is connected at (missing = the last outlet of the chain). */
  feed?: string;
  /** Chains: bends of the cable between that outlet and the panel, in order from the outlet. */
  run?: Vec[];
  /** Stars: bends of each outlet's own cable to the panel (outlet id -> bends in order from the outlet). */
  bends?: Record<string, Vec[]>;
  /** Where the cable enters the panel: its top or bottom connection point (missing = automatic: the top for ceiling circuits, else the bottom). */
  entry?: 'top' | 'bottom';
  /** The optimizer chose the entry (the nearest connection point for the cable); it picks again when it runs next. */
  entryAuto?: true;
  /**
   * false = only linked: the user connected the outlets and the panel (drawn as a straight dashed line) and the router has not run yet.
   * Missing = routed (files from before links have routes). Running the router sets it back to missing.
   */
  routed?: false;
  /** Made by "arrange connections" and not changed since: a new run replaces it while it is only a link. */
  auto?: true;
  /** The routes inside the building, one per stretch of cable (chain: between neighbouring outlets, then from the feeding outlet to the panel; star: one per outlet). */
  legs?: RouteSeg[][];
  /** Power circuits: connected load in watts; missing = the sum of the outlets. */
  watts?: number;
  /** Power circuits: the number of phases; missing = the most of its outlets. */
  phases?: 1 | 2 | 3;
}

export type FloorShapeType = 'rect' | 'ellipse' | 'line' | 'text';

/** A shape drawn on a floor plan: walls, rooms, areas and notes. */
export interface FloorShape {
  id: string;
  type: FloorShapeType;
  /** rect, ellipse: a corner; line: the start; text: the left end of the text, on its middle line. */
  x: number;
  y: number;
  /** rect, ellipse: width and height; line: the vector to the end; text: unused. */
  w: number;
  h: number;
  /** Outline (the line itself, the colour of a text). */
  stroke: string;
  strokeWidth: number;
  /** Fill colour of a rect or ellipse; `none` = outline only. */
  fill: string;
  fillOpacity: number;
  text?: string;
  fontSize?: number;
  /** The layer the shape is on. */
  layer?: string;
}

/** A layer of a floor plan: outlets and cables are drawn in layers that can be shown, faded or hidden. Listed bottom to top. */
export interface FloorLayer {
  id: string;
  name: string;
  /** 3D: height of the layer above the floor of the plan, in mm; missing = the usual one of the layer (floor 0, ceiling at the ceiling height). */
  elevationMm?: number;
  /** 3D: where this plan's top left corner is in the building, mm east / south of the building origin (aligns plans with pictures of different sizes). */
  offsetMm?: { x: number; z: number };
}

/** A wall: a straight or curved piece between two points of the plan drawing, with a thickness and a height (mm). */
export interface FloorWall {
  id: string;
  x1: number;
  y1: number;
  x2: number;
  y2: number;
  thicknessMm: number;
  heightMm: number;
  /** Bottom of the wall above the floor, mm (0 = on the floor). */
  baseMm?: number;
  /** A curved wall: how far its middle bulges to the left of the way it goes, as a fraction of its chord (0.5 = half circle); missing = straight. */
  bulge?: number;
  color?: string;
  layer?: string;
}

/** A staircase from this plan up to the plan above, straight or spiral. Its opening in the floor above is a rectangle, or a circle for a spiral. */
export interface FloorStair {
  id: string;
  kind: 'straight' | 'spiral';
  /** The centre of the stair in plan pixels (the middle of the flight, or of the spiral). */
  x: number;
  y: number;
  /** Straight: width and length of the flight, mm. */
  widthMm: number;
  lengthMm: number;
  /** Spiral: radius of the stair and so of its round opening, mm. */
  radiusMm: number;
  /** Straight: degrees the flight is turned (0 = the stair climbs towards the east, 90 = towards the south); spiral: where it starts. */
  angle: number;
  /** Spiral: the way it turns going up, seen from above. */
  turn: 'cw' | 'ccw';
  /** Number of steps; missing = as many as the rise needs (about 175 mm each). */
  steps?: number;
}

/** A dimension from a device (outlet) to the face of a wall: the perpendicular distance is kept when the wall or the device moves. */
export interface FloorDimension {
  id: string;
  /** The outlet it is measured from. */
  point: string;
  wall: string;
  /** Which side of the wall's middle line the device is on (+1 = the side the wall's left normal points to). */
  side: 1 | -1;
  /** Distance from the wall face to the device, mm. */
  mm: number;
}

export type FloorOpeningKind = 'door' | 'window' | 'opening';

/** A door, window or plain opening in a wall. */
export interface FloorOpening {
  id: string;
  wallId: string;
  kind: FloorOpeningKind;
  /** Where its centre is along the wall: 0 = the start, 1 = the end. */
  t: number;
  widthMm: number;
  heightMm: number;
  /** Height of the bottom edge above the floor (windows; 0 for doors). */
  sillMm: number;
  /** Doors: the side it swings to, seen from the start of the wall (none = sliding). */
  swing?: 'left' | 'right' | 'none';
}

/** A room name pinned to a point inside the room: the rooms themselves are found from the walls. */
export interface FloorRoomLabel {
  id: string;
  x: number;
  y: number;
  name: string;
}

export interface FloorPlan {
  id: string;
  name: string;
  layers: FloorLayer[];
  /** Shapes drawn on the plan. */
  shapes: FloorShape[];
  /** Plan drawing, scaled down to fit in the project file. */
  image?: { data: string; w: number; h: number };
  /** Drawing size when there is no image. */
  w: number;
  h: number;
  /** Pixels per metre of the drawing; 0 = not set (no lengths). */
  pxPerM: number;
  points: FloorPoint[];
  /** Sockets, switches and outlets built into one frame: a row, a column or a grid (the members are still wired one by one). */
  groups?: FloorGroup[];
  /** Floor heating zones and no-go areas. */
  zones?: FloorZone[];
  /** Furniture and appliances. */
  objects?: FloorObject[];
  /** Suggested devices (sockets, switches, lights, water and drain connections) from the furniture and the rooms. */
  suggestions?: DeviceSuggestion[];
  panels: FloorPanelMarker[];
  circuits: FloorCircuit[];
  /** 3D: walls and what is in them. */
  walls?: FloorWall[];
  openings?: FloorOpening[];
  rooms?: FloorRoomLabel[];
  /** 3D: thickness and height new walls get (mm). */
  wallDefaults?: { thicknessMm: number; heightMm: number };
  /** Distances from devices to walls that are kept when walls or devices move. */
  dimensions?: FloorDimension[];
  /** Stairs that start on this plan and lead up to the plan above; the floor above has an opening for them. */
  stairs?: FloorStair[];
  /** 3D: height of the ceiling above the floor (mm). */
  ceilingHeightMm?: number;
  /** 3D: height of the floor of this plan above the ground (mm), for plans stacked into a building. */
  elevationMm?: number;
  /** 3D: where this plan's top left corner is in the building, mm east / south of the building origin (aligns plans with pictures of different sizes). */
  offsetMm?: { x: number; z: number };
  /** Plumbing: fixtures, pipes, junctions and the places of the plumbing panels. */
  plumbing?: PlanPlumbing;
}

// ---------------------------------------------------------------- plumbing

/** What a pipe carries: cold or hot water supply, or waste (drain). */
/** Water (cold, hot, waste), heating water (heat), and the four ducts of a ventilation unit: fresh air in from outside, supply to the rooms, extract from the rooms, exhaust to outside. */
export type PlumbService = 'cold' | 'hot' | 'waste' | 'heat' | 'air-fresh' | 'air-supply' | 'air-extract' | 'air-exhaust';

/**
 * A device on a floor plan, a point where pipes end: a valve (one supply, cold or hot), a faucet (cold and hot, or cold only) or a
 * siphon (the trap, for the waste). `appliance` says what is connected to it and sets the usual diameter, valve type, flow and
 * height; the fields below override them for an unusual appliance.
 */
export interface PlumbFixture {
  id: string;
  /** valve | faucet | siphon. */
  kind: 'valve' | 'faucet' | 'siphon';
  /** Key of APPLIANCES: what is connected (basin, WC, washing machine ...). */
  appliance?: string;
  x: number;
  y: number;
  label: string;
  /** Valve: what it supplies (missing = cold water): hot water, heating water or one of the ducts of a ventilation unit. */
  service?: Exclude<PlumbService, 'waste'>;
  /** Faucet: false = cold only. */
  hot?: false;
  /** The valve, tap or trap fitted, if not the usual one of the appliance. */
  valveType?: string;
  /** Outer diameter of the pipe that connects, mm; missing = the usual one of the appliance. */
  dn?: number;
  /** 3D: height of the connection above the floor, mm; missing = the usual one. */
  heightMm?: number;
  /** Peak water use in litres per minute (a siphon: what runs out); missing = the usual one of the appliance. */
  flowLpm?: number;
  /** Ducts: the air that flows through this connection, m³/h; missing = the usual one of the appliance. */
  airM3h?: number;
  note?: string;
  /** Made from a suggestion: the furniture and its need. */
  source?: { object?: string; need?: string };
}

/** One end of a pipe: a connection of a fixture, a junction / inline device, or a plumbing panel. */
export type PlumbEnd = { fixture: string; service: PlumbService } | { node: string } | { marker: string };

/** A point of the pipe network: a junction (tee, cross, elbow ...) or an inline device on a pipe (valve, meter ...). */
export interface PlumbNode {
  id: string;
  /** junction, valve (isolation), meter (water meter or a drain flow meter), check (check valve), cleanout (inspection / clean-out on a drain),
   *  exit (where the waste leaves the building: sewer, septic tank, soakaway; waste only, it stands alone and needs no plumbing panel). */
  kind: 'junction' | 'valve' | 'meter' | 'check' | 'cleanout' | 'exit' | 'port';
  service: PlumbService;
  /** Port: the water floor heating zone and which of its two connections (supply or return) this is; it sits on the edge of the zone and follows it. */
  zone?: string;
  port?: 'in' | 'out';
  x: number;
  y: number;
  heightMm?: number;
  label?: string;
  /** Valves: open (default). */
  open?: boolean;
  /** Waste exit only: outer diameter of the drain pipe that leaves (mm). */
  dn?: number;
  /** Waste exit only: the waste goes on down (or up) in a stack to this exit of another floor plan. */
  stack?: { plan: string; node: string };
}

/** A pipe between two ends, with the bends of its route. A pipe is split by putting a junction on it. */
export interface PlumbPipe {
  id: string;
  service: PlumbService;
  /** Key of PIPE_MATERIALS. */
  material: string;
  /** Outer diameter in mm. */
  dn: number;
  a: PlumbEnd;
  b: PlumbEnd;
  /** Bends between its ends, in order from `a`. */
  bends?: Vec[];
  /** false = only linked: a straight dashed line between its ends until the router has run (missing = routed). */
  routed?: false;
  /** Made by "arrange connections" and not changed since: a new run replaces it while it is only a link. */
  auto?: true;
  /** The route inside the building (in the wall, under the floor, above the ceiling); the bends are its projection on the plan. */
  route?: RouteSeg[];
  /** 3D: height of the run above the floor, mm; missing = the usual one of its service. */
  heightMm?: number;
  /** Waste: fall in percent (1 to 5), for the notes and the 3D view. */
  slopePct?: number;
  /** Rectangular duct: the height in mm (`dn` is then the width). */
  ductH?: number;
  label?: string;
}

/** A plumbing panel placed on a floor plan; the pipes of the plan end at it. */
export interface PlumbMarker {
  id: string;
  panelId: string;
  x: number;
  y: number;
  /** 3D: bottom of the board above the floor, mm. */
  heightMm?: number;
}

export interface PlanPlumbing {
  fixtures: PlumbFixture[];
  nodes: PlumbNode[];
  pipes: PlumbPipe[];
  markers: PlumbMarker[];
}

/** A device in a plumbing panel. */
export interface PlumbDevice {
  id: string;
  /** Key of PLUMB_DEVICES. */
  kind: string;
  x: number;
  y: number;
  /** Turned clockwise by this many degrees (missing = 0). */
  rot?: 90 | 180 | 270;
  params: Record<string, ParamValue>;
  /** Valves: open. Powered devices: switched on (an electric valve is open while it has power). */
  on: boolean;
  label: string;
  note?: string;
  /** The end of a pipe of a floor plan that arrives at this panel: this device is that pipe's connection point. */
  link?: { pipe: string };
}

/** A port of a device. */
export interface PlumbPortRef {
  device: string;
  port: string;
}

/** A pipe between two ports in a plumbing panel. */
export interface PlumbPanelPipe {
  id: string;
  service: PlumbService;
  material: string;
  dn: number;
  from: PlumbPortRef;
  to: PlumbPortRef;
  /** Bends of a hand-drawn route (the stubs at the ports are added); missing = routed automatically. */
  nodes?: Vec[] | null;
  label?: string;
  /** Two parts screwed straight together (no pipe between them): a joint that holds them as one. */
  rigid?: true;
}

export interface PlumbPanel {
  id: string;
  name: string;
  /** Short location code, e.g. WB1. */
  code: string;
  floor: string;
  room: string;
  devices: PlumbDevice[];
  pipes: PlumbPanelPipe[];
  notes: string;
  /** The board: width, height and depth (mm), as the real panel is built. */
  size?: { w: number; h: number; d: number };
}

/** Which conductor a wire belongs to, for visibility settings. */
export type WireClass = 'L1' | 'L2' | 'L3' | 'N' | 'PE' | 'other';
export type WireVisibility = 'show' | 'fade' | 'hide';
export const WIRE_CLASSES: WireClass[] = ['L1', 'L2', 'L3', 'N', 'PE', 'other'];

/** Everything that changes how a panel is drawn (editor and PDF share this). */
export interface RenderOptions {
  showWires: boolean;
  showMarkings: boolean;
  showDescriptions: boolean;
  showCurrent: boolean; // In
  showVoltage: boolean; // Un
  showPower: boolean; // P
  showProtection: boolean; // curve, IdN, type, Icn ...
  showManufacturer: boolean;
  showModel: boolean;
  showTerminalNumbers: boolean;
  showWireLabels: boolean;
  showWireSections: boolean;
  showRails: boolean;
  showEnclosure: boolean;
  showPanelPrefix: boolean;
  showFreeItems: boolean;
  /** Per conductor: draw normally, faded (reduced opacity) or not at all. */
  wireVisibility: Record<WireClass, WireVisibility>;
}

export const DEFAULT_RENDER_OPTIONS: RenderOptions = {
  showWires: true,
  showMarkings: true,
  showDescriptions: true,
  showCurrent: true,
  showVoltage: false,
  showPower: false,
  showProtection: true,
  showManufacturer: false,
  showModel: false,
  showTerminalNumbers: false,
  showWireLabels: true,
  showWireSections: false,
  showRails: true,
  showEnclosure: true,
  showPanelPrefix: false,
  showFreeItems: true,
  wireVisibility: { L1: 'show', L2: 'show', L3: 'show', N: 'show', PE: 'show', other: 'show' },
};

export interface Selection {
  kind: 'item' | 'wire' | 'rail' | 'comb' | 'link' | null;
  ids: string[];
}

export interface WireDraft {
  from: TerminalRef;
  nodes: Vec[];
  cursor: Vec;
}
