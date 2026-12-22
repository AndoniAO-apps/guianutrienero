// Exporta el concepto Holst esmerilado a PNG con Chrome sin interfaz.
// Uso: node exportar.js <carpeta-concepto> <carpeta-temporal> [solo-previa]
const { execFileSync } = require('child_process');
const fs = require('fs');
const path = require('path');

const dir = process.argv[2];
const tmp = process.argv[3];
const soloPrevia = process.argv[4];
const chrome = 'C:/Program Files/Google/Chrome/Application/chrome.exe';
const url = 'file:///' + path.join(dir, 'concepto.html').replace(/\\/g, '/').replace(/ /g, '%20');

function shot(out, w, h, dpr, hash) {
  execFileSync(chrome, [
    '--headless=new', '--hide-scrollbars', '--allow-file-access-from-files',
    '--force-device-scale-factor=' + dpr, '--window-size=' + w + ',' + h,
    '--virtual-time-budget=6000', '--user-data-dir=' + path.join(tmp, 'chrome-prof'),
    '--screenshot=' + out, url + (hash || '')
  ], { stdio: 'ignore' });
  const kb = Math.round(fs.statSync(out).size / 1024);
  console.log(path.basename(out) + ' · ' + kb + ' KB');
}

const t0 = Date.now();
if (soloPrevia) {
  shot(path.join(tmp, 'prev-' + soloPrevia + '.png'), 390, 844, 1, '#solo-' + soloPrevia);
} else {
  shot(path.join(dir, 'holst-esmerilado.png'), 1500, 2450, 2);
  const pantallas = ['inicio', 'diario', 'plan'];
  for (const modo of ['claro', 'noche']) {
    pantallas.forEach((p, i) => shot(path.join(dir, 'capturas', p + '-' + modo + '.png'), 390, 844, 3, '#solo-' + modo + '-' + i));
  }
}
console.log('duración: ' + ((Date.now() - t0) / 1000).toFixed(1) + ' s');
