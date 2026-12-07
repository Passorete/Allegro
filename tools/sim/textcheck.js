// Textos que se cortan o se pisan en el render: node tools/sim/textcheck.js <dir> [escala]
// Mide con una letra algo más ancha que la del juego (Friz Quadrata ≈ DejaVu Sans × 1,1) para ir sobrados.
//   CORTADO  texto de una línea con ancho fijo que no cabe (el juego pone "...")
//   LÍNEAS   texto con ancho y alto fijos que necesita más líneas de las que caben
//   CRECE    texto con ancho fijo y sin alto que en el juego crece hacia abajo (mira si pisa algo)
//   PISA     dos textos que se montan uno encima de otro
const { chromium } = require('playwright');
const fs = require('fs');
const path = require('path');
(async () => {
  const dir = process.argv[2];
  const k = Number(process.argv[3] || 1.1);
  const browser = await chromium.launch({ args: ['--allow-file-access-from-files'] });
  const page = await browser.newPage({ viewport: { width: 1700, height: 1000 } });
  let total = 0;
  for (const f of fs.readdirSync(dir).filter(n => n.endsWith('.html')).sort()) {
    await page.goto('file://' + path.resolve(dir, f));
    const issues = await page.evaluate((k) => {
      const out = [];
      const vis = (el) => parseFloat(el.style.opacity || '1') > 0.05;
      const boxes = [];
      for (const el of document.querySelectorAll('.t[data-fw]')) {
        if (!vis(el)) continue;
        el.style.fontFamily = '"DejaVu Sans"';
        el.style.fontSize = (parseFloat(el.style.fontSize) * k).toFixed(2) + 'px';
        const span = el.firstElementChild;
        const txt = (span.textContent || '').trim();
        if (!txt) continue;
        const fw = el.dataset.fw === '1', fh = el.dataset.fh === '1', wrap = el.dataset.wrap === '1';
        const w = parseFloat(el.style.width), h = parseFloat(el.style.height);
        const sw = span.scrollWidth, sh = span.getBoundingClientRect().height;
        const short = txt.length > 70 ? txt.slice(0, 67) + '…' : txt;
        if (fw && !wrap && sw > w + 1.5) out.push(['CORTADO', `${short}  (${Math.round(sw)} > ${Math.round(w)} px)`]);
        else if (fw && wrap && fh && sh > h + 2) out.push(['LÍNEAS', `${short}  (${Math.round(sh)} > ${Math.round(h)} px de alto)`]);
        else if (fw && wrap && !fh && sh > h + 4) out.push(['CRECE', `${short}  (${Math.round(sh)} px de alto)`]);
        // caja real del texto
        const r = span.getBoundingClientRect(), b = el.getBoundingClientRect();
        let L, R;
        if (fw) { L = b.left; R = b.right; }
        else {
          const jc = el.style.justifyContent;
          if (jc === 'flex-end') { R = b.right; L = R - r.width; }
          else if (jc === 'center') { L = (b.left + b.right - r.width) / 2; R = L + r.width; }
          else { L = b.left; R = L + r.width; }
          if (fw === false) { L = Math.max(L, b.left - 1e9); }
        }
        const top = fw && wrap && !fh ? b.top : (b.top + b.bottom - Math.min(sh, fh ? h : sh)) / 2;
        const bottom = fw && wrap && !fh ? b.top + sh : top + Math.min(sh, fh ? h : sh);
        // recorte (marcos con desplazamiento): clip-path inset(arriba derecha abajo izquierda)
        const m = /inset\(([-\d.]+)px ([-\d.]+)px ([-\d.]+)px ([-\d.]+)px\)/.exec(el.style.clipPath || '');
        let cT = top, cB = bottom, cL = L, cR = R;
        if (m) {
          cT = Math.max(top, b.top + parseFloat(m[1])); cR = Math.min(R, b.right - parseFloat(m[2]));
          cB = Math.min(bottom, b.bottom - parseFloat(m[3])); cL = Math.max(L, b.left + parseFloat(m[4]));
        }
        if (cR - cL > 1 && cB - cT > 1) boxes.push({ L: cL, R: cR, T: cT, B: cB, txt: short, z: parseInt(el.style.zIndex || '0') });
      }
      for (let i = 0; i < boxes.length; i++) for (let j = i + 1; j < boxes.length; j++) {
        const a = boxes[i], c = boxes[j];
        const ox = Math.min(a.R, c.R) - Math.max(a.L, c.L), oy = Math.min(a.B, c.B) - Math.max(a.T, c.T);
        if (ox > 3 && oy > 3) out.push(['PISA', `«${a.txt}» con «${c.txt}»`]);
      }
      return out;
    }, k);
    if (issues.length) {
      console.log(`\n${f}`);
      for (const [kind, msg] of issues) console.log(`  ${kind.padEnd(8)} ${msg}`);
      total += issues.length;
    }
  }
  console.log(`\n${total} avisos`);
  await browser.close();
})();
