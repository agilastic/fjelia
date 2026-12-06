// Checks the built technical note: every text in all five languages, every
// key on the page translated, every reference link with its target, and no
// amplitude-derived feature named as a model input. Run after build.js.
const fs = require('fs');
const path = require('path');
const assert = require('assert');

const DOCS = process.argv[2];
const content = require('./content.js');
const html = fs.readFileSync(path.join(DOCS, 'pulse-wave-blood-pressure.html'), 'utf8');
const window = {};
new Function('window', fs.readFileSync(path.join(DOCS, 'pulse-wave-blood-pressure-i18n.js'), 'utf8'))(window);
const copy = window.FjeliaExtraCopy;

for (const [key, texts] of Object.entries(content)) {
  assert(Array.isArray(texts) && texts.length === 5 && texts.every((t) => t.trim()), `${key}: five texts`);
}
const used = new Set([...html.matchAll(/data-i18n="(bpm_[^"]+)"/g)].map((m) => m[1]));
for (const lang of ['en', 'de', 'es', 'fr', 'it']) {
  for (const key of used) assert(copy[lang][key], `${lang} ${key}: translated`);
}
for (const [, n] of html.matchAll(/href="#ref(\d+)"/g)) {
  assert(html.includes(`id="ref${n}"`), `reference ${n}: target`);
}
assert(!/up_slope/.test(html + JSON.stringify(copy)), 'no amplitude-derived feature');
assert(fs.existsSync(path.join(DOCS, 'pulse-wave-blood-pressure.pdf')), 'PDF beside the page');
console.log('check: ok,', used.size, 'keys');
