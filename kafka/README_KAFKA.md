Dieses kleine Beispiel habe ich selbst erstellt, um den Ablauf einer einfachen Kafka-Integration mit Oracle zu üben.

# Kafka – Demo-Idee (konzeptionell)

**Ziel:** Echtzeit-Ingestion von Telemetriedaten (Kilometerstand, Kraftstoffstand) und Speicherung in der Tabelle `TELEMETRY`.

1. Definiere ein Topic, z. B. `telemetry-cars`.
2. Ein **Producer** veröffentlicht JSON-Nachrichten, z. B.:
   ```json
   {"car_id": 3, "odometer_km": 1250.7, "fuel_level": 42.3, "note": "trip"}

3. Ein kleiner Consumer (z. B. in Python oder Node.js) parst das JSON und führt in Oracle ein:

```sql
INSERT INTO TELEMETRY (ID, CAR_ID, ODOMETER_KM, FUEL_LEVEL, NOTE)
VALUES (SEQ_TELEM.NEXTVAL, :car_id, :km, :fuel, :note);
```

4. Der APEX-Report auf VW_CAR_STATUS_REPORT zeigt die neuen Werte nach dem Aktualisieren an.
(Für den Test habe ich Dummy-Daten verwendet, in einem realen Szenario könnten Live-Datenströme angebunden werden.)

