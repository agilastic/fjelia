// Builds docs/pulse-wave-blood-pressure.html and its translations: formulas
// as MathML (no script on the page), diagrams as static SVG. The text is in
// content.js, the page around it in shell.html. Run: npm install && npm run build
// (the home page's link text, equip_bp_method, is copied into docs/i18n.js by hand).
const fs = require('fs');
const path = require('path');
const temml = require('temml');
const content = require('./content.js');

const DOCS = process.argv[2];
const LANGS = ['en', 'de', 'es', 'fr', 'it'];
const R = String.raw;

const math = (tex, display) => temml.renderToString(tex, { displayMode: display, throwOnError: true });
const inline = (s) => s.replace(/\\\((.+?)\\\)/g, (_, tex) => math(tex, false));
const t = (key, lang = 'en') => inline(content[key][LANGS.indexOf(lang)]);
const esc = (s) => s.replace(/&/g, '&amp;').replace(/</g, '&lt;');
const plain = (s) => s.replace(/<[^>]+>/g, '');

// The home page's link lives in the site's own translations.
const PAGE_KEYS = Object.keys(content).filter((k) => k.startsWith('bpm_'));

// The paper's narrow columns take a long formula as one line per part.
let splitFormulas = false;
const display = (tex, parts) => splitFormulas
  ? (parts ?? tex.split(/\\qquad/).map((part) => part.trim().replace(/,$/, ''))).map((part) => `<div class="eq">${math(part, true)}</div>`).join('')
  : `<div class="eq">${math(tex, true)}</div>`;
const p = (key) => `<p data-i18n="${key}">${t(key)}</p>`;
// Sections and their subsections, for the headings' ids and the contents.
const SECTIONS = [
  ['bpm_h1', []],
  ['bpm_h2', []],
  ['bpm_h3', ['bpm_h31', 'bpm_h32', 'bpm_h33', 'bpm_h34', 'bpm_h35', 'bpm_h36']],
  ['bpm_h4', ['bpm_h41', 'bpm_h42', 'bpm_h43', 'bpm_h44']],
  ['bpm_h5', ['bpm_h51', 'bpm_h52']],
  ['bpm_h6', []],
  ['bpm_h7', []],
  ['bpm_h8', []],
  ['bpm_refs', []],
];
const id = (key) => key.replace('bpm_', '');
const h2 = (key) => `<h2 id="${id(key)}" data-i18n="${key}">${t(key)}</h2>`;
const h3 = (key) => `<h3 id="${id(key)}" data-i18n="${key}">${t(key)}</h3>`;
const tocLink = (key) => `<a href="#${id(key)}" data-i18n="${key}">${t(key)}</a>`;
const toc = `<nav class="toc" aria-labelledby="toc-title">
<h2 id="toc-title" data-i18n="bpm_toc">${t('bpm_toc')}</h2>
<ol>
${SECTIONS.map(([key, subs]) => `<li>${tocLink(key)}${subs.length ? `<ol>${subs.map((k) => `<li>${tocLink(k)}</li>`).join('')}</ol>` : ''}</li>`).join('\n')}
</ol>
</nav>`;
const cap = (key) => `<figcaption data-i18n="${key}">${t(key)}</figcaption>`;
const label = (key, x, y, attrs = '') =>
  `<text x="${x}" y="${y}" data-i18n="${key}" ${attrs}>${esc(plain(t(key)))}</text>`;
const txt = (x, y, s, attrs = '') => `<text x="${x}" y="${y}" ${attrs}>${esc(s)}</text>`;
const poly = (pts, cls) => `<polyline class="${cls}" points="${pts.map(([x, y]) => `${x.toFixed(1)},${y.toFixed(1)}`).join(' ')}"/>`;

// The synthetic beat of the tests: fast rise, exponential fall, a notch.
const beatAt = (d) => d < 0
  ? Math.exp(-((d / .06) ** 2))
  : Math.exp(-d / .3) + .1 * Math.exp(-(((d - .3) / .05) ** 2));

function pipeline() {
  const box = (x, y, w, key, sub, cls) => `<rect class="${cls}" x="${x}" y="${y}" width="${w}" height="56" rx="10"/>`
    + label(key, x + w / 2, y + 24, 'class="b" text-anchor="middle"')
    + (sub.startsWith('bpm_') ? label(sub, x + w / 2, y + 42, 'class="s" text-anchor="middle"') : txt(x + w / 2, y + 42, sub, 'class="s" text-anchor="middle"'));
  const arrow = (pts) => `<polyline class="arrow" points="${pts.map((q) => q.join(',')).join(' ')}" marker-end="url(#arr)"/>`;
  const line = (pts) => `<polyline class="arrow" points="${pts.map((q) => q.join(',')).join(' ')}"/>`;
  // Row 1: every recording. Row 2: the two inputs (dashed) and the fit.
  return `<svg viewBox="0 0 760 330" role="img" aria-labelledby="f1">
<defs><marker id="arr" viewBox="0 0 10 10" refX="9" refY="5" markerWidth="7" markerHeight="7" orient="auto-start-reverse"><path d="M0,0 L10,5 L0,10 z" class="head"/></marker></defs>
${box(10, 20, 160, 'bpm_g_rec', '30 s · 100 Hz', 'k-signal')}
${box(200, 20, 160, 'bpm_g_on', 'bpm_g_on2', 'k-signal')}
${box(390, 20, 160, 'bpm_g_tpl', 'bpm_g_tpl2', 'k-signal')}
${box(580, 20, 170, 'bpm_g_ft', 'bpm_g_ft2', 'k-signal')}
${arrow([[170, 48], [198, 48]])}${arrow([[360, 48], [388, 48]])}${arrow([[550, 48], [578, 48]])}
${line([[665, 76], [665, 112], [280, 112]])}${arrow([[280, 112], [280, 148]])}${arrow([[470, 112], [470, 148]])}
${box(10, 150, 160, 'bpm_g_ref', 'bpm_g_ref2', 'k-ref k-input')}
${box(200, 150, 160, 'bpm_g_w', 'bpm_g_w2', 'k-ref')}
${box(390, 150, 160, 'bpm_g_a', 'bpm_g_a2', 'k-cuff')}
${box(580, 150, 170, 'bpm_g_cuff', 'bpm_g_cuff2', 'k-cuff k-input')}
${arrow([[170, 178], [198, 178]])}${arrow([[360, 178], [388, 178]])}${arrow([[580, 178], [552, 178]])}
${arrow([[470, 206], [470, 248]])}
<rect class="k-est" x="390" y="250" width="160" height="56" rx="10"/>
${label('bpm_g_est', 470, 274, 'class="b est" text-anchor="middle"')}
${txt(470, 292, 'BP = a + g(x)', 'class="s est" text-anchor="middle"')}
</svg>`;
}

// One synthetic recording through every step (Figure 2): beats at known
// onsets with varying intervals, the same detrending, the intervals and
// their RMSSD, one beat's harmonics, the version-3 columns and the estimate.
function flow() {
  const fs_ = 100, dur = 6.4;
  const gaps = [0.95, 0.99, 0.92, 1.0, 0.94, 0.98, 0.93];
  const onsets = [0.25];
  for (const g of gaps) onsets.push(onsets[onsets.length - 1] + g);
  const N = Math.round(dur * fs_);
  const beat = (t) => { let v = 0; for (const o of onsets) { const d = t - o; if (d > -.3 && d < 1.6) v += beatAt(d - .15); } return v; };
  const x = Array.from({ length: N }, (_, i) => { const t = i / fs_; return -(10000 * beat(t) + 2500 * Math.sin(2 * Math.PI * t / 7) + 700 * Math.sin(2 * Math.PI * t / 2.9)); });
  const y = x.map((v) => -v);
  const ma = (a, w) => a.map((_, i) => { let s = 0; for (let j = 0; j < w; j++) s += a[Math.min(a.length - 1, Math.max(0, i - (w >> 1) + j))]; return s / w; });
  const slow = ma(y, 150);
  const z = ma(y.map((v, i) => v - slow[i]), 5);
  const X = (i) => 60 + i * (680 / N);
  const panel = (top, h, key) => label(key, 20, top + 16, 'class="b" text-anchor="start"')
    + `<line class="axis" x1="60" y1="${top + h}" x2="740" y2="${top + h}"/>`;
  const curve = (a, top, h, cls) => {
    const lo = Math.min(...a), hi = Math.max(...a);
    return { svg: poly(a.map((v, i) => [X(i), top + h - 6 - (v - lo) / (hi - lo) * (h - 34)]), cls), Y: (v) => top + h - 6 - (v - lo) / (hi - lo) * (h - 34) };
  };
  let out = `<svg viewBox="0 0 760 1060" role="img" aria-labelledby="f-flow">`;
  // (a) raw, (b) detrended with onsets.
  out += panel(0, 120, 'bpm_x_a') + curve(x, 0, 120, 'l-signal').svg;
  const zc = curve(z, 140, 130, 'l-signal');
  out += panel(140, 130, 'bpm_x_b') + zc.svg;
  for (const o of onsets) { const i = Math.round(o * fs_); if (i < N) out += `<circle class="d-offline" cx="${X(i).toFixed(1)}" cy="${zc.Y(z[i]).toFixed(1)}" r="3.6"/>`; }
  for (let s = 0; s <= 6; s += 2) out += txt(X(s * fs_), 288, `${s} s`, 'class="s" text-anchor="middle"');
  // (c) intervals and successive differences.
  const iv = gaps.map((g) => g * 1000);
  const diffs = iv.slice(1).map((v, i) => v - iv[i]);
  const rmssd = Math.sqrt(diffs.reduce((a, d) => a + d * d, 0) / diffs.length);
  out += panel(300, 150, 'bpm_x_c');
  const IY = (v) => 440 - (v - 880) / 160 * 110;
  const IX = (k) => 110 + k * 95;
  out += poly(iv.map((v, k) => [IX(k), IY(v)]), 'l-ref');
  iv.forEach((v, k) => { out += `<circle class="d-ref" cx="${IX(k)}" cy="${IY(v).toFixed(1)}" r="4"/>` + txt(IX(k), IY(v) - 10, String(Math.round(v)), 'class="s" text-anchor="middle"'); });
  diffs.forEach((d, k) => { out += txt((IX(k) + IX(k + 1)) / 2, 462, (d > 0 ? '+' : '') + Math.round(d), 'class="s c-offline" text-anchor="middle"'); });
  out += txt(740, 318, `RMSSD = ${rmssd.toFixed(0)} ms · ln = ${Math.log(rmssd).toFixed(2)}`, 'class="c-offline" text-anchor="end"');
  // (d) one beat and its first three harmonics.
  const a0 = Math.round(onsets[2] * fs_), e0 = Math.round(onsets[3] * fs_), len = e0 - a0;
  const s3 = ma(y, 3);
  const b = Array.from({ length: len }, (_, m) => s3[a0 + m] - (s3[a0] + (s3[e0] - s3[a0]) * m / len));
  const dft = (k) => { let re = 0, im = 0; for (let m = 0; m < len; m++) { re += b[m] * Math.cos(2 * Math.PI * k * m / len); im -= b[m] * Math.sin(2 * Math.PI * k * m / len); } return [Math.hypot(re, im), Math.atan2(im, re)]; };
  const H = [1, 2, 3].map(dft);
  const wrap = (v) => Math.atan2(Math.sin(v), Math.cos(v));
  const d2 = wrap(H[1][1] - 2 * H[0][1]), d3 = wrap(H[2][1] - 3 * H[0][1]);
  out += panel(480, 190, 'bpm_x_d');
  const bmax = Math.max(...b.map(Math.abs));
  const BX = (m) => 80 + m * (420 / len), BY = (v) => 590 - v / bmax * 80;
  out += poly(b.map((v, m) => [BX(m), BY(v)]), 'l-signal thick');
  const comp = (k) => Array.from({ length: len }, (_, m) => 2 / len * H[k - 1][0] * Math.cos(2 * Math.PI * k * m / len + H[k - 1][1]));
  [['l-ref', 1], ['l-offline', 2], ['l-cuff', 3]].forEach(([cls, k]) => { out += poly(comp(k).map((v, m) => [BX(m), BY(v)]), `${cls} dash`); });
  out += txt(530, 540, 'k = 1', 'class="s c-ref"') + txt(530, 560, 'k = 2', 'class="s c-offline"') + txt(530, 580, 'k = 3', 'class="s c-cuff"');
  out += txt(530, 612, `δ₂ = φ₂ − 2φ₁ = ${(d2 * 180 / Math.PI).toFixed(0)}°`, 'class="c-offline"');
  out += txt(530, 634, `δ₃ = φ₃ − 3φ₁ = ${(d3 * 180 / Math.PI).toFixed(0)}°`, 'class="c-cuff"');
  out += label('bpm_x_kept', 530, 656, 'class="s"');
  // (e) the columns.
  const hour = 14.5, ang = 2 * Math.PI * hour / 24;
  const hr = 60000 / (iv.reduce((a, v) => a + v) / iv.length);
  const cols = [['night', 0], ['day_sin', Math.sin(ang)], ['day_cos', Math.cos(ang)], ['hr', hr], ['ln_prv', Math.log(rmssd)], ['h2_cos', Math.cos(d2)], ['h2_sin', Math.sin(d2)], ['h3_cos', Math.cos(d3)], ['h3_sin', Math.sin(d3)]];
  out += panel(690, 120, 'bpm_x_e');
  cols.forEach(([n, v], k) => {
    const cx = 60 + (k % 5) * 136, cy = 728 + Math.floor(k / 5) * 44;
    out += `<rect class="k-signal" x="${cx}" y="${cy}" width="126" height="36" rx="8"/>`;
    out += txt(cx + 63, cy + 15, n, 'class="s" text-anchor="middle"') + txt(cx + 63, cy + 30, v.toFixed(2), 'class="b" text-anchor="middle"');
  });
  // (f) the estimate: anchor plus each column's weighted, standardised part.
  const mu = [.3, 0, 0, 62, 3.3, 0, 0, 0, 0], sd = [.46, .7, .7, 6, .4, .7, .7, .7, .7];
  const w = [-5.6, -0.2, -1.8, 2.0, 1.5, 2.7, 1.7, 2.4, -0.1];
  const parts = cols.map(([, v], k) => w[k] * (v - mu[k]) / sd[k]);
  const anchor = 131;
  const est = anchor + parts.reduce((a, v) => a + v, 0);
  out += panel(830, 220, 'bpm_x_f');
  const PX = (v) => 400 + v * 22;
  out += `<line class="axis" x1="400" y1="852" x2="400" y2="1020"/>`;
  parts.forEach((v, k) => {
    const yy = 858 + k * 17;
    out += `<rect class="${v >= 0 ? 'd-offline' : 'd-cuff'}" x="${Math.min(PX(0), PX(v)).toFixed(1)}" y="${yy}" width="${Math.abs(PX(v) - PX(0)).toFixed(1)}" height="11"/>`;
    out += txt(300, yy + 10, cols[k][0], 'class="s" text-anchor="end"') + txt(v >= 0 ? PX(v) + 6 : PX(0) + 6, yy + 10, (v > 0 ? '+' : '') + v.toFixed(1), 'class="s"');
  });
  out += label('bpm_x_anchor', 60, 1022, 'class="s"') + txt(60, 1040, `a = ${anchor}`, 'class="b"');
  out += txt(740, 1040, `BP = a + Σ βⱼ zⱼ = ${anchor} ${est - anchor >= 0 ? '+' : '−'} ${Math.abs(est - anchor).toFixed(1)} = ${est.toFixed(1)}`, 'class="b est" text-anchor="end"');
  return out + '</svg>';
}

function rawSignal() {
  const fs_ = 100, N = 1000, period = 60 / 64;
  const y = Array.from({ length: N }, (_, i) => {
    const s = i / fs_;
    return 10000 * beatAt((s % period) - .15) + 1500 * Math.sin(2 * Math.PI * s / 9) + 600 * Math.sin(2 * Math.PI * s / 3.7);
  });
  const ma = (x, w) => x.map((_, i) => {
    let s = 0;
    for (let j = 0; j < w; j++) s += x[Math.min(x.length - 1, Math.max(0, i - (w >> 1) + j))];
    return s / w;
  });
  const slow = ma(y, 150);
  const z = ma(y.map((v, i) => v - slow[i]), 5);
  const mean = z.reduce((a, b) => a + b) / N;
  const zz = z.map((v) => v - mean);
  const ac = (k) => { let s = 0; for (let i = 0; i + k < N; i++) s += zz[i] * zz[i + k]; return s; };
  let L = 33, best = -Infinity;
  for (let k = 33; k < 171; k++) { const c = ac(k); if (c > best) { best = c; L = k; } }
  const argmin = (a, b) => { let m = a; for (let i = a + 1; i < b; i++) if (z[i] < z[m]) m = i; return m; };
  const feet = [argmin(0, L)];
  for (;;) {
    const i = feet[feet.length - 1], a = i + Math.floor(.7 * L), b = Math.min(N, i + Math.floor(1.3 * L));
    if (a >= b || b - a < 5) break;
    feet.push(argmin(a, b));
  }
  const lo = Math.min(...y), hi = Math.max(...y);
  const X = (i) => 50 + i * (700 / N), Y = (v) => 190 - (v - lo) / (hi - lo) * 150;
  let out = `<svg viewBox="0 0 760 230" role="img" aria-labelledby="f2"><line class="axis" x1="50" y1="195" x2="750" y2="195"/>`;
  for (let s = 0; s <= 10; s += 2) out += txt(X(s * fs_), 214, `${s} s`, 'class="s" text-anchor="middle"');
  out += poly(y.map((v, i) => [X(i), Y(v)]), 'l-signal');
  out += poly(slow.map((v, i) => [X(i), Y(v)]), 'l-dash');
  for (const f of feet) out += `<circle class="d-offline" cx="${X(f).toFixed(1)}" cy="${Y(y[f]).toFixed(1)}" r="3.6"/>`;
  // Legend: the signal, its moving average, the onsets, and the period found.
  out += `<line class="l-signal" x1="50" y1="14" x2="72" y2="14"/>` + txt(78, 18, 'y = −x', 'class="s"');
  out += `<line class="l-dash" x1="150" y1="14" x2="172" y2="14"/>` + txt(178, 18, 'M₁₅₀(y)', 'class="s"');
  out += `<circle class="d-offline" cx="262" cy="14" r="3.6"/>` + txt(272, 18, 'f₀, f₁, …', 'class="s"');
  out += txt(750, 18, `L = ${L} (${Math.round(6000 / L)} min⁻¹)`, 'class="s" text-anchor="end"');
  return out + '</svg>';
}

function template() {
  const P = 100, T = .9375;
  const raw = Array.from({ length: P }, (_, p) => beatAt(p / (P - 1) * T - .15));
  const b = raw.map((v, p) => v - (raw[0] + (raw[P - 1] - raw[0]) * p / (P - 1)));
  const top = Math.max(...b);
  const tau = b.map((v) => v / top);
  let p1 = tau.findIndex((v, p) => p > 0 && p < P - 1 && v >= tau[p - 1] && v > tau[p + 1] && v > .6);
  if (p1 < 0) p1 = tau.indexOf(Math.max(...tau));
  const span = (lvl) => { const idx = tau.map((v, p) => v >= lvl ? p : -1).filter((p) => p >= 0); return [idx[0], idx[idx.length - 1]]; };
  const X = (p) => 70 + p * (640 / (P - 1)), Y = (v) => 290 - v * 220;
  let out = `<svg viewBox="0 0 760 350" role="img" aria-labelledby="f3"><line class="axis" x1="70" y1="290" x2="710" y2="290"/><line class="axis" x1="70" y1="290" x2="70" y2="62"/>`;
  for (const v of [0, .5, .75, 1]) {
    out += txt(62, Y(v) + 4, String(v), 'class="s" text-anchor="end"');
    if (v > 0) out += `<line class="grid" x1="70" y1="${Y(v)}" x2="710" y2="${Y(v)}"/>`;
  }
  for (const s of [0, .2, .4, .6, .8]) out += txt(X(s / T * P), 308, `${s.toFixed(1)} s`, 'class="s" text-anchor="middle"');
  out += label('bpm_g_onset', X(0), 328, 'class="s" text-anchor="start"');
  out += label('bpm_g_next', X(P - 1), 328, 'class="s" text-anchor="end"');
  // The beat itself, over the tangent.
  out += poly(tau.map((v, p) => [X(p), Y(v)]), 'l-signal thick');
  // Time to first peak: a dimension line above the plot.
  const dy = Y(1) - 22;
  out += `<line class="l-offline" x1="${X(0)}" y1="${dy}" x2="${X(p1).toFixed(1)}" y2="${dy}"/>`;
  out += `<line class="l-offline" x1="${X(0)}" y1="${dy - 5}" x2="${X(0)}" y2="${dy + 5}"/><line class="l-offline" x1="${X(p1).toFixed(1)}" y1="${dy - 5}" x2="${X(p1).toFixed(1)}" y2="${dy + 5}"/>`;
  out += `<line class="l-offline dash" x1="${X(p1).toFixed(1)}" y1="${dy + 5}" x2="${X(p1).toFixed(1)}" y2="${Y(tau[p1]).toFixed(1)}"/>`;
  out += txt(X(p1) + 10, dy + 4, `p1_t = ${(p1 / P * T).toFixed(2)} s`, 'class="c-offline"');
  // Widths: the span at each level, its value at the right, away from the curve.
  for (const [lvl, name] of [[.75, 'w75_s'], [.5, 'w50_s']]) {
    const [a, z] = span(lvl);
    out += `<line class="l-cuff" x1="${X(a).toFixed(1)}" y1="${Y(lvl)}" x2="${X(z).toFixed(1)}" y2="${Y(lvl)}"/>`;
    out += `<line class="l-cuff" x1="${X(a).toFixed(1)}" y1="${Y(lvl) - 5}" x2="${X(a).toFixed(1)}" y2="${Y(lvl) + 5}"/><line class="l-cuff" x1="${X(z).toFixed(1)}" y1="${Y(lvl) - 5}" x2="${X(z).toFixed(1)}" y2="${Y(lvl) + 5}"/>`;
    out += txt(708, Y(lvl) - 6, `${name} = ${((z - a) / P * T).toFixed(2)} s`, 'class="c-cuff" text-anchor="end"');
  }
  return out + '</svg>';
}

function calibration() {
  let seed = 11;
  const rnd = () => { seed = (seed * 16807) % 2147483647; return seed / 2147483647 - .5; };
  // Synthetic reference pairs, kept off the ends where the labels are.
  const ref = Array.from({ length: 26 }, () => { const g = rnd() * 18; return [g, 128 + g + rnd() * 6]; });
  const cuff = [[-3, 131], [1, 136], [4, 139], [-1, 134]];
  const n = ref.length, mx = ref.reduce((s, q) => s + q[0], 0) / n, my = ref.reduce((s, q) => s + q[1], 0) / n;
  // Ridge on the standardised term with the paper's penalty: the slope
  // shrinks by n / (n + λ).
  const sxx = ref.reduce((s, q) => s + (q[0] - mx) ** 2, 0);
  const beta = ref.reduce((s, q) => s + (q[0] - mx) * (q[1] - my), 0) / (sxx * (n + 2) / n);
  const b0 = my - beta * mx;
  const a = cuff.reduce((s, q) => s + q[1] - beta * q[0], 0) / cuff.length;
  const X = (g) => 90 + (g + 13) * (560 / 26), Y = (v) => 320 - (v - 110) * (280 / 40);
  let out = `<svg viewBox="0 0 760 370" role="img" aria-labelledby="f4"><line class="axis" x1="90" y1="320" x2="650" y2="320"/><line class="axis" x1="90" y1="320" x2="90" y2="30"/>`;
  for (let v = 110; v <= 150; v += 10) {
    out += txt(82, Y(v) + 4, String(v), 'class="s" text-anchor="end"');
    if (v > 110) out += `<line class="grid" x1="90" y1="${Y(v)}" x2="650" y2="${Y(v)}"/>`;
  }
  for (let g = -10; g <= 10; g += 5) out += txt(X(g), 340, (g > 0 ? '+' : '') + g, 'class="s" text-anchor="middle"');
  out += label('bpm_g_shape', 370, 362, 'class="s" text-anchor="middle"');
  out += label('bpm_g_sbp', 90, 20, 'class="s" text-anchor="middle"');
  out += poly([[X(-13), Y(b0 - 13 * beta)], [X(13), Y(b0 + 13 * beta)]], 'l-ref');
  out += poly([[X(-13), Y(a - 13 * beta)], [X(13), Y(a + 13 * beta)]], 'l-offline thick');
  for (const [g, v] of ref) out += `<circle class="d-ref" cx="${X(g).toFixed(1)}" cy="${Y(v).toFixed(1)}" r="4"/>`;
  for (const [g, v] of cuff) out += `<rect class="d-cuff" x="${(X(g) - 5).toFixed(1)}" y="${(Y(v) - 5).toFixed(1)}" width="10" height="10"/>`;
  // Line names at the left ends, the shift between them as a dimension at the right.
  // (the lines rise across a label: above the violet one at its right end,
  // below the grey one at its left end)
  out += txt(X(-12.5), Y(a + beta * -9) - 10, 'a + g(x)', 'class="c-offline b"');
  out += txt(X(-12.5), Y(b0 + beta * -12.5) + 22, 'β₀ + g(x)', 'class="c-ref"');
  const gx = 11.5, lo = Y(b0 + beta * gx), hi = Y(a + beta * gx);
  out += `<line class="l-offline" x1="${X(gx).toFixed(1)}" y1="${(lo - 3).toFixed(1)}" x2="${X(gx).toFixed(1)}" y2="${(hi + 3).toFixed(1)}" marker-start="url(#tip)" marker-end="url(#tip)"/>`;
  out += txt(X(gx) + 10, (lo + hi) / 2 + 4, `a − β₀ = ${(a - b0).toFixed(1)}`, 'class="c-offline"');
  out = out.replace('<line class="axis"', '<defs><marker id="tip" viewBox="0 0 10 10" refX="9" refY="5" markerWidth="6" markerHeight="6" orient="auto-start-reverse"><path d="M0,0 L10,5 L0,10 z" class="tip"/></marker></defs><line class="axis"');
  return out + '</svg>';
}

const feature = (nameKey, sym, def) =>
  `<tr><td data-i18n="${nameKey}">${t(nameKey)}</td><td><code>${sym}</code></td><td${def.startsWith('bpm_') ? ` data-i18n="${def}">${t(def)}` : `>${inline(def)}`}</td></tr>`;

const makeBody = () => `
<header class="paper-head">
<p class="paper-meta" data-i18n="bpm_meta">${t('bpm_meta')}</p>
<h1 data-i18n="bpm_title">${t('bpm_title')}</h1>
<p class="paper-author">Alexander Ebeling-Hoppe · <span data-i18n="bpm_indep">${t('bpm_indep')}</span></p>
<p class="paper-pdf"><a href="pulse-wave-blood-pressure.pdf" download data-i18n="bpm_pdf">${t('bpm_pdf')}</a> · CC BY 4.0</p>
</header>
${toc}
<section class="abstract">
<h2 data-i18n="bpm_abstract_h">${t('bpm_abstract_h')}</h2>
${p('bpm_abstract')}
</section>
<div class="notice"><p data-i18n="bpm_note">${t('bpm_note')}</p></div>

${h2('bpm_h1')}
${p('bpm_intro1')}
${p('bpm_intro2')}
<figure class="plot">${pipeline()}${cap('bpm_fig1').replace('<figcaption', '<figcaption id="f1"')}</figure>
<figure class="plot">${flow()}${cap('bpm_fig_flow').replace('<figcaption', '<figcaption id="f-flow"')}</figure>

${h2('bpm_h2')}
${p('bpm_data1')}
${p('bpm_data2')}
${p('bpm_data3')}

${h2('bpm_h3')}
${h3('bpm_h31')}
${p('bpm_sp1')}
${display(R`M_w(y)[n] = \frac{1}{w}\sum_{j=0}^{w-1} y\!\left[\min\!\bigl(N-1,\ \max(0,\ n - \lfloor w/2\rfloor + j)\bigr)\right], \qquad z = M_5\bigl(y - M_{150}(y)\bigr)`)}
${h3('bpm_h32')}
${p('bpm_sp2')}
${display(R`\rho(k) = \frac{\sum_n (z_n - \bar z)(z_{n+k} - \bar z)}{\sum_n (z_n - \bar z)^2}, \qquad L = \operatorname*{arg\,max}_{\lfloor 60 f_s/180\rfloor \le k < \lfloor 60 f_s/35\rfloor} \rho(k)`)}
${display(R`f_0 = \operatorname*{arg\,min}_{0 \le n < L} z_n, \qquad f_{j+1} = \operatorname*{arg\,min}_{f_j + \lfloor 0.7L\rfloor \,\le\, n \,<\, \min(N,\ f_j + \lfloor 1.3L\rfloor)} z_n`)}
<figure class="plot">${rawSignal()}${cap('bpm_fig2').replace('<figcaption', '<figcaption id="f2"')}</figure>
${h3('bpm_h33')}
${p('bpm_sp3')}
${display(R`b_j[m] = s[f_j + m] - \Bigl(s[f_j] + \bigl(s[f_{j+1}] - s[f_j]\bigr)\tfrac{m}{\ell_j}\Bigr), \qquad \ell_j = f_{j+1} - f_j`)}
${display(R`\hat b_j[p] = \frac{b_j\!\left(p\,\ell_j/(P-1)\right)}{\max_q b_j\!\left(q\,\ell_j/(P-1)\right)}, \qquad \tau[p] = \operatorname*{median}_{j \in \mathcal C} \hat b_j[p], \qquad T = \frac{1}{f_s}\operatorname*{median}_{j \in \mathcal C} \ell_j`)}
${h3('bpm_h34')}
${p('bpm_sp4')}
<div class="table-wrap"><table>
<thead><tr><th data-i18n="bpm_th_feature">${t('bpm_th_feature')}</th><th data-i18n="bpm_th_symbol">${t('bpm_th_symbol')}</th><th data-i18n="bpm_th_def">${t('bpm_th_def')}</th></tr></thead>
<tbody>
${feature('bpm_f_hr', 'hr', R`\(60/T\) min⁻¹`)}
${feature('bpm_f_p1', 'p1_t', 'bpm_d_p1')}
${feature('bpm_f_w50', 'w50_s', 'bpm_d_w50')}
${feature('bpm_f_w75', 'w75_s', 'bpm_d_w75')}
</tbody></table></div>
<p class="table-cap" data-i18n="bpm_t1">${t('bpm_t1')}</p>
<figure class="plot">${template()}${cap('bpm_fig3').replace('<figcaption', '<figcaption id="f3"')}</figure>
${h3('bpm_h35')}
${p('bpm_sp5')}
${display(R`\Delta_i = 1000\,(t_{i+1} - t_i), \qquad \mathrm{RMSSD} = \sqrt{\frac{1}{|V|}\sum_{i \in V} (\Delta_{i+1} - \Delta_i)^2}, \qquad x_{\mathrm{ln\_prv}} = \ln \max(5,\ \mathrm{RMSSD})`)}
${h3('bpm_h36')}
${p('bpm_sp6')}
${display(R`B_{jk} = \sum_{m=0}^{\ell_j - 1} b_j[m]\, e^{-2\pi i k m/\ell_j}, \qquad \delta_{jk} = \arg B_{jk} - k \arg B_{j1}, \qquad \bar\delta_k = \arg \sum_{j} e^{i\delta_{jk}}`)}
${p('bpm_sp6b')}

${h2('bpm_h4')}
${h3('bpm_h41')}
${p('bpm_m1')}
${display(R`z_j = \frac{x_j - \mu_j}{\sigma_j}, \qquad \widehat{\text{BP}} = \beta_0 + \sum_{j} \beta_j z_j`)}
${display(R`K_{\mathrm{sys}} = \{\mathrm{p1\_t},\ \mathrm{w50\_s},\ \mathrm{hr}\}, \qquad K_{\mathrm{dia}} = \{\mathrm{w75\_s},\ \mathrm{hr}\}`)}
${p('bpm_m2')}
${display(R`\hat\beta = \operatorname*{arg\,min}_\beta \sum_i \Bigl(y_i - \beta_0 - \sum_j \beta_j z_{ij}\Bigr)^2 + \lambda \sum_j \beta_j^2 = \bigl(A^{\top}A + \lambda D\bigr)^{-1} A^{\top} y`, [
  R`\hat\beta = \operatorname*{arg\,min}_\beta \sum_i \Bigl(y_i - \beta_0 - \sum_j \beta_j z_{ij}\Bigr)^2 + \lambda \sum_j \beta_j^2`,
  R`\hat\beta = \bigl(A^{\top}A + \lambda D\bigr)^{-1} A^{\top} y`,
])}
${h3('bpm_h42')}
${p('bpm_m3')}
${display(R`g(x) = \sum_j \hat\beta_j z_j, \qquad a = \frac{1}{|R|}\sum_{r} \frac{1}{|R_r|}\sum_{j \in R_r}\bigl(c_j - g(x_j)\bigr), \qquad \widehat{\text{BP}}(x) = a + g(x)`)}
${p('bpm_m4')}
<figure class="plot">${calibration()}${cap('bpm_fig4').replace('<figcaption', '<figcaption id="f4"')}</figure>
${h3('bpm_h43')}
${p('bpm_m5')}
${display(R`c_{\mathrm{v1}} = (\nu) \cup K, \qquad c_{\mathrm{v2}} = \Bigl(\nu,\ \sin\tfrac{2\pi h}{24},\ \cos\tfrac{2\pi h}{24}\Bigr) \cup K`)}
${h3('bpm_h44')}
${p('bpm_m6')}
${display(R`c_{\mathrm{v3}} = \Bigl(\nu,\ \sin\tfrac{2\pi h}{24},\ \cos\tfrac{2\pi h}{24},\ \mathrm{hr},\ \ln \mathrm{RMSSD},\ \cos\bar\delta_2,\ \sin\bar\delta_2,\ \cos\bar\delta_3,\ \sin\bar\delta_3\Bigr)`, [
  R`c_{\mathrm{v3}} = \Bigl(\nu,\ \sin\tfrac{2\pi h}{24},\ \cos\tfrac{2\pi h}{24},\ \mathrm{hr},\ \ln \mathrm{RMSSD},`,
  R`\cos\bar\delta_2,\ \sin\bar\delta_2,\ \cos\bar\delta_3,\ \sin\bar\delta_3\Bigr)`,
])}
${p('bpm_m6b')}

${h2('bpm_h5')}
${h3('bpm_h51')}
${p('bpm_e1')}
${display(R`\mathrm{bias} = \frac1n\sum_i e_i, \qquad \mathrm{SD} = \sqrt{\frac1n\sum_i (e_i - \mathrm{bias})^2}, \qquad \mathrm{MAE} = \frac1n\sum_i |e_i|`)}
${h3('bpm_h52')}
${p('bpm_e2')}
<div class="table-wrap"><table class="num">
<thead>
<tr><th rowspan="2" data-i18n="bpm_th_cmp">${t('bpm_th_cmp')}</th><th rowspan="2">n</th><th colspan="2" data-i18n="bpm_th_sbp">${t('bpm_th_sbp')}</th><th colspan="2" data-i18n="bpm_th_dbp">${t('bpm_th_dbp')}</th></tr>
<tr><th data-i18n="bpm_th_bias">${t('bpm_th_bias')}</th><th>MAE</th><th data-i18n="bpm_th_bias">${t('bpm_th_bias')}</th><th>MAE</th></tr>
</thead>
<tbody>
<tr><td><span data-i18n="bpm_rv">${t('bpm_rv')}</span> 1</td><td>20</td><td>+1.9 ± 7.3</td><td>6.6</td><td>+2.6 ± 6.5</td><td>5.2</td></tr>
<tr><td><span data-i18n="bpm_rv">${t('bpm_rv')}</span> 2</td><td>20</td><td>+1.4 ± 7.0</td><td>6.0</td><td>+1.7 ± 6.5</td><td><b>4.9</b></td></tr>
<tr><td><span data-i18n="bpm_rv">${t('bpm_rv')}</span> 3</td><td>20</td><td>+0.6 ± 5.8</td><td><b>4.4</b></td><td>+1.8 ± 6.3</td><td>5.1</td></tr>
<tr><td data-i18n="bpm_r3">${t('bpm_r3')}</td><td>20</td><td>+0.6 ± 7.1</td><td>6.1</td><td>+2.9 ± 5.3</td><td>5.0</td></tr>
</tbody></table></div>
<p class="table-cap" data-i18n="bpm_t2">${t('bpm_t2')}</p>
<div class="table-wrap narrow"><table class="num">
<thead>
<tr><th data-i18n="bpm_th_coef">${t('bpm_th_coef')}</th><th data-i18n="bpm_th_sbp">${t('bpm_th_sbp')}</th><th data-i18n="bpm_th_dbp">${t('bpm_th_dbp')}</th></tr>
</thead>
<tbody>
<tr><td><span data-i18n="bpm_night">${t('bpm_night')}</span></td><td>−5.6</td><td>−4.0</td></tr>
<tr><td><code>day_sin</code></td><td>−0.2</td><td>−0.5</td></tr>
<tr><td><code>day_cos</code></td><td>−1.8</td><td>−1.9</td></tr>
<tr><td><code>hr</code></td><td>+2.0</td><td>+2.0</td></tr>
<tr><td><code>ln_prv</code></td><td>+1.5</td><td>+1.0</td></tr>
<tr><td><code>h2_cos</code></td><td>+2.7</td><td>+2.3</td></tr>
<tr><td><code>h2_sin</code></td><td>+1.7</td><td>+1.4</td></tr>
<tr><td><code>h3_cos</code></td><td>+2.4</td><td>+2.5</td></tr>
<tr><td><code>h3_sin</code></td><td>−0.1</td><td>+0.2</td></tr>
</tbody></table></div>
<p class="table-cap" data-i18n="bpm_t3">${t('bpm_t3')}</p>
${p('bpm_e3')}

${h2('bpm_h6')}
<ul>
<li data-i18n="bpm_l1">${t('bpm_l1')}</li>
<li data-i18n="bpm_l6">${t('bpm_l6')}</li>
<li data-i18n="bpm_l7">${t('bpm_l7')}</li>
<li data-i18n="bpm_l2">${t('bpm_l2')}</li>
<li data-i18n="bpm_l3">${t('bpm_l3')}</li>
<li data-i18n="bpm_l4">${t('bpm_l4')}</li>
<li data-i18n="bpm_l5">${t('bpm_l5')}</li>
</ul>
${p('bpm_d2')}

${h2('bpm_h7')}
${p('bpm_i1')}

${h2('bpm_h8')}
${p('bpm_decl')}
${p('bpm_cite')}

${h2('bpm_refs')}
<ol class="refs">
<li id="ref1"><span class="ref-n">[1]</span> Elgendi M. On the analysis of fingertip photoplethysmogram signals. <i>Curr Cardiol Rev.</i> 2012;8(1):14–25. <a href="https://pmc.ncbi.nlm.nih.gov/articles/PMC3394104/">PMC3394104 · doi:10.2174/157340312801215782</a></li>
<li id="ref2"><span class="ref-n">[2]</span> Mukkamala R, Hahn JO, Inan OT, Mestha LK, Kim CS, Töreyin H, Kyal S. Toward ubiquitous blood pressure monitoring via pulse transit time: theory and practice. <i>IEEE Trans Biomed Eng.</i> 2015;62(8):1879–1901. <a href="https://pubmed.ncbi.nlm.nih.gov/26057530/">PMID 26057530</a></li>
<li id="ref3"><span class="ref-n">[3]</span> Hoerl AE, Kennard RW. Ridge regression: biased estimation for nonorthogonal problems. <i>Technometrics.</i> 1970;12(1):55–67. <a href="https://dl.acm.org/doi/10.2307/1271436">doi:10.2307/1271436</a></li>
<li id="ref4"><span class="ref-n">[4]</span> Kern F, Bernhard S. Estimation of quasi-continuous blood pressure based on harmonic phase-shifts in signals using non-invasive photoplethysmographic measurements. <i>medRxiv</i> preprint, 2019. <a href="https://doi.org/10.1101/2019.12.19.19015321">doi:10.1101/2019.12.19.19015321</a></li>
<li id="ref5"><span class="ref-n">[5]</span> Mukkamala R, Yavarimanesh M, Natarajan K, Hahn JO, Kyriakoulis KG, Avolio AP, et al. Evaluation of the accuracy of cuffless blood pressure measurement devices: challenges and proposals. <i>Hypertension.</i> 2021;78:1161–1167.</li>
<li id="ref6"><span class="ref-n">[6]</span> Tan I, Gnanenthiran SR, Chan J, Kyriakoulis KG, Schlaich MP, Rodgers A, Stergiou GS, Schutte AE. Evaluation of the ability of a commercially available cuffless wearable device to track blood pressure changes. <i>J Hypertens.</i> 2023;41(6):1003–1010. <a href="https://doi.org/10.1097/HJH.0000000000003428">doi:10.1097/HJH.0000000000003428</a></li>
</ol>
<p class="back" data-i18n="bpm_back">${t('bpm_back')}</p>
`;

const body = makeBody();
splitFormulas = true;
const paperBody = makeBody();
splitFormulas = false;

// The same note as a two-column paper in IEEE style, English only, for the
// PDF: printed by a headless browser from out/ieee.html (render-pdf.mjs).
function ieee(html) {
  const roman = ['I', 'II', 'III', 'IV', 'V', 'VI', 'VII', 'VIII', 'IX', 'X'];
  const romanTable = (n) => roman[n - 1];
  let out = html
    .replace(/<header class="paper-head">[\s\S]*?<\/header>/, '')
    .replace(/<nav class="toc"[\s\S]*?<\/nav>/, '')
    .replace(/<p class="back"[\s\S]*?<\/p>/, '')
    .replace(/ data-i18n="[^"]*"/g, '')
    .replace(/<section class="abstract">\s*<h2>[^<]*<\/h2>\s*<p>([\s\S]*?)<\/p>\s*<\/section>/,
      (_, a) => `<p class="abs"><i>Abstract</i>—${a}</p>\n<p class="abs"><i>Index Terms</i>—Cuffless blood pressure, photoplethysmography, pulse wave analysis, pulse rate variability, harmonic phase, ridge regression.</p>`)
    .replace(/<h2 id="[^"]*">(\d+)\. ([^<]*)<\/h2>/g, (_, n, t) => `<h2>${roman[n - 1]}. ${t}</h2>`)
    .replace(/<h2 id="refs">([^<]*)<\/h2>/, '<h2>$1</h2>')
    .replace(/<h3 id="[^"]*">\d+\.(\d+)\. ([^<]*)<\/h3>/g, (_, n, t) => `<h3>${String.fromCharCode(64 + Number(n))}. ${t}</h3>`)
    .replace(/<b>Figure (\d+)\.<\/b>/g, '<b>Fig. $1.</b>')
    // Tables: the caption above, "TABLE I" on its own line.
    .replace(/(<div class="table-wrap[^"]*">[\s\S]*?<\/table><\/div>)\s*<p class="table-cap">\s*<b>Table (\d+)\.<\/b>\s*([\s\S]*?)<\/p>/g,
      (_, table, n, cap) => `<div class="tbl${/rowspan/.test(table) ? ' wide' : ''}"><p class="cap-top"><b>TABLE ${romanTable(Number(n))}</b>${cap}</p>\n${table}</div>`);
  // Declarations and citation in small print.
  out = out.replace(/(<h2>VIII\. [^<]*<\/h2>)([\s\S]*?)(<h2>)/, (_, h, body, next) => `${h}<div class="decl">${body}</div>${next}`);
  return out;
}

fs.mkdirSync(path.join(__dirname, 'out'), { recursive: true });
fs.writeFileSync(
  path.join(__dirname, 'out', 'ieee.html'),
  fs.readFileSync(path.join(__dirname, 'ieee.html'), 'utf8').replace('{{BODY}}', ieee(paperBody)),
);

const shell = fs.readFileSync(path.join(__dirname, 'shell.html'), 'utf8');
const html = shell
  .replace('{{DESCRIPTION}}', esc(plain(t('bpm_abstract'))).replace(/"/g, '&quot;'))
  .replace('{{BODY}}', body);
fs.writeFileSync(path.join(DOCS, 'pulse-wave-blood-pressure.html'), html);

const copy = {};
for (const lang of LANGS) {
  copy[lang] = {};
  for (const key of PAGE_KEYS) copy[lang][key] = t(key, lang);
}
fs.writeFileSync(
  path.join(DOCS, 'pulse-wave-blood-pressure-i18n.js'),
  '/* Translations of the blood-pressure technical note, merged by i18n.js. Generated with formulas as MathML. */\n'
  + `window.FjeliaExtraCopy = ${JSON.stringify(copy)};\n`,
);
fs.writeFileSync(
  path.join(__dirname, 'home-link.json'),
  JSON.stringify(Object.fromEntries(LANGS.map((l, i) => [l, content.equip_bp_method[i]]))),
);
console.log('page', html.length, 'bytes; translations', JSON.stringify(copy).length, 'bytes');
