import { Builder, By, until } from 'selenium-webdriver';
import firefox from 'selenium-webdriver/firefox.js';
import { readFileSync, writeFileSync } from 'node:fs';
const o = new firefox.Options().addArguments('-headless').windowSize({ width: 1700, height: 1000 });
const d = await new Builder().forBrowser('firefox').setFirefoxOptions(o).build();
const sleep = (ms) => new Promise((r) => setTimeout(r, ms));
try {
  await d.get('http://localhost:4173/');
  await d.wait(until.elementLocated(By.css('.canvas')), 15000);
  await d.executeScript('localStorage.setItem("homecraft.autosave", arguments[0])', readFileSync('src/assets/examples/modern-house.ec', 'utf8'));
  await d.get('http://localhost:4173/');
  await sleep(2500);
  await (await d.findElement(By.xpath("//nav[@class='stagebar']//button[contains(., 'Routing')]"))).click();
  await sleep(1500);
  writeFileSync(process.env.OUT + '/routing.png', await d.takeScreenshot(), 'base64');
} finally { await d.quit(); }
