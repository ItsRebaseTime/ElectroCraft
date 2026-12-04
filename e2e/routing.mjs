// Routing inside the building: devices placed and connected, then Auto-route all (with its confirmation) puts cables and pipes in the walls,
// under the floor and above the ceiling; Unroute takes one kind back to links. Run `npm run build && npx vite preview --port 4173` first (or set URL).
import { Builder, By, until } from 'selenium-webdriver';
import firefox from 'selenium-webdriver/firefox.js';
import { readFileSync, writeFileSync } from 'node:fs';
import { tmpdir } from 'node:os';

const BASE = process.env.URL ?? 'http://localhost:4173/';
const OUT = process.env.E2E_OUT ?? `${tmpdir()}/homecraft-e2e/out`;
const HOUSE = readFileSync(new URL('../src/assets/examples/house-floorplan.ec', import.meta.url), 'utf8');
const results = [];
const check = (n, ok, x = '') => { results.push(ok); console.log(`${ok ? 'PASS' : 'FAIL'}  ${n}${x ? '  - ' + x : ''}`); };
const sleep = (ms) => new Promise((r) => setTimeout(r, ms));
const state = async (d) => (await sleep(900), JSON.parse(await d.executeScript("return localStorage.getItem('homecraft.autosave')")));
const click = async (d, xp) => { await (await d.findElement(By.xpath(xp))).click(); await sleep(400); };

const o = new firefox.Options().addArguments('-headless').windowSize({ width: 1600, height: 950 });
const d = await new Builder().forBrowser('firefox').setFirefoxOptions(o).build();
try {
  const project = JSON.parse(HOUSE);
  for (const p of project.floorPlans) { p.circuits = []; p.points = []; delete p.plumbing; }
  await d.get(BASE);
  await d.executeScript('localStorage.setItem("homecraft.autosave", arguments[0])', JSON.stringify(project));
  await d.get(BASE);
  await d.wait(until.elementLocated(By.css('.canvas')), 15000);
  await click(d, "//span[contains(@class,'view-switch')]//button[contains(., 'Floor plan')]");
  await d.wait(until.elementLocated(By.css('svg.floor-canvas')), 5000);
  await click(d, "//button[contains(., 'Suggest devices')]");
  await click(d, "//button[contains(., 'Accept all')]");
  await click(d, "//button[contains(., 'Arrange connections')]");
  let s = await state(d);
  const linked = s.floorPlans[0].circuits.filter((c) => c.routed === false).length;
  check('there are links to route', linked > 3, String(linked));
  const t0 = Date.now();
  await click(d, "//button[contains(., 'Auto-route all')]");
  await click(d, "//div[contains(@class,'modal')]//button[contains(., 'Route all')]");
  await sleep(2500);
  s = await state(d);
  const plan = s.floorPlans[0];
  const routed = plan.circuits.filter((c) => c.legs);
  check('the circuits were routed inside the building', routed.length >= linked - 1, `${routed.length} of ${linked} in ${Date.now() - t0} ms`);
  check('their routes are in walls, under the floor or above the ceiling', routed.every((c) => c.legs.every((leg) => leg.every((seg) => ['w', 'f', 'c'].includes(seg.k)))));
  check('they are links no more', routed.every((c) => c.routed === undefined));
  writeFileSync(`${OUT}/routing-2d.png`, await d.takeScreenshot(), 'base64');
  await click(d, "//span[contains(@class,'view-switch')]//button[normalize-space()='3D']");
  await sleep(2500);
  await click(d, "//button[normalize-space()='Isometric']");
  await sleep(600);
  writeFileSync(`${OUT}/routing-3d.png`, await d.takeScreenshot(), 'base64');
  await click(d, "//span[contains(@class,'view-switch')]//button[normalize-space()='2D']");
  await sleep(500);
  // unroute the lighting: those go back to links, the rest stays
  await click(d, "//div[contains(@class,'row') and ./span[contains(., 'Lighting cables')]]//button[normalize-space()='Unroute']");
  s = await state(d);
  const lighting = s.floorPlans[0].circuits.filter((c) => c.medium === 'lighting');
  check('unrouting the lighting takes it back to links', lighting.length > 0 && lighting.every((c) => c.routed === false && !c.legs));
  check('the other cables stay routed', s.floorPlans[0].circuits.filter((c) => c.medium === 'power').every((c) => c.legs));
  const errs = await d.executeScript('return window.__errs || []');
  check('no script errors', errs.length === 0);
} finally {
  await d.quit();
}
process.exit(results.every(Boolean) ? 0 : 1);
