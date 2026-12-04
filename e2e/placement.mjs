// Device placement: furniture is placed, "Suggest devices" outlines sockets, switches, lights and water on the walls, the user accepts one
// and then the rest. Run `npm run build && npx vite preview --port 4173` first (or set URL). Needs selenium-webdriver and Firefox.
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
  const before = (await state(d)).floorPlans[0];
  await click(d, "//summary[contains(., 'Bedroom')]");
  await click(d, "//button[contains(@class,'kind')][.//span[normalize-space()='Bed']]");
  await clickPlan(d, 1100, 110); // near the top wall of Bedroom 1
  await click(d, "//button[@aria-label='Select / move']");
  await click(d, "//button[contains(., 'Suggest devices')]");
  let s = await state(d);
  const sg = s.floorPlans[0].suggestions ?? [];
  check('suggestions were made', sg.length > 3, String(sg.length));
  check('there are sockets for the rooms', sg.some((q) => q.kind === 'power'));
  check('the sockets of the bedside are outlined as dashed shapes on the plan', (await d.findElements(By.css('svg.floor-canvas [data-hit^="sg:"]'))).length === sg.filter((q) => q.status === 'suggested').length);
  writeFileSync(`${OUT}/placement-2d.png`, await d.takeScreenshot(), 'base64');
  // the outlines in 3D, then back to the plan
  await click(d, "//span[contains(@class,'view-switch')]//button[normalize-space()='3D']");
  await sleep(2200);
  await click(d, "//button[normalize-space()='Isometric']");
  writeFileSync(`${OUT}/placement-3d-outlines.png`, await d.takeScreenshot(), 'base64');
  await click(d, "//span[contains(@class,'view-switch')]//button[normalize-space()='2D']");
  await sleep(500);
  // accept one: click it, press Accept
  const one = await d.findElement(By.css('svg.floor-canvas [data-hit^="sg:"] rect, svg.floor-canvas [data-hit^="sg:"] circle'));
  await d.actions({ async: true }).move({ origin: one }).click().perform();
  await sleep(300);
  await click(d, "//aside[contains(@class,'right')]//button[contains(., 'Accept')]");
  s = await state(d);
  const accepted = s.floorPlans[0].suggestions.filter((q) => q.status === 'accepted').length;
  check('one suggestion was accepted and built', accepted === 1 && s.floorPlans[0].points.length === before.points.length + 1 || s.floorPlans[0].plumbing?.fixtures.length > (before.plumbing?.fixtures.length ?? 0), String(accepted));
  await click(d, "//button[contains(., 'Accept all')]");
  s = await state(d);
  check('accept all builds the rest', s.floorPlans[0].suggestions.every((q) => q.status === 'accepted'));
  await click(d, "//span[contains(@class,'view-switch')]//button[normalize-space()='3D']");
  await sleep(2500);
  writeFileSync(`${OUT}/placement-3d.png`, await d.takeScreenshot(), 'base64');
  const errs = await d.executeScript('return window.__errs || []');
  check('no script errors', errs.length === 0);
} finally {
  await d.quit();
}
process.exit(results.every(Boolean) ? 0 : 1);
