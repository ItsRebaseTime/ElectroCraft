// Plumbing: open the house example, look at the plan pipes and the plumbing panel, draw a pipe, and check the water simulation.
// Run `npx vite --port 5173` (or build + preview) and set URL. Needs selenium-webdriver and Firefox.
import { Builder, By, until } from 'selenium-webdriver';
import firefox from 'selenium-webdriver/firefox.js';
import { readFileSync, writeFileSync, mkdirSync } from 'node:fs';
import { tmpdir } from 'node:os';

const BASE = process.env.URL ?? 'http://localhost:4173/';
const OUT = process.env.E2E_OUT ?? `${tmpdir()}/homecraft-e2e/out`;
mkdirSync(OUT, { recursive: true });
const results = [];
const check = (n, ok, x = '') => { results.push(ok); console.log(`${ok ? 'PASS' : 'FAIL'}  ${n}${x ? '  - ' + x : ''}`); };
const sleep = (ms) => new Promise((r) => setTimeout(r, ms));
const shot = async (d, name) => writeFileSync(`${OUT}/${name}.png`, await d.takeScreenshot(), 'base64');
const click = async (d, xp) => { await (await d.findElement(By.xpath(xp))).click(); await sleep(350); };

const o = new firefox.Options().addArguments('-headless').windowSize({ width: 1600, height: 950 });
const d = await new Builder().forBrowser('firefox').setFirefoxOptions(o).build();
try {
  await d.get(BASE);
  await d.executeScript('localStorage.setItem("homecraft.autosave", arguments[0])', readFileSync('src/assets/examples/house-floorplan.ec', 'utf8'));
  await d.get(BASE);
  await d.wait(until.elementLocated(By.css('.canvas')), 15000);
  await click(d, "//span[contains(@class,'view-switch')]//button[contains(., 'Plumbing')]");
  await d.wait(until.elementLocated(By.css('svg.floor-canvas')), 5000);
  await sleep(600);
  const n = async (css) => (await d.findElements(By.css(css))).length;
  check('plan: fixtures drawn', (await n('svg.floor-canvas g[data-hit^="x:"]')) >= 7, String(await n('svg.floor-canvas g[data-hit^="x:"]')));
  check('plan: pipes drawn', (await n('svg.floor-canvas g[data-hit^="p:"]')) >= 10);
  check('plan: junctions drawn', (await n('svg.floor-canvas g[data-hit^="n:"]')) >= 4);
  await shot(d, 'plumbing-plan');
  // a pipe can be selected
  // (a pipe's middle can lie under a junction or a fixture: try the pipes until one is picked)
  const pipes = await d.findElements(By.css('svg.floor-canvas g[data-hit^="p:"] polyline:last-of-type'));
  for (const pipe of pipes) {
    await d.actions({ async: true }).move({ origin: pipe }).click().perform();
    await sleep(250);
    if ((await d.findElements(By.xpath("//aside[contains(@class,'right')]//*[contains(., 'Outer diameter')]"))).length > 0) break;
  }
  check('pipe: properties show material', (await d.findElements(By.xpath("//aside[contains(@class,'right')]//*[contains(., 'Outer diameter')]"))).length > 0);
  await shot(d, 'plumbing-pipe-selected');
  // 3D: pipes are drawn
  await click(d, "//span[contains(@class,'view-switch')]//button[contains(., '3D')]");
  await sleep(2500);
  await shot(d, 'plumbing-3d');
  check('3D: the pipes toggle is there', (await d.findElements(By.xpath("//label[contains(., 'Pipes')]"))).length > 0);
  await click(d, "//span[contains(@class,'view-switch')]//button[normalize-space()='2D']");
  // the plumbing panel
  await click(d, "//button[contains(., 'Plumbing panel')]");
  await d.wait(until.elementLocated(By.css('svg.floor-canvas g[data-hit^="d:"]')), 5000);
  await sleep(600);
  check('panel: devices drawn', (await n('svg.floor-canvas g[data-hit^="d:"]')) >= 15, String(await n('svg.floor-canvas g[data-hit^="d:"]')));
  check('panel: pipes drawn', (await n('svg.floor-canvas g[data-hit^="q:"]')) >= 4, String(await n('svg.floor-canvas g[data-hit^="q:"]')));
  check('panel: no problems listed', (await n('.plumb-issues')) === 0);
  await shot(d, 'plumbing-panel');
  // closing the main valve cuts the water
  const ball = await d.findElement(By.xpath("//*[local-name()='g'][@data-hit and starts-with(@data-hit,'d:')][.//*[local-name()='title' and contains(., 'Main valve')]]"));
  await d.actions({ async: true }).move({ origin: ball }).doubleClick().perform();
  await sleep(500);
  check('panel: closed valve gives problems', (await n('.plumb-issues')) === 1);
  await shot(d, 'plumbing-panel-closed');
  await d.actions({ async: true }).move({ origin: ball }).doubleClick().perform();
  await sleep(400);
  check('panel: opening it again clears them', (await n('.plumb-issues')) === 0);
  // the board is drawn at its real size and has a 3D view of its own
  check('panel: board size shown', (await d.findElements(By.xpath("//*[local-name()='text'][contains(., ' mm deep')]"))).length === 1);
  await click(d, "//span[contains(@class,'view-switch')]//button[contains(., '3D')]");
  await sleep(2500);
  check('panel 3D: the viewport and its bar are there', (await d.findElements(By.css('.view3d-wrap canvas'))).length === 1 && (await d.findElements(By.xpath("//button[starts-with(normalize-space(), 'Add ')]"))).length === 1);
  await shot(d, 'plumbing-panel-3d');
  const logs = await d.executeScript('return window.__errors || []');
  check('no script errors', logs.length === 0, JSON.stringify(logs));
} catch (e) {
  console.log('FAIL  exception', e.message);
  results.push(false);
  try { await shot(d, 'error'); } catch {}
} finally {
  await d.quit();
}
process.exit(results.every(Boolean) ? 0 : 1);
