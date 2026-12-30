// Erzeugt die ABAP-Klasse ZCL_QM_SPC_UI aus web/index.html.
// Der SAP-Dienst liefert die Seite aus dieser Klasse aus, deshalb nach jeder
// Änderung an index.html ausführen und die Klasse in SAP neu aktivieren.
// Aufruf im Ordner web:  node werkzeuge/abap-seite-erzeugen.mjs
import fs from 'node:fs';

const html = fs.readFileSync(new URL('../index.html', import.meta.url), 'utf8').replaceAll('\r\n', '\n');
const calls = [];
for (const line of html.split('\n')) {
  const parts = line.match(/[\s\S]{1,110}/g) || [''];
  parts.forEach((p, i) => calls.push(`    ${i === parts.length - 1 ? 'n' : 'a'}( \`${p.replaceAll('`', '``')}\` ).`));
}
const blocks = [];
for (let i = 0; i < calls.length; i += 200) blocks.push(calls.slice(i, i + 200));
const out = `"! SAP QM Regelkarten: die Seite der Webanwendung.
"! Erzeugt aus web/index.html mit web/werkzeuge/abap-seite-erzeugen.mjs. Nicht von Hand ändern.
CLASS zcl_qm_spc_ui DEFINITION PUBLIC FINAL CREATE PUBLIC.

  PUBLIC SECTION.
    CLASS-METHODS get
      RETURNING VALUE(rv_html) TYPE string.

  PRIVATE SECTION.
    CLASS-DATA gt_part TYPE STANDARD TABLE OF string WITH EMPTY KEY.
    CLASS-METHODS a IMPORTING s TYPE string.
    CLASS-METHODS n IMPORTING s TYPE string.
${blocks.map((_, i) => `    CLASS-METHODS p${i + 1}.`).join('\n')}
ENDCLASS.


CLASS zcl_qm_spc_ui IMPLEMENTATION.

  METHOD get.
    CLEAR gt_part.
${blocks.map((_, i) => `    p${i + 1}( ).`).join('\n')}
    rv_html = concat_lines_of( table = gt_part ).
  ENDMETHOD.

  METHOD a.
    APPEND s TO gt_part.
  ENDMETHOD.

  METHOD n.
    APPEND s && cl_abap_char_utilities=>newline TO gt_part.
  ENDMETHOD.
${blocks.map((b, i) => `\n  METHOD p${i + 1}.\n${b.join('\n')}\n  ENDMETHOD.`).join('\n')}

ENDCLASS.
`;
fs.writeFileSync(new URL('../../abap/src/zcl_qm_spc_ui.clas.abap', import.meta.url), out, 'utf8');
const longest = Math.max(...out.split('\n').map((l) => l.length));
console.log(`ZCL_QM_SPC_UI: ${out.split('\n').length} Zeilen, ${out.length} Zeichen, längste Zeile ${longest}`);
