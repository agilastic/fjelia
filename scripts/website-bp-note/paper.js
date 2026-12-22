// Writes the technical note as an IEEE conference paper: out/paper.tex in
// the IEEEtran class and out/fig*.svg, from out/paper.html (written by
// build.js, every formula with its TeX). paper.sh turns them into the PDF.
const fs = require('fs');
const path = require('path');

const OUT = path.join(__dirname, 'out');
const html = fs.readFileSync(path.join(OUT, 'paper.html'), 'utf8');

const ROMAN = ['I', 'II', 'III', 'IV', 'V', 'VI', 'VII', 'VIII', 'IX', 'X'];
const decode = (s) => s.replace(/&lt;/g, '<').replace(/&gt;/g, '>').replace(/&quot;/g, '"').replace(/&#39;/g, "'").replace(/&amp;/g, '&');
const texOf = (m) => decode(/<annotation encoding="application\/x-tex">([\s\S]*?)<\/annotation>/.exec(m)[1]).trim();

// Section and figure references in IEEE style.
const ieeeRefs = (s) => s
  .replace(/Sections (\d) to (\d)/g, (_, a, b) => `Sections ${ROMAN[a - 1]} to ${ROMAN[b - 1]}`)
  .replace(/Section (\d)\.(\d)/g, (_, a, b) => `Section ${ROMAN[a - 1]}-${String.fromCharCode(64 + Number(b))}`)
  .replace(/Section (\d)(?![\d-])/g, (_, a) => `Section ${ROMAN[a - 1]}`)
  .replace(/Figures? (\d)/g, 'Fig.~$1')
  .replace(/Table (\d)/g, (_, n) => `Table~${ROMAN[n - 1]}`);

// HTML text with inline formulas to LaTeX.
function tex(s) {
  const keep = [];
  const hold = (v) => `\u0000${keep.push(v) - 1}\u0000`;
  s = s.replace(/<math[\s\S]*?<\/math>/g, (m) => hold(`$${texOf(m)}$`));
  s = s.replace(/\[((?:<a href="#ref\d+">\d+<\/a>(?:, )?)+)\]/g, (_, refs) =>
    hold(`\\cite{${[...refs.matchAll(/#(ref\d+)/g)].map((r) => r[1]).join(',')}}`));
  s = s.replace(/<a href="([^"]+)">([\s\S]*?)<\/a>/g, '$2');
  s = s.replace(/<(\/?)(b|strong|i|code|span)[^>]*>/g, (_, close, tag) => (close ? '\u0002' : `\u0001${tag[0]}`));
  s = decode(s);
  s = s.replace(/\\/g, '\\textbackslash{}').replace(/([&%$#_{}])/g, '\\$1').replace(/~/g, '\\textasciitilde{}').replace(/\^/g, '\\textasciicircum{}');
  s = s.replace(/\u0001([bsic])/g, (_, t) => ({ b: '\\textbf{', s: '{', i: '\\textit{', c: '\\texttt{' }[t])).replace(/\u0002/g, '}');
  s = s.replace(/⁻¹/g, '$^{-1}$').replace(/±/g, '$\\pm$').replace(/−/g, '\\textminus{}');
  s = ieeeRefs(s);
  return s.replace(/\u0000(\d+)\u0000/g, (_, i) => keep[i]).replace(/\s+/g, ' ').trim();
}

// The paper's figures in black, white and grey, square corners: series
// differ by line style (solid, dashed, dotted) and weight, not colour.
const SVG_STYLE = `<style>
text { font: 12px Helvetica, Arial, sans-serif; fill: #222 }
text.b { font-weight: bold; fill: #000; font-size: 13px } text.s { font-size: 11px }
rect.k-signal, rect.k-ref, rect.k-cuff { fill: #fff; stroke: #000; stroke-width: 1.2 }
rect.k-ref { stroke: #666 } rect.k-est { fill: #e6e6e6; stroke: #000; stroke-width: 1.6 }
text.est, .c-offline, .c-cuff, .c-ink { fill: #000 } .c-ref { fill: #666 }
.arrow { stroke: #000; stroke-width: 1.2 } .head, .tip { fill: #000 }
rect.k-input { stroke-dasharray: 5 4 } .leader { stroke: #000; stroke-width: 1; stroke-dasharray: 2 3 }
.axis { stroke: #000; stroke-width: .8 } .grid { stroke: #ccc; stroke-dasharray: 2 5 } polyline { fill: none }
.l-signal { stroke: #000; stroke-width: 1.4 } .thick { stroke-width: 2.2 }
.l-dash { stroke: #777; stroke-width: 1; stroke-dasharray: 4 4 }
.l-offline { stroke: #000; stroke-width: 1.4 } .l-cuff { stroke: #000; stroke-width: 2 } .l-ref { stroke: #888; stroke-width: 1.6 } .l-ink { stroke: #000; stroke-width: 1.4 }
.l-ref.dash { stroke-dasharray: 4 3 } .l-offline.dash { stroke: #444; stroke-dasharray: 1.2 2.4 } .l-cuff.dash { stroke-width: 1.4; stroke-dasharray: 8 3 }
.d-offline { fill: #000 } .d-ref { fill: #999 } .d-cuff { fill: #000 }
rect.d-offline { fill: #9a9a9a } rect.d-cuff { fill: #222 }
</style>`;

function table(t, caption) {
  const rows = [...t.matchAll(/<tr>([\s\S]*?)<\/tr>/g)].map((r) => [...r[1].matchAll(/<(t[hd])([^>]*)>([\s\S]*?)<\/t[hd]>/g)]
    .map(([, kind, attrs, body]) => ({ head: kind === 'th', span: Number(/colspan="(\d+)"/.exec(attrs)?.[1] ?? 1), rows: Number(/rowspan="(\d+)"/.exec(attrs)?.[1] ?? 1), body: tex(body) })));
  const cols = Math.max(...rows.map((r) => r.reduce((a, c) => a + c.span, 0)));
  const pending = Array(cols).fill(0);
  const lines = [];
  rows.forEach((cells, ri) => {
    const out = [];
    let c = 0;
    for (const cell of cells) {
      while (pending[c] > 0) { pending[c]--; out.push(''); c++; }
      const body = cell.head ? `\\textbf{${cell.body}}` : cell.body;
      out.push(cell.span > 1 ? `\\multicolumn{${cell.span}}{c}{${body}}` : body);
      if (cell.rows > 1) pending[c] = cell.rows - 1;
      c += cell.span;
    }
    while (c < cols) { if (pending[c] > 0) pending[c]--; out.push(''); c++; }
    lines.push(out.join(' & ') + ' \\\\');
    const lastHead = cells.every((x) => x.head) && !(rows[ri + 1] ?? []).every((x) => x.head);
    if (lastHead) lines.push('\\midrule');
  });
  const wide = /rowspan/.test(t);
  const env = wide ? 'table*' : 'table';
  // Numbers right-aligned; a text table's last column wraps.
  const spec = /class="num"/.test(t) ? 'l' + 'r'.repeat(cols - 1) : 'l'.repeat(cols - 1) + 'p{0.48\\linewidth}';
  return `\\begin{${env}}[!t]\n\\centering\n\\caption{${caption}}\n\\footnotesize\n\\begin{tabular}{${spec}}\n\\toprule\n${lines.join('\n')}\n\\bottomrule\n\\end{tabular}\n\\end{${env}}`;
}

let figure = 0;
const parts = [];
const block = /<section class="abstract">[\s\S]*?<\/section>|<div class="notice">[\s\S]*?<\/div>|<h2[^>]*>[\s\S]*?<\/h2>|<h3[^>]*>[\s\S]*?<\/h3>|(?:<div class="eq">[\s\S]*?<\/div>\s*)+|<figure class="plot">[\s\S]*?<\/figure>|<div class="table-wrap[^"]*">[\s\S]*?<\/table><\/div>\s*<p class="table-cap"[^>]*>[\s\S]*?<\/p>|<ul>[\s\S]*?<\/ul>|<ol class="refs">[\s\S]*?<\/ol>|<p[^>]*>[\s\S]*?<\/p>/g;
for (const [b] of html.replace(/<header class="paper-head">[\s\S]*?<\/header>/, '').replace(/<nav class="toc"[\s\S]*?<\/nav>/, '').matchAll(block)) {
  if (b.startsWith('<section class="abstract">')) {
    const p = /<p[^>]*>([\s\S]*?)<\/p>/.exec(b)[1];
    parts.push(`\\begin{abstract}\n${tex(p)}\n\\end{abstract}\n\\begin{IEEEkeywords}\nCuffless blood pressure, photoplethysmography, pulse wave analysis, pulse rate variability, harmonic phase, ridge regression.\n\\end{IEEEkeywords}`);
  } else if (b.startsWith('<div class="notice">')) {
    parts.push(`\\noindent\\fbox{\\parbox{\\dimexpr\\linewidth-2\\fboxsep-2\\fboxrule}{\\footnotesize ${tex(b.replace(/<\/?(div|p)[^>]*>/g, ''))}}}`);
  } else if (b.startsWith('<h2')) {
    const t = decode(b.replace(/<[^>]+>/g, '')).trim();
    if (/^References|^Literatur/.test(t)) continue;
    parts.push(`\\section{${tex(t.replace(/^\d+\.\s*/, ''))}}`);
  } else if (b.startsWith('<h3')) {
    parts.push(`\\subsection{${tex(decode(b.replace(/<[^>]+>/g, '')).trim().replace(/^\d+\.\d+\.\s*/, ''))}}`);
  } else if (b.startsWith('<div class="eq">')) {
    const eqs = [...b.matchAll(/<math[\s\S]*?<\/math>/g)].map((m) => texOf(m[0]));
    parts.push(`\\begin{gather*}\n${eqs.join(' \\\\\n')}\n\\end{gather*}`);
  } else if (b.startsWith('<figure')) {
    figure++;
    const svg = /<svg[\s\S]*<\/svg>/.exec(b)[0].replace(/<svg([^>]*)>/, `<svg xmlns="http://www.w3.org/2000/svg"$1>${SVG_STYLE}`).replace(/ data-i18n="[^"]*"/g, '').replace(/ rx="[^"]*"/g, '');
    fs.writeFileSync(path.join(OUT, `fig${figure}.svg`), svg);
    const cap = tex(/<figcaption[^>]*>([\s\S]*?)<\/figcaption>/.exec(b)[1].replace(/^\s*<b>[^<]*<\/b>\s*/, ''));
    const size = figure === 2 ? 'width=\\textwidth,height=0.8\\textheight,keepaspectratio' : 'width=\\textwidth';
    parts.push(`\\begin{figure*}[!t]\n\\centering\n\\includegraphics[${size}]{fig${figure}.pdf}\n\\caption{${cap}}\n\\label{fig${figure}}\n\\end{figure*}`);
  } else if (b.startsWith('<div class="table-wrap')) {
    const cap = /<p class="table-cap"[^>]*>([\s\S]*?)<\/p>/.exec(b)[1].replace(/^\s*<b>[^<]*<\/b>\s*/, '');
    parts.push(table(b, tex(cap)));
  } else if (b.startsWith('<ul>')) {
    parts.push(`\\begin{itemize}\n${[...b.matchAll(/<li[^>]*>([\s\S]*?)<\/li>/g)].map((l) => `\\item ${tex(l[1])}`).join('\n')}\n\\end{itemize}`);
  } else if (b.startsWith('<ol class="refs">')) {
    const items = [...b.matchAll(/<li id="(ref\d+)"><span class="ref-n">[^<]*<\/span>\s*([\s\S]*?)<\/li>/g)];
    parts.push(`\\begin{thebibliography}{${items.length}}\n${items.map(([, id, body]) => `\\bibitem{${id}} ${tex(body).replace(/ · /g, ', ')}`).join('\n')}\n\\end{thebibliography}`);
  } else {
    if (/class="(back|paper-pdf|paper-author|paper-meta)"/.test(b)) continue;
    const inner = /<p[^>]*>([\s\S]*?)<\/p>/.exec(b)[1];
    // Declarations in small print.
    parts.push(/^<b>(Author|Cite as)/.test(inner.trim()) ? `{\\footnotesize ${tex(inner)}\\par}` : tex(inner));
  }
}

const doc = String.raw`\documentclass[conference,a4paper]{IEEEtran}
\IEEEoverridecommandlockouts
\usepackage{amsmath,amssymb}
\allowdisplaybreaks
\usepackage{fontspec}
\setmainfont{texgyretermes}[Extension=.otf, UprightFont=*-regular, BoldFont=*-bold, ItalicFont=*-italic, BoldItalicFont=*-bolditalic]
\usepackage{graphicx,booktabs,url}
\usepackage[hidelinks]{hyperref}
\hyphenation{photo-pleth-ys-mo-graphy}
\begin{document}
\title{Blood-Pressure Estimation from the Wrist Pulse Wave\thanks{Dipl.-Ing.\ (FH) A.~Ebeling-Hoppe, M.Eng., is an electrical engineer (Elektrotechnik und Informationstechnik) and works as an IT developer at Leibniz Universit\"at Hannover, Germany. This work was done independently of that position and was not funded by the university.}}
\author{\IEEEauthorblockN{Dipl.-Ing.\ (FH) Alexander Ebeling-Hoppe, M.Eng.}
\IEEEauthorblockA{Hannover, Germany}}
\maketitle
${parts.join('\n\n')}
\end{document}
`;
fs.writeFileSync(path.join(OUT, 'paper.tex'), doc);
console.log('paper.tex', doc.length, 'bytes;', figure, 'figures');
