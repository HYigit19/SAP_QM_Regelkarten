# SAP QM Regelkarten

Webanwendung für SAP QM: Messwerte je Merkmal als Regelkarte mit Prozessfähigkeit. Sie läuft direkt in SAP, liest live aus den Tabellen und ändert nichts.

## Stand

- Weboberfläche und ABAP-Objekte sind fertig und gegen Beispieldaten geprüft (Demo-Server, siehe unten).
- **In SAP installiert** (S/4HANA 2023, Paket `$TMP`, Transaktion `ZQM_SPC`) und am 30.12.2026 gegen echte Daten geöffnet.
- Gelaufen: Merkmalsliste und Regelkarte mit Toleranzen aus dem Prüflos, ohne Fehlermeldung.
- Noch nicht bestätigt: Lange Reihen (im Testsystem höchstens 3 Prüflose je Merkmal) und der Abgleich der Werte mit der Ergebnisanzeige in SAP.

## Ansichten

- **Merkmale:** alle messenden Merkmale je Material mit Zahl der Prüflose.
- **Regelkarte:** Verlauf der Mittelwerte mit Eingriffsgrenzen, Toleranzen und Sollwert, dazu Cp, Cpk, auffällige Prüflose und die Tabelle aller Werte.

## Aufbau

| Ordner | Inhalt |
|---|---|
| `abap/src/` | ABAP-Objekte im abapGit-Format: Dienstklasse `ZCL_QM_SPC_API`, Seitenklasse `ZCL_QM_SPC_UI` (erzeugt), Programm und Transaktion `ZQM_SPC` |
| `web/index.html` | Die Weboberfläche in einer Datei |
| `web/werkzeuge/` | Demo-Server mit Beispieldaten und der Erzeuger der Seitenklasse |

Gelesen werden nur diese Tabellen: `QALS`, `QAMV`, `QAMR`, `MAKT`. Je Tabelle prüft der Dienst die Anzeigeberechtigung wie SE16.

## Installieren in SAP

1. Klassen `ZCL_QM_SPC_UI` und `ZCL_QM_SPC_API` sowie Programm `ZQM_SPC` anlegen (abapGit oder von Hand aus `abap/src/`) und aktivieren.
2. In SICF unter `/default_host/sap/bc/` den Dienst `zqm_spc` anlegen, als Handler `ZCL_QM_SPC_API` eintragen und den Dienst aktivieren.
3. In SE93 die Transaktion `ZQM_SPC` zum Programm `ZQM_SPC` anlegen.
4. Transaktion `ZQM_SPC` starten.

## Ohne SAP ausprobieren

```
cd web
node werkzeuge/demo-server.mjs
```

Danach http://localhost:8090/ öffnen. Der Demo-Server liefert dieselbe Seite mit erfundenen Beispieldaten.

Nach jeder Änderung an `web/index.html`: `node werkzeuge/abap-seite-erzeugen.mjs` ausführen und die Klasse `ZCL_QM_SPC_UI` in SAP neu aktivieren.

## Wie gerechnet wird

- Messende Merkmale erkennt die Seite an der Maßeinheit (QAMV-MASSEINHSW).
- Eingriffsgrenzen: Mittelwert ± 3 Streuungen, Streuung aus der mittleren Spannweite aufeinanderfolgender Prüflose.
- Cp und Cpk rechnen mit der Streuung innerhalb der Lose (QAMR-VARIANZ). Fehlt sie, mit der Streuung der Losmittelwerte als Näherung.
- Auffällig sind: Wert außerhalb der Eingriffsgrenzen oder der Toleranz, 7 Werte in Folge auf einer Seite des Mittelwerts, 7 Werte in Folge steigend oder fallend.
- Gelesen werden die letzten 200 Prüflose im Zeitraum. Einzelwerte (QASE) wertet die Seite nicht aus.
