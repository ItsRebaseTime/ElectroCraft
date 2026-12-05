// Floor heating zones: draw a cable heated zone, a no-go area inside it and a water heated zone, see the thermostat, drag a water port.
// Run `npm run build && npx vite preview --port 4173` first (or set URL). Needs selenium-webdriver and Firefox.
import { Builder, By, Key, until } from 'selenium-webdriver';
import firefox from 'selenium-webdriver/firefox.js';
import { writeFileSync } from 'node:fs';
import { tmpdir } from 'node:os';
import { readFileSync } from 'node:fs';
// the house without the furniture, zones and devices of its stages: the test draws its own
const HOUSE = (() => {
  const p = JSON.parse(readFileSync(new URL('../src/assets/examples/house-floorplan.ec', import.meta.url), 'utf8'));
  for (const pl of p.floorPlans) { delete pl.zones; delete pl.objects; delete pl.suggestions; pl.circuits = []; pl.points = []; delete pl.plumbing; }
  return JSON.stringify(p);
})();

const BASE = process.env.URL ?? 'http://localhost:4173/';
const OUT = process.env.E2E_OUT ?? `${tmpdir()}/homecraft-e2e/out`;
const results = [];
const check = (n, ok, x = '') => { results.push(ok); console.log(`${ok ? 'PASS' : 'FAIL'}  ${n}${x ? '  - ' + x : ''}`); };
const sleep = (ms) => new Promise((r) => setTimeout(r, ms));
const state = async (d) => (await sleep(900), JSON.parse(await d.executeScript("return localStorage.getItem('homecraft.autosave')")));
const click = async (d, xp) => { await (await d.findElement(By.xpath(xp))).click(); await sleep(350); };

async function screen(d, x, y) {
  return d.executeScript(`
    const svg = document.querySelector('svg.floor-canvas'); const r = svg.getBoundingClientRect();
    const m = /translate\\(([-\\d.e]+) ([-\\d.e]+)\\) scale\\(([-\\d.e]+)\\)/.exec(svg.querySelector(':scope > g').getAttribute('transform'));
    return [r.left + Number(m[1]) + arguments[0] * Number(m[3]) - (r.left + r.width / 2), r.top + Number(m[2]) + arguments[1] * Number(m[3]) - (r.top + r.height / 2)];`, x, y);
}
async function clickPlan(d, x, y) {
  const pos = await screen(d, x, y);
  const svg = await d.findElement(By.css('svg.floor-canvas'));
  await d.actions({ async: true }).move({ origin: svg, x: Math.round(pos[0]), y: Math.round(pos[1]) }).click().perform();
  await sleep(250);
}
async function drawZone(d, kindText, pts) {
  await click(d, `//button[contains(@class,'kind')][contains(., '${kindText}')]`);
  for (const [x, y] of pts) await clickPlan(d, x, y);
  await d.actions({ async: true }).sendKeys(Key.ENTER).perform();
  await sleep(300);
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
  const before = (await state(d)).floorPlans[0].zones?.length ?? 0;
  // a cable heated zone in the living room, a no-go area inside it, a water zone in the bedroom on the right
  await drawZone(d, 'Electric floor heating (cable)', [[380, 260], [680, 260], [680, 420], [380, 420]]);
  await drawZone(d, 'No-go area', [[450, 300], [520, 300], [520, 360], [450, 360]]);
  await drawZone(d, 'Water floor heating', [[950, 260], [1280, 260], [1280, 420], [950, 420]]);
  let s = await state(d);
  const zones = s.floorPlans[0].zones ?? [];
  check('three zones were drawn', zones.length === before + 3, String(zones.length));
  const wire = zones.find((z) => z.kind === 'heat-wire');
  const nogo = zones.find((z) => z.kind === 'nogo');
  const water = zones.find((z) => z.kind === 'heat-water');
  check('the no-go area is inside the heated zone', nogo?.parent === wire?.id);
  check('the cable zone has a thermostat on the plan', !!wire?.thermostat && s.floorPlans[0].points.some((p) => p.id === wire.thermostat && p.zone === wire.id));
  check('the water zone has a supply and a return', !!water?.ports?.in && !!water?.ports?.out);
  await d.executeScript('document.querySelector("svg.floor-canvas").scrollIntoView()');
  await d.wait(until.elementLocated(By.css('svg.floor-canvas [data-hit^="z:"]')), 3000);
  // select the water zone (a click inside it) and drag its return port to another edge
  await clickPlan(d, 1100, 300);
  const props = await d.findElements(By.xpath("//aside[contains(@class,'right')]//*[contains(., 'Pipe spacing')]"));
  check('selecting the water zone shows its properties', props.length > 0);
  const pp = water.nodes[water.ports.out.edge];
  const pn = water.nodes[(water.ports.out.edge + 1) % water.nodes.length];
  const from = await screen(d, pp.x + (pn.x - pp.x) * water.ports.out.t, pp.y + (pn.y - pp.y) * water.ports.out.t);
  const to = await screen(d, 1100, 430);
  const svg = await d.findElement(By.css('svg.floor-canvas'));
  await d.actions({ async: true }).move({ origin: svg, x: Math.round(from[0]), y: Math.round(from[1]) }).press().move({ origin: svg, x: Math.round((from[0] + to[0]) / 2), y: Math.round((from[1] + to[1]) / 2) }).move({ origin: svg, x: Math.round(to[0]), y: Math.round(to[1]) }).release().perform();
  await sleep(300);
  s = await state(d);
  const moved = (s.floorPlans[0].zones ?? []).find((z) => z.id === water.id);
  check('the return port was dragged along the edge', moved.ports.out.edge !== water.ports.out.edge || Math.abs(moved.ports.out.t - water.ports.out.t) > 0.05, JSON.stringify(moved.ports.out));
  // drawing a zone the intuitive way: the first click shows a corner, the next ones draw lines, a click on the first corner closes it
  await click(d, "//button[contains(@class,'kind')][contains(., 'Electric floor heating (film)')]");
  await clickPlan(d, 100, 600);
  const rings = await d.executeScript("return document.querySelectorAll('svg.floor-canvas g[pointer-events=\"none\"] > circle').length");
  check('the first corner is drawn at once', rings >= 1, String(rings));
  await clickPlan(d, 250, 600);
  await clickPlan(d, 250, 700);
  const lines = await d.executeScript("return document.querySelectorAll('svg.floor-canvas g[pointer-events=\"none\"] > polyline').length");
  check('the lines between the corners are drawn', lines >= 1, String(lines));
  await clickPlan(d, 100, 700);
  const open = (await state(d)).floorPlans[0].zones.length;
  await clickPlan(d, 100, 600); // the first corner again: done
  s = await state(d);
  check('clicking the first corner closes the zone', s.floorPlans[0].zones.length === open + 1 && s.floorPlans[0].zones.length === open + 1, `${open} -> ${s.floorPlans[0].zones.length}`);
  // double-click a corner of the selected zone: it is removed
  const film = s.floorPlans[0].zones.find((z) => z.kind === 'heat-film' && z.nodes.length === 4);
  if (film) {
    const cn = await screen(d, film.nodes[2].x, film.nodes[2].y);
    await d.actions({ async: true }).move({ origin: svg, x: Math.round(cn[0]), y: Math.round(cn[1]) }).doubleClick().perform();
    await sleep(400);
    const after = (await state(d)).floorPlans[0].zones.find((z) => z.id === film.id);
    check('a double click on a corner removes it', after.nodes.length === 3, String(after?.nodes.length));
  } else check('the film zone was drawn', false);
  writeFileSync(`${OUT}/zones-2d.png`, await d.takeScreenshot(), 'base64');
  await click(d, "//span[contains(@class,'view-switch')]//button[normalize-space()='3D']");
  await sleep(2500);
  writeFileSync(`${OUT}/zones-3d.png`, await d.takeScreenshot(), 'base64');
  const errs = await d.executeScript('return window.__errs || []');
  check('no script errors', errs.length === 0, JSON.stringify(errs));
} finally {
  await d.quit();
}
process.exit(results.every(Boolean) ? 0 : 1);
