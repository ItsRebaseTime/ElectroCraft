// The modern house example opens in stage 6 with everything routed; the 3D view shows it. Run `npm run build && npx vite preview --port 4173` first (or set URL).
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
  check('opens in stage 6', on.length === 1 && (await on[0].getText()).includes('Review'));
  check('the review has nothing open', (await d.findElements(By.css('[data-testid="review"] .check-row'))).length === 0);
  const p = await d.executeScript("return document.querySelectorAll('svg.floor-canvas path, svg.floor-canvas polyline').length");
  check('the plan is drawn', p > 50, String(p));
  // going back to the furniture stage: devices and cables of later stages are faint and cannot be clicked
  await (await d.findElement(By.xpath("//nav[@class='stagebar']//button[contains(., 'Furniture')]"))).click();
  await sleep(700);
  const faint = await d.executeScript("const e = document.querySelector('svg.floor-canvas [data-hit^=\"p:\"]'); return e ? [e.getAttribute('opacity'), e.getAttribute('pointer-events')] : null");
  check('devices of later stages are faint and untouchable', !!faint && faint[0] === '0.14' && faint[1] === 'none', JSON.stringify(faint));
  const solid = await d.executeScript("const e = document.querySelector('svg.floor-canvas [data-hit^=\"ob:\"]'); return e ? e.getAttribute('opacity') : 'none'");
  check('the furniture of this stage is solid', solid === null, String(solid));
  // in the first stage the cables are ghosts: nothing the pointer meets is one of them, so they never block a zone corner
  await (await d.findElement(By.xpath("//nav[@class='stagebar']//button[contains(., 'Floor plan')]"))).click();
  await sleep(700);
  const blocked = await d.executeScript(`
    let n = 0, tested = 0;
    for (const g of document.querySelectorAll('svg.floor-canvas [data-ghost]')) {
      for (const el of g.querySelectorAll('path, line, polyline, circle')) {
        const r = el.getBoundingClientRect();
        if (!r.width && !r.height) continue;
        const e = document.elementFromPoint(r.left + r.width / 2, r.top + r.height / 2);
        tested++;
        if (e && e.closest('[data-ghost]')) n++;
        if (tested > 400) break;
      }
      if (tested > 400) break;
    }
    return [n, tested];`);
  check('ghosts never receive the pointer', blocked[1] > 20 && blocked[0] === 0, JSON.stringify(blocked));
  await (await d.findElement(By.xpath("//nav[@class='stagebar']//button[contains(., 'Review')]"))).click();
  await sleep(500);
  await (await d.findElement(By.xpath("//span[@aria-label='Dimension']//button[contains(., '3D')]"))).click();
  await d.wait(until.elementLocated(By.css('canvas')), 15000);
  await sleep(2500);
  check('the 3D view shows it', (await d.findElements(By.css('canvas'))).length > 0);
} finally {
  await d.quit();
}
process.exit(results.every(Boolean) ? 0 : 1);
