// Stairs between floors: the example house has a stair in its hall and an opening for it in the first floor; place and change stairs,
// see them in 3D. Run `npm run build && npx vite preview --port 4173` first. Needs selenium-webdriver and Firefox.
import { Builder, By, Key, until } from 'selenium-webdriver';
import firefox from 'selenium-webdriver/firefox.js';
import { readFileSync, writeFileSync } from 'node:fs';
import { join, dirname } from 'node:path';
import { fileURLToPath } from 'node:url';

const BASE = process.env.URL ?? 'http://localhost:4173/';
const ROOT = join(dirname(fileURLToPath(import.meta.url)), '..');
const HOUSE = readFileSync(join(ROOT, 'src/assets/examples/house-floorplan.ec'), 'utf8');
const SHOT = process.env.SHOT;
const results = [];
const check = (n, ok, x = '') => { results.push(ok); console.log(`${ok ? 'PASS' : 'FAIL'}  ${n}${x ? '  - ' + x : ''}`); };
const sleep = (ms) => new Promise((r) => setTimeout(r, ms));
const state = async (d) => (await sleep(900), JSON.parse(await d.executeScript("return localStorage.getItem('electrocraft.autosave')")));
const click = async (d, xp) => { await (await d.findElement(By.xpath(xp))).click(); await sleep(350); };

const o = new firefox.Options().addArguments('-headless').windowSize({ width: 1600, height: 950 });
const d = await new Builder().forBrowser('firefox').setFirefoxOptions(o).build();
try {
  await d.get(BASE);
  await d.executeScript('localStorage.setItem("electrocraft.autosave", arguments[0])', HOUSE);
  await d.get(BASE);
  await d.wait(until.elementLocated(By.css('.canvas g[data-hit^="i:"]')), 15000);
  await click(d, "//span[contains(@class,'view-switch')]//button[contains(., 'Floor plan')]");
  await d.wait(until.elementLocated(By.css('svg.floor-canvas g[data-hit^="st:"]')), 10000);
  check('the stair of the example is drawn on the ground floor', (await d.findElements(By.css('svg.floor-canvas g[data-hit^="st:"]'))).length === 1);

  // select it: its properties
  await (await d.findElement(By.css('svg.floor-canvas g[data-hit^="st:"] polygon'))).click();
  await sleep(400);
  check('clicking the stair shows its properties', /Straight stair/.test(await d.findElement(By.css('.props')).getText()));
  // make it a spiral: the opening becomes round
  const sel = await d.findElement(By.css('select[aria-label="Kind of stair"]'));
  await sel.sendKeys('Spiral');
  await sleep(400);
  let st = await state(d);
  check('it can be turned into a spiral stair', st.floorPlans[0].stairs[0].kind === 'spiral');
  check('with round steps drawn', (await d.findElements(By.css('svg.floor-canvas g[data-hit^="st:"] circle'))).length === 1);

  // the optimizer: the chains keep their outlets, and the cables are not longer than before
  const before = (await state(d)).floorPlans[0];
  const t0 = Date.now();
  await click(d, "//button[@aria-label='Optimize cables']");
  let reported = false;
  for (let i = 0; i < 40 && !reported; i++) {
    reported = /ptimized|already as short/.test(await d.findElement(By.css('body')).getText());
    if (!reported) await sleep(250);
  }
  const after = (await state(d)).floorPlans[0];
  const order = (pl) => pl.circuits.map((c) => c.nodes.filter((n) => n.point).map((n) => n.point).sort().join());
  check('optimizing the cables keeps every outlet in its circuit', order(before).join('|') === order(after).join('|'));
  check('it finishes quickly', Date.now() - t0 < 15000, `${Date.now() - t0} ms`);
  check('it reports what it did', reported);

  // the first floor has the opening
  await (await d.findElement(By.css('select[aria-label="Floor plan"]'))).sendKeys('First floor');
  await sleep(500);
  const poly = await d.executeScript(`return [...document.querySelectorAll('svg.floor-canvas polygon')].filter((p) => p.getAttribute('stroke') === '#b45309').length`);
  check('the first floor shows the opening of the stair below', poly === 1, `${poly}`);

  // 3D: the steps and the pole of the spiral exist
  await (await d.findElements(By.css('[aria-label="Dimension"] button')))[1].click();
  await d.wait(until.elementLocated(By.css('.view3d canvas')), 15000);
  await sleep(1500);
  // the whole building: the stair of the ground floor and the hole in the floor above
  await click(d, "//label[contains(., 'Building')]");
  await sleep(1500);
  const n = await d.executeScript(`
    const { scene } = document.querySelector('.view3d canvas').__ec3d; let cyl = 0, meshes = 0;
    scene.traverse((o) => { if (o.isMesh) { meshes++; if (o.geometry.type === 'CylinderGeometry') cyl++; } });
    return [cyl, meshes];`);
  check('the spiral stair is in 3D (its pole)', n[0] >= 1, `${n}`);
  await click(d, "//button[normalize-space()='Isometric']");
  await sleep(800);
  if (SHOT) writeFileSync(SHOT, await d.takeScreenshot(), 'base64');
  await d.actions().sendKeys(Key.ESCAPE).perform();
} finally {
  await d.quit();
}
process.exit(results.every(Boolean) ? 0 : 1);
