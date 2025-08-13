-- 03_queries.sql
-- Useful example queries for Fleet Management demo
-- These queries help to analyze the fleet, driver assignments, and maintenance status.

--------------------------------------------------------------------------------
-- 🚗 1. List all cars with their latest odometer reading and total maintenance cost
--------------------------------------------------------------------------------
SELECT
    c.ID,
    c.BRAND,
    c.MODEL,
    c.MODEL_YEAR,
    c.STATUS,
    NVL( (SELECT MAX(t.ODOMETER_KM) 
          FROM TELEMETRY t 
          WHERE t.CAR_ID = c.ID), 0) AS LAST_ODOMETER,
    NVL( (SELECT SUM(m.COST_EUR) 
          FROM MAINTENANCE m 
          WHERE m.CAR_ID = c.ID), 0) AS TOTAL_MAINT_COST
FROM CARS c
ORDER BY c.BRAND, c.MODEL;

--------------------------------------------------------------------------------
-- 🧑‍✈️ 2. Show which driver is currently assigned to which car
--------------------------------------------------------------------------------
SELECT
    a.ID AS ASSIGNMENT_ID,
    c.BRAND || ' ' || c.MODEL AS CAR,
    d.FULL_NAME AS DRIVER,
    a.START_DATE,
    a.END_DATE
FROM ASSIGNMENTS a
JOIN CARS c ON a.CAR_ID = c.ID
JOIN DRIVERS d ON a.DRIVER_ID = d.ID
WHERE a.END_DATE IS NULL  -- Only active assignments
ORDER BY a.START_DATE DESC;

--------------------------------------------------------------------------------
-- 🔧 3. List all maintenance records, newest first
--------------------------------------------------------------------------------
SELECT
    m.ID,
    c.BRAND || ' ' || c.MODEL AS CAR,
    m.STARTED_AT,
    m.FINISHED_AT,
    m.COST_EUR,
    m.DESCRIPTION
FROM MAINTENANCE m
JOIN CARS c ON m.CAR_ID = c.ID
ORDER BY m.STARTED_AT DESC;

--------------------------------------------------------------------------------
-- ⛽ 4. Find cars with low fuel (below 20%)
--------------------------------------------------------------------------------
SELECT
    c.BRAND || ' ' || c.MODEL AS CAR,
    t.ODOMETER_KM,
    t.FUEL_LEVEL
FROM TELEMETRY t
JOIN CARS c ON t.CAR_ID = c.ID
WHERE t.FUEL_LEVEL < 20
ORDER BY t.FUEL_LEVEL ASC;

--------------------------------------------------------------------------------
-- 📊 5. Summary: Average maintenance cost per brand
--------------------------------------------------------------------------------
SELECT
    c.BRAND,
    ROUND(AVG(m.COST_EUR), 2) AS AVG_MAINT_COST
FROM MAINTENANCE m
JOIN CARS c ON m.CAR_ID = c.ID
GROUP BY c.BRAND
ORDER BY AVG_MAINT_COST DESC;

