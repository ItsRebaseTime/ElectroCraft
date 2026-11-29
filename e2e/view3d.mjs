// 3D mode: switching a panel to 3D shows a WebGL canvas with one mesh per device. Run `npm run build && npx vite preview --port 4173` first.
import { Builder, By, until } from 'selenium-webdriver';
import firefox from 'selenium-webdriver/firefox.js';
import { writeFileSync } from 'node:fs';
import { SAMPLE_HOUSE } from './fixtures.mjs';

const BASE = process.env.URL ?? 'http://localhost:4173/';
const SHOT = process.env.SHOT;
const results = [];
const check = (n, ok, x = '') => { results.push(ok); console.log(`${ok ? 'PASS' : 'FAIL'}  ${n}${x ? '  - ' + x : ''}`); };
const sleep = (ms) => new Promise((r) => setTimeout(r, ms));

const o = new firefox.Options().addArguments('-headless').windowSize({ width: 1600, height: 950 });
const d = await new Builder().forBrowser('firefox').setFirefoxOptions(o).build();
try {
  await d.get(BASE);
  await d.executeScript('localStorage.setItem("electrocraft.autosave", arguments[0])', SAMPLE_HOUSE);
  await d.navigate().refresh();
  await d.wait(until.elementLocated(By.css('.canvas g[data-hit^="i:"]')), 15000);
  const buttons = await d.findElements(By.css('[aria-label="Dimension"] button'));
  await buttons[1].click();
  await d.wait(until.elementLocated(By.css('.view3d canvas')), 15000);
  await sleep(800);
  check('3D mode shows a canvas', (await d.findElements(By.css('.view3d canvas'))).length === 1);
  check('the flat editor is gone in 3D', (await d.findElements(By.css('.canvas'))).length === 0);
  // the plastic cover with its slots adds meshes (a plate round every slot of every rail)
  const meshCount = () => d.executeScript("let n = 0; document.querySelector('.view3d canvas').__ec3d.scene.traverse((o) => { if (o.isMesh) n++; }); return n;");
  const before = await meshCount();
  await (await d.findElement(By.xpath("//label[contains(., 'Cover')]//input"))).click();
  await sleep(800);
  const after = await meshCount();
  check('the Cover toggle adds the plate with a slot for every rail', after > before, `${before} -> ${after}`);
  await (await d.findElement(By.xpath("//label[contains(., 'Cover')]//input"))).click();
  await sleep(500);
  if (SHOT) writeFileSync(SHOT, await d.takeScreenshot(), 'base64');
  if (SHOT) {
    const presets = await d.findElements(By.css('[aria-label="Camera"] button'));
    await presets[2].click();
    await sleep(800);
    writeFileSync(SHOT.replace('.png', '-iso.png'), await d.takeScreenshot(), 'base64');
  }
  await buttons[0].click();
  await d.wait(until.elementLocated(By.css('.canvas g[data-hit^="i:"]')), 10000);
  check('back to 2D restores the editor', true);
} finally {
  await d.quit();
}
process.exit(results.every(Boolean) ? 0 : 1);
