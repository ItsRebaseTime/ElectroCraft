// The modern house example opens in the last stage with everything routed; the 3D view shows it. Run `npm run build && npx vite preview --port 4173` first (or set URL).
import { Builder, By, until } from 'selenium-webdriver';
import firefox from 'selenium-webdriver/firefox.js';

const BASE = process.env.URL ?? 'http://localhost:4173/';
const results = [];
const check = (n, ok, x = '') => { results.push(ok); console.log(`${ok ? 'PASS' : 'FAIL'}  ${n}${x ? '  - ' + x : ''}`); };
const sleep = (ms) => new Promise((r) => setTimeout(r, ms));

const o = new firefox.Options().addArguments('-headless').windowSize({ width: 1600, height: 950 });
const d = await new Builder().forBrowser('firefox').setFirefoxOptions(o).build();
try {
  await d.get(`${BASE}?example=modern-house`);
  await d.wait(until.elementLocated(By.css('svg.floor-canvas')), 20000);
  await sleep(1200);
  const on = await d.findElements(By.css('nav.stagebar .stage.on'));
  check('opens in the last stage', on.length === 1 && (await on[0].getText()).includes('Review'));
  check('the review has nothing open', (await d.findElements(By.css('[data-testid="review"] .check-row'))).length === 0);
  const p = await d.executeScript("return document.querySelectorAll('svg.floor-canvas path, svg.floor-canvas polyline').length");
  check('the plan is drawn', p > 50, String(p));
  // going back to the furniture stage: devices and cables of later stages are faint and cannot be clicked
  await (await d.findElement(By.xpath("//nav[@class='stagebar']//button[contains(., 'Furniture')]"))).click();
  await sleep(700);
  const hidden = await d.executeScript("const e = document.querySelector('svg.floor-canvas [data-hit^=\\\"p:\\\"][data-ghost]'); return e ? getComputedStyle(e).display : null");
  check('devices of later stages are not shown', hidden === 'none', String(hidden));
  const solid = await d.executeScript("const e = document.querySelector('svg.floor-canvas [data-hit^=\"ob:\"]'); return e ? e.getAttribute('opacity') : 'none'");
  check('the furniture of this stage is solid', solid === null, String(solid));
  // in the first stage the cables, devices and furniture are not shown at all, so they never block a zone corner
  await (await d.findElement(By.xpath("//nav[@class='stagebar']//button[contains(., 'Floor plan')]"))).click();
  await sleep(700);
  const blocked = await d.executeScript(`
    const all = [...document.querySelectorAll('svg.floor-canvas [data-ghost]')];
    return [all.filter((e) => getComputedStyle(e).display !== 'none').length, all.length];`);
  check('later stages are not shown', blocked[1] > 20 && blocked[0] === 0, JSON.stringify(blocked));
  await (await d.findElement(By.xpath("//nav[@class='stagebar']//button[contains(., 'Review')]"))).click();
  await sleep(500);
  await (await d.findElement(By.xpath("//span[@aria-label='Dimension']//button[contains(., '3D')]"))).click();
  await d.wait(until.elementLocated(By.css('canvas')), 15000);
  await sleep(2500);
  check('the 3D bar has a Walls toggle', (await d.findElements(By.xpath("//label[contains(@class,'check')][contains(., 'Walls')]/input"))).length === 1);
  // the middle button drags the 3D scene around (it used to zoom)
  const view = await d.findElement(By.css('canvas'));
  const before = await d.takeScreenshot();
  await d.actions({ async: true }).move({ origin: view, x: 0, y: 0 }).press(1).move({ origin: view, x: 120, y: 60 }).release(1).perform();
  await sleep(800);
  const after = await d.takeScreenshot();
  check('the middle button moves the 3D scene', before !== after);
  // walking: the general light is low, and a click on a light switch puts the lights of its room on
  await (await d.findElement(By.xpath("//button[normalize-space()='Walk']"))).click();
  await sleep(1500);
  const cv = await d.findElement(By.css('canvas'));
  const rc = await cv.getRect();
  const lightsBtn = async () => (await (await d.findElement(By.xpath("//button[contains(., 'Lights o')]"))).getText());
  check('the lights start off', (await lightsBtn()) === 'Lights off');
  const amb = await d.executeScript("return document.querySelector('label.slider input[type=range]').value");
  check('the general light is low in walk mode', Number(amb) <= 15, String(amb));
  await d.actions({ async: true }).move({ origin: cv, x: 937 - Math.round(rc.x + rc.width / 2), y: 603 - Math.round(rc.y + rc.height / 2) }).click().perform();
  await sleep(1500);
  check('clicking a light switch in walk mode puts the lights on', (await lightsBtn()) === 'Lights on', await lightsBtn());
  await (await d.findElement(By.xpath("//button[normalize-space()='Walk']"))).click();
  await sleep(500);
  check('the 3D view shows it', (await d.findElements(By.css('canvas'))).length > 0);
} finally {
  await d.quit();
}
process.exit(results.every(Boolean) ? 0 : 1);
