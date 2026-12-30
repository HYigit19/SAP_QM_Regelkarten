"! SAP QM Regelkarten: die Seite der Webanwendung.
"! Erzeugt aus web/index.html mit web/werkzeuge/abap-seite-erzeugen.mjs. Nicht von Hand ändern.
CLASS zcl_qm_spc_ui DEFINITION PUBLIC FINAL CREATE PUBLIC.

  PUBLIC SECTION.
    CLASS-METHODS get
      RETURNING VALUE(rv_html) TYPE string.

  PRIVATE SECTION.
    CLASS-DATA gt_part TYPE STANDARD TABLE OF string WITH EMPTY KEY.
    CLASS-METHODS a IMPORTING s TYPE string.
    CLASS-METHODS n IMPORTING s TYPE string.
    CLASS-METHODS p1.
    CLASS-METHODS p2.
    CLASS-METHODS p3.
ENDCLASS.


CLASS zcl_qm_spc_ui IMPLEMENTATION.

  METHOD get.
    CLEAR gt_part.
    p1( ).
    p2( ).
    p3( ).
    rv_html = concat_lines_of( table = gt_part ).
  ENDMETHOD.

  METHOD a.
    APPEND s TO gt_part.
  ENDMETHOD.

  METHOD n.
    APPEND s && cl_abap_char_utilities=>newline TO gt_part.
  ENDMETHOD.

  METHOD p1.
    n( `<!DOCTYPE html>` ).
    n( `<html lang="de">` ).
    n( `<head>` ).
    n( `<meta charset="utf-8">` ).
    n( `<meta name="viewport" content="width=device-width, initial-scale=1">` ).
    n( `<title>SAP QM Regelkarten</title>` ).
    n( `<link rel="icon" href="data:,">` ).
    n( `<style>` ).
    n( `:root{` ).
    a( `  --bg:#f3f6fc; --surface:#fff; --fg:#0b1530; --muted:#5a6478; --border:#dbe3f2; --line:#edf1f8; --soft:#f6f8f` ).
    n( `d;` ).
    a( `  --primary:#0851fd; --primary-hover:#0646db; --deep:#0a2a8c; --on-primary:#fff; --primary-soft:#e6eeff; --rin` ).
    n( `g:#0851fd;` ).
    a( `  --series:#0851fd; --series-2:#7aa2ff; --good:#0aac23; --warning:#fbb315; --critical:#dc3c3d; --err-soft:#fde` ).
    n( `cec; --err-ink:#8f1f20;` ).
    n( `  --shadow:0 10px 30px rgba(11,21,48,.07); --r:20px;` ).
    n( `  --font:"Poppins","Segoe UI Variable Text","Segoe UI",system-ui,-apple-system,Roboto,Arial,sans-serif;` ).
    n( `}` ).
    n( `*{box-sizing:border-box}` ).
    n( `html{background:var(--bg)}` ).
    a( `body{margin:0;background:var(--bg);color:var(--fg);font:15px/1.55 var(--font);display:grid;grid-template-colum` ).
    n( `ns:264px minmax(0,1fr);min-height:100vh}` ).
    n( `button,input,select{font:inherit;color:inherit}` ).
    n( `:focus-visible{outline:2px solid var(--ring);outline-offset:2px}` ).
    n( `.side{position:sticky;top:0;height:100vh;padding:14px 0 14px 14px}` ).
    a( `.side-in{height:100%;border-radius:24px;background:linear-gradient(180deg,#0851fd 0%,#0a44d6 50%,#0a2a8c 100%)` ).
    a( `;color:#fff;display:flex;flex-direction:column;padding:26px 0 22px;box-shadow:0 18px 40px rgba(8,81,253,.28);o` ).
    n( `verflow:auto}` ).
    n( `.side :focus-visible{outline-color:#fff}` ).
    n( `.brand{font-weight:600;font-size:18px;display:flex;align-items:center;gap:12px;padding:0 26px 28px}` ).
    a( `.brand b{background:#fff;color:var(--primary);border-radius:10px;padding:5px 9px;font-size:14px;font-weight:70` ).
    n( `0;letter-spacing:.02em}` ).
    n( `.nav{display:flex;flex-direction:column;gap:4px}` ).
    a( `.nav button{border:0;border-left:4px solid transparent;background:none;padding:12px 22px;min-height:46px;curso` ).
    a( `r:pointer;color:rgba(255,255,255,.9);font-weight:500;text-align:left;border-radius:0 12px 12px 0;margin-right:` ).
    n( `14px}` ).
    n( `.nav button:hover{background:rgba(255,255,255,.1)}` ).
    a( `.nav button[aria-current=page]{background:rgba(255,255,255,.16);border-left-color:#fff;color:#fff;font-weight:` ).
    n( `600}` ).
    n( `.side-note{padding:0 26px;font-size:13.5px;line-height:1.5;color:rgba(255,255,255,.9)}` ).
    a( `.sys{margin-top:auto;padding:18px 26px 0;color:rgba(255,255,255,.9);font-size:13px;line-height:1.5;overflow-wr` ).
    n( `ap:anywhere}` ).
    a( `.demo-flag{margin:14px 14px 0;padding:10px 12px;border-radius:12px;background:rgba(255,255,255,.14);font-size:` ).
    n( `13px;line-height:1.45}` ).
    n( `.demo-flag a{color:#fff;font-weight:600}` ).
    n( `main{padding:30px 30px 44px;max-width:1500px;width:100%;min-width:0}` ).
    a( `h1{font-size:30px;line-height:1.2;font-weight:700;letter-spacing:-.01em;margin:0 0 6px} h2{font-size:16px;font` ).
    n( `-weight:600;margin:0} .sub{color:var(--muted);margin:0 0 20px;max-width:80ch}` ).
    n( `.bar{display:flex;flex-wrap:wrap;gap:12px;align-items:end;margin-bottom:20px}` ).
    n( `label.f{display:flex;flex-direction:column;gap:4px;font-size:13.5px;color:var(--muted)}` ).
    a( `input,select{background:var(--surface);border:1px solid var(--border);border-radius:12px;padding:8px 12px;min-` ).
    n( `height:44px}` ).
    n( `input:hover,select:hover{border-color:#b7c5e3}` ).
    a( `.btn{border:1px solid var(--border);background:var(--surface);border-radius:12px;padding:8px 16px;min-height:4` ).
    n( `4px;cursor:pointer;font-weight:600;transition:background .15s,border-color .15s,box-shadow .15s}` ).
    n( `.btn:hover{background:var(--soft);border-color:#b7c5e3} .btn[disabled]{opacity:.5;cursor:default}` ).
    a( `.btn.p{background:var(--primary);border-color:var(--primary);color:var(--on-primary);box-shadow:0 8px 18px rgb` ).
    n( `a(8,81,253,.26)} .btn.p:hover{background:var(--primary-hover);border-color:var(--primary-hover)}` ).
    n( `.btn.s{min-height:36px;padding:4px 12px;font-size:13.5px;border-radius:10px}` ).
    a( `.link{border:0;background:none;color:var(--primary);cursor:pointer;padding:6px 4px;min-height:36px;font-size:1` ).
    n( `3.5px;font-weight:500;text-decoration:none}` ).
    n( `.link:hover{text-decoration:underline}` ).
    n( `.grid{display:grid;gap:20px;grid-template-columns:repeat(12,minmax(0,1fr))}` ).
    a( `.card{background:var(--surface);border:0;border-radius:var(--r);box-shadow:var(--shadow);padding:22px;min-widt` ).
    n( `h:0;grid-column:span 6}` ).
    n( `.card.tile{grid-column:span 3;display:flex;flex-direction:column;gap:2px} .card.wide{grid-column:span 12}` ).
    a( `@media(max-width:1100px){.card,.card.tile{grid-column:span 12}} @media(min-width:600px) and (max-width:1100px)` ).
    n( `{.card.tile{grid-column:span 6}}` ).
    a( `.card-h{display:flex;flex-wrap:wrap;align-items:start;justify-content:space-between;gap:4px 8px;margin-bottom:` ).
    n( `14px}` ).
    n( `.card-h .tools{display:flex;flex-wrap:wrap;gap:2px}` ).
    a( `.tile .num{font-size:30px;font-weight:700;line-height:1.15;letter-spacing:-.01em;font-variant-numeric:tabular-` ).
    n( `nums} .tile .lbl{order:-1;color:var(--fg);font-size:14px;font-weight:500}` ).
    n( `.muted{color:var(--muted)} .small{font-size:13.5px}` ).
    a( `.msg{border-radius:12px;padding:10px 14px;font-size:14px;background:var(--line)} .msg.err{background:var(--err` ).
    n( `-soft);color:var(--err-ink)}` ).
    a( `.rows{display:grid;grid-template-columns:minmax(80px,34%) 1fr auto;gap:10px 12px;align-items:center;font-size:` ).
    n( `14px}` ).
    a( `.rows .l{overflow:hidden;text-overflow:ellipsis;white-space:nowrap} .rows .v{text-align:right;font-variant-num` ).
    n( `eric:tabular-nums;font-weight:600}` ).
    a( `.track{height:10px;position:relative;background:var(--line);border-radius:999px} .track i{position:absolute;le` ).
    a( `ft:0;top:0;bottom:0;background:linear-gradient(90deg,var(--series-2),var(--series));border-radius:999px;min-wi` ).
    n( `dth:6px}` ).
    n( `.rowhit{display:contents;cursor:default} .rowhit:hover .track i{filter:brightness(.9)}` ).
    n( `.stat{display:inline-flex;align-items:center;gap:6px} .stat svg{flex-shrink:0}` ).
    a( `.cols{display:flex;align-items:flex-end;gap:3px;height:180px;padding-top:6px;border-bottom:1px solid var(--lin` ).
    n( `e)}` ).
    a( `.cols .c{flex:1;min-width:3px;height:100%;display:flex;align-items:flex-end;justify-content:center} .cols .c i` ).
    a( `{display:block;width:100%;max-width:16px;background:linear-gradient(180deg,var(--series) 0%,rgba(8,81,253,.28)` ).
    n( ` 100%);border-radius:999px 999px 0 0;min-height:2px}` ).
    n( `.cols .c:hover i{filter:brightness(.9)}` ).
    n( `.xax{display:flex;justify-content:space-between;color:var(--muted);font-size:12px;margin-top:6px}` ).
    n( `.scroll{overflow:auto;max-height:520px;border:1px solid var(--line);border-radius:14px}` ).
    a( `table{border-collapse:collapse;width:100%;font-size:13.5px} th,td{padding:9px 12px;text-align:left;border-bott` ).
    n( `om:1px solid var(--line);white-space:nowrap}` ).
    a( `th{position:sticky;top:0;background:var(--soft);font-weight:600;z-index:1} th button{border:0;background:none;` ).
    n( `font:inherit;font-weight:600;cursor:pointer;padding:0}` ).
    n( `tbody tr:hover td{background:var(--soft)}` ).
    a( `td.n,th.n{text-align:right;font-variant-numeric:tabular-nums} th small{display:block;color:var(--muted);font-w` ).
    n( `eight:400}` ).
    a( `#tip{position:fixed;z-index:20;pointer-events:none;background:var(--fg);color:#fff;border-radius:10px;padding:` ).
    n( `7px 10px;font-size:13px;max-width:320px;display:none;box-shadow:0 8px 20px rgba(11,21,48,.25)}` ).
    a( `.qb{display:grid;gap:20px;grid-template-columns:minmax(260px,1fr) minmax(280px,1.2fr) minmax(300px,1.3fr)} @me` ).
    n( `dia(max-width:1250px){.qb{grid-template-columns:1fr}}` ).
    a( `.step{display:inline-grid;place-items:center;width:26px;height:26px;border-radius:50%;background:var(--primary` ).
    n( `);color:#fff;font-size:13px;font-weight:600;margin-right:8px}` ).
    n( `.list{max-height:330px;overflow:auto;border:1px solid var(--line);border-radius:14px}` ).
    a( `.list button,.list label{display:flex;gap:8px;align-items:baseline;width:100%;text-align:left;border:0;border-` ).
    n( `bottom:1px solid var(--line);background:none;padding:9px 12px;min-height:44px;cursor:pointer}` ).
    a( `.list button:hover,.list label:hover{background:var(--primary-soft)} .list code,.chip code{font:600 13px ui-mo` ).
    n( `nospace,Consolas,monospace}` ).
    n( `.list .d{color:var(--muted);font-size:13.5px;overflow:hidden;text-overflow:ellipsis;white-space:nowrap}` ).
    a( `.chip{border:1px solid var(--line);background:var(--soft);border-radius:14px;padding:12px;margin-bottom:8px} .` ).
    n( `chip .how{font-size:13.5px;color:var(--muted);margin:4px 0}` ).
    a( `.line{display:flex;flex-wrap:wrap;gap:6px;align-items:center;margin-bottom:6px} .line select,.line input{min-h` ).
    n( `eight:40px;padding:6px 10px;min-width:0} .line input{flex:1 1 90px}` ).
    n( `.key{font-size:11px;border:1px solid var(--border);border-radius:6px;padding:0 5px;color:var(--muted)}` ).
    a( `dialog{border:0;border-radius:var(--r);padding:24px;width:min(720px,94vw);max-height:88vh;box-shadow:0 30px 80` ).
    n( `px rgba(11,21,48,.3);color:var(--fg)} dialog::backdrop{background:rgba(11,21,48,.45)}` ).
    a( `.spin{display:inline-block;width:16px;height:16px;border:2px solid var(--border);border-top-color:var(--primar` ).
    n( `y);border-radius:50%;animation:sp .8s linear infinite;vertical-align:-3px}` ).
    a( `@keyframes sp{to{transform:rotate(360deg)}} @media(prefers-reduced-motion:reduce){.spin{animation:none}.btn{tr` ).
    n( `ansition:none}}` ).
    n( `@media(max-width:900px){` ).
    n( `  body{display:block}` ).
    n( `  .side{position:static;height:auto;padding:10px 10px 0}` ).
    n( `  .side-in{border-radius:18px;padding:16px 0 14px;overflow:visible}` ).
    n( `  .brand{padding:0 18px 12px}` ).
    n( `  .nav{flex-direction:row;flex-wrap:wrap;padding:0 12px;gap:6px}` ).
    n( `  .nav button{border-left:0;border-radius:10px;margin:0;padding:8px 12px;min-height:44px}` ).
    n( `  .side-note{display:none}` ).
    n( `  .sys{margin-top:8px;padding:6px 18px 0}` ).
    n( `  main{padding:20px 14px 36px}` ).
    n( `  h1{font-size:24px}` ).
    n( `}` ).
    n( `/* ---------- Gemeinsame Bausteine der Monitore ---------- */` ).
    a( `.sum{display:grid;gap:16px;grid-template-columns:repeat(auto-fit,minmax(170px,1fr));margin-bottom:20px} .sum .` ).
    n( `card{grid-column:auto}` ).
    n( `.tile .hint{color:var(--muted);font-size:13px;line-height:1.4;margin-top:4px}` ).
    a( `.badge{display:inline-flex;align-items:center;gap:6px;font-weight:600;white-space:nowrap} .badge svg{flex-shri` ).
    n( `nk:0}` ).
    n( `td .link{padding:0;min-height:0;font-size:inherit;font-weight:600;text-align:left}` ).
    n( `.stack{display:grid;gap:20px}` ).
    a( `.kv{display:grid;grid-template-columns:max-content 1fr;gap:6px 18px;margin:0;font-size:14.5px} .kv dt{color:va` ).
    n( `r(--muted)} .kv dd{margin:0;overflow-wrap:anywhere}` ).
    n( `.back{margin:0 0 10px -4px}` ).
    n( `.note{color:var(--muted);font-size:13.5px;margin:10px 0 0;max-width:90ch}` ).
    a( `.mini{display:inline-block;width:70px;height:8px;border-radius:999px;background:var(--line);position:relative;` ).
    n( `vertical-align:middle;margin-right:8px}` ).
    n( `.mini i{position:absolute;left:0;top:0;bottom:0;border-radius:999px;background:var(--series);min-width:3px}` ).
    n( `@media(max-width:700px){.kv{grid-template-columns:1fr;gap:2px 0}.kv dd{margin-bottom:8px}}` ).
    n( `.chart{width:100%;height:auto;display:block}` ).
    n( `.chart text{font:12px var(--font);fill:var(--muted)}` ).
    n( `.chart .lab{font-weight:600;fill:var(--fg)}` ).
    n( `.legende{display:flex;flex-wrap:wrap;gap:6px 18px;font-size:13.5px;color:var(--muted);margin-top:10px}` ).
    n( `.legende span{display:inline-flex;align-items:center;gap:6px}` ).
    n( `</style>` ).
    n( `</head>` ).
    n( `<body>` ).
    n( `<aside class="side"><div class="side-in">` ).
    n( `  <div class="brand"><b>QM</b>Regelkarten</div>` ).
    n( `  <nav class="nav" id="nav" aria-label="Ansichten"></nav>` ).
    n( `  <div class="sys" id="sys"></div>` ).
    n( `</div></aside>` ).
    n( `<main id="view" tabindex="-1"></main>` ).
    n( `<div id="tip" role="tooltip"></div>` ).
    n( `<script>` ).
    n( `'use strict';` ).
    n( `/* ---------- Grundlagen ---------- */` ).
    n( `const BASE = location.pathname.replace(/index\.html$/, '').replace(/\/?$/, '/');` ).
    n( `const KEEP = new URLSearchParams([...new URLSearchParams(location.search)].filter(([k]) => /^sap-/.test(k)));` ).
    n( `const $ = (s, r = document) => r.querySelector(s);` ).
    n( `function h(tag, attrs, ...kids) {` ).
    n( `  const e = document.createElement(tag);` ).
    n( `  for (const [k, v] of Object.entries(attrs || {})) {` ).
    n( `    if (v == null || v === false) continue;` ).
    n( `    if (k.startsWith('on')) e.addEventListener(k.slice(2), v);` ).
    n( `    else if (k === 'class') e.className = v;` ).
    n( `    else if (k === 'html') e.innerHTML = v;` ).
    n( `    else if (k in e && typeof v !== 'string') e[k] = v;` ).
    n( `    else e.setAttribute(k, v === true ? '' : v);` ).
    n( `  }` ).
    a( `  for (const c of kids.flat(9)) if (c != null && c !== false) e.append(c.nodeType ? c : document.createTextNod` ).
    n( `e(c));` ).
    n( `  return e;` ).
    n( `}` ).
    n( `async function api(path, params, body) {` ).
    n( `  const url = new URL(BASE + 'api/' + path, location.origin);` ).
    n( `  for (const [k, v] of KEEP) url.searchParams.set(k, v);` ).
    n( `  for (const [k, v] of Object.entries(params || {})) url.searchParams.set(k, v);` ).
    n( `  let res;` ).
    n( `  try {` ).
    a( `    res = await fetch(url, body ? { method: 'POST', headers: { 'Content-Type': 'application/json' }, body: JSO` ).
    n( `N.stringify(body), credentials: 'same-origin' } : { credentials: 'same-origin' });` ).
    n( `  } catch (e) { throw new Error('SAP ist nicht erreichbar.'); }` ).
    n( `  let data = null;` ).
    n( `  try { data = await res.json(); } catch (e) { /* keine JSON-Antwort */ }` ).
    a( `  if (!res.ok || !data || data.error) throw new Error((data && data.error) || ``SAP antwortet mit Status ${res.` ).
    n( `status}.``);` ).
    n( `  return data;` ).
  ENDMETHOD.

  METHOD p2.
    n( `}` ).
    n( `const NUM = new Set(['INT1', 'INT2', 'INT4', 'INT8', 'DEC', 'CURR', 'QUAN', 'FLTP', 'D16D', 'D34D']);` ).
    n( `const isNum = (c) => NUM.has(c.dt);` ).
    a( `const nf = (dec) => new Intl.NumberFormat('de-DE', { minimumFractionDigits: dec, maximumFractionDigits: dec })` ).
    n( `;` ).
    n( `function fmt(c, v) {` ).
    n( `  if (v == null || v === '') return '';` ).
    a( `  if (c.dt === 'DATS') { const d = String(v).replace(/-/g, ''); return /^0*$/.test(d) ? '' : ``${d.slice(6, 8)}` ).
    n( `.${d.slice(4, 6)}.${d.slice(0, 4)}``; }` ).
    a( `  if (c.dt === 'TIMS') { const t = String(v).replace(/:/g, ''); return /^0*$/.test(t) ? '' : ``${t.slice(0, 2)}` ).
    n( `:${t.slice(2, 4)}``; }` ).
    a( `  if (isNum(c)) { const n = Number(v); return Number.isFinite(n) ? nf(c.dt === 'FLTP' ? 2 : Math.min(c.dec || ` ).
    n( `0, 3)).format(n) : String(v); }` ).
    n( `  const s = String(v);` ).
    a( `  return c.cv && /^0+\d/.test(s) && /^\d+$/.test(s) ? s.replace(/^0+/, '') : s;   // führende Nullen von Schlü` ).
    n( `sseln ausblenden` ).
    n( `}` ).
    n( `async function runQuery(q) {` ).
    n( `  const r = await api('query', null, q);` ).
    n( `  r.rows = (r.rows || []).map((o) => r.columns.map((c) => o[c.id] ?? o[c.id.toLowerCase()]));` ).
    n( `  return r;` ).
    n( `}` ).
    n( `const tip = $('#tip');` ).
    n( `function hover(el, text) {` ).
    a( `  el.addEventListener('mousemove', (e) => { tip.textContent = text; tip.style.display = 'block'; tip.style.lef` ).
    n( `t = Math.min(e.clientX + 12, innerWidth - 330) + 'px'; tip.style.top = e.clientY + 14 + 'px'; });` ).
    n( `  el.addEventListener('mouseleave', () => { tip.style.display = 'none'; });` ).
    n( `  el.setAttribute('title', text);` ).
    n( `  return el;` ).
    n( `}` ).
    a( `const today = () => { const d = new Date(); return ``${d.getFullYear()}${String(d.getMonth() + 1).padStart(2, '` ).
    n( `0')}${String(d.getDate()).padStart(2, '0')}``; };` ).
    n( `const C = (f, agg, a) => ({ a: a || 'T1', f, agg: agg || '' });` ).
    n( `const N = () => ({ a: 'T1', f: '', agg: 'COUNT' });` ).
    n( `const F = (f, op, v, a) => ({ a: a || 'T1', f, op, v: v == null ? '' : v });` ).
    n( `const BEW = { A: 'Annahme', R: 'Rückweisung', F: 'Fehlgeschlagen', '': 'ohne Bewertung' };` ).
    a( `// Nur Qualitätsmeldungen: QMEL enthält auch Instandhaltungs- und Servicemeldungen, die Meldungsart (TQ80) sag` ).
    n( `t, welcher Typ es ist` ).
    n( `const ZU_ART = (la, alias) => ({ tab: 'TQ80', alias, kind: 'I', cond: [{ la, lf: 'QMART', rf: 'QMART' }] });` ).
    n( `const ZU_MELDUNG = { tab: 'QMEL', alias: 'T2', kind: 'I', cond: [{ la: 'T1', lf: 'QMNUM', rf: 'QMNUM' }] };` ).
    n( `const qm = (base, cols, filt, extra) => (base === 'QMEL'` ).
    a( `  ? { base, joins: [ZU_ART('T1', 'T2')], cols, filt: [...(filt || []), F('QMTYP', 'EQ', '02', 'T2')], ...extra` ).
    n( ` }` ).
    a( `  : { base, joins: [ZU_MELDUNG, ZU_ART('T2', 'T3')], cols, filt: [...(filt || []), F('QMTYP', 'EQ', '02', 'T3'` ).
    n( `)], ...extra });` ).
    n( `const OFFEN = [F('ERLDAT', 'EMPTY'), F('KZLOESCH', 'EMPTY')];` ).
    n( `// Verwendungsentscheid zum ganzen Prüflos; QAVE enthält daneben Entscheide zu Teillosen (KZART = T)` ).
    n( `const VE_LOS = F('KZART', 'EQ', 'L');` ).
    a( `const ICON = { good: '<svg width="14" height="14" viewBox="0 0 14 14" aria-hidden="true"><circle cx="7" cy="7"` ).
    a( ` r="7" fill="#0aac23"/><path d="M3.8 7.2l2.2 2.2 4.2-4.6" fill="none" stroke="#fff" stroke-width="1.8"/></svg>` ).
    a( `', critical: '<svg width="14" height="14" viewBox="0 0 14 14" aria-hidden="true"><circle cx="7" cy="7" r="7" f` ).
    n( `ill="#dc3c3d"/><path d="M4.4 4.4l5.2 5.2M9.6 4.4l-5.2 5.2" stroke="#fff" stroke-width="1.8"/></svg>' };` ).
    n( `function barChart(r, w) {` ).
    n( `  const vi = r.columns.length - 1, vc = r.columns[vi];` ).
    n( `  if (!r.rows.length) return h('div', { class: 'msg' }, 'Keine Daten.');` ).
    n( `  const max = Math.max(...r.rows.map((x) => Number(x[vi]) || 0), 1);` ).
    n( `  const box = h('div', { class: 'rows' });` ).
    n( `  for (const row of r.rows.slice(0, 25)) {` ).
    n( `    const raw = row[0] == null ? '' : String(row[0]);` ).
    n( `    let label = row.slice(0, vi).map((v, i) => fmt(r.columns[i], v)).filter(Boolean).join(' · ') || '(leer)';` ).
    n( `    if (w.labels && raw in w.labels) label = w.labels[raw];` ).
    n( `    const st = w.status ? (raw === 'A' ? 'good' : raw === 'R' ? 'critical' : '') : '';` ).
    n( `    const val = Number(row[vi]) || 0, vt = fmt(vc, val) || '0';` ).
    n( `    box.append(hover(h('div', { class: 'rowhit' },` ).
    a( `      h('div', { class: 'l' }, st ? h('span', { class: 'stat', html: ICON[st] }) : null, st ? ' ' : '', label)` ).
    n( `,` ).
    a( `      h('div', { class: 'track' }, h('i', { style: ``width:${(val / max * 100).toFixed(1)}%;${st ? ``background:` ).
    n( `var(--${st})`` : ''}`` })),` ).
    n( `      h('div', { class: 'v' }, vt)), ``${label}: ${vt}``));` ).
    n( `  }` ).
    a( `  return h('div', {}, box, r.rows.length > 25 ? h('p', { class: 'muted small' }, ``Die ersten 25 von ${r.rows.l` ).
    n( `ength} Werten.``) : null);` ).
    n( `}` ).
    n( `function timeChart(r) {` ).
    n( `  const m = new Map();` ).
    a( `  for (const row of r.rows) { const d = String(row[0] || '').replace(/-/g, ''); if (/^0*$/.test(d)) continue; ` ).
    n( `const k = d.slice(0, 6); m.set(k, (m.get(k) || 0) + (Number(row[1]) || 0)); }` ).
    n( `  if (!m.size) return h('div', { class: 'msg' }, 'Keine Daten.');` ).
    n( `  const keys = [...m.keys()].sort(), all = [];` ).
    n( `  let [y, mo] = [Number(keys[0].slice(0, 4)), Number(keys[0].slice(4))];` ).
    n( `  const last = keys[keys.length - 1];` ).
    a( `  for (let i = 0; i < 240; i++) { const k = ``${y}${String(mo).padStart(2, '0')}``; all.push(k); if (k >= last) ` ).
    n( `break; if (++mo > 12) { mo = 1; y++; } }` ).
    n( `  // Mehr als 36 Monate: nach Jahren zusammenfassen, damit alle Daten sichtbar bleiben` ).
    n( `  const byYear = all.length > 36, data = new Map();` ).
    a( `  for (const k of all) { const g = byYear ? k.slice(0, 4) : k; data.set(g, (data.get(g) || 0) + (m.get(k) || 0` ).
    n( `)); }` ).
    a( `  const shown = [...data.keys()], max = Math.max(...data.values(), 1), lbl = (k) => (byYear ? k : ``${k.slice(4` ).
    n( `)}/${k.slice(0, 4)}``);` ).
    a( `  return h('div', {}, h('div', { class: 'muted small' }, ``${byYear ? 'höchstes Jahr' : 'höchster Monat'}: ${nf` ).
    n( `(0).format(max)}``),` ).
    a( `    h('div', { class: 'cols' }, shown.map((k) => hover(h('div', { class: 'c' }, h('i', { style: ``height:${(dat` ).
    n( `a.get(k) / max * 100).toFixed(1)}%`` })), ``${lbl(k)}: ${nf(0).format(data.get(k))}``))),` ).
    a( `    h('div', { class: 'xax' }, h('span', {}, lbl(shown[0])), shown.length > 2 ? h('span', {}, lbl(shown[Math.f` ).
    n( `loor(shown.length / 2)])) : null, shown.length > 1 ? h('span', {}, lbl(shown[shown.length - 1])) : null),` ).
    a( `    byYear ? h('p', { class: 'muted small' }, 'Nach Jahren zusammengefasst, weil der Zeitraum länger als 36 Mo` ).
    n( `nate ist.') : null);` ).
    n( `}` ).
    a( `function colTitle(c) { const agg = { COUNT: 'Anzahl', COUNTD: 'Anzahl', SUM: 'Summe', MIN: 'Kleinster', MAX: '` ).
    n( `Größter', AVG: 'Mittelwert' }[c.agg]; return c.f ? (agg ? ``${agg} ${c.t || c.f}`` : c.t || c.f) : 'Anzahl'; }` ).
    n( `function resultTable(r, onSort) {` ).
    n( `  if (!r.rows.length) return h('div', { class: 'msg' }, 'Keine Daten.');` ).
    n( `  return h('div', {}, h('div', { class: 'scroll', tabindex: '0' }, h('table', {},` ).
    n( `    h('thead', {}, h('tr', {}, r.columns.map((c, i) => h('th', { class: isNum(c) ? 'n' : '' },` ).
    a( `      onSort ? h('button', { title: 'Nach dieser Spalte sortieren', onclick: () => onSort(i + 1) }, colTitle(c` ).
    n( `)) : colTitle(c), c.f ? h('small', {}, ``${c.tab}-${c.f}``) : null)))),` ).
    a( `    h('tbody', {}, r.rows.map((row) => h('tr', {}, row.map((v, i) => h('td', { class: isNum(r.columns[i]) ? 'n` ).
    n( `' : '' }, fmt(r.columns[i], v)))))))),` ).
    a( `    r.more ? h('p', { class: 'muted small' }, ``Es gibt mehr Zeilen. Gezeigt sind die ersten ${nf(0).format(r.r` ).
    n( `ows.length)}.``) : null);` ).
    n( `}` ).
    n( `` ).
    n( `/* ---------- Gemeinsame Bausteine der Monitore ---------- */` ).
    a( `ICON.warning = '<svg width="14" height="14" viewBox="0 0 14 14" aria-hidden="true"><path d="M7 .8l6.6 12H.4z" ` ).
    n( `fill="#fbb315"/><path d="M7 5v4M7 10.4v1.2" stroke="#3b2a00" stroke-width="1.6"/></svg>';` ).
    a( `ICON.info = '<svg width="14" height="14" viewBox="0 0 14 14" aria-hidden="true"><circle cx="7" cy="7" r="7" fi` ).
    n( `ll="#5a6478"/><path d="M7 6v4.4M7 3.4v1.4" stroke="#fff" stroke-width="1.6"/></svg>';` ).
    n( `const state = { info: null, werk: '' };` ).
    n( `const D = {` ).
    n( `  iso: (v) => String(v == null ? '' : v).replace(/-/g, ''),` ).
    n( `  ok: (v) => !/^0*$/.test(D.iso(v)),` ).
    a( `  date: (v) => { const s = D.iso(v); return new Date(Number(s.slice(0, 4)), Number(s.slice(4, 6)) - 1, Number(` ).
    n( `s.slice(6, 8))); },` ).
    a( `  str: (d) => ``${d.getFullYear()}${String(d.getMonth() + 1).padStart(2, '0')}${String(d.getDate()).padStart(2,` ).
    n( ` '0')}``,` ).
    n( `  plus: (days) => { const d = new Date(); d.setDate(d.getDate() + days); return D.str(d); },` ).
    n( `  days: (v) => Math.round((D.date(v) - D.date(today())) / 864e5),   // Tage bis zum Datum, negativ = vorbei` ).
    n( `  fmt: (v) => fmt({ dt: 'DATS' }, v),` ).
    n( `};` ).
    a( `const strip = (v) => { const s = String(v == null ? '' : v); return /^0+\d/.test(s) && /^\d+$/.test(s) ? s.rep` ).
    n( `lace(/^0+/, '') : s; };` ).
    n( `const num = (v, dec = 0) => nf(dec).format(Number(v) || 0);` ).
    n( `const pct = (a, b) => (b ? ``${nf(1).format(a / b * 100)} %`` : '–');` ).
    n( `const werkFilt = (feld, a) => (state.werk ? [F(feld, 'EQ', state.werk, a)] : []);` ).
    n( `async function rows(q) { return (await runQuery({ maxrows: 5000, ...q })).rows; }` ).
    n( `// Namen und Kurztexte nachschlagen. Scheitert das, läuft die Seite ohne Texte weiter.` ).
    n( `async function names(tab, key, text, keys, extra) {` ).
    n( `  const out = new Map(), list = [...new Set(keys.filter((k) => k && !/^0*$/.test(k)))];` ).
    n( `  for (let i = 0; i < list.length; i += 150) {` ).
    a( `    try { for (const r of await rows({ base: tab, cols: [C(key), C(text)], filt: [F(key, 'IN', list.slice(i, i` ).
    n( ` + 150).join(',')), ...(extra || [])] })) out.set(r[0], r[1]); } catch (e) { break; }` ).
    n( `  }` ).
    n( `  return out;` ).
    n( `}` ).
    n( `const langu = () => (state.info && state.info.langu) || 'D';` ).
    n( `const matNames = (keys) => names('MAKT', 'MATNR', 'MAKTX', keys, [F('SPRAS', 'EQ', langu())]);` ).
    n( `const liefNames = (keys) => names('LFA1', 'LIFNR', 'NAME1', keys);` ).
    n( `const mit = (key, map) => { const t = map.get(key); return t ? ``${strip(key)} · ${t}`` : strip(key); };` ).
    a( `function tile(label, value, hint) { return h('div', { class: 'card tile' }, h('div', { class: 'num' }, value),` ).
    n( ` h('div', { class: 'lbl' }, label), hint ? h('div', { class: 'hint' }, hint) : null); }` ).
    a( `function card(title, body, cls, tools) { return h('section', { class: 'card ' + (cls || '') }, h('div', { clas` ).
    n( `s: 'card-h' }, h('h2', {}, title), tools ? h('div', { class: 'tools' }, tools) : null), body); }` ).
    n( `const busy = (text) => h('div', { class: 'muted' }, h('span', { class: 'spin' }), ' ', text || 'lädt …');` ).
    n( `const errBox = (e) => h('div', { class: 'msg err', role: 'alert' }, (e && e.message) || String(e));` ).
    n( `const badge = (tone, text) => h('span', { class: 'badge' }, h('span', { html: ICON[tone] || '' }), text);` ).
    n( `// Füllt einen Bereich, sobald die Daten da sind. Ein Fehler bleibt auf diesen Bereich begrenzt.` ).
    n( `function fill(el, fn) {` ).
    n( `  el.replaceChildren(busy());` ).
    a( `  Promise.resolve().then(fn).then((x) => el.replaceChildren(...[x].flat(9).filter(Boolean)), (e) => el.replace` ).
    n( `Children(errBox(e)));` ).
    n( `  return el;` ).
    n( `}` ).
    a( `// Tabelle aus eigenen Zeilen. cols = [{ t: Titel, v: (zeile) => Wert, n: Zahl?, f: (wert, zeile) => Anzeige, ` ).
    n( `s: SAP-Feld }]` ).
    n( `function grid(cols, data, opt = {}) {` ).
    n( `  if (!data.length) return h('div', { class: 'msg' }, opt.empty || 'Keine Daten.');` ).
    n( `  let sort = opt.sort || null;` ).
    n( `  const box = h('div', {}), max = opt.max || 200;` ).
    n( `  const draw = () => {` ).
    n( `    let list = data;` ).
    a( `    if (sort) { const c = cols[sort.i]; list = [...data].sort((a, b) => { const x = c.v(a), y = c.v(b); return` ).
    n( ` (x < y ? -1 : x > y ? 1 : 0) * (sort.desc ? -1 : 1); }); }` ).
    n( `    box.replaceChildren(h('div', { class: 'scroll', tabindex: '0' }, h('table', {},` ).
    a( `      h('thead', {}, h('tr', {}, cols.map((c, i) => h('th', { class: c.n ? 'n' : '', 'aria-sort': sort && sort` ).
    n( `.i === i ? (sort.desc ? 'descending' : 'ascending') : null },` ).
    a( `        h('button', { title: 'Nach dieser Spalte sortieren', onclick: () => { sort = { i, desc: sort && sort.i` ).
    n( ` === i ? !sort.desc : !!c.n }; draw(); } }, c.t), c.s ? h('small', {}, c.s) : null)))),` ).
    n( `      h('tbody', {}, list.slice(0, max).map((r) => h('tr', {}, cols.map((c, i) => {` ).
    n( `        const v = c.v(r), shown = c.f ? c.f(v, r) : v;` ).
    a( `        return h('td', { class: c.n ? 'n' : '' }, opt.onrow && i === 0 ? h('button', { class: 'link', onclick:` ).
    n( ` () => opt.onrow(r) }, shown) : shown);` ).
    n( `      })))))),` ).
    a( `      list.length > max ? h('p', { class: 'muted small' }, ``Gezeigt sind die ersten ${max} von ${num(list.leng` ).
    n( `th)} Zeilen.``) : '');` ).
    n( `  };` ).
    n( `  draw();` ).
    n( `  return box;` ).
    n( `}` ).
    n( `const head = (title, sub) => [h('h1', {}, title), h('p', { class: 'sub' }, sub)];` ).
    n( `function werkFeld(onApply) {` ).
    a( `  const inp = h('input', { id: 'f-werk', size: 6, maxlength: 4, placeholder: 'alle', value: state.werk, onkeyd` ).
    n( `own: (e) => { if (e.key === 'Enter') { state.werk = inp.value.trim().toUpperCase(); onApply(); } } });` ).
    a( `  return [h('label', { class: 'f', for: 'f-werk' }, 'Werk', inp), () => { state.werk = inp.value.trim().toUppe` ).
    n( `rCase(); }];` ).
    n( `}` ).
    n( `// Seitenrahmen: Navigation links, Ansicht rechts` ).
    n( `async function start(views) {` ).
    n( `  const nav = $('#nav'), main = $('#view');` ).
    n( `  state.show = (id, arg) => {` ).
    n( `    const v = views.find((x) => x.id === id);` ).
  ENDMETHOD.

  METHOD p3.
    a( `    for (const b of nav.children) b.dataset.id === (v.nav || id) ? b.setAttribute('aria-current', 'page') : b.` ).
    n( `removeAttribute('aria-current');` ).
    n( `    main.replaceChildren(); v.draw(main, arg); scrollTo(0, 0);` ).
    n( `  };` ).
    a( `  views.filter((v) => !v.nav).forEach((v) => nav.append(h('button', { 'data-id': v.id, onclick: () => state.sh` ).
    n( `ow(v.id) }, v.t)));` ).
    a( `  try { state.info = await api('info'); $('#sys').textContent = ``SAP ${state.info.system} · Mandant ${state.in` ).
    n( `fo.client} · ${state.info.user}``; } catch (e) { $('#sys').textContent = e.message; }` ).
    n( `  state.show(views[0].id);` ).
    n( `}` ).
    n( `` ).
    n( `/* ---------- Regelkarten und Prozessfähigkeit ---------- */` ).
    a( `// Ein Sollwert 0 zählt nur, wenn er zwischen den Toleranzgrenzen liegt; sonst ist er im Prüfplan nicht gepfle` ).
    n( `gt` ).
    a( `const sollwert = (s, ob, un) => (s ? s : (ob != null || un != null) && (un == null || un <= 0) && (ob == null ` ).
    n( `|| ob >= 0) ? 0 : null);` ).
    n( `const S = { ab: D.plus(-730), liste: null };` ).
    n( `const NS = 'http://www.w3.org/2000/svg';` ).
    a( `const sv = (tag, attrs, ...kids) => { const e = document.createElementNS(NS, tag); for (const [k, v] of Object` ).
    a( `.entries(attrs || {})) if (v != null) e.setAttribute(k, v); for (const c of kids.flat()) if (c != null) e.appe` ).
    n( `nd(c.nodeType ? c : document.createTextNode(c)); return e; };` ).
    a( `const MERK = { tab: 'QAMV', alias: 'T2', kind: 'I', cond: [{ la: 'T1', lf: 'PRUEFLOS', rf: 'PRUEFLOS' }, { la:` ).
    n( ` 'T1', lf: 'VORGLFNR', rf: 'VORGLFNR' }, { la: 'T1', lf: 'MERKNR', rf: 'MERKNR' }] };` ).
    n( `const LOS = { tab: 'QALS', alias: 'T3', kind: 'I', cond: [{ la: 'T1', lf: 'PRUEFLOS', rf: 'PRUEFLOS' }] };` ).
    n( `const rahmen = () => [F('ENSTEHDAT', 'GE', S.ab, 'T3'), ...werkFilt('WERK', 'T3')];` ).
    n( `function leiste(id) {` ).
    n( `  const [werk, lesen] = werkFeld(() => { S.liste = null; state.show(id); });` ).
    a( `  const ab = h('input', { id: 'f-ab', type: 'date', value: ``${S.ab.slice(0, 4)}-${S.ab.slice(4, 6)}-${S.ab.sli` ).
    n( `ce(6)}`` });` ).
    a( `  return h('div', { class: 'bar' }, werk, h('label', { class: 'f', for: 'f-ab' }, 'Prüflose ab', ab), h('butto` ).
    a( `n', { class: 'btn p', onclick: () => { lesen(); if (ab.value) S.ab = ab.value.replace(/-/g, ''); S.liste = nul` ).
    n( `l; state.show(id); } }, 'Anwenden'));` ).
    n( `}` ).
    n( `function auswahl(main) {` ).
    n( `  const body = h('div', {});` ).
    a( `  main.append(...head('Regelkarten', 'Messwerte je Merkmal und Material als Verlauf, mit Eingriffsgrenzen, Tol` ).
    a( `eranzen und Prozessfähigkeit. Grundlage sind die Mittelwerte der Prüflose. Gelesen wird direkt aus SAP, geände` ).
    n( `rt wird nichts.'), leiste('start'), body);` ).
    n( `  fill(body, async () => {` ).
    n( `    if (!S.liste) {` ).
    n( `      // Messende Merkmale erkennt die Seite an der Maßeinheit` ).
    a( `      const r = await rows({ base: 'QAMR', joins: [MERK, LOS], cols: [C('MATNR', '', 'T3'), C('VERWMERKM', '',` ).
    a( ` 'T2'), C('KURZTEXT', '', 'T2'), N()], filt: [F('MASSEINHSW', 'FILLED', '', 'T2'), ...rahmen()], sort: [{ col:` ).
    n( ` 4, desc: true }] });` ).
    n( `      S.liste = { r, mn: await matNames(r.map((x) => x[0])) };` ).
    n( `    }` ).
    n( `    const { r, mn } = S.liste;` ).
    a( `    return card('Merkmal wählen', [grid([{ t: 'Merkmal', v: (x) => x[2] || x[1], s: 'QAMV-KURZTEXT' }, { t: 'S` ).
    a( `tammprüfmerkmal', v: (x) => x[1] || '', s: 'QAMV-VERWMERKM' }, { t: 'Material', v: (x) => x[0], f: (v) => mit(` ).
    n( `v, mn), s: 'QALS-MATNR' }, { t: 'Prüflose mit Ergebnis', v: (x) => x[3], n: 1 }], r,` ).
    a( `      { onrow: (x) => state.show('karte', { matnr: x[0], mic: x[1], text: x[2], mat: mit(x[0], mn) }), empty: ` ).
    n( `'Im Zeitraum gibt es keine Ergebnisse zu messenden Merkmalen.' }),` ).
    a( `    h('p', { class: 'note' }, 'Ein Klick auf das Merkmal öffnet die Regelkarte. Sinnvoll sind Reihen ab etwa 2` ).
    n( `0 Prüflosen.')], 'wide');` ).
    n( `  });` ).
    n( `}` ).
    n( `// Kennwerte der Reihe: Mittel, Streuung, Eingriffsgrenzen, Fähigkeit, Auffälligkeiten` ).
    n( `function rechne(p, spez) {` ).
    n( `  const n = p.length, x = p.map((q) => q.mw), mittel = x.reduce((s, v) => s + v, 0) / n;` ).
    a( `  const mr = x.slice(1).map((v, i) => Math.abs(v - x[i])), sigX = mr.length ? mr.reduce((s, v) => s + v, 0) / ` ).
    n( `mr.length / 1.128 : 0;` ).
    a( `  const varianzen = p.map((q) => q.varianz).filter((v) => v > 0), sigW = varianzen.length >= n / 2 ? Math.sqrt` ).
    n( `(varianzen.reduce((s, v) => s + v, 0) / varianzen.length) : 0;` ).
    a( `  const k = { n, mittel, sigX, oeg: mittel + 3 * sigX, ueg: mittel - 3 * sigX, sigW, sig: sigW || sigX, ausLos` ).
    n( `en: !sigW };` ).
    a( `  if (spez.ob != null && spez.un != null && k.sig > 0) { k.cp = (spez.ob - spez.un) / (6 * k.sig); k.cpk = Mat` ).
    n( `h.min(spez.ob - mittel, mittel - spez.un) / (3 * k.sig); }` ).
    a( `  else if (k.sig > 0 && (spez.ob != null || spez.un != null)) k.cpk = (spez.ob != null ? spez.ob - mittel : mi` ).
    n( `ttel - spez.un) / (3 * k.sig);` ).
    n( `  const merke = (i, grund) => { (p[i].auff = p[i].auff || []).push(grund); };` ).
    a( `  p.forEach((q, i) => { delete q.auff; if (sigX && (q.mw > k.oeg || q.mw < k.ueg)) merke(i, 'außerhalb der Ein` ).
    a( `griffsgrenzen'); if ((spez.ob != null && q.mw > spez.ob) || (spez.un != null && q.mw < spez.un)) merke(i, 'auß` ).
    n( `erhalb der Toleranz'); });` ).
    n( `  for (let i = 6; i < n; i++) {` ).
    n( `    const f = x.slice(i - 6, i + 1);` ).
    a( `    if (f.every((v) => v > mittel) || f.every((v) => v < mittel)) merke(i, '7 Werte in Folge auf einer Seite d` ).
    n( `es Mittelwerts');` ).
    a( `    if (f.every((v, j) => j === 0 || v > f[j - 1]) || f.every((v, j) => j === 0 || v < f[j - 1])) merke(i, '7 ` ).
    n( `Werte in Folge steigend oder fallend');` ).
    n( `  }` ).
    n( `  return k;` ).
    n( `}` ).
    n( `function zeichne(p, k, spez, fz) {` ).
    a( `  const W = 960, Hh = 340, l = 62, r = 128, t = 16, b = 34, werte = [...p.map((q) => q.mw), k.oeg, k.ueg, ...(` ).
    n( `spez.ob != null ? [spez.ob] : []), ...(spez.un != null ? [spez.un] : [])];` ).
    a( `  let lo = Math.min(...werte), hi = Math.max(...werte); const pad = (hi - lo || Math.abs(hi) || 1) * 0.08; lo ` ).
    n( `-= pad; hi += pad;` ).
    a( `  const X = (i) => l + (p.length === 1 ? 0.5 : i / (p.length - 1)) * (W - l - r), Y = (v) => t + (hi - v) / (h` ).
    n( `i - lo) * (Hh - t - b);` ).
    a( `  const g = sv('svg', { class: 'chart', viewBox: ``0 0 ${W} ${Hh}``, role: 'img', 'aria-label': ``Regelkarte mit ` ).
    n( `${p.length} Prüflosen. Die Werte stehen in der Tabelle darunter.`` });` ).
    a( `  for (let i = 0; i <= 4; i++) { const v = lo + (hi - lo) * i / 4; g.append(sv('line', { x1: l, x2: W - r, y1:` ).
    n( ` Y(v), y2: Y(v), stroke: '#edf1f8' }), sv('text', { x: l - 8, y: Y(v) + 4, 'text-anchor': 'end' }, fz(v))); }` ).
    a( `  const linien = [['Mittel', k.mittel, '#5a6478', ''], ['OEG', k.oeg, '#5a6478', '6 4'], ['UEG', k.ueg, '#5a64` ).
    n( `78', '6 4']];` ).
    a( `  if (spez.ob != null) linien.push(['OTG', spez.ob, '#dc3c3d', '2 3']); if (spez.un != null) linien.push(['UTG` ).
    a( `', spez.un, '#dc3c3d', '2 3']); if (spez.soll != null) linien.push(['Soll', spez.soll, '#0aac23', '10 3 2 3'])` ).
    n( `;` ).
    a( `  linien.forEach(([, v, farbe, strich]) => g.append(sv('line', { x1: l, x2: W - r, y1: Y(v), y2: Y(v), stroke:` ).
    n( ` farbe, 'stroke-width': 1.5, 'stroke-dasharray': strich || null })));` ).
    n( `  // Beschriftung rechts, übereinanderliegende Texte auseinanderziehen` ).
    n( `  const lab = linien.map(([name, v]) => ({ name, v, y: Y(v) })).sort((a, c) => a.y - c.y);` ).
    n( `  for (let i = 1; i < lab.length; i++) if (lab[i].y - lab[i - 1].y < 14) lab[i].y = lab[i - 1].y + 14;` ).
    a( `  lab.forEach((x) => g.append(sv('text', { x: W - r + 8, y: x.y + 4, class: 'lab' }, ``${x.name} ${fz(x.v)}``)))` ).
    n( `;` ).
    a( `  g.append(sv('polyline', { points: p.map((q, i) => ``${X(i).toFixed(1)},${Y(q.mw).toFixed(1)}``).join(' '), fil` ).
    n( `l: 'none', stroke: '#0851fd', 'stroke-width': 2 }));` ).
    n( `  p.forEach((q, i) => {` ).
    a( `    const x = X(i), y = Y(q.mw), tipp = ``Prüflos ${strip(q.los)} · ${D.fmt(q.datum)} · ${fz(q.mw)}${q.auff ? '` ).
    n( ` · ' + q.auff.join(', ') : ''}``;` ).
    a( `    const m = q.auff ? sv('path', { d: ``M${x} ${y - 7}L${x + 6.5} ${y + 5}L${x - 6.5} ${y + 5}Z``, fill: '#dc3c` ).
    a( `3d', stroke: '#fff', 'stroke-width': 1.5 }) : sv('circle', { cx: x, cy: y, r: 4, fill: '#0851fd', stroke: '#ff` ).
    n( `f', 'stroke-width': 1.5 });` ).
    n( `    g.append(hover(m, tipp));` ).
    n( `  });` ).
    a( `  [0, Math.floor((p.length - 1) / 2), p.length - 1].filter((v, i, a) => a.indexOf(v) === i).forEach((i) => g.a` ).
    a( `ppend(sv('text', { x: X(i), y: Hh - 10, 'text-anchor': i === 0 ? 'start' : i === p.length - 1 ? 'end' : 'middl` ).
    n( `e' }, D.fmt(p[i].datum))));` ).
    n( `  return g;` ).
    n( `}` ).
    a( `const urteil = (c) => (c == null ? null : c >= 1.33 ? badge('good', 'fähig') : c >= 1 ? badge('warning', 'bedi` ).
    n( `ngt fähig') : badge('critical', 'nicht fähig'));` ).
    n( `function karte(main, w) {` ).
    n( `  const body = h('div', {});` ).
    a( `  main.append(h('button', { class: 'link back', onclick: () => state.show('start') }, '← Alle Merkmale'), ...h` ).
    a( `ead(``${w.text || w.mic}``, ``Material ${w.mat} · Prüflose seit ${D.fmt(S.ab)}${state.werk ? ' · Werk ' + state.w` ).
    n( `erk : ''}``), body);` ).
    n( `  fill(body, async () => {` ).
    a( `    const filt = [F('MATNR', 'EQ', w.matnr, 'T3'), w.mic ? F('VERWMERKM', 'EQ', w.mic, 'T2') : F('KURZTEXT', '` ).
    a( `EQ', w.text, 'T2'), F('MASSEINHSW', 'FILLED', '', 'T2'), ...rahmen()], q = { base: 'QAMR', joins: [MERK, LOS],` ).
    n( ` filt, sort: [{ col: 2, desc: true }, { col: 1, desc: true }], maxrows: 200 };` ).
    n( `    const kern = [C('PRUEFLOS'), C('ENSTEHDAT', '', 'T3'), C('MITTELWERT'), C('MBEWERTG')];` ).
    n( `    let r, voll = true;` ).
    n( `    // Mit Toleranzen und Streuung lesen; kennt das System eines der Felder nicht, reicht der Mittelwert` ).
    a( `    try { r = await rows({ ...q, cols: [...kern, C('VARIANZ'), C('ANZWERTG'), C('SOLLWERT', '', 'T2'), C('TOLE` ).
    a( `RANZOB', '', 'T2'), C('TOLERANZUN', '', 'T2'), C('TOLOBNI', '', 'T2'), C('TOLUNNI', '', 'T2'), C('MASSEINHSW',` ).
    n( ` '', 'T2'), C('STELLEN', '', 'T2')] }); }` ).
    n( `    catch (e) { voll = false; r = await rows({ ...q, cols: kern }); }` ).
    a( `    if (!r.length) return h('div', { class: 'msg' }, 'Im Zeitraum gibt es keine Ergebnisse zu diesem Merkmal.'` ).
    n( `);` ).
    n( `    r.reverse();` ).
    a( `    const p = r.map((x) => ({ los: x[0], datum: D.iso(x[1]), mw: Number(x[2]), bew: x[3], varianz: voll ? Numb` ).
    n( `er(x[4]) || 0 : 0, anz: voll ? Number(x[5]) || 0 : 0 })), z = r[r.length - 1];` ).
    a( `    const spez = voll ? { soll: sollwert(Number(z[6]), z[9] ? Number(z[7]) : null, z[10] ? Number(z[8]) : null` ).
    a( `), ob: z[9] ? Number(z[7]) : null, un: z[10] ? Number(z[8]) : null, einh: z[11] || '', st: Math.min(Number(z[1` ).
    n( `2]) || 2, 4) } : { soll: null, ob: null, un: null, einh: '', st: 2 };` ).
    a( `    const fz = (v) => nf(Math.min(spez.st + 1, 5)).format(v), k = rechne(p, spez), auff = p.filter((x) => x.au` ).
    n( `ff);` ).
    a( `    return [h('div', { class: 'sum' }, tile('Prüflose', num(k.n), k.n < 20 ? 'wenig Daten: Kennwerte mit Vorsi` ).
    a( `cht lesen' : null), tile('Mittelwert', ``${fz(k.mittel)}${spez.einh ? ' ' + spez.einh : ''}``, spez.soll != null` ).
    n( ` ? ``Soll ${fz(spez.soll)}`` : null),` ).
    a( `      tile('Streuung', fz(k.sig), k.ausLosen ? 'aus den Mittelwerten der Lose' : 'innerhalb der Lose'), tile('` ).
    a( `Cp', k.cp == null ? '–' : num(k.cp, 2), k.cp == null ? 'braucht beide Toleranzgrenzen' : urteil(k.cp)), tile('` ).
    n( `Cpk', k.cpk == null ? '–' : num(k.cpk, 2), k.cpk == null ? 'braucht eine Toleranzgrenze' : urteil(k.cpk)),` ).
    a( `      tile('Auffällige Prüflose', num(auff.length), auff.length ? 'als Dreieck in der Karte' : 'keine Regelver` ).
    n( `letzung')),` ).
    a( `    h('div', { class: 'grid' }, card('Regelkarte der Mittelwerte', [zeichne(p, k, spez, fz), h('div', { class:` ).
    a( ` 'legende' }, h('span', {}, 'OEG, UEG: Eingriffsgrenzen, drei Streuungen um den Mittelwert'), h('span', {}, 'O` ).
    n( `TG, UTG: Toleranzgrenzen aus dem Prüfplan'), h('span', {}, 'Dreieck: auffälliges Prüflos'))], 'wide'),` ).
    a( `      card('Auffälligkeiten', grid([{ t: 'Prüflos', v: (x) => x.los, f: strip }, { t: 'Datum', v: (x) => x.dat` ).
    a( `um, f: (v) => D.fmt(v) }, { t: 'Mittelwert', v: (x) => x.mw, n: 1, f: fz }, { t: 'Grund', v: (x) => x.auff.joi` ).
    a( `n(', ') }], auff, { sort: { i: 1, desc: true }, empty: 'Keine Auffälligkeit: kein Wert außerhalb der Grenzen, ` ).
    n( `kein Lauf und kein Trend.' })),` ).
    a( `      card('So wird gerechnet', h('dl', { class: 'kv' }, h('dt', {}, 'Eingriffsgrenzen'), h('dd', {}, 'Mittelw` ).
    a( `ert ± 3 Streuungen. Die Streuung der Mittelwerte kommt aus der mittleren Spannweite aufeinanderfolgender Prüfl` ).
    n( `ose.'),` ).
    a( `        h('dt', {}, 'Cp und Cpk'), h('dd', {}, k.ausLosen ? 'Toleranz geteilt durch die Streuung der Losmittel` ).
    a( `werte. Das ist eine Näherung, weil die Streuung innerhalb der Lose nicht vorliegt.' : 'Toleranz geteilt durch ` ).
    n( `die Streuung innerhalb der Prüflose (QAMR-VARIANZ).'),` ).
    a( `        h('dt', {}, 'Urteil'), h('dd', {}, 'ab 1,33 fähig, von 1,00 bis 1,33 bedingt fähig, darunter nicht fäh` ).
    n( `ig.'))),` ).
    a( `      card('Alle Prüflose der Reihe', grid([{ t: 'Prüflos', v: (x) => x.los, f: strip, s: 'QAMR-PRUEFLOS' }, {` ).
    a( ` t: 'Datum', v: (x) => x.datum, f: (v) => D.fmt(v), s: 'QALS-ENSTEHDAT' }, { t: 'Mittelwert', v: (x) => x.mw, ` ).
    n( `n: 1, f: fz, s: 'QAMR-MITTELWERT' },` ).
    a( `        { t: 'Streuung im Los', v: (x) => Math.sqrt(x.varianz), n: 1, f: (v) => (v ? fz(v) : '–') }, { t: 'Mes` ).
    a( `swerte', v: (x) => x.anz, n: 1, f: (v) => (v ? num(v) : '–') }, { t: 'Bewertung', v: (x) => x.bew, f: (v) => (` ).
    a( `v === 'A' ? badge('good', 'Annahme') : v === 'R' ? badge('critical', 'Rückweisung') : v || '–') }], p, { sort:` ).
    n( ` { i: 1, desc: true } }), 'wide'))];` ).
    n( `  });` ).
    n( `}` ).
    n( `start([{ id: 'start', t: 'Merkmale', draw: auswahl }, { id: 'karte', nav: 'start', draw: karte }]);` ).
    n( `</script>` ).
    n( `</body>` ).
    n( `</html>` ).
    n( `` ).
  ENDMETHOD.

ENDCLASS.
