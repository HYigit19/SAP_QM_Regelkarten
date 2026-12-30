// Demo-Server ohne SAP: liefert die Seite und dieselbe Schnittstelle wie der SAP-Dienst,
// aber mit erfundenen Beispieldaten. Zum Entwickeln und Vorführen.
// Aufruf im Ordner web:  node werkzeuge/demo-server.mjs   ->  http://localhost:8090/
import http from 'node:http';
import fs from 'node:fs';

const PORT = Number(process.env.PORT || 8090);
let seed = 7; const rnd = () => (seed = (seed * 16807) % 2147483647) / 2147483647;
const pick = (a) => a[Math.floor(rnd() * a.length)], pad = (n, l) => String(n).padStart(l, '0');
const day = (back) => { const d = new Date(Date.UTC(2026, 11, 20) - Math.floor(back) * 864e5); return d.toISOString().slice(0, 10).replace(/-/g, ''); };
// Feld: [Name, Text, Schlüssel, Typ, Länge, Dezimalen, Konvertierung]
const T = {
  QALS: { t: 'Prüflos', f: [['PRUEFLOS', 'Prüflos', 1, 'NUMC', 12, 0, 'ALPHA'], ['WERK', 'Werk', 0, 'CHAR', 4], ['ART', 'Prüfart', 0, 'CHAR', 8], ['MATNR', 'Material', 0, 'CHAR', 40, 0, 'MATN1'], ['ENSTEHDAT', 'Erstellt am', 0, 'DATS', 8], ['LOSMENGE', 'Prüflosmenge', 0, 'QUAN', 13, 3], ['MENGENEINH', 'Mengeneinheit', 0, 'UNIT', 3], ['KTEXTLOS', 'Kurztext', 0, 'CHAR', 40], ['LIFNR', 'Lieferant', 0, 'CHAR', 10, 0, 'ALPHA'], ['CHARG', 'Charge', 0, 'CHAR', 10], ['OBJNR', 'Objektnummer', 0, 'CHAR', 22], ['STAT35', 'VE getroffen', 0, 'CHAR', 1], ['LMENGEZUB', 'Zu buchende Menge', 0, 'QUAN', 13, 3]], r: [] },
  QAVE: { t: 'Verwendungsentscheid', f: [['PRUEFLOS', 'Prüflos', 1, 'NUMC', 12, 0, 'ALPHA'], ['KZART', 'Art des Entscheids', 1, 'CHAR', 1], ['VCODEGRP', 'Codegruppe', 0, 'CHAR', 8], ['VCODE', 'VE-Code', 0, 'CHAR', 4], ['VBEWERTUNG', 'Bewertung', 0, 'CHAR', 1], ['VDATUM', 'Datum VE', 0, 'DATS', 8]], r: [] },
  QAMV: { t: 'Merkmal zum Prüflos', f: [['PRUEFLOS', 'Prüflos', 1, 'NUMC', 12, 0, 'ALPHA'], ['VORGLFNR', 'Vorgang', 1, 'NUMC', 8], ['MERKNR', 'Merkmal', 1, 'NUMC', 4], ['VERWMERKM', 'Stammprüfmerkmal', 0, 'CHAR', 8], ['KURZTEXT', 'Kurztext', 0, 'CHAR', 40]], r: [] },
  QAMR: { t: 'Merkmalsergebnis', f: [['PRUEFLOS', 'Prüflos', 1, 'NUMC', 12, 0, 'ALPHA'], ['VORGLFNR', 'Vorgang', 1, 'NUMC', 8], ['MERKNR', 'Merkmal', 1, 'NUMC', 4], ['MBEWERTG', 'Bewertung', 0, 'CHAR', 1], ['MITTELWERT', 'Mittelwert', 0, 'FLTP', 16, 16]], r: [] },
  QMEL: { t: 'Qualitätsmeldung', f: [['QMNUM', 'Meldung', 1, 'CHAR', 12, 0, 'ALPHA'], ['QMART', 'Meldungsart', 0, 'CHAR', 2], ['QMTXT', 'Beschreibung', 0, 'CHAR', 40], ['MATNR', 'Material', 0, 'CHAR', 40, 0, 'MATN1'], ['MAWERK', 'Werk', 0, 'CHAR', 4], ['ERDAT', 'Angelegt am', 0, 'DATS', 8], ['PRIOK', 'Priorität', 0, 'CHAR', 1], ['QMDAB', 'Abschluss am', 0, 'DATS', 8], ['PRUEFLOS', 'Prüflos', 0, 'NUMC', 12, 0, 'ALPHA'], ['LTRMN', 'Gewünschtes Ende', 0, 'DATS', 8], ['LIFNUM', 'Lieferant', 0, 'CHAR', 10, 0, 'ALPHA']], r: [] },
  QMFE: { t: 'Fehlerposition', f: [['QMNUM', 'Meldung', 1, 'CHAR', 12, 0, 'ALPHA'], ['FENUM', 'Position', 1, 'NUMC', 4], ['FEGRP', 'Fehlergruppe', 0, 'CHAR', 8], ['FECOD', 'Fehlerart', 0, 'CHAR', 4], ['FETXT', 'Fehlertext', 0, 'CHAR', 40], ['ANZFEHLER', 'Anzahl Fehler', 0, 'QUAN', 7, 0]], r: [] },
  QMSM: { t: 'Maßnahme', f: [['QMNUM', 'Meldung', 1, 'CHAR', 12, 0, 'ALPHA'], ['MANUM', 'Maßnahme', 1, 'NUMC', 4], ['MNGRP', 'Maßnahmengruppe', 0, 'CHAR', 8], ['MNCOD', 'Maßnahmencode', 0, 'CHAR', 4], ['MATXT', 'Text', 0, 'CHAR', 40], ['PETER', 'Geplantes Ende', 0, 'DATS', 8], ['ERLDAT', 'Erledigt am', 0, 'DATS', 8], ['ERNAM', 'Angelegt von', 0, 'CHAR', 12], ['KZLOESCH', 'Löschkennzeichen', 0, 'CHAR', 1], ['ERDAT', 'Angelegt am', 0, 'DATS', 8]], r: [] },
  PLKO: { t: 'Plankopf', f: [['PLNTY', 'Plantyp', 1, 'CHAR', 1], ['PLNNR', 'Plangruppe', 1, 'CHAR', 8], ['PLNAL', 'Zähler', 1, 'CHAR', 2], ['KTEXT', 'Kurztext', 0, 'CHAR', 40], ['WERKS', 'Werk', 0, 'CHAR', 4], ['VERWE', 'Verwendung', 0, 'CHAR', 3], ['STATU', 'Status', 0, 'CHAR', 3], ['DATUV', 'Gültig ab', 0, 'DATS', 8], ['ANDAT', 'Angelegt am', 0, 'DATS', 8], ['ANNAM', 'Angelegt von', 0, 'CHAR', 12], ['LOEKZ', 'Löschkennzeichen', 0, 'CHAR', 1]], r: [] },
  PLMK: { t: 'Planmerkmal', f: [['PLNTY', 'Plantyp', 1, 'CHAR', 1], ['PLNNR', 'Plangruppe', 1, 'CHAR', 8], ['PLNKN', 'Knoten', 1, 'NUMC', 8], ['MERKNR', 'Merkmal', 1, 'NUMC', 4], ['VERWMERKM', 'Stammprüfmerkmal', 0, 'CHAR', 8], ['KURZTEXT', 'Kurztext', 0, 'CHAR', 40], ['LOEKZ', 'Löschkennzeichen', 0, 'CHAR', 1], ['PMETHODE', 'Prüfmethode', 0, 'CHAR', 8], ['QPMK_ZAEHL', 'Werk Stammprüfmerkmal', 0, 'CHAR', 4], ['MKVERSION', 'Version', 0, 'CHAR', 6]], r: [] },
  MAPL: { t: 'Materialzuordnung zum Plan', f: [['MATNR', 'Material', 1, 'CHAR', 40, 0, 'MATN1'], ['WERKS', 'Werk', 1, 'CHAR', 4], ['PLNTY', 'Plantyp', 1, 'CHAR', 1], ['PLNNR', 'Plangruppe', 1, 'CHAR', 8], ['PLNAL', 'Zähler', 1, 'CHAR', 2], ['LOEKZ', 'Löschkennzeichen', 0, 'CHAR', 1]], r: [] },
  QPMK: { t: 'Stammprüfmerkmal', f: [['ZAEHLER', 'Werk', 1, 'CHAR', 4], ['MKMNR', 'Merkmal', 1, 'CHAR', 8], ['VERSION', 'Version', 1, 'CHAR', 6], ['SORTFELD', 'Suchfeld', 0, 'CHAR', 40], ['LOEKZ', 'Status', 0, 'CHAR', 1]], r: [] },
  TQ80: { t: 'Meldungsart', f: [['QMART', 'Meldungsart', 1, 'CHAR', 2], ['QMTYP', 'Meldungstyp', 0, 'CHAR', 2]], r: [{ QMART: 'Q1', QMTYP: '02' }, { QMART: 'Q2', QMTYP: '02' }, { QMART: 'Q3', QMTYP: '02' }, { QMART: 'F2', QMTYP: '02' }, { QMART: 'M1', QMTYP: '01' }] },
  PLPO: { t: 'Planvorgang', f: [['PLNTY', 'Plantyp', 1, 'CHAR', 1], ['PLNNR', 'Plangruppe', 1, 'CHAR', 8], ['PLNKN', 'Knoten', 1, 'NUMC', 8], ['VORNR', 'Vorgang', 0, 'CHAR', 4], ['LTXA1', 'Kurztext', 0, 'CHAR', 40], ['WERKS', 'Werk', 0, 'CHAR', 4], ['LOEKZ', 'Löschkennzeichen', 0, 'CHAR', 1]], r: [] },
  QMAT: { t: 'Prüfart am Material', f: [['ART', 'Prüfart', 1, 'CHAR', 8], ['MATNR', 'Material', 1, 'CHAR', 40, 0, 'MATN1'], ['WERKS', 'Werk', 1, 'CHAR', 4], ['AKTIV', 'Aktiv', 0, 'CHAR', 1], ['PPL', 'Prüfen mit Plan', 0, 'CHAR', 1]], r: [] },
  TQ32: { t: 'Prüfart zur Herkunft', f: [['HERKUNFT', 'Herkunft', 1, 'CHAR', 2], ['VARIANTE', 'Variante', 1, 'CHAR', 2], ['ART', 'Prüfart', 0, 'CHAR', 8]], r: [{ HERKUNFT: '01', VARIANTE: '01', ART: '01' }, { HERKUNFT: '03', VARIANTE: '01', ART: '03' }, { HERKUNFT: '04', VARIANTE: '01', ART: '04' }] },
  QINF: { t: 'Qualitätsinfosatz', f: [['MATNR', 'Material', 1, 'CHAR', 40, 0, 'MATN1'], ['LIEFERANT', 'Lieferant', 1, 'CHAR', 10, 0, 'ALPHA'], ['WERK', 'Werk', 1, 'CHAR', 4], ['FREI_DAT', 'Freigabe bis', 0, 'DATS', 8], ['SPERRFKT', 'Sperrfunktion', 0, 'CHAR', 2], ['LOEKZ', 'Löschkennzeichen', 0, 'CHAR', 1]], r: [] },
  JEST: { t: 'Objektstatus', f: [['OBJNR', 'Objektnummer', 1, 'CHAR', 22], ['STAT', 'Status', 1, 'CHAR', 5], ['INACT', 'Inaktiv', 0, 'CHAR', 1]], r: [] },
  MARD: { t: 'Lagerortbestand', f: [['MATNR', 'Material', 1, 'CHAR', 40, 0, 'MATN1'], ['WERKS', 'Werk', 1, 'CHAR', 4], ['LGORT', 'Lagerort', 1, 'CHAR', 4], ['INSME', 'Qualitätsprüfbestand', 0, 'QUAN', 13, 3]], r: [] },
  LFA1: { t: 'Lieferant', f: [['LIFNR', 'Lieferant', 1, 'CHAR', 10, 0, 'ALPHA'], ['NAME1', 'Name', 0, 'CHAR', 35], ['MCOD1', 'Suchname', 0, 'CHAR', 25]], r: [] },
  MAKT: { t: 'Materialkurztext', f: [['MATNR', 'Material', 1, 'CHAR', 40, 0, 'MATN1'], ['SPRAS', 'Sprache', 1, 'LANG', 1], ['MAKTX', 'Materialkurztext', 0, 'CHAR', 40]], r: [] },
};
const mats = Array.from({ length: 14 }, (_, i) => pad(50 + i * 3, 18)), werke = ['1010', '1010', '1010', '1710', '2010'];
const merk = ['Länge', 'Durchmesser', 'Härte', 'Oberfläche', 'Gewicht', 'Beschriftung', 'Verpackung'];
mats.forEach((m, i) => T.MAKT.r.push({ MATNR: m, SPRAS: 'D', MAKTX: `Bauteil ${String.fromCharCode(65 + i)}-${100 + i}` }));
for (let i = 1; i <= 420; i++) {
  const los = pad(10000000000 + i, 12), back = rnd() * 700, werk = pick(werke), rej = rnd() < 0.12;
  T.QALS.r.push({ PRUEFLOS: los, WERK: werk, ART: pick(['01', '01', '01', '04', '04', '89', '05']), MATNR: pick(mats), ENSTEHDAT: day(back), LOSMENGE: Math.round(rnd() * 900 + 10), MENGENEINH: 'ST', KTEXTLOS: `Prüflos ${i}` });
  if (back > 12) T.QAVE.r.push({ PRUEFLOS: los, VCODE: rej ? 'R1' : 'A1', VBEWERTUNG: rej ? 'R' : 'A', VDATUM: day(back - 5) });
  merk.slice(0, 3 + (i % 4)).forEach((k, n) => {
    T.QAMV.r.push({ PRUEFLOS: los, VORGLFNR: '00000001', MERKNR: pad((n + 1) * 10, 4), VERWMERKM: 'MK' + pad(n + 1, 4), KURZTEXT: k });
    T.QAMR.r.push({ PRUEFLOS: los, VORGLFNR: '00000001', MERKNR: pad((n + 1) * 10, 4), MBEWERTG: rnd() < (rej ? 0.4 : 0.04) + n * 0.01 ? 'R' : 'A', MITTELWERT: Math.round(rnd() * 1000) / 10 });
  });
}
for (let i = 1; i <= 160; i++) {
  const nr = pad(200000000 + i, 12), back = rnd() * 600, done = rnd() < 0.6;
  T.QMEL.r.push({ QMNUM: nr, QMART: pick(['Q1', 'Q2', 'Q2', 'Q3', 'F2']), QMTXT: pick(['Maß außer Toleranz', 'Kratzer auf Oberfläche', 'Falsche Beschriftung', 'Transportschaden', 'Fehlende Dokumente']), MATNR: pick(mats), MAWERK: pick(werke), ERDAT: day(back), PRIOK: pick(['1', '2', '2', '3', '']), QMDAB: done ? day(Math.max(back - 20, 0)) : '00000000', PRUEFLOS: '000000000000' });
  for (let f = 1; f <= 1 + (i % 3); f++) T.QMFE.r.push({ QMNUM: nr, FENUM: pad(f, 4), FEGRP: pick(['QM-MASS', 'QM-OBFL', 'QM-DOKU']), FECOD: pick(['0010', '0020', '0030']), ANZFEHLER: 1 + Math.floor(rnd() * 5) });
  for (let m = 1; m <= (i % 3); m++) { const erl = done || rnd() < 0.3; T.QMSM.r.push({ QMNUM: nr, MANUM: pad(m, 4), MNGRP: pick(['QM-SOF', 'QM-KOR', 'QM-VOR']), MNCOD: pick(['0010', '0020']), MATXT: pick(['Sortierung veranlassen', 'Lieferant informieren', '8D-Bericht anfordern', 'Prüfplan anpassen']), PETER: day(back - 30 - rnd() * 40), ERLDAT: erl ? day(Math.max(back - 25, 0)) : '00000000', ERNAM: pick(['MEIER', 'SCHULZ', 'YILMAZ']), KZLOESCH: '' }); }
}
for (let i = 1; i <= 60; i++) {
  const g = 'P' + pad(i, 7), werk = pick(werke);
  T.PLKO.r.push({ PLNTY: 'Q', PLNNR: g, PLNAL: '01', KTEXT: `Prüfplan ${i}`, WERKS: werk, VERWE: pick(['5', '5', '51', '3']), STATU: pick(['4', '4', '4', '1', '2']), DATUV: '20260101', ANDAT: day(rnd() * 500), ANNAM: pick(['MEIER', 'SCHULZ', 'YILMAZ']) });
  merk.slice(0, 2 + (i % 5)).forEach((k, n) => T.PLMK.r.push({ PLNTY: 'Q', PLNNR: g, PLNKN: '00000001', MERKNR: pad((n + 1) * 10, 4), VERWMERKM: 'MK' + pad(n + 1, 4), KURZTEXT: k }));
  T.MAPL.r.push({ MATNR: pick(mats), WERKS: werk, PLNTY: 'Q', PLNNR: g, PLNAL: '01' });
}
merk.forEach((k, n) => T.QPMK.r.push({ ZAEHLER: '1010', MKMNR: 'MK' + pad(n + 1, 4), VERSION: '000001', SORTFELD: k.toUpperCase(), LOEKZ: n === 5 ? '1' : '2' }));
// Weitere Beispieldaten: Lieferanten, Status, Bestände, Prüfeinstellungen
const lief = [['0000100001', 'Müller Metallbau GmbH'], ['0000100002', 'Schmidt Kunststofftechnik'], ['0000100003', 'Yilmaz Präzision AG'], ['0000100004', 'Nordwerk Guss']];
lief.forEach(([n, name]) => T.LFA1.r.push({ LIFNR: n, NAME1: name, MCOD1: name.toUpperCase().slice(0, 25) }));
const hatVe = new Set(T.QAVE.r.map((r) => r.PRUEFLOS));
T.QALS.r.forEach((r, i) => {
  Object.assign(r, { LIFNR: r.ART === '01' ? lief[i % 4][0] : '', CHARG: 'C' + pad(i % 37, 5), OBJNR: 'QL' + r.PRUEFLOS, STAT35: hatVe.has(r.PRUEFLOS) ? 'X' : '', LMENGEZUB: 0 });
  const st = (s) => T.JEST.r.push({ OBJNR: r.OBJNR, STAT: s, INACT: '' });
  if (i % 97 === 5) st('I0224');
  if (hatVe.has(r.PRUEFLOS)) { st('I0218'); if (i % 23 === 0) { st('I0203'); r.LMENGEZUB = 5; } else st('I0220'); st('I0002'); } else if (i % 41 === 0) st('I0001'); else { st('I0002'); st('I0203'); }
});
T.QAVE.r.forEach((r) => { r.VCODEGRP = 'VE-01'; r.KZART = 'L'; });
T.QAVE.r.slice(0, 30).forEach((r) => T.QAVE.r.push({ ...r, KZART: 'T', VBEWERTUNG: 'R' }));
T.QMEL.r.forEach((r, i) => { r.LIFNUM = r.QMART === 'Q2' ? lief[i % 4][0] : ''; r.LTRMN = i % 3 ? day(Number(r.ERDAT) % 60 + (i % 5) * 20 - 30) : '00000000'; });
T.QMFE.r.forEach((r) => { r.FETXT = ''; });
T.QMFE.r = T.QMFE.r.filter((r) => Number(r.QMNUM) % 9 !== 0);
T.QMSM.r.forEach((r) => { r.ERDAT = T.QMEL.r.find((m) => m.QMNUM === r.QMNUM).ERDAT; });
T.PLKO.r.forEach((r, i) => { r.LOEKZ = ''; T.PLPO.r.push({ PLNTY: 'Q', PLNNR: r.PLNNR, PLNKN: '00000001', VORNR: '0010', LTXA1: 'Prüfen', WERKS: r.WERKS, LOEKZ: '' }); if (i % 13 === 0) T.PLPO.r.push({ PLNTY: 'Q', PLNNR: r.PLNNR, PLNKN: '00000002', VORNR: '0020', LTXA1: 'Dokumentation', WERKS: r.WERKS, LOEKZ: '' }); });
T.PLMK.r.forEach((r, i) => Object.assign(r, { LOEKZ: '', PMETHODE: i % 4 ? 'PM' + pad(i % 6, 4) : '', QPMK_ZAEHL: '1010', MKVERSION: '000001' }));
T.MAPL.r.forEach((r) => { r.LOEKZ = ''; });
T.MAPL.r = T.MAPL.r.filter((r, i) => i % 11 !== 3);
mats.forEach((m, i) => { ['1010', '1710'].forEach((w, k) => { T.QMAT.r.push({ ART: '01', MATNR: m, WERKS: w, AKTIV: (i + k) % 5 ? 'X' : '', PPL: 'X' }); if (i % 4 === 0) T.QMAT.r.push({ ART: '03', MATNR: m, WERKS: w, AKTIV: 'X', PPL: 'X' }); T.MARD.r.push({ MATNR: m, WERKS: w, LGORT: '0001', INSME: (i * 7 + k) % 6 === 0 ? 40 + i : 0 }); });
  T.QINF.r.push({ MATNR: m, LIEFERANT: lief[i % 4][0], WERK: '1010', FREI_DAT: i % 4 === 0 ? day(20 + i) : '20281231', SPERRFKT: '', LOEKZ: '' }); });

// ---------- Zusätzliche Beispieldaten für die Monitore: Lieferant, Charge, Fristen, Dynamisierung, Messwerte ----------
const nF = (tab, ...f) => T[tab].f.push(...f);
nF('QALS', ['PAENDTERM', 'Ende der Prüfung', 0, 'DATS', 8], ['DYNREGEL', 'Dynamisierungsregel', 0, 'CHAR', 3], ['PRSTUFE', 'Prüfstufe', 0, 'NUMC', 4], ['KZSKIPLOT', 'Skip-Los', 0, 'CHAR', 1], ['AUFNR', 'Auftrag', 0, 'CHAR', 12, 0, 'ALPHA'], ['EBELN', 'Einkaufsbeleg', 0, 'CHAR', 10]);
nF('QAVE', ['QKENNZAHL', 'Qualitätskennzahl', 0, 'DEC', 3, 0]);
nF('QAMV', ['SOLLWERT', 'Sollwert', 0, 'FLTP', 16, 16], ['TOLERANZOB', 'Obere Toleranzgrenze', 0, 'FLTP', 16, 16], ['TOLERANZUN', 'Untere Toleranzgrenze', 0, 'FLTP', 16, 16], ['TOLOBNI', 'Obere Grenze gesetzt', 0, 'CHAR', 1], ['TOLUNNI', 'Untere Grenze gesetzt', 0, 'CHAR', 1], ['MASSEINHSW', 'Maßeinheit', 0, 'UNIT', 3], ['STELLEN', 'Nachkommastellen', 0, 'INT1', 3]);
nF('QAMR', ['VARIANZ', 'Varianz', 0, 'FLTP', 16, 16], ['MAXWERT', 'Größter Wert', 0, 'FLTP', 16, 16], ['MINWERT', 'Kleinster Wert', 0, 'FLTP', 16, 16], ['ANZWERTG', 'Anzahl gültiger Messwerte', 0, 'INT4', 10]);
nF('LFA1', ['ORT01', 'Ort', 0, 'CHAR', 35], ['LAND1', 'Land', 0, 'CHAR', 3]);
const MATF = ['MATNR', 'Material', 1, 'CHAR', 40, 0, 'MATN1'], CHF = ['CHARG', 'Charge', 1, 'CHAR', 10];
Object.assign(T, {
  KNA1: { t: 'Kunde', f: [['KUNNR', 'Kunde', 1, 'CHAR', 10, 0, 'ALPHA'], ['NAME1', 'Name', 0, 'CHAR', 35], ['ORT01', 'Ort', 0, 'CHAR', 35]], r: [] },
  MCH1: { t: 'Charge', f: [MATF, CHF, ['LVORM', 'Löschvormerkung', 0, 'CHAR', 1], ['ERSDA', 'Angelegt am', 0, 'DATS', 8], ['HSDAT', 'Herstelldatum', 0, 'DATS', 8], ['VFDAT', 'Verfallsdatum / MHD', 0, 'DATS', 8], ['QNDAT', 'Nächstes Prüfdatum', 0, 'DATS', 8], ['LIFNR', 'Lieferant', 0, 'CHAR', 10, 0, 'ALPHA'], ['LICHA', 'Lieferantencharge', 0, 'CHAR', 15], ['ZUSTD', 'Charge nicht frei', 0, 'CHAR', 1]], r: [] },
  MCHA: { t: 'Charge im Werk', f: [MATF, ['WERKS', 'Werk', 1, 'CHAR', 4], CHF, ['LVORM', 'Löschvormerkung', 0, 'CHAR', 1], ['ERSDA', 'Angelegt am', 0, 'DATS', 8], ['HSDAT', 'Herstelldatum', 0, 'DATS', 8], ['VFDAT', 'Verfallsdatum / MHD', 0, 'DATS', 8], ['QNDAT', 'Nächstes Prüfdatum', 0, 'DATS', 8], ['LIFNR', 'Lieferant', 0, 'CHAR', 10, 0, 'ALPHA'], ['LICHA', 'Lieferantencharge', 0, 'CHAR', 15], ['ZUSTD', 'Charge nicht frei', 0, 'CHAR', 1]], r: [] },
  MCHB: { t: 'Chargenbestand', f: [MATF, ['WERKS', 'Werk', 1, 'CHAR', 4], ['LGORT', 'Lagerort', 1, 'CHAR', 4], CHF, ['CLABS', 'Frei verwendbar', 0, 'QUAN', 13, 3], ['CINSM', 'In Qualitätsprüfung', 0, 'QUAN', 13, 3], ['CSPEM', 'Gesperrt', 0, 'QUAN', 13, 3]], r: [] },
  CHVW: { t: 'Chargenverwendungsnachweis', f: [['XZUGA', 'Zugang zum Auftrag', 1, 'CHAR', 1], ['SHKZG', 'Soll/Haben', 0, 'CHAR', 1], ['WERKS', 'Werk', 1, 'CHAR', 4], MATF, CHF, ['AUFNR', 'Auftrag', 1, 'CHAR', 12, 0, 'ALPHA'], ['EBELN', 'Einkaufsbeleg', 1, 'CHAR', 10], ['VBELN', 'Lieferung', 0, 'CHAR', 10, 0, 'ALPHA'], ['MBLNR', 'Materialbeleg', 1, 'CHAR', 10], ['BUDAT', 'Buchungsdatum', 0, 'DATS', 8], ['BWART', 'Bewegungsart', 0, 'CHAR', 3], ['MENGE', 'Menge', 0, 'QUAN', 13, 3], ['MEINS', 'Mengeneinheit', 0, 'UNIT', 3], ['LIFNR', 'Lieferant', 0, 'CHAR', 10, 0, 'ALPHA'], ['KUNNR', 'Kunde', 0, 'CHAR', 10, 0, 'ALPHA']], r: [] },
  QDQL: { t: 'Qualitätslage', f: [['WERKS', 'Werk', 1, 'CHAR', 4], MATF, ['PLNTY', 'Plantyp', 1, 'CHAR', 1], ['PLNNR', 'Plangruppe', 1, 'CHAR', 8], ['ZAEHLERQL', 'Zähler', 1, 'NUMC', 8], ['LIFNR', 'Lieferant', 0, 'CHAR', 10, 0, 'ALPHA'], ['KUNNR', 'Kunde', 0, 'CHAR', 10, 0, 'ALPHA'], ['PRUEFART', 'Prüfart', 0, 'CHAR', 8], ['VORNR', 'Vorgang', 0, 'CHAR', 4], ['MERKNR', 'Merkmal', 0, 'NUMC', 4], ['PRUEFLOS', 'Letztes Prüflos mit VE', 0, 'NUMC', 12, 0, 'ALPHA'], ['BWLOS', 'Bewertung des Loses', 0, 'CHAR', 1], ['DYNREGEL', 'Dynamisierungsregel', 0, 'CHAR', 3], ['PRSTUFENAE', 'Nächste Prüfstufe', 0, 'NUMC', 4], ['ANZLOSEOVE', 'Lose ohne VE', 0, 'INT4', 10], ['ANZPRAEN', 'Prüfungen seit Stufenwechsel', 0, 'INT4', 10], ['ANZNIOAEN', 'Rückweisungen seit Stufenwechsel', 0, 'INT4', 10], ['DATLPRUEF', 'Letzte Prüfung', 0, 'DATS', 8], ['RESDATUM', 'Reset-Datum', 0, 'DATS', 8], ['DELDATUM', 'Löschdatum', 0, 'DATS', 8]], r: [] },
  QDPS: { t: 'Prüfstufe der Dynamisierungsregel', f: [['DYNREGEL', 'Dynamisierungsregel', 1, 'CHAR', 3], ['PRSTUFE', 'Prüfstufe', 1, 'NUMC', 4], ['PRSCHAERFE', 'Prüfschärfe', 0, 'NUMC', 3], ['KZSKIP', 'Skip-Stufe', 0, 'CHAR', 1], ['ANZPRRED', 'Prüfungen bis zur Lockerung', 0, 'INT4', 10], ['ANZRWVER', 'Rückweisungen bis zur Verschärfung', 0, 'INT4', 10], ['REDSTUFE', 'Neue Stufe bei i. O.', 0, 'NUMC', 4], ['VERSTUFE', 'Neue Stufe bei n. i. O.', 0, 'NUMC', 4], ['MAXSKIPDR', 'Maximale Skipdauer', 0, 'INT4', 10]], r: [] },
  QDPST: { t: 'Text der Prüfstufe', f: [['DYNREGEL', 'Dynamisierungsregel', 1, 'CHAR', 3], ['PRSTUFE', 'Prüfstufe', 1, 'NUMC', 4], ['SPRACHE', 'Sprache', 1, 'LANG', 1], ['KURZTEXT', 'Kurztext', 0, 'CHAR', 40]], r: [] },
  QDDR: { t: 'Dynamisierungsregel', f: [['DYNREGEL', 'Dynamisierungsregel', 1, 'CHAR', 3], ['PRSTUFEANF', 'Anfangsstufe', 0, 'NUMC', 4]], r: [] },
  EQUI: { t: 'Equipment', f: [['EQUNR', 'Equipment', 1, 'CHAR', 18, 0, 'ALPHA'], ['EQTYP', 'Equipmenttyp', 0, 'CHAR', 1]], r: [] },
  EQKT: { t: 'Equipmentkurztext', f: [['EQUNR', 'Equipment', 1, 'CHAR', 18, 0, 'ALPHA'], ['SPRAS', 'Sprache', 1, 'LANG', 1], ['EQKTX', 'Bezeichnung', 0, 'CHAR', 40]], r: [] },
  MPOS: { t: 'Wartungsposition', f: [['WAPOS', 'Wartungsposition', 1, 'CHAR', 16], ['WARPL', 'Wartungsplan', 0, 'CHAR', 12, 0, 'ALPHA'], ['PSTXT', 'Text', 0, 'CHAR', 40], ['EQUNR', 'Equipment', 0, 'CHAR', 18, 0, 'ALPHA'], ['IWERK', 'Planungswerk', 0, 'CHAR', 4], ['INACT', 'Inaktiv', 0, 'CHAR', 1]], r: [] },
  MHIS: { t: 'Abruf zum Wartungsplan', f: [['WARPL', 'Wartungsplan', 1, 'CHAR', 12, 0, 'ALPHA'], ['ABNUM', 'Abrufnummer', 1, 'INT4', 10], ['NPLDA', 'Nächster Plantermin', 0, 'DATS', 8], ['LRMDT', 'Erledigt am', 0, 'DATS', 8], ['TSABR', 'Abgerufen', 0, 'CHAR', 1], ['TSENM', 'Manuell gestoppt', 0, 'CHAR', 1]], r: [] },
});
const dPlus = (d, n) => { const x = new Date(Date.UTC(+d.slice(0, 4), +d.slice(4, 6) - 1, +d.slice(6, 8)) + n * 864e5); return x.toISOString().slice(0, 10).replace(/-/g, ''); };
const ORT = ['Kassel', 'Ulm', 'Bursa', 'Kiel'];
T.LFA1.r.forEach((r, i) => Object.assign(r, { ORT01: ORT[i], LAND1: i === 2 ? 'TR' : 'DE' }));
const kunden = [['0000200001', 'Hansa Anlagenbau GmbH', 'Hamburg'], ['0000200002', 'Rheinwerk Antriebe', 'Köln'], ['0000200003', 'Alpen Maschinen AG', 'Linz']];
kunden.forEach(([n, name, ort]) => T.KNA1.r.push({ KUNNR: n, NAME1: name, ORT01: ort }));
// Materialrollen: 0-4 Rohstoff (Zukauf), 5-9 Halbfabrikat, 10-13 Fertigerzeugnis
const rolle = (i) => (i < 5 ? 'R' : i < 10 ? 'H' : 'F'), mIdx = new Map(mats.map((m, i) => [m, i]));
const liefVon = (i) => lief[i % 4][0];
const CH = mats.map(() => []);
let beleg = 4900000000, auf = 1000000;
const chvw = (o) => T.CHVW.r.push({ XZUGA: '', SHKZG: 'H', AUFNR: '', EBELN: '', VBELN: '', LIFNR: '', KUNNR: '', MEINS: 'ST', MBLNR: String(++beleg), ...o });
mats.forEach((m, i) => {
  for (let k = 0; k < 6; k++) {
    const c = `${rolle(i)}${pad(i, 2)}${pad(k + 1, 3)}`, back = 30 + k * 55 + (i % 5) * 9, werk = i % 4 === 3 ? '1710' : '1010', roh = rolle(i) === 'R';
    const haltbar = (i + k) % 9 === 0 ? -(8 + k * 4) : (i + k) % 7 === 0 ? 12 + k * 6 : 300 + k * 40;
    const b = { MATNR: m, CHARG: c, LVORM: '', ERSDA: day(back), HSDAT: day(back + 3), VFDAT: day(-haltbar), QNDAT: (i + k) % 5 === 0 ? day(-(k * 13 - 20)) : '00000000', LIFNR: roh ? liefVon(i + k) : '', LICHA: roh ? `L${pad(1000 + i * 10 + k, 6)}` : '', ZUSTD: (i * 3 + k) % 17 === 0 ? 'X' : '' };
    T.MCH1.r.push(b); T.MCHA.r.push({ ...b, WERKS: werk }); CH[i].push({ ...b, WERKS: werk, back });
    const rest = (i + k) % 4 === 0 ? 0 : 40 + ((i * 7 + k * 13) % 300);
    T.MCHB.r.push({ MATNR: m, WERKS: werk, LGORT: '0001', CHARG: c, CLABS: rest, CINSM: (i + k) % 6 === 0 ? 25 : 0, CSPEM: b.ZUSTD ? 10 : 0 });
    if (roh) chvw({ SHKZG: 'S', WERKS: werk, MATNR: m, CHARG: c, EBELN: String(4500000000 + i * 10 + k), BUDAT: day(back), BWART: '101', MENGE: 500, LIFNR: b.LIFNR });
  }
});
// Fertigung: Halbfabrikat aus zwei Rohstoffchargen, Fertigerzeugnis aus ein bis zwei Halbfabrikaten, danach Lieferung
mats.forEach((m, i) => {
  if (rolle(i) === 'R') return;
  CH[i].forEach((b, k) => {
    const a = pad(++auf, 12), quellen = rolle(i) === 'H' ? [CH[(i + k) % 5][k], CH[(i + k + 2) % 5][(k + 1) % 6]] : [CH[5 + ((i + k) % 5)][k], ...(k % 2 ? [CH[5 + ((i + k + 1) % 5)][(k + 2) % 6]] : [])];
    quellen.forEach((q) => chvw({ XZUGA: 'X', WERKS: q.WERKS, MATNR: q.MATNR, CHARG: q.CHARG, AUFNR: a, BUDAT: day(b.back + 1), BWART: '261', MENGE: 60 + k * 10 }));
    chvw({ SHKZG: 'S', WERKS: b.WERKS, MATNR: m, CHARG: b.CHARG, AUFNR: a, BUDAT: day(b.back), BWART: '101', MENGE: 120 + k * 20 });
    if (rolle(i) === 'F' && k < 5) [0, 1].slice(0, 1 + (k % 2)).forEach((n) => chvw({ WERKS: b.WERKS, MATNR: m, CHARG: b.CHARG, VBELN: pad(80000000 + i * 20 + k * 2 + n, 10), BUDAT: day(Math.max(b.back - 6 - n * 4, 0)), BWART: '601', MENGE: 40 + n * 20, KUNNR: kunden[(i + k + n) % 3][0] }));
  });
});
// Prüflose bekommen Charge, Lieferant, Prüfende und Dynamisierung passend zum Material
const veVon = new Map(T.QAVE.r.filter((r) => r.KZART === 'L').map((r) => [r.PRUEFLOS, r]));
T.QALS.r.forEach((r, i) => {
  const mi = mIdx.get(r.MATNR), b = CH[mi][i % 6], ve = veVon.get(r.PRUEFLOS);
  Object.assign(r, { CHARG: b.CHARG, LIFNR: r.ART === '01' ? (b.LIFNR || liefVon(mi + i)) : '', PAENDTERM: dPlus(r.ENSTEHDAT, 10), DYNREGEL: r.ART === '01' ? 'D01' : '', PRSTUFE: '0000', KZSKIPLOT: '', AUFNR: '', EBELN: '' });
  if (ve && r.LIFNR === lief[3][0] && i % 3 === 0) Object.assign(ve, { VBEWERTUNG: 'R', VCODE: 'R1' });   // ein Lieferant fällt ab
  if (ve && r.LIFNR === lief[0][0]) Object.assign(ve, { VBEWERTUNG: 'A', VCODE: 'A1' });                  // einer liefert durchgehend gut
  if (ve) ve.QKENNZAHL = ve.VBEWERTUNG === 'A' ? 88 + (i % 13) : 5 + (i % 30);
});
T.QAVE.r.forEach((r) => { if (r.QKENNZAHL == null) r.QKENNZAHL = r.VBEWERTUNG === 'A' ? 92 : 20; });
T.QMEL.r.forEach((r, i) => { if (r.QMART === 'Q2') r.LIFNUM = lief[(i % 7 === 0 ? 3 : i) % 4][0]; });
// Dynamisierung: Regel D01 (normal, reduziert, Skip, verschärft) und D02 (normal, Skip)
[['D01', 1, 2, '', 5, 1, 2, 4, 0, 'Normale Prüfung'], ['D01', 2, 1, '', 5, 1, 3, 1, 0, 'Reduzierte Prüfung'], ['D01', 3, 0, 'X', 10, 1, 3, 1, 180, 'Skip'], ['D01', 4, 3, '', 5, 2, 1, 4, 0, 'Verschärfte Prüfung'], ['D02', 10, 2, '', 3, 1, 20, 10, 0, 'Prüfen'], ['D02', 20, 0, 'X', 5, 1, 20, 10, 90, 'Skip']]
  .forEach(([d, s, sch, skip, red, ver, neuIo, neuNio, dauer, text]) => { T.QDPS.r.push({ DYNREGEL: d, PRSTUFE: pad(s, 4), PRSCHAERFE: pad(sch, 3), KZSKIP: skip, ANZPRRED: red, ANZRWVER: ver, REDSTUFE: pad(neuIo, 4), VERSTUFE: pad(neuNio, 4), MAXSKIPDR: dauer }); T.QDPST.r.push({ DYNREGEL: d, PRSTUFE: pad(s, 4), SPRACHE: 'D', KURZTEXT: text }); });
T.QDDR.r.push({ DYNREGEL: 'D01', PRSTUFEANF: '0001' }, { DYNREGEL: 'D02', PRSTUFEANF: '0010' });
let ql = 0;
mats.slice(0, 10).forEach((m, i) => [0, 1].forEach((n) => {
  const l = liefVon(i + n), lose = T.QALS.r.filter((r) => r.MATNR === m && r.LIFNR === l).sort((a, b) => (a.ENSTEHDAT < b.ENSTEHDAT ? 1 : -1)), letzt = lose.find((r) => veVon.has(r.PRUEFLOS));
  const d02 = i % 4 === 3, stufe = d02 ? [10, 20][(i + n) % 2] : [1, 2, 3, 1, 4, 3, 2][(i * 2 + n) % 7], skip = stufe === 3 || stufe === 20;
  T.QDQL.r.push({ WERKS: i % 4 === 3 ? '1710' : '1010', MATNR: m, PLNTY: 'Q', PLNNR: 'P' + pad(i + 1, 7), ZAEHLERQL: pad(++ql, 8), LIFNR: l, KUNNR: '', PRUEFART: '01', VORNR: '', MERKNR: '0000', PRUEFLOS: letzt ? letzt.PRUEFLOS : '000000000000', BWLOS: letzt ? veVon.get(letzt.PRUEFLOS).VBEWERTUNG : '', DYNREGEL: d02 ? 'D02' : 'D01', PRSTUFENAE: pad(stufe, 4), ANZLOSEOVE: (i + n) % 5 === 0 ? 1 : 0, ANZPRAEN: (i * 3 + n * 2) % (skip ? 9 : 5), ANZNIOAEN: stufe === 4 ? 1 : 0, DATLPRUEF: letzt ? letzt.ENSTEHDAT : day(400), RESDATUM: day(-(120 - i * 9)), DELDATUM: '00000000' });
  lose.slice(0, skip ? 4 : 0).forEach((r) => { r.KZSKIPLOT = 'X'; r.PRSTUFE = pad(stufe, 4); });
  lose.slice(skip ? 4 : 0).forEach((r) => { r.PRSTUFE = pad(d02 ? 10 : 1, 4); });
}));
// Messwerte: Sollwert und Toleranzen je Merkmal, Mittelwert je Prüflos mit Streuung; ein Material driftet
const SPEZ = { 'Länge': [100, 0.5, 'MM', 2], Durchmesser: [25, 0.1, 'MM', 3], 'Härte': [60, 3, 'HRC', 1], Gewicht: [500, 10, 'G', 1] };
const gauss = () => { let s = 0; for (let n = 0; n < 6; n++) s += rnd(); return (s - 3) / 0.707; };
const losVon = new Map(T.QALS.r.map((r) => [r.PRUEFLOS, r])), reihe = new Map();
[...T.QAMV.r].sort((a, b) => (losVon.get(a.PRUEFLOS).ENSTEHDAT < losVon.get(b.PRUEFLOS).ENSTEHDAT ? -1 : 1)).forEach((v) => {
  const sp = SPEZ[v.KURZTEXT], erg = T.QAMR.r.find((x) => x.PRUEFLOS === v.PRUEFLOS && x.MERKNR === v.MERKNR), los = losVon.get(v.PRUEFLOS);
  if (!sp) { Object.assign(v, { SOLLWERT: 0, TOLERANZOB: 0, TOLERANZUN: 0, TOLOBNI: '', TOLUNNI: '', MASSEINHSW: '', STELLEN: 0 }); Object.assign(erg, { MITTELWERT: 0, VARIANZ: 0, MAXWERT: 0, MINWERT: 0, ANZWERTG: 0 }); return; }
  const [soll, tol, einh, st] = sp, mi = mIdx.get(los.MATNR), key = los.MATNR + v.KURZTEXT, n = reihe.get(key) || 0; reihe.set(key, n + 1);
  const sigma = tol / (mi % 3 === 0 ? 2.2 : 4.2), drift = mi === 2 && v.KURZTEXT === 'Durchmesser' ? Math.max(n - 6, 0) * tol * 0.045 : 0, lage = soll + ((mi % 5) - 2) * tol * 0.08 + drift;
  const mw = lage + gauss() * sigma / Math.sqrt(5), s = sigma * (0.75 + rnd() * 0.5), r5 = (x) => Math.round(x * 1e4) / 1e4;
  Object.assign(v, { SOLLWERT: soll, TOLERANZOB: soll + tol, TOLERANZUN: soll - tol, TOLOBNI: 'X', TOLUNNI: 'X', MASSEINHSW: einh, STELLEN: st });
  Object.assign(erg, { MITTELWERT: r5(mw), VARIANZ: r5(s * s), MAXWERT: r5(mw + 1.4 * s), MINWERT: r5(mw - 1.4 * s), ANZWERTG: 5, MBEWERTG: mw + 1.4 * s > soll + tol || mw - 1.4 * s < soll - tol ? 'R' : 'A' });
});
// Prüfmittel mit Wartungsplan (Kalibrierung)
['Messschieber 150 mm', 'Bügelmessschraube 0-25', 'Härteprüfgerät HRC', 'Präzisionswaage 2 kg', 'Rauheitsmessgerät', 'Lehrdorn 25 H7', 'Höhenmessgerät', 'Drehmomentschlüssel', 'Endmaßsatz', 'Messuhr 0-10', 'Koordinatenmessmaschine', 'Thermometer Labor'].forEach((name, i) => {
  const eq = pad(10000100 + i, 18), plan = pad(500 + i, 12);
  T.EQUI.r.push({ EQUNR: eq, EQTYP: i === 7 ? 'M' : 'Q' }); T.EQKT.r.push({ EQUNR: eq, SPRAS: 'D', EQKTX: name });
  T.MPOS.r.push({ WAPOS: pad(700 + i, 16), WARPL: plan, PSTXT: 'Kalibrierung ' + name, EQUNR: eq, IWERK: i % 4 === 3 ? '1710' : '1010', INACT: '' });
  T.MHIS.r.push({ WARPL: plan, ABNUM: 1, NPLDA: day(380 - i * 7), LRMDT: day(375 - i * 7), TSABR: 'X', TSENM: '' }, { WARPL: plan, ABNUM: 2, NPLDA: day(-([-35, -12, 5, 18, 26, 44, 61, 80, 95, 130, 170, 220][i])), LRMDT: '00000000', TSABR: i < 2 ? 'X' : '', TSENM: '' });
});

const finfo = (tab) => T[tab].f.map(([f, t, k, dt, len, dec, cv]) => ({ f, t, k: !!k, dt, len, dec: dec || 0, cv: cv || '', ct: '' }));
const fail = (m) => { throw new Error(m); };
const NUMT = ['QUAN', 'DEC', 'CURR', 'FLTP', 'INT4', 'INT1'];
function lit(fi, v) {
  v = String(v == null ? '' : v).trim();
  if (fi.dt === 'DATS') { const m = v.match(/^(\d\d)\.(\d\d)\.(\d{4})$/); v = m ? m[3] + m[2] + m[1] : v.replace(/-/g, ''); return v || '00000000'; }
  if (NUMT.includes(fi.dt)) return Number(v.replace(',', '.'));
  if (fi.cv && /^\d+$/.test(v)) return v.padStart(fi.cv === 'MATN1' ? 18 : fi.len, '0');
  return v;
}
function related(tab) {
  const own = T[tab].f.map((x) => x[0]), ownKey = T[tab].f.filter((x) => x[2]).map((x) => x[0]), out = [];
  for (const [n, o] of Object.entries(T)) {
    if (n === tab) continue;
    const of = o.f.map((x) => x[0]), ok = o.f.filter((x) => x[2]).map((x) => x[0]);
    if (ok.every((k) => own.includes(k))) out.push({ n, t: o.t, kind: 'lookup', cond: ok.map((k) => ({ l: k, r: k })) });
    else if (ownKey.every((k) => of.includes(k))) out.push({ n, t: o.t, kind: 'child', cond: ownKey.map((k) => ({ l: k, r: k })) });
  }
  return out;
}
function query(q) {
  const base = String(q.base || '').toUpperCase(); T[base] || fail(`Tabelle ${base} gehört nicht zum Katalog der QM-Tabellen.`);
  const al = { T1: base }; let rows = T[base].r.map((r) => ({ T1: r }));
  const fi = (a, f) => finfo(al[a] || fail(`Unbekannte Tabelle ${a}.`)).find((x) => x.f === String(f).toUpperCase()) || fail(`Feld ${f} gibt es in Tabelle ${al[a]} nicht.`);
  for (const j of q.joins || []) {
    const tab = String(j.tab).toUpperCase(); T[tab] || fail(`Tabelle ${tab} gehört nicht zum Katalog der QM-Tabellen.`);
    (j.cond || []).length || fail(`Die Verknüpfung mit ${tab} hat keine Bedingung.`);
    const feld = j.cond.filter((c) => !c.c), fest = j.cond.filter((c) => c.c);
    feld.length || fail(`Die Verknüpfung mit ${tab} braucht mindestens ein Feldpaar.`);
    feld.forEach((c) => { fi(c.la, c.lf); }); al[j.alias] = tab; j.cond.forEach((c) => fi(j.alias, c.rf));
    const passt = (r) => fest.every((c) => r[c.rf] === lit(fi(j.alias, c.rf), c.v));
    const idx = new Map(); for (const r of T[tab].r) { if (!passt(r)) continue; const k = feld.map((c) => r[c.rf]).join('|'); (idx.get(k) || idx.set(k, []).get(k)).push(r); }
    const out = [];
    for (const r of rows) { const hit = idx.get(feld.map((c) => (r[c.la] || {})[c.lf]).join('|')); if (hit) for (const x of hit) out.push({ ...r, [j.alias]: x }); else if (j.kind === 'L') out.push({ ...r, [j.alias]: null }); }
    rows = out;
  }
  for (const f of q.filt || []) {
    const a = f.a || 'T1', info = fi(a, f.f), get = (r) => (r[a] || {})[info.f], v = lit(info, f.v), v2 = lit(info, f.v2);
    const empty = (x) => x == null || x === '' || /^0+$/.test(String(x)) && (info.dt === 'DATS' || info.dt === 'NUMC') || x === 0;
    const like = () => { let p = String(f.v || ''); if (!/[*+]/.test(p)) p = `*${p}*`; return new RegExp('^' + p.replace(/[.?^${}()|[\]\\]/g, '\\$&').replace(/\*/g, '.*').replace(/\+/g, '.') + '$', 'i'); };
    const test = { EQ: (x) => x === v, NE: (x) => x !== v, GT: (x) => x > v, GE: (x) => x >= v, LT: (x) => x < v, LE: (x) => x <= v, BT: (x) => x >= v && x <= v2, CP: (x) => like().test(x), NP: (x) => !like().test(x),
      IN: (x) => String(f.v).split(',').map((s) => lit(info, s)).includes(x), EMPTY: empty, FILLED: (x) => !empty(x), NULL: () => false, NOTNULL: () => true }[String(f.op).toUpperCase()] || fail(`Unbekannter Vergleich ${f.op}.`);
    const op = String(f.op).toUpperCase();
    rows = rows.filter((r) => (op === 'NULL' ? r[a] === null : op === 'NOTNULL' ? r[a] !== null : r[a] !== null && test(get(r))));
  }
  const cols = (q.cols || []).map((c, i) => { const agg = String(c.agg || '').toUpperCase(); if (agg === 'COUNT' && !c.f) return { id: `C${i + 1}`, tab: '', f: '', t: '', dt: 'INT4', dec: 0, cv: '', agg }; const a = c.a || 'T1', x = fi(a, c.f); if ((agg === 'SUM' || agg === 'AVG') && !NUMT.includes(x.dt)) fail(`Summe geht nur bei Zahlenfeldern (${x.f} ist keins).`); return { id: `C${i + 1}`, tab: al[a], f: x.f, t: x.t, dt: agg.startsWith('COUNT') ? 'INT4' : agg === 'AVG' ? 'FLTP' : x.dt, dec: x.dec, cv: agg.startsWith('COUNT') ? '' : x.cv, agg, a }; });
  cols.length || fail('Die Abfrage hat keine Spalten.');
  const val = (r, c) => (r[c.a] || {})[c.f];
  let out;
  if (cols.some((c) => c.agg)) {
    const groups = new Map();
    for (const r of rows) { const k = cols.filter((c) => !c.agg).map((c) => val(r, c)).join('\u0001'); (groups.get(k) || groups.set(k, []).get(k)).push(r); }
    if (!groups.size && cols.every((c) => c.agg)) groups.set('', []);
    out = [...groups.values()].map((g) => cols.map((c) => { const xs = g.map((r) => val(r, c)); switch (c.agg) { case '': return xs[0]; case 'COUNT': return c.f ? new Set(xs).size : g.length; case 'COUNTD': return new Set(xs).size; case 'SUM': return xs.reduce((s, x) => s + Number(x || 0), 0); case 'AVG': return xs.length ? xs.reduce((s, x) => s + Number(x || 0), 0) / xs.length : 0; case 'MIN': return xs.reduce((m, x) => (x < m ? x : m), xs[0]); case 'MAX': return xs.reduce((m, x) => (x > m ? x : m), xs[0]); default: fail(`Unbekannte Verdichtung ${c.agg}.`); } }));
  } else out = rows.map((r) => cols.map((c) => val(r, c)));
  for (const s of [...(q.sort || [])].reverse()) { const i = s.col - 1; if (i < 0 || i >= cols.length) continue; out.sort((x, y) => (x[i] < y[i] ? -1 : x[i] > y[i] ? 1 : 0) * (s.desc ? -1 : 1)); }
  const max = Math.min(Math.max(Number(q.maxrows) || 500, 1), 5000), more = out.length > max;
  return { columns: cols.map(({ a, ...c }) => c), rows: out.slice(0, max).map((r) => Object.fromEntries(r.map((v, i) => [`C${i + 1}`, v]))), more };
}
http.createServer((req, res) => {
  const url = new URL(req.url, 'http://x'), send = (code, body, type = 'application/json; charset=utf-8') => { res.writeHead(code, { 'Content-Type': type, 'Cache-Control': 'no-store' }); res.end(typeof body === 'string' ? body : JSON.stringify(body)); };
  const p = url.pathname.replace(/^.*\/api\//, '/api/');
  try {
    if (p === '/' || p === '/index.html') return send(200, fs.readFileSync(new URL('../index.html', import.meta.url), 'utf8'), 'text/html; charset=utf-8');
    if (p === '/api/info') return send(200, { user: 'DEMO', system: 'DEMO', client: '000', langu: 'D' });
    if (p === '/api/tables') return send(200, Object.entries(T).map(([n, o]) => ({ n, t: o.t, k: o.f.filter((x) => x[2]).map((x) => x[0]) })));
    const tab = String(url.searchParams.get('table') || '').toUpperCase();
    if (p === '/api/fields') return T[tab] ? send(200, finfo(tab)) : send(400, { error: `Tabelle ${tab} gehört nicht zum Katalog der QM-Tabellen.` });
    if (p === '/api/related') return T[tab] ? send(200, related(tab)) : send(400, { error: `Tabelle ${tab} gehört nicht zum Katalog der QM-Tabellen.` });
    if (p === '/api/query') { let b = ''; req.on('data', (d) => { b += d; }); req.on('end', () => { try { send(200, query(JSON.parse(b))); } catch (e) { send(400, { error: e.message }); } }); return; }
    send(404, { error: `Unbekannter Pfad ${p}` });
  } catch (e) { send(400, { error: e.message }); }
}).listen(PORT, '127.0.0.1', () => console.log(`Demo ohne SAP: http://localhost:${PORT}/`));
