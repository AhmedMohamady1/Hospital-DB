-- Insert dummy data for patients (3 records)
INSERT INTO "patients" ("id", "first_name", "last_name", "admission_date", "discharge_date") VALUES
(1, 'John', 'Smith', '2024-09-10', NULL),
(2, 'Maria', 'Garcia', '2024-09-12', '2024-09-15'),
(3, 'David', 'Johnson', '2024-09-14', NULL);

-- Insert dummy data for employees (3 records)
INSERT INTO "employees" ("id", "first_name", "last_name", "job_title", "salary", "employment_date") VALUES
(1, 'Dr. Alice', 'Thompson', 'Cardiologist', 150000, '2020-03-15'),
(2, 'Nurse Lisa', 'Anderson', 'Registered Nurse', 65000, '2021-01-10'),
(3, 'Dr. James', 'Wilson', 'Emergency Physician', 140000, '2019-08-22');

-- Insert dummy data for medicines (3 records)
INSERT INTO "medicines" ("id", "name", "manufacturer", "batch_number", "expiration_date", "quantity_in_stock", "unit_type") VALUES
(1, 'Aspirin', 'PharmaCorp', 'ASP2024001', '2025-12-31', 500, 'tablets'),
(2, 'Morphine', 'PainRelief Inc', 'MOR2024003', '2025-08-20', 50, 'ml'),
(3, 'Insulin', 'DiabetesCare', 'INS2024005', '2025-06-30', 100, 'units');

-- Insert dummy data for rooms (3 records)
INSERT INTO "rooms" ("id", "room_number", "type", "floor", "capacity", "availability_status") VALUES
(1, '101', 'General', 1, 2, 'Occupied'),
(2, '201', 'ICU', 2, 1, 'Occupied'),
(3, '102', 'General', 1, 1, 'Available');

-- Insert dummy data for examinations (3 records)
INSERT INTO "examinations" ("id", "patient_id", "employee_id", "date", "result") VALUES
(1, 1, 1, '2024-09-10', 'Blood pressure elevated, recommended medication adjustment'),
(2, 2, 3, '2024-09-12', 'Minor laceration treated, patient stable'),
(3, 3, 1, '2024-09-14', 'Routine checkup, all vitals normal');

-- Insert dummy data for comments (2 records)
INSERT INTO "comments" ("id", "patient_id", "employee_id", "contents") VALUES
(1, 1, 2, 'Patient is cooperative and following medication schedule well'),
(2, 3, 2, 'Needs assistance with mobility, using walker');

-- Insert dummy data for care_assignments (3 records)
INSERT INTO "care_assignments" ("id", "patient_id", "employee_id", "start_date", "end_date") VALUES
(1, 1, 2, '2024-09-10', NULL),
(2, 2, 2, '2024-09-12', '2024-09-15'),
(3, 3, 2, '2024-09-14', NULL);

-- Insert dummy data for medicine_administrations (3 records)
INSERT INTO "medicine_administrations" ("id", "medicine_id", "patient_id", "employee_id", "dosage", "administration_time") VALUES
(1, 1, 1, 2, '100mg', '2024-09-10 08:00:00'),
(2, 2, 2, 2, '5ml', '2024-09-12 15:45:00'),
(3, 3, 3, 2, '20 units', '2024-09-14 07:00:00');

-- Insert dummy data for room_assignments (3 records)
INSERT INTO "room_assignments" ("id", "patient_id", "room_id", "assign_date", "leave_date") VALUES
(1, 1, 1, '2024-09-10', NULL),
(2, 2, 1, '2024-09-12', '2024-09-15'),
(3, 3, 2, '2024-09-14', NULL);

-- =================================================================
-- COMMONLY USED QUERY STATEMENTS
-- =================================================================

-- 1. View all currently admitted patients (not discharged)
SELECT "first_name", "last_name", "admission_date"
FROM "patients"
WHERE "discharge_date" IS NULL;

-- 2. Get all examinations with patient and doctor information
SELECT
    p."first_name" || ' ' || p."last_name" AS patient_name,
    e."first_name" || ' ' || e."last_name" AS doctor_name,
    ex."date",
    ex."result"
FROM "examinations" ex
JOIN "patients" p ON ex."patient_id" = p."id"
JOIN "employees" e ON ex."employee_id" = e."id";

-- 3. View all medicine administrations with patient and medicine details
SELECT
    p."first_name" || ' ' || p."last_name" AS patient_name,
    m."name" AS medicine_name,
    ma."dosage",
    ma."administration_time",
    e."first_name" || ' ' || e."last_name" AS administered_by
FROM "medicine_administrations" ma
JOIN "patients" p ON ma."patient_id" = p."id"
JOIN "medicines" m ON ma."medicine_id" = m."id"
JOIN "employees" e ON ma."employee_id" = e."id";

-- 4. Find available rooms
SELECT "room_number", "type", "floor", "capacity"
FROM "rooms"
WHERE "availability_status" = 'Available';

-- 5. Check medicine inventory (low stock alert)
SELECT "name", "quantity_in_stock", "unit_type", "expiration_date"
FROM "medicines"
WHERE "quantity_in_stock" < 100
ORDER BY "quantity_in_stock" ASC;
