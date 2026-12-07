// Captura las páginas HTML del render: node tools/sim/shot.js <dir> (todas las .html de la carpeta)
const { chromium } = require('playwright');
const fs = require('fs');
const path = require('path');
(async () => {
  const dir = process.argv[2];
  const scale = Number(process.argv[3] || 1);
  const browser = await chromium.launch({ args: ['--allow-file-access-from-files'] }); // (máscaras CSS de las texturas teñidas)
  const page = await browser.newPage({ deviceScaleFactor: scale, viewport: { width: 1700, height: 1000 } });
  for (const f of fs.readdirSync(dir).filter(n => n.endsWith('.html')).sort()) {
    await page.goto('file://' + path.resolve(dir, f));
    const el = await page.$('#s');
    await el.screenshot({ path: path.join(dir, f.replace(/\.html$/, '.png')) });
  }
  await browser.close();
})();
