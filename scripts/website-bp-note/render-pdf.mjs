// Prints out/ieee.html to docs/pulse-wave-blood-pressure.pdf: run it with a
// Playwright-style runner that loads the page and calls this function, e.g.
//   node browser.mjs file://$PWD/out/ieee.html --script render-pdf.mjs
import path from 'node:path';
import { fileURLToPath } from 'node:url';

const here = path.dirname(fileURLToPath(import.meta.url));

export default async function run(page) {
  await page.emulateMedia({ media: 'print' });
  await page.waitForTimeout(500);
  await page.pdf({
    path: path.join(here, '../../docs/pulse-wave-blood-pressure.pdf'),
    preferCSSPageSize: true,
    printBackground: true,
    displayHeaderFooter: true,
    headerTemplate: '<span></span>',
    footerTemplate: '<div style="font:8px Times, serif;width:100%;text-align:center"><span class="pageNumber"></span></div>',
  });
  return { pdf: 'docs/pulse-wave-blood-pressure.pdf' };
}
