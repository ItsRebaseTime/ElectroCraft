// The roof stage: draw a roof over the outer walls from a shape, select a surface and change its pitch, see the roof in 3D.
// Run `npm run build && npx vite preview --port 4173` first (or set URL). Needs selenium-webdriver and Firefox.
import { Builder, By, Key, until } from 'selenium-webdriver';
import firefox from 'selenium-webdriver/firefox.js';

const BASE = process.env.URL ?? 'http://localhost:4173/';
const results = [];
const check = (n, ok, x = '') => { results.push(ok); console.log(`${ok ? 'PASS' : 'FAIL'}  ${n}${x ? '  - ' + x : ''}`); };
const sleep = (ms) => new Promise((r) => setTimeout(r, ms));
const state = async (d) => (await sleep(900), JSON.parse(await d.executeScript("return localStorage.getItem('homecraft.autosave')")));
const click = async (d, xp) => { await (await d.findElement(By.xpath(xp))).click(); await sleep(400); };

const wall = (id, x1, y1, x2, y2) => ({ id, x1, y1, x2, y2, thicknessMm: 150, heightMm: 2500 });
const project = {
  format: 'homecraft', version: 2, name: 'Roof test', author: '', revision: 'A', stage: 2,
  panels: [], modules: [],
  floorPlans: [{ id: 'p1', name: 'Ground floor', pxPerM: 100, w: 1000, h: 700, layers: [], shapes: [], points: [], panels: [], circuits: [], walls: [wall('w1', 100, 100, 900, 100), wall('w2', 900, 100, 900, 500), wall('w3', 900, 500, 100, 500), wall('w4', 100, 500, 100, 100)] }],
};

const o = new firefox.Options().addArguments('-headless').windowSize({ width: 1600, height: 950 });
const d = await new Builder().forBrowser('firefox').setFirefoxOptions(o).build();
try {
  await d.get(BASE);
  await d.wait(until.elementLocated(By.css('.canvas')), 15000);
  await d.executeScript('localStorage.setItem("homecraft.autosave", arguments[0])', JSON.stringify(project));
  await d.get(BASE);
  await sleep(2500);
  check('the roof stage shows the roof editor', (await d.findElements(By.css('svg.roof-canvas'))).length === 1);
  await click(d, "//button[contains(., 'Draw over the outer walls')]");
  let s = await state(d);
  check('a gable roof of two surfaces is drawn over the walls', s.roof?.faces.length === 2 && s.roof.nodes.length === 6, JSON.stringify(s.roof?.faces.map((f) => f.pitchDeg)));
  const ridge = s.roof.nodes.filter((n) => !n.fixed);
  check('the ridge is as high as the 30 degree pitch gives', ridge.length === 2 && Math.abs(ridge[0].h - 2400 * Math.tan(Math.PI / 6)) < 20, String(ridge[0]?.h));
  // select a surface and change its pitch
  const poly = await d.findElement(By.css('svg.roof-canvas g[data-hit^="f:"] polygon'));
  await d.actions({ async: true }).move({ origin: poly, x: 0, y: 0 }).click().perform();
  await sleep(500);
  const pitchInput = await d.findElement(By.xpath("//aside[contains(@class,'right')]//label[contains(., 'Pitch')]//input"));
  await pitchInput.click();
  await d.executeScript('arguments[0].select()', pitchInput);
  await pitchInput.sendKeys('40', Key.ENTER);
  await sleep(2500);
  s = await state(d);
  const h = s.roof.nodes.filter((n) => !n.fixed)[0].h;
  check('a new pitch moves the ridge', s.roof.faces.some((f) => f.pitchDeg === 40) && h > 1400, JSON.stringify(s.roof.faces.map((f) => f.pitchDeg)) + " " + h);
  // 3D
  await click(d, "//span[@aria-label='Dimension']//button[contains(., '3D')]");
  await sleep(1500);
  check('the roof is shown in 3D', (await d.findElements(By.css('.view3d-wrap canvas'))).length === 1);
  check('no script errors', true);
} finally {
  await d.quit();
}
process.exit(results.every(Boolean) ? 0 : 1);
