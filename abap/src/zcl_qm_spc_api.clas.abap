"! SAP QM Regelkarten: HTTP-Dienst (SICF) für die Webanwendung.
"! Liefert die Seite und eine nur lesende Schnittstelle für Messwerte je Merkmal als Regelkarte mit Prozessfähigkeit:
"!   GET  .../              Seite (ZCL_QM_SPC_UI)
"!   GET  .../api/info      Benutzer, System, Mandant, Sprache
"!   POST .../api/query     Abfrage mit Joins, Filtern, Summen (JSON)
"! Es wird nur gelesen. Zugelassen sind nur die Tabellen, die diese Anwendung
"! auswertet; je Tabelle prüft der Dienst die Anzeigeberechtigung (wie SE16).
CLASS zcl_qm_spc_api DEFINITION PUBLIC FINAL CREATE PUBLIC.

  PUBLIC SECTION.
    INTERFACES if_http_extension.

  PRIVATE SECTION.
    TYPES ty_strings TYPE STANDARD TABLE OF string WITH EMPTY KEY.
    TYPES ty_dfies TYPE STANDARD TABLE OF dfies WITH EMPTY KEY.

    " Anfrage der Webanwendung
    TYPES: BEGIN OF ty_cond,
             la TYPE string,   " Alias der schon vorhandenen Tabelle
             lf TYPE string,   " Feld dort
             rf TYPE string,   " Feld der neuen Tabelle
             c  TYPE abap_bool, " X = fester Wert statt Feld (z. B. Löschkennzeichen leer)
             v  TYPE string,   " der feste Wert
           END OF ty_cond,
           ty_conds TYPE STANDARD TABLE OF ty_cond WITH EMPTY KEY,
           BEGIN OF ty_join,
             tab   TYPE string,
             alias TYPE string,
             kind  TYPE string,   " I = nur mit Treffer, L = auch ohne Treffer
             cond  TYPE ty_conds,
           END OF ty_join,
           ty_joins TYPE STANDARD TABLE OF ty_join WITH EMPTY KEY,
           BEGIN OF ty_col,
             a   TYPE string,     " Alias
             f   TYPE string,     " Feld
             agg TYPE string,     " leer, COUNT, COUNTD, SUM, MIN, MAX, AVG
           END OF ty_col,
           ty_cols TYPE STANDARD TABLE OF ty_col WITH EMPTY KEY,
           BEGIN OF ty_filt,
             a  TYPE string,
             f  TYPE string,
             op TYPE string,      " EQ NE GT GE LT LE CP NP BT IN EMPTY FILLED NULL NOTNULL
             v  TYPE string,
             v2 TYPE string,
           END OF ty_filt,
           ty_filts TYPE STANDARD TABLE OF ty_filt WITH EMPTY KEY,
           BEGIN OF ty_sort,
             col  TYPE i,         " Spaltennummer ab 1
             desc TYPE abap_bool,
           END OF ty_sort,
           ty_sorts TYPE STANDARD TABLE OF ty_sort WITH EMPTY KEY,
           BEGIN OF ty_req,
             base    TYPE string,
             joins   TYPE ty_joins,
             cols    TYPE ty_cols,
             filt    TYPE ty_filts,
             sort    TYPE ty_sorts,
             maxrows TYPE i,
           END OF ty_req.

    " Antwort
    TYPES: BEGIN OF ty_colinfo,
             id  TYPE string,
             tab TYPE string,
             f   TYPE string,
             t   TYPE string,
             dt  TYPE string,
             dec TYPE i,
             cv  TYPE string,
             agg TYPE string,
           END OF ty_colinfo,
           ty_colinfos TYPE STANDARD TABLE OF ty_colinfo WITH EMPTY KEY,
           BEGIN OF ty_alias,
             alias TYPE string,
             tab   TYPE tabname,
           END OF ty_alias,
           ty_aliases TYPE STANDARD TABLE OF ty_alias WITH EMPTY KEY,
           BEGIN OF ty_fcache,
             tab    TYPE tabname,
             fields TYPE ty_dfies,
           END OF ty_fcache.

    DATA mo_server TYPE REF TO if_http_server.
    DATA mv_err TYPE string.
    DATA mt_fcache TYPE STANDARD TABLE OF ty_fcache WITH EMPTY KEY.

    METHODS send
      IMPORTING iv_body TYPE string
                iv_type TYPE string DEFAULT 'application/json; charset=utf-8'
                iv_code TYPE i DEFAULT 200.
    METHODS fail
      IMPORTING iv_text TYPE string
      RAISING   cx_abap_invalid_name.
    METHODS check_table
      IMPORTING iv_tab        TYPE string
      RETURNING VALUE(rv_tab) TYPE tabname
      RAISING   cx_abap_invalid_name.
    METHODS fields_of
      IMPORTING iv_tab           TYPE tabname
      RETURNING VALUE(rt_fields) TYPE ty_dfies.
    METHODS field
      IMPORTING iv_tab          TYPE tabname
                iv_field        TYPE string
      RETURNING VALUE(rs_field) TYPE dfies
      RAISING   cx_abap_invalid_name.
    METHODS literal
      IMPORTING is_field      TYPE dfies
                iv_value      TYPE string
                iv_convert    TYPE abap_bool DEFAULT abap_true
      RETURNING VALUE(rv_lit) TYPE string
      RAISING   cx_abap_invalid_name.
    METHODS info_json
      RETURNING VALUE(rv_json) TYPE string.
    METHODS query_json
      IMPORTING iv_body        TYPE string
      RETURNING VALUE(rv_json) TYPE string
      RAISING   cx_abap_invalid_name.
ENDCLASS.


CLASS zcl_qm_spc_api IMPLEMENTATION.

  METHOD if_http_extension~handle_request.
    mo_server = server.
    DATA(lv_path) = to_lower( server->request->get_header_field( '~path_info' ) ).
    IF lv_path IS NOT INITIAL AND lv_path(1) <> '/'.
      lv_path = '/' && lv_path.
    ENDIF.
    TRY.
        CASE lv_path.
          WHEN '' OR '/' OR '/index.html'.
            send( iv_body = zcl_qm_spc_ui=>get( ) iv_type = 'text/html; charset=utf-8' ).
          WHEN '/api/info'.
            send( info_json( ) ).
          WHEN '/api/query'.
            send( query_json( server->request->get_cdata( ) ) ).
          WHEN OTHERS.
            mv_err = |Unbekannter Pfad { lv_path }|.
            send( iv_body = |\{"error":{ /ui2/cl_json=>serialize( data = mv_err ) }\}| iv_code = 404 ).
        ENDCASE.
      CATCH cx_abap_invalid_name.
        send( iv_body = |\{"error":{ /ui2/cl_json=>serialize( data = mv_err ) }\}| iv_code = 400 ).
      CATCH cx_root INTO DATA(lx_root).
        mv_err = lx_root->get_text( ).
        send( iv_body = |\{"error":{ /ui2/cl_json=>serialize( data = mv_err ) }\}| iv_code = 400 ).
    ENDTRY.
  ENDMETHOD.


  METHOD send.
    mo_server->response->set_header_field( name = 'Content-Type' value = iv_type ).
    mo_server->response->set_header_field( name = 'Cache-Control' value = 'no-store' ).
    mo_server->response->set_cdata( iv_body ).
    mo_server->response->set_status( code = iv_code reason = COND #( WHEN iv_code = 200 THEN 'OK' ELSE 'Error' ) ).
  ENDMETHOD.


  METHOD fail.
    mv_err = iv_text.
    RAISE EXCEPTION TYPE cx_abap_invalid_name.
  ENDMETHOD.


  METHOD check_table.
    DATA(lv_name) = to_upper( condense( iv_tab ) ).
    IF lv_name IS INITIAL OR strlen( lv_name ) > 30.
      fail( |Tabelle fehlt oder Name ist zu lang.| ).
    ENDIF.
    rv_tab = lv_name.
    " Nur die Tabellen, die diese Anwendung auswertet
    SPLIT 'QALS QAMV QAMR MAKT'
      AT ' ' INTO TABLE DATA(lt_allowed).
    IF NOT line_exists( lt_allowed[ table_line = lv_name ] ).
      fail( |Tabelle { rv_tab } gehört nicht zu den Tabellen dieser Anwendung.| ).
    ENDIF.
    " Anzeigeberechtigung wie in SE16
    CALL FUNCTION 'VIEW_AUTHORITY_CHECK'
      EXPORTING
        view_action                    = 'S'
        view_name                      = rv_tab
        no_warning_for_clientindep     = 'X'
      EXCEPTIONS
        invalid_action                 = 1
        no_authority                   = 2
        no_clientindependent_authority = 3
        table_not_found                = 4
        no_linedependent_authority     = 5
        OTHERS                         = 6.
    IF sy-subrc = 2 OR sy-subrc = 3 OR sy-subrc = 5.
      fail( |Keine Anzeigeberechtigung für Tabelle { rv_tab }.| ).
    ENDIF.
  ENDMETHOD.


  METHOD fields_of.
    READ TABLE mt_fcache ASSIGNING FIELD-SYMBOL(<ls_c>) WITH KEY tab = iv_tab.
    IF sy-subrc = 0.
      rt_fields = <ls_c>-fields.
      RETURN.
    ENDIF.
    CALL FUNCTION 'DDIF_FIELDINFO_GET'
      EXPORTING
        tabname        = iv_tab
        langu          = sy-langu
      TABLES
        dfies_tab      = rt_fields
      EXCEPTIONS
        not_found      = 1
        internal_error = 2
        OTHERS         = 3.
    IF sy-subrc <> 0.
      CLEAR rt_fields.
    ENDIF.
    APPEND VALUE #( tab = iv_tab fields = rt_fields ) TO mt_fcache.
  ENDMETHOD.


  METHOD field.
    DATA(lv_name) = to_upper( condense( iv_field ) ).
    DATA(lt_fields) = fields_of( iv_tab ).
    READ TABLE lt_fields INTO rs_field WITH KEY fieldname = lv_name.
    IF sy-subrc <> 0.
      fail( |Feld { lv_name } gibt es in Tabelle { iv_tab } nicht.| ).
    ENDIF.
  ENDMETHOD.


  METHOD literal.
    DATA(lv_value) = iv_value.
    CASE is_field-datatype.
      WHEN 'INT1' OR 'INT2' OR 'INT4' OR 'INT8' OR 'DEC' OR 'CURR' OR 'QUAN' OR 'FLTP' OR 'D16D' OR 'D34D'.
        " Zahl: Komma als Dezimalzeichen zulassen, sonst nichts
        REPLACE ALL OCCURRENCES OF ',' IN lv_value WITH '.'.
        CONDENSE lv_value NO-GAPS.
        IF lv_value IS INITIAL.
          lv_value = '0'.
        ENDIF.
        IF NOT matches( val = lv_value regex = '^-?[0-9]+(\.[0-9]+)?$' ).
          fail( |"{ iv_value }" ist keine Zahl (Feld { is_field-fieldname }).| ).
        ENDIF.
        rv_lit = lv_value.
        RETURN.
      WHEN 'DATS'.
        " TT.MM.JJJJ oder JJJJ-MM-TT zulassen
        IF matches( val = lv_value regex = '^[0-9]{2}\.[0-9]{2}\.[0-9]{4}$' ).
          lv_value = lv_value+6(4) && lv_value+3(2) && lv_value(2).
        ELSE.
          REPLACE ALL OCCURRENCES OF '-' IN lv_value WITH ''.
        ENDIF.
        IF lv_value IS NOT INITIAL AND NOT matches( val = lv_value regex = '^[0-9]{8}$' ).
          fail( |"{ iv_value }" ist kein Datum (Feld { is_field-fieldname }).| ).
        ENDIF.
        IF lv_value IS INITIAL.
          lv_value = '00000000'.
        ENDIF.
      WHEN OTHERS.
        " Schlüssel wie in SAP aufbereiten (führende Nullen, Materialnummer ...)
        IF iv_convert = abap_true AND is_field-convexit IS NOT INITIAL AND lv_value IS NOT INITIAL.
          DATA lr_val TYPE REF TO data.
          TRY.
              DATA(lv_type) = |{ is_field-tabname }-{ is_field-fieldname }|.
              CREATE DATA lr_val TYPE (lv_type).
              ASSIGN lr_val->* TO FIELD-SYMBOL(<lv_val>).
              DATA(lv_fm) = |CONVERSION_EXIT_{ is_field-convexit }_INPUT|.
              CALL FUNCTION lv_fm
                EXPORTING
                  input         = lv_value
                IMPORTING
                  output        = <lv_val>
                EXCEPTIONS
                  error_message = 1
                  OTHERS        = 2.
              IF sy-subrc = 0.
                lv_value = <lv_val>.
              ENDIF.
            CATCH cx_root.
              lv_value = iv_value.
          ENDTRY.
        ENDIF.
    ENDCASE.
    rv_lit = cl_abap_dyn_prg=>quote( lv_value ).
  ENDMETHOD.


  METHOD info_json.
    DATA: BEGIN OF ls_info,
            user   TYPE string,
            system TYPE string,
            client TYPE string,
            langu  TYPE string,
          END OF ls_info.
    ls_info-user = sy-uname.
    ls_info-system = sy-sysid.
    ls_info-client = sy-mandt.
    ls_info-langu = sy-langu.
    rv_json = /ui2/cl_json=>serialize( data = ls_info pretty_name = /ui2/cl_json=>pretty_mode-low_case ).
  ENDMETHOD.


  METHOD query_json.
    DATA ls_req TYPE ty_req.
    DATA lt_alias TYPE ty_aliases.
    DATA lt_sel TYPE ty_strings.
    DATA lt_whr TYPE ty_strings.
    DATA lt_grp TYPE ty_strings.
    DATA lt_ord TYPE ty_strings.
    DATA lt_cols TYPE ty_colinfos.
    DATA lt_comp TYPE cl_abap_structdescr=>component_table.
    DATA lv_from TYPE string.

    /ui2/cl_json=>deserialize( EXPORTING json = iv_body CHANGING data = ls_req ).

    " ---- Tabellen und Verknüpfungen
    DATA(lv_base) = check_table( ls_req-base ).
    APPEND VALUE #( alias = `T1` tab = lv_base ) TO lt_alias.
    lv_from = |{ lv_base } AS T1|.
    LOOP AT ls_req-joins INTO DATA(ls_join).
      DATA(lv_alias) = to_upper( condense( ls_join-alias ) ).
      IF NOT matches( val = lv_alias regex = '^T[0-9]{1,2}$' ) OR line_exists( lt_alias[ alias = lv_alias ] ).
        fail( |Alias { lv_alias } ist ungültig oder doppelt.| ).
      ENDIF.
      DATA(lv_jtab) = check_table( ls_join-tab ).
      IF ls_join-cond IS INITIAL.
        fail( |Die Verknüpfung mit { lv_jtab } hat keine Bedingung.| ).
      ENDIF.
      lv_from = lv_from && COND string( WHEN to_upper( ls_join-kind ) = 'L' THEN ` LEFT OUTER JOIN ` ELSE ` INNER JOIN ` )
             && |{ lv_jtab } AS { lv_alias } ON|.
      DATA(lv_first) = abap_true.
      LOOP AT ls_join-cond INTO DATA(ls_cond).
        DATA(ls_rf) = field( iv_tab = lv_jtab iv_field = ls_cond-rf ).
        DATA(lv_right) = ``.
        IF ls_cond-c = abap_true.
          " fester Wert, zum Beispiel Löschkennzeichen leer oder ein bestimmter Status
          lv_right = literal( is_field = ls_rf iv_value = ls_cond-v ).
        ELSE.
          DATA(lv_la) = to_upper( condense( ls_cond-la ) ).
          READ TABLE lt_alias INTO DATA(ls_left) WITH KEY alias = lv_la.
          IF sy-subrc <> 0.
            fail( |Die Verknüpfung mit { lv_jtab } verweist auf die unbekannte Tabelle { lv_la }.| ).
          ENDIF.
          DATA(ls_lf) = field( iv_tab = ls_left-tab iv_field = ls_cond-lf ).
          lv_right = |{ lv_la }~{ ls_lf-fieldname }|.
        ENDIF.
        lv_from = lv_from && COND string( WHEN lv_first = abap_true THEN ` ` ELSE ` AND ` )
               && |{ lv_alias }~{ ls_rf-fieldname } = { lv_right }|.
        lv_first = abap_false.
      ENDLOOP.
      APPEND VALUE #( alias = lv_alias tab = lv_jtab ) TO lt_alias.
    ENDLOOP.

    " ---- Spalten
    IF ls_req-cols IS INITIAL.
      fail( |Die Abfrage hat keine Spalten.| ).
    ENDIF.
    DATA(lv_has_agg) = abap_false.
    LOOP AT ls_req-cols INTO DATA(ls_col) WHERE agg IS NOT INITIAL.
      lv_has_agg = abap_true.
    ENDLOOP.
    LOOP AT ls_req-cols INTO ls_col.
      DATA(lv_idx) = sy-tabix.
      DATA(lv_id) = |C{ lv_idx }|.
      DATA(lv_agg) = to_upper( condense( ls_col-agg ) ).
      DATA ls_ci TYPE ty_colinfo.
      DATA lo_type TYPE REF TO cl_abap_datadescr.
      CLEAR ls_ci.
      ls_ci-id = lv_id.
      ls_ci-agg = lv_agg.
      IF lv_agg = 'COUNT' AND ls_col-f IS INITIAL.
        APPEND |COUNT( * ) AS { lv_id }| TO lt_sel.
        ls_ci-dt = 'INT4'.
        lo_type = cl_abap_elemdescr=>get_i( ).
      ELSE.
        DATA(lv_ca) = to_upper( condense( ls_col-a ) ).
        IF lv_ca IS INITIAL.
          lv_ca = `T1`.
        ENDIF.
        READ TABLE lt_alias INTO DATA(ls_ca) WITH KEY alias = lv_ca.
        IF sy-subrc <> 0.
          fail( |Spalte { lv_idx } verweist auf die unbekannte Tabelle { lv_ca }.| ).
        ENDIF.
        DATA(ls_cf) = field( iv_tab = ls_ca-tab iv_field = ls_col-f ).
        DATA(lv_ref) = |{ lv_ca }~{ ls_cf-fieldname }|.
        ls_ci-tab = ls_ca-tab.
        ls_ci-f = ls_cf-fieldname.
        ls_ci-t = COND #( WHEN ls_cf-scrtext_m IS NOT INITIAL THEN ls_cf-scrtext_m ELSE ls_cf-fieldtext ).
        ls_ci-dt = ls_cf-datatype.
        ls_ci-dec = ls_cf-decimals.
        ls_ci-cv = ls_cf-convexit.
        DATA(lo_field) = CAST cl_abap_datadescr( cl_abap_typedescr=>describe_by_name( |{ ls_ca-tab }-{ ls_cf-fieldname }| ) ).
        CASE lv_agg.
          WHEN ''.
            APPEND |{ lv_ref } AS { lv_id }| TO lt_sel.
            lo_type = lo_field.
            IF lv_has_agg = abap_true.
              APPEND lv_ref TO lt_grp.
            ENDIF.
          WHEN 'COUNT' OR 'COUNTD'.
            APPEND |COUNT( DISTINCT { lv_ref } ) AS { lv_id }| TO lt_sel.
            ls_ci-dt = 'INT4'.
            ls_ci-dec = 0.
            CLEAR ls_ci-cv.
            lo_type = cl_abap_elemdescr=>get_i( ).
          WHEN 'MIN' OR 'MAX'.
            APPEND |{ lv_agg }( { lv_ref } ) AS { lv_id }| TO lt_sel.
            lo_type = lo_field.
          WHEN 'SUM'.
            IF NOT ( ls_cf-datatype = 'DEC' OR ls_cf-datatype = 'CURR' OR ls_cf-datatype = 'QUAN' OR ls_cf-datatype = 'FLTP'
                  OR ls_cf-datatype = 'INT1' OR ls_cf-datatype = 'INT2' OR ls_cf-datatype = 'INT4' OR ls_cf-datatype = 'INT8' ).
              fail( |Summe geht nur bei Zahlenfeldern ({ ls_cf-fieldname } ist keins).| ).
            ENDIF.
            APPEND |SUM( { lv_ref } ) AS { lv_id }| TO lt_sel.
            IF ls_cf-datatype = 'FLTP'.
              lo_type = cl_abap_elemdescr=>get_f( ).
            ELSE.
              lo_type = cl_abap_elemdescr=>get_p( p_length = 16 p_decimals = CONV #( ls_cf-decimals ) ).
              ls_ci-dt = 'DEC'.
            ENDIF.
          WHEN 'AVG'.
            IF NOT ( ls_cf-datatype = 'DEC' OR ls_cf-datatype = 'CURR' OR ls_cf-datatype = 'QUAN' OR ls_cf-datatype = 'FLTP'
                  OR ls_cf-datatype = 'INT1' OR ls_cf-datatype = 'INT2' OR ls_cf-datatype = 'INT4' OR ls_cf-datatype = 'INT8' ).
              fail( |Mittelwert geht nur bei Zahlenfeldern ({ ls_cf-fieldname } ist keins).| ).
            ENDIF.
            APPEND |AVG( { lv_ref } ) AS { lv_id }| TO lt_sel.
            lo_type = cl_abap_elemdescr=>get_f( ).
            ls_ci-dt = 'FLTP'.
          WHEN OTHERS.
            fail( |Unbekannte Verdichtung { lv_agg }.| ).
        ENDCASE.
      ENDIF.
      APPEND ls_ci TO lt_cols.
      APPEND VALUE #( name = lv_id type = lo_type ) TO lt_comp.
    ENDLOOP.

    " ---- Filter
    LOOP AT ls_req-filt INTO DATA(ls_filt).
      DATA(lv_fa) = to_upper( condense( ls_filt-a ) ).
      IF lv_fa IS INITIAL.
        lv_fa = `T1`.
      ENDIF.
      READ TABLE lt_alias INTO DATA(ls_fa) WITH KEY alias = lv_fa.
      IF sy-subrc <> 0.
        fail( |Ein Filter verweist auf die unbekannte Tabelle { lv_fa }.| ).
      ENDIF.
      DATA(ls_ff) = field( iv_tab = ls_fa-tab iv_field = ls_filt-f ).
      DATA(lv_fref) = |{ lv_fa }~{ ls_ff-fieldname }|.
      DATA(lv_op) = to_upper( condense( ls_filt-op ) ).
      DATA(lv_line) = ``.
      CASE lv_op.
        WHEN 'EQ' OR 'NE' OR 'GT' OR 'GE' OR 'LT' OR 'LE'.
          lv_line = |{ lv_fref } { lv_op } { literal( is_field = ls_ff iv_value = ls_filt-v ) }|.
        WHEN 'BT'.
          lv_line = |{ lv_fref } BETWEEN { literal( is_field = ls_ff iv_value = ls_filt-v ) } AND { literal( is_field = ls_ff iv_value = ls_filt-v2 ) }|.
        WHEN 'CP' OR 'NP'.
          " Muster mit * und +: nur bei Textfeldern
          DATA(lv_pat) = ls_filt-v.
          REPLACE ALL OCCURRENCES OF '%' IN lv_pat WITH ''.
          REPLACE ALL OCCURRENCES OF '_' IN lv_pat WITH ''.
          REPLACE ALL OCCURRENCES OF '*' IN lv_pat WITH '%'.
          REPLACE ALL OCCURRENCES OF '+' IN lv_pat WITH '_'.
          IF lv_pat NA '%_'.
            lv_pat = |%{ lv_pat }%|.
          ENDIF.
          lv_line = |{ lv_fref }{ COND string( WHEN lv_op = 'NP' THEN ` NOT` ) } LIKE { cl_abap_dyn_prg=>quote( lv_pat ) }|.
        WHEN 'IN'.
          SPLIT ls_filt-v AT ',' INTO TABLE DATA(lt_vals).
          LOOP AT lt_vals INTO DATA(lv_val).
            CONDENSE lv_val.
            lv_line = lv_line && COND string( WHEN lv_line IS INITIAL THEN `` ELSE `, ` ) && literal( is_field = ls_ff iv_value = lv_val ).
          ENDLOOP.
          IF lv_line IS INITIAL.
            CONTINUE.
          ENDIF.
          lv_line = |{ lv_fref } IN ( { lv_line } )|.
        WHEN 'EMPTY' OR 'FILLED'.
          DATA(lv_init) = COND string(
            WHEN ls_ff-datatype = 'DATS' THEN `'00000000'`
            WHEN ls_ff-datatype = 'TIMS' THEN `'000000'`
            WHEN ls_ff-datatype = 'NUMC' THEN cl_abap_dyn_prg=>quote( repeat( val = `0` occ = CONV i( ls_ff-leng ) ) )
            WHEN ls_ff-datatype = 'INT1' OR ls_ff-datatype = 'INT2' OR ls_ff-datatype = 'INT4' OR ls_ff-datatype = 'INT8'
              OR ls_ff-datatype = 'DEC' OR ls_ff-datatype = 'CURR' OR ls_ff-datatype = 'QUAN' OR ls_ff-datatype = 'FLTP' THEN `0`
            ELSE `''` ).
          lv_line = |{ lv_fref } { COND string( WHEN lv_op = 'EMPTY' THEN `=` ELSE `<>` ) } { lv_init }|.
        WHEN 'NULL'.
          " kein Treffer in einer Tabelle, die mit „auch ohne Treffer“ verknüpft ist
          lv_line = |{ lv_fref } IS NULL|.
        WHEN 'NOTNULL'.
          lv_line = |{ lv_fref } IS NOT NULL|.
        WHEN OTHERS.
          fail( |Unbekannter Vergleich { lv_op }.| ).
      ENDCASE.
      IF lt_whr IS NOT INITIAL.
        lv_line = |AND { lv_line }|.
      ENDIF.
      APPEND lv_line TO lt_whr.
    ENDLOOP.

    " ---- Sortierung
    LOOP AT ls_req-sort INTO DATA(ls_sort).
      IF ls_sort-col < 1 OR ls_sort-col > lines( lt_cols ).
        CONTINUE.
      ENDIF.
      APPEND |C{ ls_sort-col }{ COND string( WHEN ls_sort-desc = abap_true THEN ` DESCENDING` ELSE ` ASCENDING` ) }| TO lt_ord.
    ENDLOOP.

    " ---- Lesen
    DATA(lv_max) = COND i( WHEN ls_req-maxrows < 1 THEN 500 WHEN ls_req-maxrows > 5000 THEN 5000 ELSE ls_req-maxrows ).
    DATA(lv_read) = lv_max + 1.
    DATA lr_tab TYPE REF TO data.
    FIELD-SYMBOLS <lt_res> TYPE STANDARD TABLE.
    DATA(lo_tab) = cl_abap_tabledescr=>create( p_line_type = cl_abap_structdescr=>create( lt_comp ) ).
    CREATE DATA lr_tab TYPE HANDLE lo_tab.
    ASSIGN lr_tab->* TO <lt_res>.

    " Listen mit Komma trennen (aktuelle Schreibweise von ABAP SQL)
    LOOP AT lt_sel ASSIGNING FIELD-SYMBOL(<lv_sel>).
      IF sy-tabix < lines( lt_sel ).
        <lv_sel> = <lv_sel> && `,`.
      ENDIF.
    ENDLOOP.
    LOOP AT lt_grp ASSIGNING FIELD-SYMBOL(<lv_grp>).
      IF sy-tabix < lines( lt_grp ).
        <lv_grp> = <lv_grp> && `,`.
      ENDIF.
    ENDLOOP.
    LOOP AT lt_ord ASSIGNING FIELD-SYMBOL(<lv_ord>).
      IF sy-tabix < lines( lt_ord ).
        <lv_ord> = <lv_ord> && `,`.
      ENDIF.
    ENDLOOP.

    SELECT (lt_sel) FROM (lv_from)
      WHERE (lt_whr)
      GROUP BY (lt_grp)
      ORDER BY (lt_ord)
      INTO TABLE @<lt_res>
      UP TO @lv_read ROWS.

    DATA(lv_more) = xsdbool( lines( <lt_res> ) > lv_max ).
    IF lv_more = abap_true.
      DELETE <lt_res> FROM lv_read.
    ENDIF.

    rv_json = |\{"columns":{ /ui2/cl_json=>serialize( data = lt_cols pretty_name = /ui2/cl_json=>pretty_mode-low_case ) }|
           && |,"rows":{ /ui2/cl_json=>serialize( data = <lt_res> numc_as_string = abap_true ) }|
           && |,"more":{ COND string( WHEN lv_more = abap_true THEN `true` ELSE `false` ) }\}|.
  ENDMETHOD.

ENDCLASS.
