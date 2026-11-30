// Walls, doors and windows on a floor plan: draw a room over the picture, place a door and a window, edit them, undo, and see
// the 3D view. Run `npm run build && npx vite preview --port 4173` first. Needs selenium-webdriver and Firefox.
import { Builder, By, Key, until } from 'selenium-webdriver';
import firefox from 'selenium-webdriver/firefox.js';
import { writeFileSync } from 'node:fs';
import { join, dirname } from 'node:path';
import { fileURLToPath } from 'node:url';
import { SAMPLE_HOUSE } from './fixtures.mjs';

const BASE = process.env.URL ?? 'http://localhost:4173/';
const PICTURE = join(dirname(fileURLToPath(import.meta.url)), '..', 'docs/examples/floorplan-sample.png');
const SHOT = process.env.SHOT;
const results = [];
const check = (n, ok, x = '') => { results.push(ok); console.log(`${ok ? 'PASS' : 'FAIL'}  ${n}${x ? '  - ' + x : ''}`); };
const sleep = (ms) => new Promise((r) => setTimeout(r, ms));
const state = async (d) => (await sleep(900), JSON.parse(await d.executeScript("return localStorage.getItem('electrocraft.autosave')")));
const setNum = async (el, v) => { await el.sendKeys(Key.END, ...Array(8).fill(Key.BACK_SPACE), String(v), Key.ENTER); await sleep(300); };
const click = async (d, xp) => { await (await d.findElement(By.xpath(xp))).click(); await sleep(350); };

async function clickPlan(d, x, y) {
  const pos = await d.executeScript(`
    const svg = document.querySelector('svg.floor-canvas'); const r = svg.getBoundingClientRect();
    const m = /translate\\(([-\\d.e]+) ([-\\d.e]+)\\) scale\\(([-\\d.e]+)\\)/.exec(svg.querySelector(':scope > g').getAttribute('transform'));
    return [r.left + Number(m[1]) + arguments[0] * Number(m[3]) - (r.left + r.width / 2), r.top + Number(m[2]) + arguments[1] * Number(m[3]) - (r.top + r.height / 2)];`, x, y);
  const svg = await d.findElement(By.css('svg.floor-canvas'));
  await d.actions({ async: true }).move({ origin: svg, x: Math.round(pos[0]), y: Math.round(pos[1]) }).click().perform();
  await sleep(250);
}

const o = new firefox.Options().addArguments('-headless').windowSize({ width: 1600, height: 950 });
const d = await new Builder().forBrowser('firefox').setFirefoxOptions(o).build();
try {
  await d.get(BASE);
  await d.executeScript('localStorage.setItem("electrocraft.autosave", arguments[0])', SAMPLE_HOUSE);
  await d.get(BASE);
  await d.wait(until.elementLocated(By.css('.canvas g[data-hit^="i:"]')), 15000);
  await click(d, "//span[contains(@class,'view-switch')]//button[contains(., 'Floor plan')]");
  await d.findElement(By.css('input[aria-label="Floor plan picture"]')).sendKeys(PICTURE);
  await d.wait(until.elementLocated(By.css('svg.floor-canvas image')), 10000);
  await sleep(500);

  // the scale: 100 px per metre
  const ppm = await d.findElement(By.xpath("//label[.//text()[contains(., 'px per metre')]]//input"));
  await setNum(ppm, 100);
  await sleep(300);
  check('the scale is typed in', (await state(d)).floorPlans[0].pxPerM === 100, String((await state(d)).floorPlans[0].pxPerM));

  // a room of 5 x 4 m
  await click(d, "//button[@aria-label='Draw walls (for the 3D view)']");
  await clickPlan(d, 200, 200);
  await clickPlan(d, 700, 200);
  await clickPlan(d, 700, 600);
  await clickPlan(d, 200, 600);
  await clickPlan(d, 200, 200);
  await sleep(200);
  let st = await state(d);
  let plan = st.floorPlans[0];
  check('four clicks and a closing click draw four walls', plan.walls?.length === 4, `${plan.walls?.length}`);
  check('the walls join at their corners', plan.walls?.[0].x2 === plan.walls?.[1].x1 && plan.walls?.[3].x2 === plan.walls?.[0].x1);
  check('new walls have the default height and thickness', plan.walls?.every((w) => w.heightMm === 2500 && w.thicknessMm === 150));

  // a door and a window
  await click(d, "//button[contains(@class,'kind')][contains(., 'Door 900 x 2100')]");
  await clickPlan(d, 450, 200);
  await click(d, "//button[contains(@class,'kind')][contains(., 'Window 1200 x 1200')]");
  await clickPlan(d, 700, 400);
  await clickPlan(d, 450, 400); // not on a wall: refused
  st = await state(d);
  plan = st.floorPlans[0];
  check('a door and a window are placed on walls', plan.openings?.length === 2 && plan.openings[0].kind === 'door' && plan.openings[1].kind === 'window', `${plan.openings?.length}`);
  check('the window is 1200 x 1200, 900 above the floor', plan.openings?.[1].widthMm === 1200 && plan.openings[1].heightMm === 1200 && plan.openings[1].sillMm === 900);

  // select the window and change it in the properties
  await click(d, "//button[@aria-label='Select / move']");
  await clickPlan(d, 700, 400);
  const width = await d.findElement(By.xpath("//label[.//text()[starts-with(normalize-space(.), 'Width')]]//input"));
  await setNum(width, 1500);
  await sleep(300);
  st = await state(d);
  check('the width of the window can be changed', st.floorPlans[0].openings[1].widthMm === 1500, `${st.floorPlans[0].openings[1].widthMm}`);

  // the room is found and can be named
  await d.actions().sendKeys(Key.ESCAPE).perform(); // nothing selected: the plan's own properties
  await sleep(300);
  const roomName = await d.findElement(By.css('input[placeholder="Room 1"]'));
  await roomName.sendKeys('Kitchen', Key.ENTER);
  st = await state(d);
  check('the enclosed room is named', st.floorPlans[0].rooms?.[0]?.name === 'Kitchen');

  // delete the door with the keyboard, then undo
  await clickPlan(d, 450, 200);
  await d.actions().sendKeys(Key.DELETE).perform();
  st = await state(d);
  check('Delete removes the selected door', st.floorPlans[0].openings.length === 1);
  await d.actions().keyDown(Key.CONTROL).sendKeys('z').keyUp(Key.CONTROL).perform();
  st = await state(d);
  check('Ctrl+Z brings it back', st.floorPlans[0].openings.length === 2);

  // two sockets on the top wall, wired together
  await click(d, "//button[contains(@class,'kind')][contains(., 'Socket')][not(contains(., 'Double'))]");
  await clickPlan(d, 300, 215);
  await clickPlan(d, 600, 215);
  await click(d, "//button[contains(@title, 'Connect outlets with a cable')]");
  await clickPlan(d, 300, 215);
  await clickPlan(d, 600, 215);
  await d.actions().sendKeys(Key.ESCAPE).perform();
  st = await state(d);
  check('two sockets are wired in a circuit', st.floorPlans[0].points.length === 2 && st.floorPlans[0].circuits.length === 1);

  // a panel placed on the plan
  await click(d, "//button[contains(@class,'kind')][contains(., 'Flat board')]");
  await clickPlan(d, 650, 500);
  st = await state(d);
  check('a panel is placed on the plan', st.floorPlans[0].panels.length === 1);

  // the wall layouts export lists the room
  await click(d, "//button[contains(., 'Export PDF')]");
  await click(d, "//span[@aria-label='What to export']//button[contains(., 'Wall layouts')]");
  check('the wall layout export lists the named room', (await d.findElements(By.xpath("//div[contains(@class,'choose')]//label[contains(., 'Kitchen')]"))).length === 1);
  const exportBtn = await d.findElement(By.xpath("//button[contains(@class,'primary')][contains(., 'Export 1 room')]"));
  check('and offers to export it', await exportBtn.isEnabled());
  await click(d, "//div[contains(@class,'modal-actions')]//button[contains(., 'Cancel')]");

  // the same room in 3D
  await d.actions().sendKeys(Key.ESCAPE).perform();
  await (await d.findElements(By.css('[aria-label="Dimension"] button')))[1].click();
  await d.wait(until.elementLocated(By.css('.view3d canvas')), 15000);
  await sleep(1200);
  const counts = await d.executeScript(`
    const { scene } = document.querySelector('.view3d canvas').__ec3d;
    const walls = new Set(); const points = new Set(); const circuits = new Set(); let glass = 0, doors = 0, boxes = 0;
    scene.traverse((o) => { if (o.isMesh) { boxes++; if (o.userData.wallId) walls.add(o.userData.wallId); if (o.userData.pointId) points.add(o.userData.pointId); let q = o; while (q) { if (q.userData.circuitId) circuits.add(q.userData.circuitId); q = q.parent; } if (o.material?.transparent && o.userData.openingId) glass++; } });
    return [walls.size, glass, boxes, points.size, circuits.size];`);
  check('the 3D view builds all four walls', counts[0] === 4, `${counts}`);
  check('the window has glass in 3D', counts[1] >= 1, `${counts[1]}`);
  const panelMeshes = await d.executeScript(`
    const { scene } = document.querySelector('.view3d canvas').__ec3d; let n = 0;
    scene.traverse((o) => { if (o.isMesh && o.userData.markerId) n++; }); return n;`);
  check('the panel on the plan shows its devices in 3D (the enclosure and what is in it)', panelMeshes > 10, `${panelMeshes} meshes`);
  check('the sockets and their cable are in 3D', counts[3] === 2 && counts[4] === 1, `${counts}`);
  if (SHOT) writeFileSync(SHOT, await d.takeScreenshot(), 'base64');

  // measure two points on the floor, cut the plan, and the picture button
  await click(d, "//button[contains(., 'Measure')]");
  const c = await d.findElement(By.css('.view3d canvas'));
  // two points of the room's floor (3 m apart) as pixels of the canvas, from the camera
  const px = await d.executeScript(`
    const cv = document.querySelector('.view3d canvas'); const { camera } = cv.__ec3d; const r = cv.getBoundingClientRect();
    return [[3000, 0, 4000], [6000, 0, 4000]].map(([x, y, z]) => { const v = camera.position.clone().set(x, y, z).project(camera); return [Math.round((v.x * r.width) / 2), Math.round((-v.y * r.height) / 2)]; });`);
  for (const [x, y] of px) {
    await d.actions({ async: true }).move({ origin: c, x, y }).click().perform();
    await sleep(300);
  }
  await sleep(300);
  const readout = await d.findElement(By.xpath("//button[contains(., 'Measure')]/following-sibling::span[1]")).getText();
  check('two clicks measure a distance', /\d\.\d{3} m/.test(readout), readout);
  await click(d, "//button[contains(., 'Measure')]");
  const cutX = await d.findElement(By.xpath("//label[contains(@class,'slider')][contains(., 'Cut x')]//input"));
  await d.executeScript("const e = arguments[0]; const s = Object.getOwnPropertyDescriptor(HTMLInputElement.prototype, 'value').set; s.call(e, '4000'); e.dispatchEvent(new Event('input', { bubbles: true }));", cutX);
  await sleep(500);
  const clipped = await d.executeScript("return document.querySelector('.view3d canvas').__ec3d.scene !== undefined");
  check('a vertical cut can be set', clipped && /4\.00 m/.test(await d.findElement(By.xpath("//label[contains(@class,'slider')][contains(., 'Cut x')]")).getText()));
  check('there is a picture button', (await d.findElements(By.xpath("//button[contains(., 'Picture')]"))).length === 1);

  // walk through the room at eye height
  const cam = () => d.executeScript("const { camera } = document.querySelector('.view3d canvas').__ec3d; return [camera.position.x, camera.position.y, camera.position.z];");
  await click(d, "//button[contains(., 'Walk')]");
  await sleep(500);
  const before = await cam();
  check('walking puts the eyes at 1.6 m', Math.abs(before[1] - 1600) < 1, `${before[1]}`);
  await d.actions().keyDown('w').pause(700).keyUp('w').perform();
  await sleep(300);
  const after = await cam();
  check('W moves forward, towards the top of the plan', after[2] < before[2] - 300, `${before[2]} -> ${after[2]}`);
  // the start is in line with the door in the top wall (z = 2000 mm): walking on goes out through it
  await d.actions().keyDown('w').pause(3000).keyUp('w').perform();
  const out = await cam();
  check('the door lets the walk through the top wall', out[2] < 2000 - 300, `${out[2]}`);
  if (SHOT) writeFileSync(SHOT.replace('.png', '-walk.png'), await d.takeScreenshot(), 'base64');
  await d.actions().sendKeys(Key.ESCAPE).perform();
  await sleep(300);
  check('Esc leaves the walk', (await d.findElements(By.css('.floor-hint'))).length === 0);
} finally {
  await d.quit();
}
process.exit(results.every(Boolean) ? 0 : 1);
