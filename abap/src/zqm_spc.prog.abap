*&---------------------------------------------------------------------*
*& Report           ZQM_SPC
*&---------------------------------------------------------------------*
*& SAP QM Regelkarten im SAP GUI öffnen.
*& Zeigt die Webanwendung des HTTP-Dienstes /sap/bc/zqm_spc in einem
*& Browserfenster des SAP GUI. Die Anmeldung übernimmt das SAP GUI
*& (Anmeldeticket), ein Kennwort ist nicht nötig.
*&---------------------------------------------------------------------*
REPORT zqm_spc.

SELECTION-SCREEN BEGIN OF SCREEN 1001 TITLE c_title.
SELECTION-SCREEN BEGIN OF LINE.
SELECTION-SCREEN COMMENT 1(60) c_hint.
SELECTION-SCREEN END OF LINE.
SELECTION-SCREEN END OF SCREEN 1001.

DATA go_html TYPE REF TO cl_gui_html_viewer.

AT SELECTION-SCREEN OUTPUT.
  IF go_html IS NOT BOUND.
    DATA lv_host TYPE string.
    DATA lv_port TYPE string.
    DATA lv_prot TYPE string.
    DATA lv_url TYPE c LENGTH 1024.
    cl_http_server=>if_http_server~get_location(
      IMPORTING
        host         = lv_host
        port         = lv_port
        out_protocol = lv_prot ).
    lv_url = |{ to_lower( lv_prot ) }://{ lv_host }:{ lv_port }/sap/bc/zqm_spc/?sap-client={ sy-mandt }|.
    go_html = NEW #( parent = cl_gui_container=>screen0 ).
    go_html->enable_sapsso( enabled = abap_true ).
    go_html->show_url( url = lv_url ).
  ENDIF.

START-OF-SELECTION.
  c_title = 'QM Regelkarten'.
  c_hint = 'Die Seite wird geladen ...'.
  CALL SELECTION-SCREEN 1001.
