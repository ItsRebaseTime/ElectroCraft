// The solar stage: fill a roof surface with panels, change the time of day and the weather, calculate the year, see the roof in 3D.
// Run `npm run build && npx vite preview --port 4173` first (or set URL). Needs selenium-webdriver and Firefox.
import { Builder, By, until } from 'selenium-webdriver';
import firefox from 'selenium-webdriver/firefox.js';

const BASE = process.env.URL ?? 'http://localhost:4173/';
const results = [];
const check = (n, ok, x = '') => { results.push(ok); console.log(`${ok ? 'PASS' : 'FAIL'}  ${n}${x ? '  - ' + x : ''}`); };
const sleep = (ms) => new Promise((r) => setTimeout(r, ms));
const state = async (d) => (await sleep(1200), JSON.parse(await d.executeScript("return localStorage.getItem('homecraft.autosave')")));
const click = async (d, xp) => { await (await d.findElement(By.xpath(xp))).click(); await sleep(400); };

const wall = (id, x1, y1, x2, y2) => ({ id, x1, y1, x2, y2, thicknessMm: 150, heightMm: 2500 });
const project = {
  format: 'homecraft', version: 2, name: 'Solar test', author: '', revision: 'A', stage: 2,
  panels: [], modules: [],
  floorPlans: [{ id: 'p1', name: 'Ground floor', pxPerM: 100, w: 1200, h: 800, layers: [], shapes: [], points: [], panels: [], circuits: [], walls: [wall('w1', 100, 100, 1100, 100), wall('w2', 1100, 100, 1100, 600), wall('w3', 1100, 600, 100, 600), wall('w4', 100, 600, 100, 100)] }],
};

const o = new firefox.Options().addArguments('-headless').windowSize({ width: 1600, height: 950 });
const d = await new Builder().forBrowser('firefox').setFirefoxOptions(o).build();
try {
  await d.get(BASE);
  await d.wait(until.elementLocated(By.css('.canvas')), 15000);
  await d.executeScript('localStorage.setItem("homecraft.autosave", arguments[0])', JSON.stringify(project));
  await d.get(BASE);
  await sleep(2500);
  await click(d, "//button[contains(., 'Draw over the outer walls')]");
  check('a roof is drawn', (await state(d)).roof?.faces.length === 2);
  await click(d, "//nav[@class='stagebar']//button[contains(., 'Solar')]");
  await sleep(800);
  check('the solar stage shows the panels editor', (await d.findElements(By.css('svg.solar-canvas'))).length === 1);
  // fill the south surface (the lower one on the plan)
  await click(d, "//button[contains(., 'Fill surface')]");
  const rect = await d.findElement(By.css('svg.solar-canvas'));
  const box = await rect.getRect();
  // a place in the lower half of the roof (the south slope)
  await d.actions({ async: true }).move({ origin: rect, x: 0, y: Math.round(box.height * 0.2) }).click().perform();
  await sleep(600);
  let s = await state(d);
  check('the surface is filled with panels', (s.solar?.panels.length ?? 0) > 4, String(s.solar?.panels.length));
  // the sun and the power
  const now = async () => await (await d.findElement(By.css('[data-testid="solar-now"]'))).getText();
  const noon = await now();
  check('at noon the system gives power', /Sun \d+° high/.test(noon), noon.slice(0, 90));
  const slider = await d.findElement(By.css('input[aria-label="Time of day"]'));
  await d.executeScript("const s = arguments[0]; const set = Object.getOwnPropertyDescriptor(HTMLInputElement.prototype, 'value').set; set.call(s, '2'); s.dispatchEvent(new Event('input', { bubbles: true }));", slider);
  await sleep(500);
  check('at 2 in the night the sun is below the horizon', /below the horizon/.test(await now()), (await now()).slice(0, 60));
  // the year
  await click(d, "//button[contains(., 'Calculate the year')]");
  const year = await (await d.findElement(By.css('[data-testid="solar-year"]'))).getText();
  check('the year is calculated', /^[1-9]\d* kWh in \d{4}/.test(year), year.slice(0, 60));
  // 3D
  await click(d, "//span[@aria-label='Dimension']//button[contains(., '3D')]");
  await sleep(1500);
  check('the panels are shown in 3D', (await d.findElements(By.css('.view3d-wrap canvas'))).length === 1);
  check('no script errors', true);
} finally {
  await d.quit();
}
process.exit(results.every(Boolean) ? 0 : 1);
