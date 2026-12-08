// The guided workflow: a new project starts in stage 1 and shows only that stage's tools; stages are switched from the bar, the stage is
// saved in the project, Continue asks when the stage is not done, Free editing shows everything again.
import { Builder, By, until } from 'selenium-webdriver';
import firefox from 'selenium-webdriver/firefox.js';

const BASE = process.env.URL ?? 'http://localhost:4173/';
const results = [];
const check = (n, ok, x = '') => { results.push(ok); console.log(`${ok ? 'PASS' : 'FAIL'}  ${n}${x ? '  - ' + x : ''}`); };
const sleep = (ms) => new Promise((r) => setTimeout(r, ms));
const click = async (d, xp) => { await (await d.findElement(By.xpath(xp))).click(); await sleep(500); };
const has = async (d, text) => (await d.findElements(By.xpath(`//aside[contains(@class,'left')]//*[contains(@class,'group-head') and contains(., '${text}')]`))).length > 0;
const stageOf = async (d) => JSON.parse((await d.executeScript("return localStorage.getItem('homecraft.autosave')")) ?? '{}').stage;

const o = new firefox.Options().addArguments('-headless').windowSize({ width: 1600, height: 950 });
const d = await new Builder().forBrowser('firefox').setFirefoxOptions(o).build();
try {
  await d.get(BASE);
  await d.wait(until.elementLocated(By.css('.canvas')), 15000);
  check('the stage bar is there, free editing at first', (await d.findElements(By.css('nav.stagebar'))).length === 1 && (await stageOf(d)) === undefined);
  await click(d, "//button[@title='New project']");
  await sleep(900);
  check('a new project starts in stage 1', (await stageOf(d)) === 1);
  await click(d, "//button[contains(., 'Add a floor') or contains(., 'Add floor')]").catch(() => {});
  await sleep(500);
  check('stage 1 does not show the furniture tools', !(await has(d, 'Furniture and appliances')));
  await click(d, "//nav[@class='stagebar']//button[normalize-space()='2 HVAC' or contains(., 'HVAC')]");
  await sleep(900);
  check('the HVAC stage is stage 3 and has the heating zones and the equipment', (await stageOf(d)) === 3 && (await has(d, 'Floor heating and no-go areas')) && (await has(d, 'Furniture and appliances')) && (await has(d, 'Suggested HVAC devices')) && !(await has(d, 'Walls, doors and windows')));
  await click(d, "//nav[@class='stagebar']//button[contains(., 'Furniture')]");
  await sleep(900);
  check('stage 4 (furniture) is saved in the project', (await stageOf(d)) === 4);
  await click(d, "//nav[@class='stagebar']//button[contains(., 'Continue')]");
  const dlg = await d.findElements(By.css('.modal'));
  check('Continue asks when the stage is not done', dlg.length === 1);
  if (dlg.length) await click(d, "//div[contains(@class,'modal')]//button[contains(., 'Cancel')]");
  await sleep(500);
  check('cancelling stays in stage 4', (await stageOf(d)) === 4);
  // plumbing devices, then the plumbing panel, then electrical devices, then the electrical panel: one workspace each, no tabs
  const names = (await d.findElements(By.css('nav.stagebar .stage'))).length;
  check('there are twelve stages', names === 12, String(names));
  const noTabs = async () => (await d.findElements(By.css('.view-switch[aria-label="Workspace"]'))).length === 0;
  await click(d, "//nav[@class='stagebar']//button[contains(., 'Plumbing devices')]");
  await sleep(900);
  check('the plumbing stage shows the pipes tools and the plumbing suggestions on one plan', (await has(d, 'Suggested plumbing devices')) && (await has(d, 'Draw')) && (await d.findElements(By.css('svg.floor-canvas[aria-label^="Plumbing of"]'))).length === 1);
  check('no workspace tabs in a stage', await noTabs());
  check('the plumbing stage has no electrical tools', !(await has(d, 'Power')));
  await click(d, "//nav[@class='stagebar']//button[contains(., 'Plumbing panel')]");
  await sleep(700);
  check('the plumbing panel stage shows the panels', await has(d, 'Plumbing panels'));
  await click(d, "//nav[@class='stagebar']//button[contains(., 'Electrical devices')]");
  await sleep(700);
  check('the electrical stage suggests electrical devices and has the outlet tools', (await has(d, 'Suggested electrical devices')) && (await has(d, 'Power')) && !(await has(d, 'Draw')));
  await click(d, "//nav[@class='stagebar']//button[contains(., 'Electrical panel')]");
  await sleep(700);
  check('the electrical panel stage shows the panel editor', (await d.findElements(By.css('svg.floor-canvas'))).length === 0 && (await d.findElements(By.css('.canvas'))).length > 0);
  check('the stage is saved', (await stageOf(d)) === 8);
  await click(d, "//nav[@class='stagebar']//button[contains(., 'Free editing')]");
  await sleep(900);
  check('free editing leaves the stage', (await stageOf(d)) === undefined);
} finally {
  await d.quit();
}
process.exit(results.every(Boolean) ? 0 : 1);
