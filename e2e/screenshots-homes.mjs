// Screenshots of the guided workflow with the shipped example homes (docs/images): the stages, the roof, solar, heating, plumbing ends,
// routing and the review. Run `npm run build && npx vite preview --port 4173` first, then `node e2e/screenshots-homes.mjs`.
// Needs selenium-webdriver and Firefox. Set ONLY=name,name to take some of them.
import { Builder, By, until } from 'selenium-webdriver';
import firefox from 'selenium-webdriver/firefox.js';
import { execFileSync } from 'node:child_process';
import { mkdirSync, readdirSync, readFileSync, rmSync, writeFileSync } from 'node:fs';
import { tmpdir } from 'node:os';
import { dirname, join } from 'node:path';
import { fileURLToPath } from 'node:url';

const ROOT = join(dirname(fileURLToPath(import.meta.url)), '..');
const OUT = join(ROOT, 'docs/images');
const BASE = process.env.APP_URL ?? 'http://localhost:4173/';
const ONLY = process.env.ONLY ? process.env.ONLY.split(',') : null;
const DL = join(tmpdir(), 'homecraft-shots-homes');
rmSync(DL, { recursive: true, force: true });
mkdirSync(DL, { recursive: true });
mkdirSync(OUT, { recursive: true });
const ex = (n) => readFileSync(join(ROOT, `src/assets/examples/${n}.ec`), 'utf8');

const o = new firefox.Options().addArguments('-headless').windowSize({ width: 1700, height: 1000 });
o.setPreference('layout.css.prefers-color-scheme.content-override', 1); // light
o.setPreference('browser.download.folderList', 2);
o.setPreference('browser.download.dir', DL);
o.setPreference('browser.helperApps.neverAsk.saveToDisk', 'application/pdf');
o.setPreference('pdfjs.disabled', true);
const d = await new Builder().forBrowser('firefox').setFirefoxOptions(o).build();
const sleep = (ms) => new Promise((r) => setTimeout(r, ms));
const click = async (xp) => { await (await d.findElement(By.xpath(xp))).click(); await sleep(500); };

async function open(text, stage, view = '2D') {
  await d.get(BASE);
  await sleep(1500);
  await d.executeScript('localStorage.setItem("homecraft.autosave", arguments[0])', text);
  await d.get(BASE);
  await sleep(2500);
  if (stage) await click(`//nav[@class='stagebar']//button[contains(., '${stage}')]`);
  await sleep(1200);
  if (view === '3D') {
    await click("//button[contains(., '3D') and not(contains(.,'Dim'))]");
    await sleep(2500);
  }
}
const shot = async (name) => {
  writeFileSync(join(OUT, `${name}.png`), await d.takeScreenshot(), 'base64');
  console.log('wrote', name);
};
const jobs = [];
const job = (name, fn) => jobs.push([name, fn]);

const apartment = ex('apartment');
const modern = ex('modern-house');
const old = ex('old-house');
const catalogue = ex('equipment-catalogue');

job('stages', async () => { await open(apartment, 'Floor plan'); await shot('stages'); });
job('furniture', async () => { await open(apartment, 'Furniture'); await shot('furniture'); });
job('hvac-heating', async () => { await open(old, 'HVAC'); await shot('hvac-heating'); });
job('roof', async () => { await open(modern, 'Roof'); await shot('roof'); });
job('roof-3d', async () => { await open(modern, 'Roof', '3D'); await shot('roof-3d'); });
job('solar', async () => { await open(modern, 'Solar'); await shot('solar'); });
job('solar-3d', async () => { await open(modern, 'Solar', '3D'); await shot('solar-3d'); });
job('plumbing-ends', async () => { await open(apartment, 'Plumbing devices'); await shot('plumbing-ends'); });
job('plumbing-3d', async () => { await open(apartment, 'Plumbing devices', '3D'); await shot('plumbing-3d'); });
job('electrical-devices', async () => { await open(apartment, 'Electrical devices'); await shot('electrical-devices'); });
job('routing', async () => { await open(apartment, 'Routing'); await shot('routing'); });
job('routing-3d', async () => { await open(modern, 'Routing', '3D'); await shot('routing-3d'); });
job('review', async () => { await open(apartment, 'Review'); await shot('review'); });
job('catalogue-room', async () => { await open(catalogue, 'Furniture'); await shot('catalogue-room'); });

// wall layouts with the pipe ends of the bathroom: type, thread, diameter and the dimension lines
job('wall-layout-pipes', async () => {
  await open(apartment, null);
  await d.get(BASE + '#export');
  await d.navigate().refresh();
  await sleep(2500);
  await click("//button[normalize-space()='Wall layouts']");
  for (const label of ['Pipe ends at the devices', 'Their type, thread and diameter', 'Dimension lines: pipe ends']) {
    const box = await d.findElement(By.xpath(`//label[contains(., '${label}')]//input`));
    if (!(await box.isSelected())) await box.click();
  }
  await click("//div[contains(@class,'modal-actions')]//button[contains(@class,'primary')]");
  await d.wait(async () => readdirSync(DL).some((f) => f.endsWith('.pdf')), 60000);
  await sleep(800);
  const pdf = join(DL, readdirSync(DL).find((f) => f.endsWith('.pdf')));
  // the page of the bathroom
  let page = 1;
  for (let i = 1; i <= 12; i++) {
    let t = '';
    try { t = execFileSync('pdftotext', ['-f', String(i), '-l', String(i), pdf, '-'], { encoding: 'utf8' }); } catch { break; }
    if (/bath/i.test(t) && /G 1\/2/.test(t)) { page = i; break; }
  }
  // the sheet is A4 portrait with the drawing in its upper two thirds: render it large and cut away the empty part
  execFileSync('pdftoppm', ['-r', '220', '-x', '140', '-y', '90', '-W', '1580', '-H', '1620', '-f', String(page), '-l', String(page), '-png', pdf, join(DL, 'wl')]);
  writeFileSync(join(OUT, 'wall-layout-pipes.png'), readFileSync(join(DL, readdirSync(DL).find((f) => f.startsWith('wl') && f.endsWith('.png')))));
  console.log('wrote wall-layout-pipes (page', page + ')');
});

try {
  for (const [name, fn] of jobs) {
    if (ONLY && !ONLY.includes(name)) continue;
    try { await fn(); } catch (e) { console.log('FAILED', name, String(e.message).split('\n')[0]); }
  }
} finally {
  await d.quit();
}
