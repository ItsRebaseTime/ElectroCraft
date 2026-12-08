import { Builder, By, until } from 'selenium-webdriver';
import firefox from 'selenium-webdriver/firefox.js';
import { readFileSync, writeFileSync } from 'node:fs';
const OUT = process.env.OUT;
const o = new firefox.Options().addArguments('-headless').windowSize({ width: 1700, height: 1000 });
const d = await new Builder().forBrowser('firefox').setFirefoxOptions(o).build();
const sleep = (ms) => new Promise((r) => setTimeout(r, ms));
try {
  await d.get('http://localhost:4173/');
  await d.wait(until.elementLocated(By.css('.canvas')), 15000);
  const text = readFileSync('src/assets/examples/apartment.ec', 'utf8');
  await d.executeScript('localStorage.setItem("homecraft.autosave", arguments[0])', text);
  await d.get('http://localhost:4173/');
  await sleep(2500);
  await (await d.findElement(By.xpath("//nav[@class='stagebar']//button[contains(., 'Plumbing devices')]"))).click();
  await sleep(1500);
  writeFileSync(OUT + '/ends2d.png', await d.takeScreenshot(), 'base64');
  await (await d.findElement(By.xpath("//button[contains(., '3D') and not(contains(.,'Dim'))]"))).click();
  await sleep(2500);
  writeFileSync(OUT + '/ends3d.png', await d.takeScreenshot(), 'base64');
} finally { await d.quit(); }
