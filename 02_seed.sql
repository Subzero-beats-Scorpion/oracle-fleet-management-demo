-- 02_seed.sql
-- Test data for Fleet Management demo
-- This script populates the schema with sample records for cars, drivers, assignments, telemetry, and maintenance.

-- Cars table – sample vehicles in different statuses
INSERT INTO CARS (ID, VIN, BRAND, MODEL, MODEL_YEAR, STATUS) 
VALUES (SEQ_CARS.NEXTVAL, 'WBA1A2345BMWI4001', 'BMW', 'i4', 2024, 'AVAILABLE');

INSERT INTO CARS (ID, VIN, BRAND, MODEL, MODEL_YEAR, STATUS) 
VALUES (SEQ_CARS.NEXTVAL, 'WBA1A2345BMWX5002', 'BMW', 'X5', 2025, 'IN_SERVICE');

INSERT INTO CARS (ID, VIN, BRAND, MODEL, MODEL_YEAR, STATUS) 
VALUES (SEQ_CARS.NEXTVAL, 'WBA1A2345BMWM3003', 'BMW', 'M3', 2023, 'IN_USE');

-- Drivers table – people eligible to operate vehicles
INSERT INTO DRIVERS (ID, FULL_NAME, LICENSE_NO) 
VALUES (SEQ_DRIVERS.NEXTVAL, 'Max Mustermann', 'R-123-456');

INSERT INTO DRIVERS (ID, FULL_NAME, LICENSE_NO) 
VALUES (SEQ_DRIVERS.NEXTVAL, 'Erika Musterfrau', 'R-789-012');

-- Assignments table – which driver is assigned to which car
INSERT INTO ASSIGNMENTS (ID, CAR_ID, DRIVER_ID, START_DATE) 
VALUES (SEQ_ASSIGN.NEXTVAL, 1, 1, DATE '2025-07-01');

INSERT INTO ASSIGNMENTS (ID, CAR_ID, DRIVER_ID, START_DATE) 
VALUES (SEQ_ASSIGN.NEXTVAL, 3, 2, DATE '2025-07-15');

-- Telemetry table – odometer readings, fuel level, notes
INSERT INTO TELEMETRY (ID, CAR_ID, TS, ODOMETER_KM, FUEL_LEVEL, NOTE) 
VALUES (SEQ_TELEM.NEXTVAL, 1, SYSTIMESTAMP, 1520.5, 78, 'Initial reading');

INSERT INTO TELEMETRY (ID, CAR_ID, TS, ODOMETER_KM, FUEL_LEVEL, NOTE) 
VALUES (SEQ_TELEM.NEXTVAL, 3, SYSTIMESTAMP, 987.2, 35, 'City drive');

-- Maintenance table – service and repair history
INSERT INTO MAINTENANCE (ID, CAR_ID, STARTED_AT, COST_EUR, DESCRIPTION) 
VALUES (SEQ_MAINT.NEXTVAL, 2, DATE '2025-08-01', 350.00, 'Brake pads and inspection');

-- Save all changes
COMMIT;

