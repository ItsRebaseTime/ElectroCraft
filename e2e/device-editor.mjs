// Device editor: draw outlines (mirrored faces), add shapes, save into the project, place the device.
import { Builder, By, until, Key } from 'selenium-webdriver';
import firefox from 'selenium-webdriver/firefox.js';
import { mkdirSync } from 'node:fs';
import { tmpdir } from 'node:os';
import { SAMPLE_HOUSE } from './fixtures.mjs';

const BASE = process.env.URL ?? 'http://localhost:4173/';
mkdirSync(process.env.E2E_OUT ?? `${tmpdir()}/electrocraft-e2e/out`, { recursive: true });
const results = [];
const check = (n, ok, x = '') => { results.push(ok); console.log(`${ok ? 'PASS' : 'FAIL'}  ${n}${x ? '  - ' + x : ''}`); };
const sleep = (ms) => new Promise((r) => setTimeout(r, ms));
const state = async (d) => JSON.parse(await d.executeScript("return localStorage.getItem('electrocraft.autosave')"));
const group = (d, label, text) => d.findElement(By.xpath(`//span[@aria-label='${label}']//button[normalize-space()='${text}']`));

const d = await new Builder().forBrowser('firefox').setFirefoxOptions(new firefox.Options().addArguments('-headless').windowSize({ width: 1700, height: 1000 })).build();
try {
  await d.get(BASE + '?e2e');
  await d.executeScript('localStorage.setItem("electrocraft.autosave", arguments[0])', SAMPLE_HOUSE);
  await d.get(BASE + '?e2e');
  await d.wait(until.elementLocated(By.css('.canvas g[data-hit^="i:"]')), 15000);
  await sleep(400);

  await d.findElement(By.xpath("//button[contains(., 'Modules')]")).click();
  await d.findElement(By.xpath("//button[contains(., 'Design a new device')]")).click();
  await d.wait(until.elementLocated(By.css('.art-canvas')), 5000);
  check('Modules menu opens the device editor on the front face', (await d.findElement(By.css('.art-canvas')).getAttribute('aria-label')).startsWith('Front'));

  // ---- outlines: the left face is drawn, the right one mirrors it
  await group(d, 'Mode', 'Outline').click();
  await group(d, 'Face', 'Left').click();
  await sleep(200);
  const vertsBefore = await d.findElements(By.css('[data-vertex]'));
  const first = vertsBefore[0];
  const r0 = await first.getRect();
  await d.actions({ async: true }).move({ origin: first }).press().move({ origin: first, x: 25, y: 0 }).release().perform();
  await sleep(200);
  const r1 = await (await d.findElements(By.css('[data-vertex]')))[0].getRect();
  check('a corner of the left outline can be dragged', Math.abs(r1.x - r0.x) > 5, `${r0.x} -> ${r1.x}`);
  await group(d, 'Face', 'Right').click();
  await sleep(200);
  check('the right face shows the same outline without handles of its own', (await d.findElements(By.css('[data-vertex]'))).length === 0);

  // ---- shapes on the front face
  await group(d, 'Face', 'Front').click();
  await group(d, 'Mode', 'Shapes').click();
  const before = (await d.findElements(By.css('ul[aria-label="Shapes of this face"] li'))).length;
  await d.findElement(By.css('button[aria-label="Rectangle (R)"]')).click();
  const canvas = await d.findElement(By.css('.art-canvas'));
  await d.actions({ async: true }).move({ origin: canvas, x: 0, y: 0 }).press().move({ origin: canvas, x: 40, y: 60 }).release().perform();
  await sleep(300);
  const after = (await d.findElements(By.css('ul[aria-label="Shapes of this face"] li'))).length;
  check('the rectangle tool adds a shape to the face', after === before + 1, `${before} -> ${after}`);

  // ---- save and place it
  await d.findElement(By.xpath("//button[contains(., 'Save to project')]")).click();
  await sleep(800);
  const st = await state(d);
  const mod = st.modules?.[0];
  check('the device is saved in the project as outlines, faces and shapes (no SVG)', !!mod && !!Object.values(mod.device.art.configs)[0].left && !JSON.stringify(mod).includes('<svg'));
  const search = await d.findElement(By.css('input[placeholder^="Search"]'));
  await search.sendKeys('New device');
  await sleep(300);
  check('the palette lists the new device', (await d.findElements(By.xpath("//*[contains(@class,'palette') or contains(@class,'equip')]//*[contains(., 'New device')]"))).length > 0);
} finally {
  await d.quit();
}
const failed = results.filter((x) => !x).length;
console.log(failed ? `${failed} FAILED` : 'ALL PASSED');
process.exit(failed ? 1 : 0);
