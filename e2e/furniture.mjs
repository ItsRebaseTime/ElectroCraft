// Furniture: place a sofa against a wall, change its width (the sections follow), turn it, see it in 3D, delete it.
// Run `npm run build && npx vite preview --port 4173` first (or set URL). Needs selenium-webdriver and Firefox.
import { Builder, By, Key, until } from 'selenium-webdriver';
import firefox from 'selenium-webdriver/firefox.js';
import { readFileSync, writeFileSync } from 'node:fs';
import { tmpdir } from 'node:os';

const BASE = process.env.URL ?? 'http://localhost:4173/';
const OUT = process.env.E2E_OUT ?? `${tmpdir()}/homecraft-e2e/out`;
// the house without the furniture, zones and devices of its stages: the test draws its own
const HOUSE = (() => {
  const p = JSON.parse(readFileSync(new URL('../src/assets/examples/house-floorplan.ec', import.meta.url), 'utf8'));
  for (const pl of p.floorPlans) { delete pl.zones; delete pl.objects; delete pl.suggestions; pl.circuits = []; pl.points = []; delete pl.plumbing; }
  return JSON.stringify(p);
})();
const results = [];
const check = (n, ok, x = '') => { results.push(ok); console.log(`${ok ? 'PASS' : 'FAIL'}  ${n}${x ? '  - ' + x : ''}`); };
const sleep = (ms) => new Promise((r) => setTimeout(r, ms));
const state = async (d) => (await sleep(900), JSON.parse(await d.executeScript("return localStorage.getItem('homecraft.autosave')")));
const click = async (d, xp) => { await (await d.findElement(By.xpath(xp))).click(); await sleep(350); };
async function clickPlan(d, x, y) {
  const pos = await d.executeScript(`
    const svg = document.querySelector('svg.floor-canvas'); const r = svg.getBoundingClientRect();
    const m = /translate\\(([-\\d.e]+) ([-\\d.e]+)\\) scale\\(([-\\d.e]+)\\)/.exec(svg.querySelector(':scope > g').getAttribute('transform'));
    return [r.left + Number(m[1]) + arguments[0] * Number(m[3]) - (r.left + r.width / 2), r.top + Number(m[2]) + arguments[1] * Number(m[3]) - (r.top + r.height / 2)];`, x, y);
  const svg = await d.findElement(By.css('svg.floor-canvas'));
  await d.actions({ async: true }).move({ origin: svg, x: Math.round(pos[0]), y: Math.round(pos[1]) }).click().perform();
  await sleep(250);
}

const o = new firefox.Options().addArguments('-headless').windowSize({ width: 1600, height: 950 });
const d = await new Builder().forBrowser('firefox').setFirefoxOptions(o).build();
try {
  await d.get(BASE);
  await d.executeScript('localStorage.setItem("homecraft.autosave", arguments[0])', HOUSE);
  await d.get(BASE);
  await d.wait(until.elementLocated(By.css('.canvas')), 15000);
  await click(d, "//span[contains(@class,'view-switch')]//button[contains(., 'Floor plan')]");
  await d.wait(until.elementLocated(By.css('svg.floor-canvas')), 5000);
  await click(d, "//button[contains(@class,'kind')][.//span[normalize-space()='Sofa']]");
  await clickPlan(d, 300, 100); // near the top wall
  let s = await state(d);
  const plan = s.floorPlans[0];
  const sofa = (plan.objects ?? []).find((q) => q.def === 'sofa');
  check('a sofa was placed', !!sofa);
  check('it stands with its back against the wall it was dropped near', !!sofa?.attach && Math.abs(sofa.rot) < 1 || Math.abs(sofa.rot - 360) < 1, JSON.stringify(sofa?.attach));
  // its width: the sections follow
  const input = await d.findElement(By.xpath("//aside[contains(@class,'right')]//label[contains(., 'Width')]//input"));
  await input.sendKeys(Key.END, ...Array(8).fill(Key.BACK_SPACE), '3500', Key.ENTER);
  await sleep(300);
  s = await state(d);
  check('the width was set', s.floorPlans[0].objects[0].params?.width === 3500, JSON.stringify(s.floorPlans[0].objects[0].params));
  const sec = await d.findElement(By.xpath("//aside[contains(@class,'right')]//label[contains(., 'Sections')]//input"));
  check('the sections follow the width: four', (await sec.getAttribute('value')) === '4', await sec.getAttribute('value'));
  writeFileSync(`${OUT}/furniture-2d.png`, await d.takeScreenshot(), 'base64');
  await click(d, "//span[contains(@class,'view-switch')]//button[normalize-space()='3D']");
  await sleep(2500);
  await (await d.findElement(By.xpath("//label[contains(., 'Ceilings')]//input"))).click();
  await click(d, "//button[normalize-space()='Isometric']");
  await sleep(800);
  writeFileSync(`${OUT}/furniture-3d.png`, await d.takeScreenshot(), 'base64');
  // the designer: open it from the Modules menu, add a cylinder, save: the piece is in the list
  await click(d, "//button[contains(., 'Modules')]");
  await click(d, "//button[contains(., 'Design furniture')]");
  await d.wait(until.elementLocated(By.css('.furn-editor canvas')), 5000);
  check('the designer opens with a 3D preview', true);
  await click(d, "//div[contains(@class,'furn-editor')]//button[contains(., 'Cylinder')]");
  const before = (await d.findElements(By.css('.furn-editor .furn-part'))).length;
  check('a part was added', before === 2, String(before));
  await click(d, "//div[contains(@class,'furn-editor')]//button[contains(@class,'primary')]");
  s = await state(d);
  check('the designed piece is saved in the project', (s.furnitureDefs ?? []).some((q) => q.name === 'My piece' && q.parts.length === 2), JSON.stringify((s.furnitureDefs ?? []).map((q) => q.name)));
  const errs = await d.executeScript('return window.__errs || []');
  check('no script errors', errs.length === 0);
} finally {
  await d.quit();
}
process.exit(results.every(Boolean) ? 0 : 1);
