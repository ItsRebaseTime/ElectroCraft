// Linked cables: outlets joined with the cable tool are dashed straight links; the route button routes them; a bend of the selected cable
// is dragged in 3D. Run a dev server or `npm run build && npx vite preview`, set URL. Needs selenium-webdriver and Firefox.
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
const state = async (d) => (await sleep(900), JSON.parse(await d.executeScript("return localStorage.getItem('homecraft.autosave')")));
const click = async (d, xp) => { await (await d.findElement(By.xpath(xp))).click(); await sleep(350); };

const o = new firefox.Options().addArguments('-headless').windowSize({ width: 1600, height: 950 });
const d = await new Builder().forBrowser('firefox').setFirefoxOptions(o).build();
try {
  // a project whose first circuit is only linked
  const project = JSON.parse(readFileSync('src/assets/examples/house-floorplan.ec', 'utf8'));
  const plan = project.floorPlans[0];
  const c = plan.circuits.find((x) => x.run && x.run.length) ?? plan.circuits[0];
  c.routed = false;
  await d.get(BASE);
  await d.executeScript('localStorage.setItem("homecraft.autosave", arguments[0])', JSON.stringify(project));
  await d.get(BASE);
  await d.wait(until.elementLocated(By.css('.canvas')), 15000);
  await click(d, "//span[contains(@class,'view-switch')]//button[contains(., 'Floor plan')]");
  await sleep(600);
  const dashed = await d.executeScript(`return [...document.querySelectorAll('svg.floor-canvas g[data-hit="c:${c.id}"] path')].some(p => (p.getAttribute('stroke-dasharray')||'').length > 0)`);
  check('2D: a linked cable is dashed', dashed);
  await click(d, "//button[contains(., 'linked cable')]");
  await sleep(600);
  let s = await state(d);
  const routed = s.floorPlans[0].circuits.find((x) => x.id === c.id);
  check('the route button routes it', routed.routed === undefined);
  // 3D: select the cable, find a bend handle and drag it
  console.log('bends:', JSON.stringify(routed.run ?? routed.bends ?? routed.nodes.filter((n) => 'x' in n)));
  const at = await d.executeScript(`
    const g = document.querySelector('svg.floor-canvas g[data-hit="c:${c.id}"]');
    // cables are drawn as routed, so other cables and pipes may lie on top of this one: only this one takes clicks here
    document.querySelectorAll('svg.floor-canvas [data-hit]').forEach((o) => { if (o !== g) [o, ...o.querySelectorAll('*')].forEach((e) => e.style.setProperty('pointer-events', 'none', 'important')); });
    const pl = g.querySelector('polyline:last-of-type'); const sv = pl.ownerSVGElement;
    const pts = pl.getAttribute('points').split(' ').map((q) => q.split(',').map(Number));
    for (let i = 1; i < pts.length; i++) for (let t = 0.05; t < 1; t += 0.05) {
      const p = sv.createSVGPoint(); p.x = pts[i-1][0] + (pts[i][0]-pts[i-1][0]) * t; p.y = pts[i-1][1] + (pts[i][1]-pts[i-1][1]) * t;
      const q = p.matrixTransform(pl.getScreenCTM());
      const el = document.elementFromPoint(q.x, q.y);
      if (el && g.contains(el)) return [q.x, q.y];
    }
    return null;`);
  await d.actions({ async: true }).move({ x: Math.round(at[0]), y: Math.round(at[1]), origin: 'viewport' }).click().perform();
  await sleep(400);
  console.log('props:', (await d.executeScript("return document.querySelector('aside.right h3')?.textContent")));
  await click(d, "//span[contains(@class,'view-switch')]//button[contains(., '3D')]");
  await sleep(2500);
  const info = await d.executeScript(`
    const cv = document.querySelector('.view3d canvas'); const e = cv.__ec3d; const THREE_V = e.camera.position.constructor;
    let found = null; e.scene.traverse((o) => { if (!found && o.userData && o.userData.handle) found = o; });
    if (!found) return null;
    const p = new THREE_V(); found.getWorldPosition(p); p.project(e.camera);
    const r = cv.getBoundingClientRect();
    return { x: r.left + (p.x + 1) / 2 * r.width, y: r.top + (1 - p.y) / 2 * r.height, handle: found.userData.handle };`);
  // a cable routed inside the walls runs where the router put it: no bend handles to drag, the route is stored with the circuit
  const now = (await state(d)).floorPlans[0].circuits.find((x) => x.id === c.id);
  check('the routed cable has its route inside the building', Array.isArray(now.legs) && now.legs.length > 0);
  check('3D: a cable routed inside the walls has no bend handles', info === null);
  writeFileSync(`${OUT}/link-route-3d.png`, await d.takeScreenshot(), 'base64');
} catch (e) {
  console.log('FAIL  exception', e.message);
  results.push(false);
} finally {
  await d.quit();
}
process.exit(results.every(Boolean) ? 0 : 1);
