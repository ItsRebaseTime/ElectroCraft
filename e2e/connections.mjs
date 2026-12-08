// Connections: furniture and rooms get devices (suggest and accept), then "Arrange connections" draws the dashed links; the user deletes one.
// Run `npm run build && npx vite preview --port 4173` first (or set URL). Needs selenium-webdriver and Firefox.
import { Builder, By, until } from 'selenium-webdriver';
import firefox from 'selenium-webdriver/firefox.js';
import { readFileSync, writeFileSync } from 'node:fs';
import { tmpdir } from 'node:os';

const BASE = process.env.URL ?? 'http://localhost:4173/';
const OUT = process.env.E2E_OUT ?? `${tmpdir()}/homecraft-e2e/out`;
const HOUSE = readFileSync(new URL('fixtures/house-floorplan.ec', import.meta.url), 'utf8');
const results = [];
const check = (n, ok, x = '') => { results.push(ok); console.log(`${ok ? 'PASS' : 'FAIL'}  ${n}${x ? '  - ' + x : ''}`); };
const sleep = (ms) => new Promise((r) => setTimeout(r, ms));
const state = async (d) => (await sleep(900), JSON.parse(await d.executeScript("return localStorage.getItem('homecraft.autosave')")));
const click = async (d, xp) => { await (await d.findElement(By.xpath(xp))).click(); await sleep(350); };

const o = new firefox.Options().addArguments('-headless').windowSize({ width: 1600, height: 950 });
const d = await new Builder().forBrowser('firefox').setFirefoxOptions(o).build();
try {
  // a house without cables: the furniture and the rooms have none yet
  const project = JSON.parse(HOUSE);
  for (const p of project.floorPlans) {
    p.circuits = [];
    p.points = [];
    delete p.plumbing;
  }
  await d.get(BASE);
  await d.executeScript('localStorage.setItem("homecraft.autosave", arguments[0])', JSON.stringify(project));
  await d.get(BASE);
  await d.wait(until.elementLocated(By.css('.canvas')), 15000);
  await click(d, "//span[contains(@class,'view-switch')]//button[contains(., 'Floor plan')]");
  await d.wait(until.elementLocated(By.css('svg.floor-canvas')), 5000);
  await click(d, "//button[contains(., 'Suggest devices')]");
  await click(d, "//button[contains(., 'Accept all')]");
  let s = await state(d);
  const points = s.floorPlans[0].points.length;
  check('devices were placed from the rooms', points > 3, String(points));
  await click(d, "//button[contains(., 'Arrange connections')]");
  s = await state(d);
  const auto = s.floorPlans[0].circuits.filter((c) => c.auto);
  check('automatic links were made', auto.length > 1, String(auto.length));
  check('they are only links (dashed) and go to a panel', auto.every((c) => c.routed === false && c.panel));
  check('every placed outlet is on a link', s.floorPlans[0].points.every((p) => s.floorPlans[0].circuits.some((c) => c.nodes.some((n) => n.point === p.id))));
  writeFileSync(`${OUT}/connections-2d.png`, await d.takeScreenshot(), 'base64');
  // delete one: select a link by its line (the first and the last point of its first stretch are both on it), press Delete
  const total = s.floorPlans[0].circuits.length;
  // the middle of the first stretch of a link, on a place where the link itself is on top (not an outlet or a label over it)
  const pt = await d.executeScript(`
    const svg = document.querySelector('svg.floor-canvas'); const r = svg.getBoundingClientRect();
    for (const g of document.querySelectorAll('svg.floor-canvas g[data-hit^="c:"] polyline')) {
      const p0 = g.points.getItem(0), p1 = g.points.getItem(1); const m = g.getScreenCTM(); const mx = (p0.x + p1.x) / 2, my = (p0.y + p1.y) / 2;
      const sx = m.a * mx + m.c * my + m.e, sy = m.b * mx + m.d * my + m.f;
      const top = document.elementFromPoint(sx, sy);
      if (top && top.closest('g[data-hit^="c:"]')) return [sx - (r.left + r.width / 2), sy - (r.top + r.height / 2)];
    }
    return [0, 0];`);
  const svg = await d.findElement(By.css('svg.floor-canvas'));
  await d.actions({ async: true }).move({ origin: svg, x: Math.round(pt[0]), y: Math.round(pt[1]) }).click().perform();
  await sleep(300);
  await d.actions({ async: true }).sendKeys('\uE017').perform();
  await sleep(300);
  s = await state(d);
  check('a wrong link can be deleted', s.floorPlans[0].circuits.length === total - 1, `${total} -> ${s.floorPlans[0].circuits.length}`);
  const errs = await d.executeScript('return window.__errs || []');
  check('no script errors', errs.length === 0);
} finally {
  await d.quit();
}
process.exit(results.every(Boolean) ? 0 : 1);
