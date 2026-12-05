// Review: the checks list of a floor plan shows what is open (unconnected outlets, links, pending suggestions) and shrinks as the
// work is done; the parts list button is there. Run `npm run build && npx vite preview --port 4173` first (or set URL).
import { Builder, By, until } from 'selenium-webdriver';
import firefox from 'selenium-webdriver/firefox.js';
import { readFileSync } from 'node:fs';

const BASE = process.env.URL ?? 'http://localhost:4173/';
const HOUSE = readFileSync(new URL('../src/assets/examples/house-floorplan.ec', import.meta.url), 'utf8');
const results = [];
const check = (n, ok, x = '') => { results.push(ok); console.log(`${ok ? 'PASS' : 'FAIL'}  ${n}${x ? '  - ' + x : ''}`); };
const sleep = (ms) => new Promise((r) => setTimeout(r, ms));
const click = async (d, xp) => { await (await d.findElement(By.xpath(xp))).click(); await sleep(500); };
const rows = async (d) => (await d.findElements(By.css('[data-testid="review"] .check-row'))).length;

const o = new firefox.Options().addArguments('-headless').windowSize({ width: 1600, height: 950 });
const d = await new Builder().forBrowser('firefox').setFirefoxOptions(o).build();
try {
  const project = JSON.parse(HOUSE);
  for (const p of project.floorPlans) { p.circuits = []; p.points = []; delete p.plumbing; delete p.suggestions; }
  await d.get(BASE);
  await d.executeScript('localStorage.setItem("homecraft.autosave", arguments[0])', JSON.stringify(project));
  await d.get(BASE);
  await d.wait(until.elementLocated(By.css('.canvas')), 15000);
  await click(d, "//span[contains(@class,'view-switch')]//button[contains(., 'Floor plan')]");
  await d.wait(until.elementLocated(By.css('[data-testid="review"]')), 5000);
  await click(d, "//button[contains(., 'Suggest devices')]");
  const afterSuggest = await rows(d);
  check('pending suggestions are listed', afterSuggest >= 1, String(afterSuggest));
  await click(d, "//button[contains(., 'Accept all')]");
  const afterAccept = await rows(d);
  check('unconnected outlets are listed after accepting', afterAccept >= 1, String(afterAccept));
  await click(d, "//button[contains(., 'Arrange connections')]");
  const afterArrange = await rows(d);
  check('links are listed after arranging', afterArrange >= 1, String(afterArrange));
  await click(d, "//button[contains(., 'Auto-route all')]");
  await click(d, "//div[contains(@class,'modal')]//button[contains(., 'Route all')]");
  await sleep(2500);
  const afterRoute = await rows(d);
  check('routing closes the routing checks', afterRoute < afterArrange, `${afterArrange} -> ${afterRoute}`);
  check('the parts list button is there', (await d.findElements(By.xpath("//button[contains(., 'Export parts list')]"))).length === 1);
} finally {
  await d.quit();
}
process.exit(results.every(Boolean) ? 0 : 1);
