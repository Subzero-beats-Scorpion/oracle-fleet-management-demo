This demo project was created as part of my self-study in Oracle APEX, SQL and database design, to demonstrate skills relevant for real-world fleet management solutions.


# Oracle APEX – Quick Setup Guide for Fleet Management Demo Project

This guide explains how to set up and explore the Fleet Management demo project in **Oracle APEX**.

---

## 1️⃣ Create a Workspace
1. Log in to [Oracle APEX](https://apex.oracle.com/).
2. If you don’t have a workspace, create one (Database user mode is fine).
3. Import or run the SQL scripts:
   - `01_schema.sql` – creates tables, sequences, and view.
   - `02_seed.sql` – inserts sample data.
   - `03_queries.sql` – contains example queries.

---

## 2️⃣ Create a New Application
1. Go to **App Builder** → **Create** → **New Application**.
2. Name the app: **Fleet Management**.
3. Add the following pages:
   - **Interactive Report** on `VW_CAR_STATUS_REPORT` → for quick fleet overview.
   - **Form + Report** on `CARS` → for CRUD (create, read, update, delete) car records.
   - **Form + Report** on `DRIVERS` → for CRUD driver records.

---

## 3️⃣ Add Reports & Filters
- In the **Interactive Report**:
  - Add filters for `STATUS = 'AVAILABLE'` and `STATUS = 'IN_SERVICE'`.
  - Add a search bar for VIN, brand, or model.
- Create a **Bar Chart** showing `TOTAL_MAINT_COST` grouped by `BRAND`.

---

## 4️⃣ Optional: Maintenance Logging Button
- Create a **Button** labeled `Send to Service` in the `CARS` form.
- Set up a **Process** that calls a stored procedure (e.g., `LOG_MAINTENANCE`) to log maintenance events.

---

## 5️⃣ Run and Explore
- Use the Navigation Menu to:
  - View the fleet overview.
  - Manage cars and drivers.
  - Analyze maintenance costs via charts.

---

## 📌 Tips
- You can extend this demo with **Kafka** integration for real-time telemetry.
- Use APEX themes for a modern UI.
- The dataset is small; feel free to add more cars and drivers for testing.

---

**Author:** Vlad Ebert
**GitHub Repo:** https://github.com/Subzero-beats-Scorpion
