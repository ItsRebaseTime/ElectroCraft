// Floor plan close-ups of the example apartment in free editing (every tool shown), for the user guide (docs/images).
// Run `npm run build && npx vite preview --port 4173` first, then `node e2e/screenshots-floor.mjs`. Needs selenium-webdriver and Firefox.
// Set ONLY=name,name to take some of them. A step that no longer finds its element is reported and its image stays as it was.
import { Builder, By, until } from 'selenium-webdriver';
import firefox from 'selenium-webdriver/firefox.js';
import { mkdirSync, readFileSync, writeFileSync } from 'node:fs';
import { dirname, join } from 'node:path';
import { fileURLToPath } from 'node:url';

const ROOT = join(dirname(fileURLToPath(import.meta.url)), '..');
const OUT = join(ROOT, 'docs/images');
const BASE = process.env.APP_URL ?? 'http://localhost:4173/';
const ONLY = process.env.ONLY ? process.env.ONLY.split(',') : null;
mkdirSync(OUT, { recursive: true });

// the apartment without its guide stage (free editing), with a wet area shape drawn on the bathroom
const apartment = JSON.parse(readFileSync(join(ROOT, 'src/assets/examples/apartment.ec'), 'utf8'));
delete apartment.stage;
const free = JSON.stringify(apartment);
apartment.floorPlans[0].shapes.push({ id: 'wet1', type: 'rect', x: 640, y: 395, w: 175, h: 260, stroke: '#2563eb', strokeWidth: 2, fill: '#60a5fa', fillOpacity: 0.18 });
apartment.floorPlans[0].shapes.push({ id: 'wet2', type: 'text', x: 655, y: 415, w: 0, h: 0, stroke: '#1d4ed8', strokeWidth: 1, fill: 'none', fillOpacity: 1, text: 'Wet area', fontSize: 16 });
const withShape = JSON.stringify(apartment);

const o = new firefox.Options().addArguments('-headless').windowSize({ width: 1700, height: 1000 });
o.setPreference('layout.css.prefers-color-scheme.content-override', 1); // light
const d = await new Builder().forBrowser('firefox').setFirefoxOptions(o).build();
const sleep = (ms) => new Promise((r) => setTimeout(r, ms));
const esc = () => d.actions().sendKeys('').perform();
const button = (xp) => d.findElement(By.xpath(xp));

async function open(project, hash = '') {
  await d.get(BASE);
  await sleep(1200);
  await d.executeScript('localStorage.setItem("homecraft.autosave", arguments[0])', project);
  await d.get(BASE + hash);
  await d.navigate().refresh();
  await d.wait(until.elementLocated(By.css('svg.floor-canvas, .canvas')), 20000);
  await sleep(1800);
}
const shot = async (name) => {
  writeFileSync(join(OUT, `${name}.png`), await d.takeScreenshot(), 'base64');
  console.log('wrote', name);
};
const step = async (name, fn) => {
  if (ONLY && !ONLY.includes(name)) return;
  try { await fn(); } catch (e) { console.log('FAILED', name, String(e.message).split('\n')[0]); }
};
try {
  await step('floor-plan', async () => { await open(free, '#floor'); await shot('floor-plan'); });
  await step('floor-circuit', async () => {
    await open(free, '#floor');
    await button("//button[contains(@class,'sum-link')][contains(., 'Sockets: Kitchen')]").then((b) => b.click());
    await sleep(600);
    await shot('floor-circuit');
  });
  await step('floor-selection', async () => {
    // several outlets of the bedroom selected with a Ctrl+drag box (copy them with Ctrl+C, paste them with Ctrl+V)
    await open(free, '#floor');
    await d.executeScript(`
      const svg = document.querySelector('svg.floor-canvas'); const r = svg.getBoundingClientRect();
      const [x1, y1] = [r.left + 55, r.top + 350]; const [x2, y2] = [r.left + 330, r.top + 560];
      const fire = (type, x, y, el) => el.dispatchEvent(new PointerEvent(type, { bubbles: true, cancelable: true, ctrlKey: true, button: 0, buttons: type === 'pointerup' ? 0 : 1, pointerId: 91, pointerType: 'mouse', clientX: x, clientY: y }));
      fire('pointerdown', x1, y1, document.elementFromPoint(x1, y1) || svg); fire('pointermove', (x1 + x2) / 2, (y1 + y2) / 2, svg); fire('pointermove', x2, y2, svg); fire('pointerup', x2, y2, svg);`);
    await sleep(500);
    await shot('floor-selection');
  });
  await step('floor-shapes', async () => {
    // a shape (the wet area of the bathroom): selected, with its handles and properties
    await open(withShape, '#floor');
    await d.wait(until.elementLocated(By.css('svg.floor-canvas g[data-hit^="sh:"] rect')), 5000);
    await d.executeScript(`
      const el = document.querySelector('svg.floor-canvas g[data-hit^="sh:"] rect');
      const r = el.getBoundingClientRect(); const x = r.left + 8, y = r.top + r.height * 0.55;
      const fire = (type) => (document.elementFromPoint(x, y) || el).dispatchEvent(new PointerEvent(type, { bubbles: true, cancelable: true, button: 0, buttons: type === 'pointerup' ? 0 : 1, pointerId: 93, pointerType: 'mouse', clientX: x, clientY: y }));
      fire('pointerdown'); fire('pointerup');`);
    await sleep(500);
    await shot('floor-shapes');
  });
  await step('floor-visibility', async () => {
    // visibility of everything on the plan, from the View menu
    await open(free, '#floor');
    await button("//button[contains(., 'View')]").then((b) => b.click());
    await sleep(500);
    await shot('floor-visibility');
  });
  await step('floor-layers', async () => {
    // layers: the ceiling in focus, floor and walls faded
    await open(free, '#floor');
    await button("//button[@aria-label='Fade Walls']").then((b) => b.click());
    await button("//button[@aria-label='Fade Floor']").then((b) => b.click());
    await esc();
    await sleep(500);
    await shot('floor-layers');
  });
  await step('floor-phases', async () => {
    // a fixed appliance with its own circuit: the water heater socket
    await open(free, '#floor');
    await button("//button[contains(@class,'sum-link')][contains(., 'Appliance: S15')]").then((b) => b.click());
    await sleep(500);
    await shot('floor-phases');
  });
  await step('floor-panel-planner', async () => {
    await open(free, '');
    await d.executeScript("window.dispatchEvent(new Event('ec-fit'))");
    await sleep(500);
    for (let i = 0; i < 5; i++) { await d.actions({ async: true }).scroll(785, 330, 0, -120).perform(); await sleep(150); }
    await sleep(400);
    await shot('floor-panel-planner');
  });
  await step('panel-cables', async () => {
    // the floor plan devices in a grid below the panel, each with one cable to its edge, and the N and PE wires bunched on the sides
    await open(free, '');
    await button("//button[contains(., 'Place below')]").then((b) => b.click());
    await sleep(600);
    await d.executeScript("window.dispatchEvent(new Event('ec-fit'))");
    await sleep(700);
    await d.actions({ async: true }).move({ x: 800, y: 560 }).perform();
    for (let i = 0; i < 4; i++) { await d.actions({ async: true }).scroll(800, 560, 0, -120).perform(); await sleep(150); }
    await sleep(500);
    await shot('panel-cables');
  });
  await step('patch-panel', async () => {
    await open(free, '#panel=2');
    await sleep(500);
    await shot('patch-panel');
  });
} finally {
  await d.quit();
}
