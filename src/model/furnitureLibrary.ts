// The furniture and appliances that come with the program: about thirty pieces with usual real-world sizes (mm), built of boxes and
// cylinders whose sizes follow width, depth, height and the counts (sections of a sofa, doors of a wardrobe, shelves ...). Every
// number can be changed on the plan, and the pieces can be copied and changed in the designer.
import { registerBuiltinFurniture } from './furniture';
import type { FurnNeed, FurnParam, FurnPart, FurnitureDef, NeedKind } from './types';

const WOOD = '#b08968';
const WHITE = '#f1f1ee';
const FABRIC = '#8d99ae';
const METAL = '#a3abb3';
const DARK = '#2b2d31';
const GLASS = '#cfe8f3';
const CERAMIC = '#f7f7f4';
const STEEL = '#c9ced3';

const dim = (key: 'width' | 'depth' | 'height', def: number, min: number, max: number, step = 10, auto?: string): FurnParam => ({ key, label: key[0].toUpperCase() + key.slice(1), type: 'number', unit: 'mm', default: def, min, max, step, ...(auto ? { auto } : {}) });
const count = (key: string, label: string, def: number, min: number, max: number, auto?: string): FurnParam => ({ key, label, type: 'number', default: def, min, max, step: 1, ...(auto ? { auto } : {}) });
const num = (key: string, label: string, def: number, min: number, max: number, step = 10): FurnParam => ({ key, label, type: 'number', unit: 'mm', default: def, min, max, step });
const choice = (key: string, label: string, def: number, options: [number, string][]): FurnParam => ({ key, label, type: 'select', default: def, options: options.map(([value, l]) => ({ value, label: l })) });
const flag = (key: string, label: string, def: boolean): FurnParam => ({ key, label, type: 'boolean', default: def });

type Extra = Partial<Pick<FurnPart, 'op' | 'show' | 'repeat'>>;
const box = (id: string, x: string | number, y: string | number, z: string | number, w: string | number, h: string | number, d: string | number, color: string, extra: Extra = {}): FurnPart => ({ id, shape: 'box', x: String(x), y: String(y), z: String(z), w: String(w), h: String(h), d: String(d), op: 'add', color, ...extra });
const cyl = (id: string, x: string | number, y: string | number, z: string | number, dia: string | number, h: string | number, color: string, extra: Extra = {}): FurnPart => ({ id, shape: 'cylinder', x: String(x), y: String(y), z: String(z), w: String(dia), h: String(h), d: String(dia), op: 'add', color, ...extra });
const cut = (p: FurnPart): FurnPart => ({ ...p, op: 'subtract' });
const need = (id: string, kind: NeedKind, x: string | number, y: string | number, extra: Partial<FurnNeed> = {}): FurnNeed => ({ id, kind, x: String(x), y: String(y), side: 'back', ...extra });
const def = (id: string, name: string, category: string, params: FurnParam[], parts: FurnPart[], needs: FurnNeed[] = [], extra: Partial<FurnitureDef> = {}): FurnitureDef => ({ id, name, category, params, parts, needs, ...extra });

/** Four legs at the corners of a box (size `t`). */
const legs = (h: string | number, t: number, color: string, w = 'width', d = 'depth'): FurnPart[] => [
  box('leg1', 0, 0, 0, t, h, t, color),
  box('leg2', `${w}-${t}`, 0, 0, t, h, t, color),
  box('leg3', 0, 0, `${d}-${t}`, t, h, t, color),
  box('leg4', `${w}-${t}`, 0, `${d}-${t}`, t, h, t, color),
];

/** A furnace (boiler with its burner): connects to the heating pipes, the power, a condensate drain and a flue to a chimney. */
const furnace = (id: string, name: string, w: number, d: number, h: number, kw: number, color: string, fuel: string): FurnitureDef =>
  def(
    id, name, 'HVAC',
    [dim('width', w, 400, 1200, 10), dim('depth', d, 400, 1200, 10), dim('height', h, 600, 2000, 10), num('kw', 'Output (kW)', kw, 8, 120, 1), num('flue', 'Flue diameter', 130, 60, 300, 10)],
    [box('body', 0, 60, 0, 'width', 'height-60', 'depth', color), box('feet', 20, 0, 20, 'width-40', 60, 'depth-40', DARK), box('door', 20, 200, 'depth-10', 'width-40', 'height-300', 10, '#f4f5f6'), box('display', 'width*0.35', 'height-160', 'depth-10', 'width*0.3', 60, 10, DARK), cyl('flue', 'width-flue-40', 'height-200', 40, 'flue', 200, '#9ca3af')],
    [need(`${fuel}-power`, 'power', 'width/2', 500, { note: 'furnace supply (burner, pump, controls)', dedicated: true }), need(`${fuel}-flow`, 'heat', 'width*0.3', 200, { note: 'heating flow' }), need(`${fuel}-return`, 'heat', 'width*0.5', 200, { note: 'heating return' }), need(`${fuel}-waste`, 'waste', 'width*0.8', 60, { note: 'condensate drain and safety valve drain' })],
    { fixed: true, appliance: 'furnace' },
  );

export const FURNITURE: FurnitureDef[] = [
  // ---------------------------------------------------------------- bedroom
  def(
    'bed', 'Bed', 'Bedroom',
    [dim('width', 1600, 800, 2200, 100), dim('depth', 2000, 1900, 2200), dim('height', 1000, 300, 1500), num('frame', 'Frame height', 350, 150, 600), count('pillows', 'Pillows', 2, 0, 6, 'max(1, round(width / 800))'), flag('headboard', 'Headboard', true)],
    [
      box('frame', 0, 0, 0, 'width', 'frame', 'depth', WOOD),
      box('mattress', 20, 'frame', 70, 'width-40', 240, 'depth-90', WHITE),
      box('headboard', 0, 'frame', 0, 'width', 'height-frame', 70, WOOD, { show: 'headboard' }),
      box('pillow', 60, 'frame+240', 100, '(width-120)/pillows-40', 120, 380, '#e9e4dc', { show: 'pillows > 0', repeat: { n: 'pillows', dx: '(width-120)/pillows' } }),
      box('blanket', 20, 'frame+240', 'depth*0.45', 'width-40', 30, 'depth*0.55-20', FABRIC),
    ],
    [],
  ),
  def(
    'nightstand', 'Nightstand', 'Bedroom',
    [dim('width', 450, 300, 700), dim('depth', 400, 300, 550), dim('height', 500, 350, 700), count('drawers', 'Drawers', 2, 1, 4)],
    [
      box('body', 0, 40, 0, 'width', 'height-40', 'depth', WOOD),
      box('plinth', 20, 0, 20, 'width-40', 40, 'depth-40', DARK),
      box('drawer', 15, '60', 'depth', 'width-30', '(height-100)/drawers-8', 18, '#c9a883', { repeat: { n: 'drawers', dy: '(height-100)/drawers' } }),
    ],
    [need('sockets', 'power', 'width/2', 650, { count: 2, note: 'bedside sockets' }), need('switch', 'switch', 'width/2', 1100, { note: 'light switch within reach of the bed' }), need('usb', 'network', 'width/2', 650, { note: 'optional data point for a bedside hub', count: 1 })],
  ),
  def(
    'wardrobe', 'Wardrobe', 'Bedroom',
    [dim('width', 1800, 600, 3600, 100), dim('depth', 600, 400, 700), dim('height', 2300, 1800, 2700), count('doors', 'Doors', 3, 1, 8, 'ceil(width / 600)')],
    [box('body', 0, 0, 0, 'width', 'height', 'depth-20', WHITE), box('door', 3, 20, 'depth-20', 'width/doors-6', 'height-40', 20, '#e3e0d8', { repeat: { n: 'doors', dx: 'width/doors' } }), box('handle', 'width/doors-40', 'height*0.5', 'depth', 12, 120, 12, METAL, { repeat: { n: 'doors', dx: 'width/doors' } })],
    [],
  ),
  def('dresser', 'Chest of drawers', 'Bedroom', [dim('width', 1000, 600, 1600), dim('depth', 450, 350, 600), dim('height', 850, 600, 1200), count('drawers', 'Drawers', 3, 1, 6)], [box('body', 0, 60, 0, 'width', 'height-60', 'depth', WOOD), box('plinth', 20, 0, 20, 'width-40', 60, 'depth-40', DARK), box('drawer', 15, 80, 'depth', 'width-30', '(height-120)/drawers-10', 18, '#c9a883', { repeat: { n: 'drawers', dy: '(height-120)/drawers' } })], [need('sockets', 'power', 'width/2', 1000, { note: 'above the chest of drawers (lamp, charger)' })]),

  // ---------------------------------------------------------------- living room
  def(
    'sofa', 'Sofa', 'Living room',
    [dim('width', 2000, 1200, 4500, 100), dim('depth', 900, 700, 1100), dim('height', 850, 700, 1000), num('seat', 'Seat height', 450, 350, 550), count('sections', 'Sections', 3, 1, 8, 'ceil(width / 900)')],
    [
      box('base', 0, 80, 0, 'width', 'seat-80', 'depth', DARK),
      box('arm1', 0, 80, 0, 150, 'height-280', 'depth', FABRIC),
      box('arm2', 'width-150', 80, 0, 150, 'height-280', 'depth', FABRIC),
      box('seat', 150, 'seat', 200, '(width-300)/sections-6', 130, 'depth-200', '#9aa5bb', { repeat: { n: 'sections', dx: '(width-300)/sections' } }),
      box('back', 150, 'seat', 0, '(width-300)/sections-6', 'height-seat-60', 220, '#9aa5bb', { repeat: { n: 'sections', dx: '(width-300)/sections' } }),
      box('foot1', 20, 0, 20, 40, 80, 40, WOOD),
      box('foot2', 'width-60', 0, 20, 40, 80, 40, WOOD),
      box('foot3', 20, 0, 'depth-60', 40, 80, 40, WOOD),
      box('foot4', 'width-60', 0, 'depth-60', 40, 80, 40, WOOD),
    ],
    [need('sockets', 'power', 'width+300', 300, { note: 'beside the sofa', count: 2 })],
  ),
  def('armchair', 'Armchair', 'Living room', [dim('width', 850, 650, 1100), dim('depth', 850, 700, 1000), dim('height', 850, 700, 1000)], [box('base', 0, 80, 0, 'width', 370, 'depth', DARK), box('arm1', 0, 80, 0, 120, 'height-250', 'depth', FABRIC), box('arm2', 'width-120', 80, 0, 120, 'height-250', 'depth', FABRIC), box('seat', 120, 450, 180, 'width-240', 130, 'depth-180', '#9aa5bb'), box('back', 120, 450, 0, 'width-240', 'height-510', 200, '#9aa5bb'), ...legs(80, 40, WOOD)], [need('sockets', 'power', 'width+250', 300, { note: 'beside the armchair' })]),
  def('coffee-table', 'Coffee table', 'Living room', [dim('width', 1100, 600, 1600), dim('depth', 600, 400, 900), dim('height', 400, 250, 550)], [box('top', 0, 'height-40', 0, 'width', 40, 'depth', WOOD), ...legs('height-40', 50, DARK)]),
  def(
    'tv-unit', 'TV unit', 'Living room',
    [dim('width', 1600, 800, 2800, 100), dim('depth', 400, 300, 550), dim('height', 500, 300, 700), count('doors', 'Doors', 2, 1, 6, 'ceil(width / 600)')],
    [box('body', 0, 60, 0, 'width', 'height-60', 'depth', WOOD), box('plinth', 20, 0, 20, 'width-40', 60, 'depth-40', DARK), box('door', 4, 70, 'depth', 'width/doors-8', 'height-80', 18, '#c9a883', { repeat: { n: 'doors', dx: 'width/doors' } })],
    [need('tv-power', 'power', 'width/2', 1000, { count: 3, note: 'behind the TV' }), need('tv-net', 'network', 'width/2-150', 1000, { note: 'TV / media network' }), need('tv-coax', 'coax', 'width/2+150', 1000, { note: 'aerial' }), need('unit-power', 'power', 'width-200', 300, { note: 'for the media devices in the unit' })],
  ),
  def('bookshelf', 'Bookshelf', 'Living room', [dim('width', 800, 400, 1600, 50), dim('depth', 300, 200, 450), dim('height', 1900, 600, 2400), count('shelves', 'Shelves', 5, 1, 12, 'round(height / 380)')], [box('side1', 0, 0, 0, 22, 'height', 'depth', WOOD), box('side2', 'width-22', 0, 0, 22, 'height', 'depth', WOOD), box('shelf', 22, 0, 0, 'width-44', 22, 'depth', WOOD, { repeat: { n: 'shelves + 1', dy: '(height-22)/shelves' } }), box('back', 22, 0, 0, 'width-44', 'height', 8, '#8f6f52')]),

  // ---------------------------------------------------------------- dining and office
  def('dining-table', 'Dining table', 'Dining and office', [dim('width', 1600, 800, 3000, 100), dim('depth', 900, 700, 1200), dim('height', 750, 700, 800)], [box('top', 0, 'height-40', 0, 'width', 40, 'depth', WOOD), box('leg1', 50, 0, 50, 70, 'height-40', 70, DARK), box('leg2', 'width-120', 0, 50, 70, 'height-40', 70, DARK), box('leg3', 50, 0, 'depth-120', 70, 'height-40', 70, DARK), box('leg4', 'width-120', 0, 'depth-120', 70, 'height-40', 70, DARK)], [need('table-power', 'power', 'width/2', 300, { note: 'floor or wall point for the table' })]),
  def('chair', 'Chair', 'Dining and office', [dim('width', 450, 380, 600), dim('depth', 450, 380, 600), dim('height', 900, 800, 1100), num('seat', 'Seat height', 450, 380, 520)], [box('seat', 0, 'seat-40', 0, 'width', 40, 'depth', '#c9a883'), box('back', 0, 'seat', 0, 'width', 'height-seat', 30, '#c9a883'), ...legs('seat-40', 40, DARK)]),
  def(
    'desk', 'Desk', 'Dining and office',
    [dim('width', 1400, 800, 2400, 100), dim('depth', 700, 500, 900), dim('height', 750, 650, 800)],
    [box('top', 0, 'height-30', 0, 'width', 30, 'depth', WOOD), box('side1', 0, 0, 40, 30, 'height-30', 'depth-80', '#8f6f52'), box('side2', 'width-30', 0, 40, 30, 'height-30', 'depth-80', '#8f6f52'), box('modesty', 30, 300, 'depth-70', 'width-60', 'height-330', 20, '#8f6f52')],
    [need('desk-power', 'power', 'width/2', 1000, { count: 3, note: 'above the desk' }), need('desk-net', 'network', 'width/2+150', 1000, { count: 2, note: 'computer and phone' })],
  ),

  // ---------------------------------------------------------------- kitchen
  def(
    'base-cabinet', 'Base cabinet', 'Kitchen',
    [dim('width', 600, 300, 1200, 50), dim('depth', 600, 500, 700), dim('height', 850, 800, 900), count('doors', 'Doors', 1, 1, 4, 'ceil(width / 600)'), choice('built', 'Built-in appliance', 0, [[0, 'None (doors)'], [1, 'Dishwasher'], [2, 'Oven'], [3, 'Microwave']])],
    [
      box('plinth', 0, 0, 40, 'width', 100, 'depth-60', DARK),
      box('body', 0, 100, 0, 'width', 'height-140', 'depth-20', WHITE),
      box('door', 3, 105, 'depth-20', 'width/doors-6', 'height-150', 18, '#e6e2d6', { show: 'built == 0', repeat: { n: 'doors', dx: 'width/doors' } }),
      // dishwasher: a full front with its control strip and a handle
      box('dwfront', 3, 105, 'depth-20', 'width-6', 'height-150', 20, '#d2d6da', { show: 'built == 1' }),
      box('dwpanel', 20, 'height-110', 'depth', 'width-40', 55, 6, DARK, { show: 'built == 1' }),
      box('dwhandle', 'width*0.15', 'height-140', 'depth+6', 'width*0.7', 14, 14, METAL, { show: 'built == 1' }),
      // oven under the counter: the oven at the top, a drawer below it
      box('ovenfront', 3, 'height-45-595', 'depth-20', 'width-6', 595, 20, STEEL, { show: 'built == 2' }),
      box('ovenglass', 40, 'height-45-540', 'depth', 'width-80', 400, 6, DARK, { show: 'built == 2' }),
      box('ovenknobs', 'width*0.1', 'height-45-30', 'depth', 'width*0.8', 14, 14, '#444', { show: 'built == 2' }),
      box('ovendrawer', 3, 105, 'depth-20', 'width-6', 'height-45-595-105-4', 18, '#e6e2d6', { show: 'built == 2' }),
      // microwave at the top, a door below it
      box('microfront', 3, 'height-45-320', 'depth-20', 'width-6', 320, 20, STEEL, { show: 'built == 3' }),
      box('microglass', 30, 'height-45-290', 'depth', 'width*0.65', 260, 6, DARK, { show: 'built == 3' }),
      box('microdoor', 3, 105, 'depth-20', 'width-6', 'height-45-320-105-4', 18, '#e6e2d6', { show: 'built == 3' }),
      box('top', 0, 'height-40', 0, 'width', 40, 'depth', '#6b6f73'),
    ],
    [
      need('dw-power', 'power', 'width+80', 300, { note: 'beside the dishwasher', dedicated: true, show: 'built == 1' }),
      need('dw-cold', 'cold', 'width+80', 300, { note: 'dishwasher water inlet', show: 'built == 1' }),
      need('dw-waste', 'waste', 'width+80', 300, { note: 'dishwasher drain hose connection', show: 'built == 1' }),
      need('oven-power', 'power', 'width/2', 700, { note: 'socket or fused connection unit for the oven', dedicated: true, show: 'built == 2' }),
      need('micro-power', 'power', 'width/2', 1150, { note: 'socket for the microwave', dedicated: true, show: 'built == 3' }),
    ],
  ),  def('wall-cabinet', 'Wall cabinet', 'Kitchen', [dim('width', 600, 300, 1200, 50), dim('depth', 320, 250, 400), dim('height', 720, 400, 1000), count('doors', 'Doors', 1, 1, 4, 'ceil(width / 600)')], [box('body', 0, 0, 0, 'width', 'height', 'depth-18', WHITE), box('door', 3, 3, 'depth-18', 'width/doors-6', 'height-6', 18, '#e6e2d6', { repeat: { n: 'doors', dx: 'width/doors' } })], [], { mount: 'wall', mountY: '1450' }),
  def(
    'tall-cabinet', 'Tall cabinet', 'Kitchen',
    [dim('width', 600, 400, 900, 50), dim('depth', 600, 500, 700), dim('height', 2100, 1800, 2400), choice('built', 'Built-in appliances', 0, [[0, 'None (doors)'], [1, 'Oven'], [2, 'Microwave'], [3, 'Oven and microwave'], [4, 'Fridge-freezer']])],
    [
      box('plinth', 0, 0, 40, 'width', 100, 'depth-60', DARK),
      box('body', 0, 100, 0, 'width', 'height-100', 'depth-20', WHITE),
      box('door1', 3, 105, 'depth-20', 'width-6', 390, 18, '#e6e2d6', { show: 'built != 4' }),
      // the middle: the oven (500 to 1095) and the microwave (1100 to 1455), or a door where there is none
      box('ovenfront', 3, 500, 'depth-20', 'width-6', 595, 20, STEEL, { show: '(built == 1) + (built == 3)' }),
      box('ovenglass', 40, 550, 'depth', 'width-80', 400, 6, DARK, { show: '(built == 1) + (built == 3)' }),
      box('ovenknobs', 'width*0.1', 1050, 'depth', 'width*0.8', 14, 14, '#444', { show: '(built == 1) + (built == 3)' }),
      box('door2', 3, 500, 'depth-20', 'width-6', 595, 18, '#e6e2d6', { show: '(1 - ((built == 1) + (built == 3))) * (built != 4)' }),
      box('microfront', 3, 1100, 'depth-20', 'width-6', 355, 20, STEEL, { show: '(built == 2) + (built == 3)' }),
      box('microglass', 30, 1130, 'depth', 'width*0.65', 290, 6, DARK, { show: '(built == 2) + (built == 3)' }),
      box('door3', 3, 1100, 'depth-20', 'width-6', 355, 18, '#e6e2d6', { show: '(1 - ((built == 2) + (built == 3))) * (built != 4)' }),
      box('door4', 3, 1460, 'depth-20', 'width-6', 'height-1465', 18, '#e6e2d6', { show: 'built != 4' }),
      // an integrated fridge-freezer: freezer door below, fridge door above, with a handle
      box('freezerdoor', 3, 105, 'depth-20', 'width-6', 595, 20, '#ecebe7', { show: 'built == 4' }),
      box('fridgedoor', 3, 705, 'depth-20', 'width-6', 'height-710', 20, '#ecebe7', { show: 'built == 4' }),
      box('fridgehandle', 'width-45', 1000, 'depth', 12, 400, 18, METAL, { show: 'built == 4' }),
    ],
    [
      need('oven-power', 'power', 'width/2', 700, { note: 'socket or fused connection unit for the oven', dedicated: true, show: '(built == 1) + (built == 3)' }),
      need('micro-power', 'power', 'width/2', 1250, { note: 'socket for the microwave', dedicated: true, show: '(built == 2) + (built == 3)' }),
      need('fridge-power', 'power', 'width-150', 400, { note: 'fridge socket (never switched off)', dedicated: true, show: 'built == 4' }),
    ],
  ),  def('hob', 'Hob', 'Kitchen', [dim('width', 600, 300, 900), dim('depth', 520, 450, 560), dim('height', 50, 30, 80), count('zones', 'Zones', 4, 2, 5)], [box('glass', 0, 0, 0, 'width', 'height', 'depth', DARK), cyl('zone', 'width*0.12', 'height', 'depth*0.1', 160, 2, '#555a60', { repeat: { n: 'zones', dx: 'width*0.8/zones' } })], [need('hob-power', 'power', 'width/2', 600, { note: 'cooker connection (three phase hobs: 5 x 2.5 mm²), behind the hob', dedicated: true })], { mount: 'wall', mountY: '890' }),
  def('oven', 'Oven (built in)', 'Kitchen', [dim('width', 595, 450, 600), dim('depth', 550, 450, 600), dim('height', 595, 450, 600)], [box('body', 0, 0, 0, 'width', 'height', 'depth', STEEL), box('door', 20, 60, 'depth', 'width-40', 'height-120', 8, DARK), box('knobs', 'width*0.1', 'height-45', 'depth', 'width*0.8', 20, 10, '#444')], [need('oven-power', 'power', 'width/2', 700, { note: 'socket or fused connection unit for the oven', dedicated: true })], { mount: 'wall', mountY: '700' }),
  def('fridge', 'Fridge-freezer', 'Kitchen', [dim('width', 600, 500, 920, 10), dim('depth', 650, 550, 750), dim('height', 1850, 800, 2000)], [box('body', 0, 0, 0, 'width', 'height', 'depth-20', WHITE), box('door1', 2, 20, 'depth-20', 'width-4', 'height*0.6-22', 20, '#ecebe7'), box('door2', 2, 'height*0.6', 'depth-20', 'width-4', 'height*0.4-22', 20, '#ecebe7'), box('handle', 'width-45', 'height*0.2', 'depth', 12, 350, 18, METAL)], [need('fridge-power', 'power', 'width-150', 400, { note: 'fridge socket (never switched off)', dedicated: true })]),
  def('dishwasher', 'Dishwasher', 'Kitchen', [dim('width', 600, 450, 600), dim('depth', 600, 550, 650), dim('height', 820, 800, 870)], [box('body', 0, 0, 0, 'width', 'height', 'depth-20', STEEL), box('door', 2, 20, 'depth-20', 'width-4', 'height-40', 20, '#d2d6da'), box('panel', 20, 'height-110', 'depth', 'width-40', 60, 6, DARK)], [need('dw-power', 'power', 'width+80', 300, { note: 'beside the dishwasher', dedicated: true }), need('dw-cold', 'cold', 'width+80', 300, { note: 'water inlet' }), need('dw-waste', 'waste', 'width+80', 300, { note: 'drain hose connection' })], { appliance: 'dishwasher' }),
  def('washer', 'Washing machine', 'Kitchen', [dim('width', 600, 500, 700), dim('depth', 600, 450, 700), dim('height', 850, 800, 900)], [box('body', 0, 0, 0, 'width', 'height', 'depth-20', WHITE), box('window', 'width/2-170', 200, 'depth-20', 340, 340, 12, GLASS), box('panel', 20, 'height-110', 'depth-20', 'width-40', 70, 8, DARK)], [need('wm-power', 'power', 'width+80', 300, { note: 'beside the washing machine', dedicated: true }), need('wm-cold', 'cold', 'width+80', 600, { note: 'water inlet tap' }), need('wm-waste', 'waste', 'width+80', 600, { note: 'standpipe / drain' })], { appliance: 'washer' }),
  def(
    'kitchen-sink', 'Kitchen sink unit', 'Kitchen',
    [dim('width', 1200, 600, 2000, 100), dim('depth', 600, 500, 700), dim('height', 850, 800, 900), num('bowl', 'Bowl width', 450, 300, 700)],
    [
      box('cabinet', 0, 100, 0, 'width', 'height-140', 'depth-20', WHITE),
      box('plinth', 0, 0, 40, 'width', 100, 'depth-60', DARK),
      box('top', 0, 'height-40', 0, 'width', 40, 'depth', '#6b6f73'),
      cut(box('bowl', 'width*0.15', 'height-40-180', 'depth*0.15', 'bowl', 220, 'depth*0.65', STEEL)),
      box('tap', 'width*0.15+bowl/2-15', 'height', 'depth*0.07', 30, 280, 30, METAL),
    ],
    [need('sink-cold', 'cold', 'width*0.15+bowl/2-60', 550, { note: 'tap, cold' }), need('sink-hot', 'hot', 'width*0.15+bowl/2+60', 550, { note: 'tap, hot' }), need('sink-waste', 'waste', 'width*0.15+bowl/2', 450, { note: 'trap' }), need('counter-power', 'power', 'width*0.8', 1100, { count: 2, note: 'worktop sockets' })],
    { appliance: 'kitchen-sink' },
  ),

  // ---------------------------------------------------------------- plant: too big for a plumbing panel, so it stands on the floor plan
  def(
    'water-heater', 'Water heater (tank)', 'Climate',
    [dim('width', 450, 300, 800, 10), dim('depth', 450, 300, 800, 10), dim('height', 900, 400, 2000, 10), num('litres', 'Volume (L, for the plumbing)', 80, 5, 1000, 5)],
    [cyl('tank', 0, 40, 0, 'width', 'height-40', WHITE), cyl('base', 'width*0.05', 0, 'depth*0.05', 'width*0.9', 40, DARK), box('cover', 'width*0.3', 'height-120', 'depth-8', 'width*0.4', 80, 8, DARK)],
    [need('wh-cold', 'cold', 'width*0.3', 120, { note: 'cold in, with safety group' }), need('wh-hot', 'hot', 'width*0.7', 120, { note: 'hot out' }), need('wh-power', 'power', 'width/2', 400, { note: 'heater supply', dedicated: true })],
    { appliance: 'water-heater' },
  ),
  def(
    'storage-tank', 'Storage tank', 'Climate',
    [dim('width', 650, 400, 1200, 10), dim('depth', 650, 400, 1200, 10), dim('height', 1500, 800, 2400, 10), num('litres', 'Volume (L)', 500, 50, 5000, 10)],
    [cyl('tank', 0, 0, 0, 'width', 'height', '#9aa5b1')],
    [need('tank-cold', 'cold', 'width*0.3', 300, { note: 'inlet' }), need('tank-hot', 'hot', 'width*0.7', 300, { note: 'outlet' })],
  ),
  def(
    'softener', 'Water softener', 'Climate',
    [dim('width', 480, 350, 700, 10), dim('depth', 350, 300, 600, 10), dim('height', 900, 600, 1400, 10)],
    [cyl('resin', 0, 0, 0, 'depth', 'height', '#2563eb'), box('brine', 'depth+10', 0, 0, 'width-depth-10', 'height*0.55', 'depth', '#9ca3af')],
    [need('sf-cold', 'cold', 'depth/2', 600, { note: 'raw water in, soft water out' }), need('sf-waste', 'waste', 'width*0.8', 100, { note: 'regeneration drain' }), need('sf-power', 'power', 'width/2', 1000, { note: 'softener head', dedicated: true })],
  ),

  // ---------------------------------------------------------------- HVAC: heat pumps, ventilation with heat recovery, diffusers, fans, air conditioners
  // Their duct and heating pipe connections are suggested as outlines (side 'top': in the ceiling above); several of these units have an
  // Ethernet port (app, building management): the choice adds a network outlet to the suggestions.
  def(
    'hvac-hrv-floor', 'Ventilation unit with heat recovery (floor standing)', 'HVAC',
    [dim('width', 600, 450, 900, 10), dim('depth', 600, 450, 800, 10), dim('height', 1850, 1200, 2200, 10), {key:'airflow',label:'Airflow (m³/h)',type:'number',default:350,min:50,max:2000,step:10}, {key:'pressure',label:'Pressure it can give (Pa)',type:'number',default:150,min:50,max:600,step:10}, choice('network', 'Ethernet', 1, [[0, 'None'], [1, 'Ethernet port (app / building management)']])],
    [box('body', 0, 0, 0, 'width', 'height', 'depth', WHITE), box('door', 10, 60, 'depth-6', 'width-20', 'height*0.55', 6, '#e4e7ea'), box('display', 'width*0.4', 'height*0.8', 'depth-6', 'width*0.2', 60, 6, DARK), cyl('spigot1', 'width*0.15-62', 'height-60', 'depth/2-62', 125, 60, METAL), cyl('spigot2', 'width*0.38-62', 'height-60', 'depth/2-62', 125, 60, METAL), cyl('spigot3', 'width*0.62-62', 'height-60', 'depth/2-62', 125, 60, METAL), cyl('spigot4', 'width*0.85-62', 'height-60', 'depth/2-62', 125, 60, METAL)],
    [need('hrv-power', 'power', 'width/2', 300, { note: 'fused connection for the ventilation unit', dedicated: true }), need('hrv-net', 'network', 'width/2', 400, { show: 'network', note: 'unit Ethernet port' }), need('hrv-fresh', 'air-fresh', 'width*0.15', 'height', { side: 'top', note: 'fresh air from outside' }), need('hrv-supply', 'air-supply', 'width*0.38', 'height', { side: 'top', note: 'supply air to the rooms' }), need('hrv-extract', 'air-extract', 'width*0.62', 'height', { side: 'top', note: 'extract air from the rooms' }), need('hrv-exhaust', 'air-exhaust', 'width*0.85', 'height', { side: 'top', note: 'exhaust air to outside' }), need('hrv-drain', 'waste', 'width*0.9', 150, { note: 'condensate drain' })],
    { appliance: 'hvac-unit' },
  ),
  def(
    'hvac-hrv-ceiling', 'Ventilation unit with heat recovery (in the ceiling)', 'HVAC',
    [dim('width', 1000, 700, 1400, 10), dim('depth', 700, 500, 900, 10), dim('height', 300, 200, 450, 10), {key:'airflow',label:'Airflow (m³/h)',type:'number',default:350,min:50,max:2000,step:10}, {key:'pressure',label:'Pressure it can give (Pa)',type:'number',default:150,min:50,max:600,step:10}, choice('network', 'Ethernet', 1, [[0, 'None'], [1, 'Ethernet port (app / building management)']])],
    [box('body', 0, 0, 0, 'width', 'height', 'depth', '#d9dde0'), box('cover', 'width*0.1', 0, 'depth*0.1', 'width*0.8', 6, 'depth*0.8', '#bfc5ca'), cyl('spigot1', 'width*0.12', 'height-60', 'depth*0.2', 125, 60, METAL), cyl('spigot2', 'width*0.35', 'height-60', 'depth*0.2', 125, 60, METAL), cyl('spigot3', 'width*0.58', 'height-60', 'depth*0.2', 125, 60, METAL), cyl('spigot4', 'width*0.8', 'height-60', 'depth*0.2', 125, 60, METAL)],
    [need('hrvc-power', 'power', 'width/2', 'height', { side: 'top', note: 'fused connection above the unit', dedicated: true }), need('hrvc-net', 'network', 'width/2', 'height', { side: 'top', show: 'network', note: 'unit Ethernet port' }), need('hrvc-fresh', 'air-fresh', 'width*0.18', 'height', { side: 'top', note: 'fresh air from outside' }), need('hrvc-supply', 'air-supply', 'width*0.4', 'height', { side: 'top', note: 'supply air to the rooms' }), need('hrvc-extract', 'air-extract', 'width*0.62', 'height', { side: 'top', note: 'extract air from the rooms' }), need('hrvc-exhaust', 'air-exhaust', 'width*0.84', 'height', { side: 'top', note: 'exhaust air to outside' }), need('hrvc-drain', 'waste', 'width*0.9', 'height', { side: 'top', note: 'condensate drain' })],
    { mount: 'ceiling', appliance: 'hvac-unit' },
  ),
  def(
    'hvac-diffuser-supply', 'Ceiling diffuser (supply air)', 'HVAC',
    [dim('width', 200, 120, 400, 10), dim('depth', 200, 120, 400, 10), dim('height', 50, 30, 120, 5)],
    [cyl('plate', 0, 0, 0, 'width', 8, '#f3f4f6'), cyl('disc', 'width*0.2', 8, 'width*0.2', 'width*0.6', 14, '#e5e7eb')],
    [need('diff-supply', 'air-supply', 'width/2', 'height', { side: 'top', note: 'supply air duct, Ø125' })],
    { mount: 'ceiling', appliance: 'diffuser' },
  ),
  def(
    'hvac-diffuser-extract', 'Ceiling valve (extract air)', 'HVAC',
    [dim('width', 200, 120, 400, 10), dim('depth', 200, 120, 400, 10), dim('height', 50, 30, 120, 5)],
    [cyl('plate', 0, 0, 0, 'width', 8, '#f3f4f6'), cyl('disc', 'width*0.25', 8, 'width*0.25', 'width*0.5', 14, '#d1d5db')],
    [need('diff-extract', 'air-extract', 'width/2', 'height', { side: 'top', note: 'extract air duct, Ø125' })],
    { mount: 'ceiling', appliance: 'diffuser' },
  ),
  def(
    'hvac-grille-wall', 'Wall grille (supply or extract)', 'HVAC',
    [dim('width', 300, 150, 600, 10), dim('depth', 80, 40, 150, 5), dim('height', 120, 80, 300, 10), choice('air', 'Air', 1, [[1, 'Supply air'], [2, 'Extract air']])],
    [box('frame', 0, 0, 0, 'width', 'height', 'depth', '#f3f4f6'), box('slats', 10, 15, 'depth-6', 'width-20', 6, 6, '#cbd5e1', { repeat: { n: '5', dy: '18' } })],
    [need('grille-s', 'air-supply', 'width/2', 'height/2', { show: 'air == 1', note: 'supply air duct behind the grille' }), need('grille-e', 'air-extract', 'width/2', 'height/2', { show: 'air == 2', note: 'extract air duct behind the grille' })],
    { mount: 'wall', mountY: '2200', appliance: 'diffuser' },
  ),
  def(
    'hvac-wall-fan', 'Wall fan (bathroom, kitchen)', 'HVAC',
    [dim('width', 180, 120, 300, 10), dim('depth', 90, 40, 200, 5), dim('height', 180, 120, 300, 10), choice('ducted', 'Exhaust', 0, [[0, 'Straight through the wall'], [1, 'Duct to outside']])],
    [box('plate', 0, 0, 0, 'width', 'height', 'depth', WHITE), box('grille', 'width*0.15', 'height*0.15', 'depth-4', 'width*0.7', 'height*0.7', 4, '#e5e7eb')],
    [need('fan-power', 'power', 'width/2', 'height+150', { note: 'fan supply (with the light switch or a humidity control)' }), need('fan-switch', 'switch', 'width+150', 1100, { note: 'fan switch' }), need('fan-duct', 'air-exhaust', 'width/2', 'height/2', { show: 'ducted', note: 'duct to outside, Ø100' })],
    { mount: 'wall', mountY: '2100', appliance: 'wall-fan' },
  ),
  def(
    'hvac-duct-fan', 'Duct fan (in-line)', 'HVAC',
    [dim('width', 320, 200, 600, 10), dim('depth', 170, 100, 300, 10), dim('height', 170, 100, 300, 10), choice('air', 'In the duct of', 2, [[0, 'Fresh air'], [1, 'Supply air'], [2, 'Extract air'], [3, 'Exhaust air']]), {key:'boost',label:'Pressure it adds (Pa)',type:'number',default:200,min:50,max:800,step:10}],
    [box('tube', 0, 0, 0, 'width', 'height', 'depth', '#9ca3af'), box('terminal', 'width*0.4', 'height-30', 'depth*0.3', 'width*0.2', 30, 'depth*0.4', DARK)],
    [
      need('dfan-power', 'power', 'width/2', 'height', { side: 'top', note: 'fan supply above the duct fan', dedicated: true }),
      ...(['air-fresh', 'air-supply', 'air-extract', 'air-exhaust'] as const).flatMap((k, i) => [
        need(`dfan-${k.slice(4)}-in`, k, 0, 'height', { side: 'top', show: `air == ${i}`, note: 'duct from the rooms (air in)' }),
        need(`dfan-${k.slice(4)}-out`, k, 'width', 'height', { side: 'top', show: `air == ${i}`, note: 'duct towards the unit (air out)' }),
      ]),
    ],
    { mount: 'ceiling', appliance: 'duct-fan' },
  ),
  def(
    'hvac-intake', 'Outside air intake grille', 'HVAC',
    [dim('width', 250, 150, 400, 10), dim('depth', 120, 60, 250, 10), dim('height', 250, 150, 400, 10)],
    [box('hood', 0, 0, 0, 'width', 'height', 'depth', '#9ca3af'), box('slats', 20, 30, 'depth-8', 'width-40', 8, 8, '#6b7280', { repeat: { n: '6', dy: '30' } })],
    [need('intake', 'air-fresh', 'width/2', 'height/2', { note: 'fresh air duct from the wall hood' })],
    { mount: 'wall', mountY: '2300', appliance: 'diffuser' },
  ),
  def(
    'hvac-exhaust-hood', 'Exhaust air hood', 'HVAC',
    [dim('width', 250, 150, 400, 10), dim('depth', 150, 60, 250, 10), dim('height', 250, 150, 400, 10)],
    [box('hood', 0, 0, 0, 'width', 'height', 'depth', '#6b7280'), box('lip', 10, 'height*0.1', 'depth-10', 'width-20', 'height*0.3', 10, '#4b5563')],
    [need('exhaust', 'air-exhaust', 'width/2', 'height/2', { note: 'exhaust air duct to the wall hood' })],
    { mount: 'wall', mountY: '2300', appliance: 'diffuser' },
  ),
  def(
    'hvac-ac-split', 'Air conditioner (wall unit)', 'HVAC',
    [dim('width', 900, 700, 1200, 10), dim('depth', 210, 180, 260), dim('height', 290, 250, 350), choice('network', 'Ethernet', 1, [[0, 'None'], [1, 'Ethernet port (app / building management)']])],
    [box('body', 0, 0, 0, 'width', 'height', 'depth', WHITE), box('vent', 20, 20, 'depth-30', 'width-40', 60, 30, '#e1e4e6')],
    [need('ac-power', 'power', 'width+200', 2000, { note: 'supply to the unit', dedicated: true }), need('ac-net', 'network', 'width+200', 1900, { show: 'network', note: 'unit Ethernet or Wi-Fi bridge' }), need('ac-drain', 'waste', 'width+200', 1900, { note: 'condensate drain, falls away from the unit' })],
    { mount: 'wall', mountY: '2000' },
  ),
  def(
    'hvac-ac-cassette', 'Air conditioner (ceiling cassette)', 'HVAC',
    [dim('width', 840, 600, 1000, 10), dim('depth', 840, 600, 1000, 10), dim('height', 250, 200, 320, 10), choice('network', 'Ethernet', 1, [[0, 'None'], [1, 'Ethernet port (app / building management)']])],
    [box('body', 0, 0, 0, 'width', 'height', 'depth', '#e5e7eb'), box('panel', 0, 0, 0, 'width', 20, 'depth', WHITE), box('vent', 'width*0.1', 0, 'depth*0.1', 'width*0.8', 10, 'depth*0.1', '#cbd5e1')],
    [need('cas-power', 'power', 'width/2', 'height', { side: 'top', note: 'supply above the cassette', dedicated: true }), need('cas-net', 'network', 'width*0.4', 'height', { side: 'top', show: 'network', note: 'unit Ethernet' }), need('cas-drain', 'waste', 'width*0.9', 'height', { side: 'top', note: 'condensate drain' })],
    { mount: 'ceiling' },
  ),
  def(
    'hvac-ac-outdoor', 'Air conditioner / split outdoor unit', 'HVAC',
    [dim('width', 800, 600, 1100, 10), dim('depth', 300, 250, 450, 10), dim('height', 600, 450, 900, 10)],
    [box('body', 0, 80, 0, 'width', 'height-80', 'depth', '#d9dde0'), box('fan', 'width*0.1', 'height*0.2', 'depth-5', 'width*0.8', 'height*0.6', 5, DARK), box('feet', 0, 0, 0, 'width', 80, 'depth', DARK)],
    [need('aco-power', 'power', 'width/2', 400, { note: 'outdoor unit supply', dedicated: true })],
    { fixed: true },
  ),
  def(
    'hvac-heat-pump-outdoor', 'Heat pump (air to water, outdoor unit)', 'HVAC',
    [dim('width', 1100, 700, 1600, 10), dim('depth', 450, 350, 800, 10), dim('height', 900, 600, 1400, 10), choice('network', 'Ethernet', 1, [[0, 'None'], [1, 'Ethernet port (app / building management)']])],
    [box('body', 0, 150, 0, 'width', 'height-150', 'depth', '#d9dde0'), box('fan', 'width*0.1', 'height*0.2', 'depth-6', 'width*0.55', 'height*0.6', 6, DARK), box('feet', 0, 0, 0, 'width', 150, 'depth', DARK)],
    [need('hp-power', 'power', 'width/2', 600, { note: 'heat pump supply', dedicated: true }), need('hp-net', 'network', 'width/2', 700, { show: 'network', note: 'heat pump Ethernet (app, smart grid)' }), need('hp-flow', 'heat', 'width*0.8', 200, { note: 'heating flow to the house' }), need('hp-return', 'heat', 'width*0.9', 200, { note: 'heating return from the house' }), need('hp-waste', 'waste', 'width*0.6', 100, { note: 'condensate drain' })],
    { fixed: true, appliance: 'heat-pump' },
  ),
  def(
    'hvac-heat-pump-indoor', 'Heat pump (indoor / hydraulic unit)', 'HVAC',
    [dim('width', 600, 500, 800, 10), dim('depth', 650, 500, 800, 10), dim('height', 1800, 900, 2100, 10), choice('network', 'Ethernet', 1, [[0, 'None'], [1, 'Ethernet port (app / building management)']])],
    [box('body', 0, 0, 0, 'width', 'height', 'depth', WHITE), box('display', 'width*0.35', 'height*0.8', 'depth-6', 'width*0.3', 80, 6, DARK), box('door', 10, 60, 'depth-6', 'width-20', 'height*0.6', 6, '#e4e7ea')],
    [need('hpi-power', 'power', 'width/2', 400, { note: 'indoor unit supply (and the heating element)', dedicated: true }), need('hpi-net', 'network', 'width/2', 500, { show: 'network', note: 'heat pump Ethernet (app, smart grid)' }), need('hpi-flow', 'heat', 'width*0.3', 200, { note: 'heating flow' }), need('hpi-return', 'heat', 'width*0.5', 200, { note: 'heating return' }), need('hpi-cold', 'cold', 'width*0.7', 200, { note: 'cold water (filling the system)' }), need('hpi-waste', 'waste', 'width*0.9', 100, { note: 'safety valve drain' })],
    { appliance: 'heat-pump' },
  ),
  def(
    'hvac-radiator', 'Panel radiator', 'HVAC',
    [dim('width', 800, 400, 2400, 100), dim('depth', 100, 60, 160, 10), dim('height', 600, 300, 900, 50), choice('type', 'Panels (type)', 22, [[11, 'Type 11: one panel'], [21, 'Type 21: panel and fins'], [22, 'Type 22: two panels and fins'], [33, 'Type 33: three panels']])],
    [box('panel', 0, 0, 0, 'width', 'height', 'depth', '#f3f4f6'), box('fins', 0, 0, 'depth-8', 'width', 'height', 8, '#e5e7eb')],
    [need('rad-flow', 'heat', 'width*0.95', 60, { note: 'radiator flow' }), need('rad-return', 'heat', 'width*0.05', 60, { note: 'radiator return' })],
    { mount: 'wall', mountY: '150', appliance: 'radiator' },
  ),
  def(
    'hvac-radiator-column', 'Column radiator (cast iron / steel)', 'HVAC',
    [count('sections', 'Sections', 10, 3, 30), dim('width', 460, 140, 1400, 10, 'sections*46'), dim('depth', 160, 100, 240, 10), dim('height', 600, 300, 1000, 50)],
    [box('feet', 0, 0, 0, 'width', 60, 'depth', DARK), box('body', 0, 60, 0, 'width', 'height-60', 'depth', '#e9e7e2'), box('rib', 3, 60, 'depth-6', 40, 'height-60', 6, '#cfcbc3', { repeat: { n: 'sections', dx: '46' } })],
    [need('col-flow', 'heat', 'width-30', 80, { note: 'radiator flow' }), need('col-return', 'heat', 30, 80, { note: 'radiator return' })],
    { mount: 'floor', appliance: 'radiator' },
  ),
  def(
    'hvac-radiator-towel', 'Towel radiator (bathroom)', 'HVAC',
    [dim('width', 500, 400, 800, 50), dim('depth', 80, 50, 120, 10), dim('height', 1200, 700, 1800, 50)],
    [box('rails', 0, 0, 0, 'width', 'height', 'depth', '#e5e7eb'), box('bars', 'width*0.05', 'height*0.05', 'depth*0.3', 'width*0.9', 'height*0.9', 'depth*0.4', '#cbd5e1')],
    [need('tow-flow', 'heat', 'width*0.9', 60, { note: 'towel radiator flow' }), need('tow-return', 'heat', 'width*0.1', 60, { note: 'towel radiator return' })],
    { mount: 'wall', mountY: '300', appliance: 'radiator' },
  ),
  furnace('hvac-furnace-gas', 'Gas furnace (condensing boiler, floor standing)', 600, 650, 1000, 24, '#e7e9ec', 'gas'),
  furnace('hvac-furnace-oil', 'Oil furnace (boiler with burner)', 650, 850, 1100, 28, '#d6d9dd', 'oil'),
  furnace('hvac-furnace-pellet', 'Pellet furnace (boiler with hopper)', 800, 900, 1400, 20, '#cfd3d8', 'pellet'),
  def(
    'hvac-boiler-wall', 'Wall hung gas boiler', 'HVAC',
    [dim('width', 400, 350, 500, 10), dim('depth', 300, 250, 400, 10), dim('height', 700, 600, 900, 10), num('kw', 'Output (kW)', 24, 8, 45, 1), num('flue', 'Flue diameter', 80, 60, 200, 10)],
    [box('body', 0, 0, 0, 'width', 'height', 'depth', WHITE), box('display', 'width*0.35', 'height*0.8', 'depth-6', 'width*0.3', 60, 6, DARK), cyl('flue', 'width/2-flue/2', 'height-200', 'depth/2-flue/2', 'flue', 200, '#9ca3af')],
    [need('wb-power', 'power', 'width/2', 400, { note: 'boiler supply', dedicated: true }), need('wb-flow', 'heat', 'width*0.3', 0, { side: 'front', note: 'heating flow' }), need('wb-return', 'heat', 'width*0.5', 0, { side: 'front', note: 'heating return' }), need('wb-waste', 'waste', 'width*0.8', 0, { side: 'front', note: 'condensate drain' })],
    { mount: 'wall', mountY: '1300', appliance: 'furnace' },
  ),
  def(
    'hvac-district-unit', 'District heating unit (substation)', 'HVAC',
    [dim('width', 500, 350, 700, 10), dim('depth', 250, 180, 400, 10), dim('height', 800, 500, 1100, 10), num('kw', 'Output (kW)', 12, 3, 100, 1)],
    [box('body', 0, 0, 0, 'width', 'height', 'depth', '#d1d5db'), box('meter', 'width*0.1', 'height*0.6', 'depth-6', 'width*0.3', 120, 6, DARK), box('valves', 'width*0.55', 'height*0.2', 'depth-6', 'width*0.35', 200, 6, '#b45309')],
    [need('dh-power', 'power', 'width/2', 'height+100', { side: 'top', note: 'controller and meter supply', dedicated: true }), need('dh-flow', 'heat', 'width*0.3', 0, { side: 'front', note: 'heating flow' }), need('dh-return', 'heat', 'width*0.6', 0, { side: 'front', note: 'heating return' })],
    { mount: 'wall', mountY: '1000', appliance: 'heat-interface' },
  ),
  def(
    'hvac-chimney', 'Chimney (flue shaft)', 'HVAC',
    [dim('width', 400, 200, 800, 10), dim('depth', 400, 200, 800, 10), dim('height', 2500, 2000, 3500, 10), num('flue', 'Flue diameter', 150, 80, 300, 10)],
    [box('shaft', 0, 0, 0, 'width', 'height', 'depth', '#b9a58d'), cyl('flue', 'width/2-flue/2', 0, 'depth/2-flue/2', 'flue', 'height', '#6b7280')],
    [],
    { fixed: true },
  ),

  // ---------------------------------------------------------------- other: media, garage, kitchen island
  def(
    'kitchen-island', 'Kitchen island', 'Kitchen',
    [dim('width', 2400, 1200, 4000, 100), dim('depth', 1000, 700, 1400, 50), dim('height', 900, 850, 950, 10)],
    [box('base', 0, 0, 0, 'width', 'height-40', 'depth', WOOD), box('top', 0, 'height-40', 0, 'width', 40, 'depth', '#6b6f73')],
    [need('island-power', 'power', 'width/2', 700, { side: 'front', count: 2, note: 'sockets on the side of the island' })],
    { fixed: true },
  ),
  def(
    'server-rack', 'Server rack (42U)', 'Other',
    [dim('width', 600, 500, 800, 10), dim('depth', 1000, 600, 1200, 10), dim('height', 2000, 1000, 2200, 10)],
    [box('frame', 0, 0, 0, 'width', 'height', 'depth', '#1f2937'), box('door', 20, 40, 'depth-8', 'width-40', 'height-80', 8, '#374151'), box('units', 'width*0.1', 'height*0.15', 'depth-12', 'width*0.8', 'height*0.6', 4, '#4b5563')],
    [need('rack-power', 'power', 'width*0.3', 400, { side: 'back', count: 2, dedicated: true, note: 'two supplies (UPS and the rack)' }), need('rack-net', 'network', 'width*0.7', 1200, { side: 'back', count: 6, note: 'uplinks and patch to the media panel' }), need('rack-fibre', 'fiber', 'width*0.5', 1500, { side: 'back', note: 'fibre from the street' })],
    { fixed: true },
  ),
  def(
    'projector', 'Projector (ceiling)', 'Living room',
    [dim('width', 420, 300, 600, 10), dim('depth', 320, 250, 500, 10), dim('height', 150, 100, 250, 10)],
    [box('body', 0, 0, 0, 'width', 'height', 'depth', '#e5e7eb'), box('lens', 'width*0.1', 20, 'depth-8', 90, 90, 8, DARK)],
    [need('proj-power', 'power', 'width/2', 'height', { side: 'top', note: 'projector supply' }), need('proj-net', 'network', 'width*0.7', 'height', { side: 'top', note: 'projector Ethernet and HDMI over network' })],
    { mount: 'ceiling' },
  ),
  def(
    'cinema-screen', 'Cinema screen (wall)', 'Living room',
    [dim('width', 3000, 1800, 5000, 100), dim('depth', 100, 60, 200, 10), dim('height', 1700, 1000, 2400, 100)],
    [box('frame', 0, 0, 0, 'width', 'height', 'depth', DARK), box('canvas', 40, 40, 'depth-4', 'width-80', 'height-80', 4, '#f3f4f6')],
    [need('screen-power', 'power', 'width/2', 'height+100', { side: 'top', note: 'motor of the screen' })],
    { mount: 'wall', mountY: '600' },
  ),
  def(
    'ev-charger', 'EV charger (wall box)', 'Other',
    [dim('width', 250, 200, 350, 10), dim('depth', 150, 100, 250, 10), dim('height', 400, 300, 500, 10), num('kw', 'Power (kW)', 11, 3, 22, 1)],
    [box('body', 0, 0, 0, 'width', 'height', 'depth', '#e5e7eb'), box('strip', 'width*0.1', 'height*0.8', 'depth-4', 'width*0.8', 20, 4, '#16a34a')],
    [need('ev-power', 'power', 'width/2', 'height+100', { side: 'top', note: 'charger supply (own breaker and RCD)', dedicated: true }), need('ev-net', 'network', 'width*0.8', 'height+100', { side: 'top', note: 'charger Ethernet (load management)' })],
    { mount: 'wall', mountY: '1100' },
  ),
  def(
    'car', 'Car', 'Other',
    [dim('width', 1900, 1700, 2100, 10), dim('depth', 4600, 3600, 5500, 10), dim('height', 1500, 1300, 1900, 10)],
    [box('body', 0, 250, 0, 'width', 'height-250', 'depth', '#9ca3af'), box('cabin', 'width*0.1', 'height*0.6', 'depth*0.25', 'width*0.8', 'height*0.4', 'depth*0.45', '#cbd5e1'), box('wheels', 0, 0, 'depth*0.1', 'width', 300, 'depth*0.8', DARK)],
    [],
    { fixed: true },
  ),

  // ---------------------------------------------------------------- solar
  def(
    'solar-inverter-string', 'Solar inverter (string)', 'Solar',
    [dim('width', 500, 300, 800, 10), dim('depth', 200, 150, 350, 10), dim('height', 600, 350, 900, 10), num('kw', 'AC output (kW)', 8, 1, 50, 1), choice('phases', 'Phases', 3, [[1, 'Single phase'], [3, 'Three phase']]), count('mppts', 'Inputs (MPPT)', 2, 1, 4), num('mpptMin', 'MPPT from (V)', 160, 50, 400, 10), num('mpptMax', 'MPPT to (V)', 800, 200, 1000, 10), num('maxDcV', 'Maximum DC voltage (V)', 1000, 200, 1500, 50), num('maxA', 'Current per input (A)', 16, 8, 40, 1), choice('network', 'Ethernet', 1, [[0, 'None'], [1, 'Ethernet port (monitoring)']])],
    [box('body', 0, 0, 0, 'width', 'height', 'depth', '#e7e9ec'), box('fins', 'width*0.1', 'height*0.1', 'depth-6', 'width*0.8', 'height*0.6', 6, '#c9ced3'), box('display', 'width*0.4', 'height*0.82', 'depth-4', 'width*0.2', 50, 4, DARK)],
    [need('inv-ac', 'power', 'width/2', 'height+150', { side: 'top', note: 'AC output to the electrical panel (own breaker)', dedicated: true }), need('inv-net', 'network', 'width*0.8', 'height+150', { side: 'top', show: 'network', note: 'inverter Ethernet (monitoring)' })],
    { mount: 'wall', mountY: '1200' },
  ),
  def(
    'solar-inverter-hybrid', 'Solar inverter (hybrid, with battery port)', 'Solar',
    [dim('width', 520, 300, 800, 10), dim('depth', 230, 150, 350, 10), dim('height', 700, 350, 900, 10), num('kw', 'AC output (kW)', 10, 1, 50, 1), choice('phases', 'Phases', 3, [[1, 'Single phase'], [3, 'Three phase']]), count('mppts', 'Inputs (MPPT)', 2, 1, 4), num('mpptMin', 'MPPT from (V)', 150, 50, 400, 10), num('mpptMax', 'MPPT to (V)', 850, 200, 1000, 10), num('maxDcV', 'Maximum DC voltage (V)', 1000, 200, 1500, 50), num('maxA', 'Current per input (A)', 16, 8, 40, 1), num('chargeKw', 'Battery charge power (kW)', 10, 1, 50, 1), choice('network', 'Ethernet', 1, [[0, 'None'], [1, 'Ethernet port (monitoring)']])],
    [box('body', 0, 0, 0, 'width', 'height', 'depth', '#dfe3e8'), box('fins', 'width*0.1', 'height*0.1', 'depth-6', 'width*0.8', 'height*0.6', 6, '#b9c0c8'), box('display', 'width*0.4', 'height*0.84', 'depth-4', 'width*0.2', 50, 4, '#1f6feb')],
    [need('hyb-ac', 'power', 'width/2', 'height+150', { side: 'top', note: 'AC output to the electrical panel (own breaker)', dedicated: true }), need('hyb-net', 'network', 'width*0.8', 'height+150', { side: 'top', show: 'network', note: 'inverter Ethernet (monitoring)' })],
    { mount: 'wall', mountY: '1100' },
  ),
  def(
    'solar-battery', 'Home battery (stack)', 'Solar',
    [dim('width', 600, 400, 900, 10), dim('depth', 220, 150, 400, 10), dim('height', 1100, 400, 2000, 10), num('kwh', 'Capacity (kWh)', 10, 2, 60, 1)],
    [box('body', 0, 0, 0, 'width', 'height', 'depth', '#d4d8dd'), box('strip', 'width*0.1', 'height*0.45', 'depth-4', 'width*0.8', 30, 4, '#16a34a')],
    [need('bat-power', 'power', 'width/2', 'height+100', { side: 'top', note: 'battery supply and charger', dedicated: true })],
    { mount: 'floor' },
  ),
  def(
    'solar-ac-box', 'AC junction box (microinverters)', 'Solar',
    [dim('width', 300, 200, 500, 10), dim('depth', 150, 100, 250, 10), dim('height', 400, 200, 600, 10)],
    [box('body', 0, 0, 0, 'width', 'height', 'depth', '#9ca3af'), box('lid', 10, 10, 'depth-4', 'width-20', 'height-20', 4, '#d1d5db')],
    [need('acb-ac', 'power', 'width/2', 'height+100', { side: 'top', note: 'AC from the microinverters to the electrical panel (own breaker)', dedicated: true }), need('acb-net', 'network', 'width*0.8', 'height+100', { side: 'top', note: 'monitoring gateway Ethernet' })],
    { mount: 'wall', mountY: '1500' },
  ),

  // ---------------------------------------------------------------- bathroom
  def(
    'bath', 'Bath', 'Bathroom',
    [dim('width', 1700, 1400, 1900, 100), dim('depth', 750, 700, 900), dim('height', 560, 450, 650)],
    [box('shell', 0, 0, 0, 'width', 'height', 'depth', CERAMIC), cut(box('tub', 70, 120, 70, 'width-140', 'height', 'depth-140', '#dfe9ee')), cyl('tapbase', 'width-90', 'height', 'depth/2-20', 40, 120, METAL)],
    [need('bath-cold', 'cold', 'width-200', 650, { note: 'bath tap, cold' }), need('bath-hot', 'hot', 'width-100', 650, { note: 'bath tap, hot' }), need('bath-waste', 'waste', 'width-150', 120, { note: 'waste and overflow' })],
    { appliance: 'bath' },
  ),
  def(
    'shower', 'Shower cabin', 'Bathroom',
    [dim('width', 900, 700, 1800, 100), dim('depth', 900, 700, 1200, 100), dim('height', 2100, 1900, 2300)],
    [box('tray', 0, 0, 0, 'width', 80, 'depth', CERAMIC), box('glassfront', 0, 80, 'depth-8', 'width', 'height-80', 8, GLASS), box('glassside', 'width-8', 80, 0, 8, 'height-80', 'depth', GLASS), cyl('head', 'width/2-100', 'height-100', 150, 200, 20, METAL)],
    [need('sh-cold', 'cold', 'width/2-90', 1000, { note: 'thermostatic mixer' }), need('sh-hot', 'hot', 'width/2+90', 1000, { note: 'thermostatic mixer' }), need('sh-waste', 'waste', 'width/2', 100, { note: 'shower trap' })],
    { appliance: 'shower' },
  ),
  def(
    'wc', 'WC', 'Bathroom',
    [dim('width', 370, 340, 420), dim('depth', 650, 550, 750), dim('height', 800, 750, 900)],
    [box('tank', 0, 400, 0, 'width', 'height-400', 200, CERAMIC), box('pedestal', 'width*0.2', 0, 40, 'width*0.6', 400, 360, CERAMIC), cyl('bowl', 0, 280, 120, 'width', 140, CERAMIC), cut(cyl('hole', 'width*0.15', 330, 'width*0.15+120', 'width*0.7', 120, '#e5ecef')), box('flush', 'width/2-25', 'height', 80, 50, 10, 40, METAL)],
    [need('wc-cold', 'cold', 'width/2', 250, { note: 'angle valve for the cistern' }), need('wc-waste', 'waste', 'width/2', 180, { note: '110 mm outlet to the wall or floor' })],
    { appliance: 'wc' },
  ),
  def(
    'basin', 'Wash basin with vanity', 'Bathroom',
    [dim('width', 600, 400, 1500, 50), dim('depth', 460, 350, 560), dim('height', 850, 750, 900)],
    [box('cabinet', 0, 0, 0, 'width', 'height-150', 'depth', WHITE), box('top', 0, 'height-150', 0, 'width', 150, 'depth', CERAMIC), cut(cyl('bowl', 'width/2-200', 'height-150+30', 'depth/2-200', 400, 130, '#e5ecef')), box('tap', 'width/2-15', 'height', 30, 30, 160, 30, METAL)],
    [need('wb-cold', 'cold', 'width/2-60', 550, { note: 'basin tap, cold' }), need('wb-hot', 'hot', 'width/2+60', 550, { note: 'basin tap, hot' }), need('wb-waste', 'waste', 'width/2', 500, { note: 'trap' }), need('wb-power', 'power', 'width+250', 1100, { note: 'shaver / hair dryer socket (not within 0.6 m of the basin)' }), need('wb-light', 'light', 'width/2', 1900, { note: 'mirror light' })],
    { appliance: 'basin' },
  ),

  // ---------------------------------------------------------------- climate and lighting
  def('lamp-floor', 'Floor lamp', 'Lighting', [dim('width', 350, 200, 600), dim('depth', 350, 200, 600), dim('height', 1600, 1000, 2000)], [cyl('base', 'width/2-120', 0, 'depth/2-120', 240, 30, DARK), cyl('pole', 'width/2-12', 30, 'depth/2-12', 24, 'height-330', METAL), cyl('shade', 0, 'height-330', 0, 'width', 330, '#efe6cc')], [need('lamp-power', 'power', 'width/2', 300, { note: 'beside the lamp' })]),
  def('lamp-table', 'Table lamp', 'Lighting', [dim('width', 250, 150, 450), dim('depth', 250, 150, 450), dim('height', 500, 250, 700)], [cyl('base', 'width/2-60', 0, 'depth/2-60', 120, 'height*0.6', '#9aa3ab'), cyl('shade', 0, 'height*0.45', 0, 'width', 'height*0.55', '#efe6cc')], []),
  def('ceiling-light', 'Ceiling light', 'Lighting', [dim('width', 400, 150, 800), dim('depth', 400, 150, 800), dim('height', 60, 20, 150)], [cyl('disc', 0, 0, 0, 'width', 'height', '#f6f1e2'), cyl('lamp', 'width*0.25', 0, 'width*0.25', 'width*0.5', 4, '#fff6c6')], [need('ceiling-point', 'light', 'width/2', 'height', { side: 'top', note: 'ceiling light point' })], { mount: 'ceiling' }),
  def('spots', 'Spotlights (row)', 'Lighting', [dim('width', 1890, 90, 8000, 10, '(count-1) * spacing + 90'), dim('depth', 90, 60, 150), dim('height', 40, 20, 100), count('count', 'Spots', 4, 1, 20), num('spacing', 'Spacing', 600, 300, 2000, 50)], [cyl('spot', 0, 0, 0, 90, 'height', '#f0f0f0', { repeat: { n: 'count', dx: 'spacing' } }), cyl('lens', 20, 0, 20, 50, 3, '#fff6c6', { repeat: { n: 'count', dx: 'spacing' } })], [need('spot-points', 'light', 45, 'height', { side: 'top', count: 6, note: 'one light point feeds the row' })], { mount: 'ceiling' }),
  def('led-strip', 'LED strip in a profile', 'Lighting', [dim('width', 3000, 300, 10000, 100), dim('depth', 30, 15, 60, 5), dim('height', 17, 8, 40, 1)], [box('profile', 0, 0, 0, 'width', 'height', 'depth', METAL), box('diffuser', 2, 'height*0.45', 2, 'width-4', 'height*0.55', 'depth-4', '#fff8dc')], [need('led-driver', 'power', 0, 2200, { side: 'back', note: 'driver (transformer) for the strip, at its start', dedicated: true }), need('led-switch', 'switch', 0, 1100, { note: 'switch or dimmer' })], { mount: 'ceiling' }),
  def('pendant', 'Pendant lamp', 'Lighting', [dim('width', 400, 200, 800), dim('depth', 400, 200, 800), dim('height', 900, 400, 2000), num('shade', 'Shade height', 250, 100, 500)], [cyl('cord', 'width/2-3', 'shade', 'depth/2-3', 6, 'height-shade', DARK), cyl('shade', 0, 0, 0, 'width', 'shade', '#efe6cc')], [need('pendant-point', 'light', 'width/2', 'height', { side: 'top', note: 'ceiling light point' })], { mount: 'ceiling' }),
];

// built in: kitchen units, appliances in them, bath, shower and WC do not move, and nothing is laid in the floor under them
// lamps: where the light is and how strong
const LIGHTS: Record<string, NonNullable<FurnitureDef['light']>> = {
  'lamp-floor': { watts: 40, y: 'height-200' },
  'lamp-table': { watts: 25, y: 'height*0.5' },
  'ceiling-light': { watts: 40, y: '0' },
  pendant: { watts: 40, y: 'shade/2' },
  spots: { watts: 24, y: '0' },
  'led-strip': { watts: 30, y: '0' },
};
for (const d of FURNITURE) if (LIGHTS[d.id]) d.light = { ...LIGHTS[d.id] };
for (const d of FURNITURE) if (['base-cabinet', 'tall-cabinet', 'kitchen-sink', 'hob', 'oven', 'dishwasher', 'fridge', 'bath', 'shower', 'wc'].includes(d.id)) d.fixed = true;

registerBuiltinFurniture(FURNITURE);
