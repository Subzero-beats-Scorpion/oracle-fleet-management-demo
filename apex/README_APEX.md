Dieses Beispiel habe ich selbst erstellt, um einen schnellen Überblick über den Aufbau einer APEX-Anwendung zu geben.

Oracle APEX – Schnellstart

1. Melden Sie sich in Oracle APEX an und erstellen Sie einen Workspace (falls noch nicht vorhanden).

2. Erstellen Sie eine neue Anwendung → New Application.

3. Fügen Sie folgende Seiten hinzu:

      - Interaktiver Bericht auf VW_CAR_STATUS_REPORT (bereit für das Management).

      - Formular + Bericht auf CARS für einfache CRUD-Operationen.

4. Fügen Sie im Bericht vordefinierte Filter hinzu: `STATUS = IN_SERVICE` / `AVAILABLE`.  

5. Erstellen Sie ein Balkendiagramm (Bar Chart) über `TOTAL_MAINT_COST`, gruppiert nach `BRAND/MODEL`.  

6. (Optional) Erstellen Sie einen Prozess, der die Prozedur `LOG_MAINTENANCE` über einen Button „In die Werkstatt senden“ ausführt.  

