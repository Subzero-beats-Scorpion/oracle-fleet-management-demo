# Oracle Fleet Management Demo – SQL & PL/SQL Practice Project

**DE:** Dieses kleine Oracle-Datenbankprojekt wurde als Übung im Bereich Digitalisierung und Data Analytics erstellt.  
Es demonstriert grundlegende SQL- und PL/SQL-Fähigkeiten, die für die Arbeit mit Oracle-Datenbanken relevant sind, einschließlich Tabellenstrukturen, Abfragen, Views, Prozeduren und Funktionen.  
Das Szenario bildet eine vereinfachte Fahrzeugflotte ab, wie sie in realen Unternehmensumgebungen verwaltet werden könnte.

**EN:** This small Oracle/SQL project demonstrates basic concepts relevant for work in Digitalization & Data Analytics (Oracle, SQL Developer, Oracle APEX, Kafka*).  
It showcases database schema creation, sample data, queries, views, PL/SQL procedures, and basic APEX integration.  
Technologies: Oracle Database (SQL, PL/SQL). APEX/Kafka are mentioned as optional extensions.

---

## Structure
- `01_schema.sql` – tables, constraints, views
- `01b_sequences_triggers.sql` – sequences and triggers for auto-increment IDs
- `02_seed.sql` – test data
- `03_queries.sql` – useful queries (reports)
- `04_procedures.sql` – PL/SQL procedures/functions and example calls
- `apex/README_APEX.md` – steps to quickly create a report & form in Oracle APEX
- `kafka/README_KAFKA.md` – idea for a simple stream ingest (conceptual)

---

## How to run (Oracle XE + SQL Developer)
1. Install **Oracle Database Express Edition (XE)** or use an existing Oracle instance.
2. Create a dedicated user (e.g. `FLEET`) with basic privileges.
3. Open **SQL Developer** and run scripts in this order:
   - `01_schema.sql`
   - `01b_sequences_triggers.sql`
   - `02_seed.sql`
   - `03_queries.sql` (run queries selectively)
   - `04_procedures.sql` (create procedures/functions, then run `BEGIN ... END;` blocks)
4. (Optional) In APEX, create an application based on `VW_CAR_STATUS_REPORT` and `CARS` table.
5. (Optional) Check `kafka/` for a conceptual real-time ingestion idea.

---

## Features
- Simple **fleet management** model: cars, drivers, assignments, maintenance, telemetry.
- **Queries** for reports: cars in service, costs, usage.
- **PL/SQL**: procedure to log maintenance and update car status; function to calculate days in service.
- **View** for quick reporting in APEX.
- **Trigger & sequence** to auto-generate IDs without manual input.

---

## Notes
Scripts are written for Oracle (types `VARCHAR2`, `NUMBER`, `DATE`, sequences, `DUAL`, `NVL`, `SYSTIMESTAMP`).  
Easily adaptable to other RDBMS, but the purpose is **Oracle**.

---

© 2025 Vlad Valentin Ebert – Public for evaluation.
