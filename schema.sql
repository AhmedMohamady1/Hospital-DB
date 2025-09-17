-- Create patients table
CREATE TABLE "patients" (
    "id" INTEGER PRIMARY KEY,
    "first_name" TEXT NOT NULL,
    "last_name" TEXT NOT NULL,
    "admission_date" TEXT,
    "discharge_date" TEXT
);

-- Create employees table
CREATE TABLE "employees" (
    "id" INTEGER PRIMARY KEY,
    "first_name" TEXT NOT NULL,
    "last_name" TEXT NOT NULL,
    "job_title" TEXT NOT NULL,
    "salary" INTEGER NOT NULL,
    "employment_date" TEXT NOT NULL
);

-- Create medicines table
CREATE TABLE "medicines" (
    "id" INTEGER PRIMARY KEY,
    "name" TEXT NOT NULL,
    "manufacturer" TEXT NOT NULL,
    "batch_number" TEXT NOT NULL,
    "expiration_date" TEXT NOT NULL,
    "quantity_in_stock" INTEGER NOT NULL,
    "unit_type" TEXT NOT NULL
);

-- Create rooms table
CREATE TABLE "rooms" (
    "id" INTEGER PRIMARY KEY,
    "room_number" TEXT NOT NULL,
    "type" TEXT NOT NULL,
    "floor" INTEGER NOT NULL,
    "capacity" INTEGER NOT NULL,
    "availability_status" TEXT NOT NULL
);

-- Create examinations table
CREATE TABLE "examinations" (
    "id" INTEGER PRIMARY KEY,
    "patient_id" INTEGER NOT NULL,
    "employee_id" INTEGER NOT NULL,
    "date" TEXT NOT NULL,
    "result" TEXT NOT NULL,
    FOREIGN KEY ("patient_id") REFERENCES "patients"("id"),
    FOREIGN KEY ("employee_id") REFERENCES "employees"("id")
);

-- Create comments table
CREATE TABLE "comments" (
    "id" INTEGER PRIMARY KEY,
    "patient_id" INTEGER NOT NULL,
    "employee_id" INTEGER NOT NULL,
    "contents" TEXT NOT NULL,
    FOREIGN KEY ("patient_id") REFERENCES "patients"("id"),
    FOREIGN KEY ("employee_id") REFERENCES "employees"("id")
);

-- Create care_assignments table
CREATE TABLE "care_assignments" (
    "id" INTEGER PRIMARY KEY,
    "patient_id" INTEGER NOT NULL,
    "employee_id" INTEGER NOT NULL,
    "start_date" TEXT NOT NULL,
    "end_date" TEXT,
    FOREIGN KEY ("patient_id") REFERENCES "patients"("id"),
    FOREIGN KEY ("employee_id") REFERENCES "employees"("id")
);

-- Create medicine_administrations table
CREATE TABLE "medicine_administrations" (
    "id" INTEGER PRIMARY KEY,
    "medicine_id" INTEGER NOT NULL,
    "patient_id" INTEGER NOT NULL,
    "employee_id" INTEGER NOT NULL,
    "dosage" TEXT NOT NULL,
    "administration_time" TEXT NOT NULL,
    FOREIGN KEY ("medicine_id") REFERENCES "medicines"("id"),
    FOREIGN KEY ("patient_id") REFERENCES "patients"("id"),
    FOREIGN KEY ("employee_id") REFERENCES "employees"("id")
);

-- Create room_assignments table
CREATE TABLE "room_assignments" (
    "id" INTEGER PRIMARY KEY,
    "patient_id" INTEGER NOT NULL,
    "room_id" INTEGER NOT NULL,
    "assign_date" TEXT NOT NULL,
    "leave_date" TEXT,
    FOREIGN KEY ("patient_id") REFERENCES "patients"("id"),
    FOREIGN KEY ("room_id") REFERENCES "rooms"("id")
);

-- Create indexes to speed common searches
CREATE INDEX "patient_name_search" ON "patients" ("first_name", "last_name");
CREATE INDEX "employee_name_search" ON "employees" ("first_name", "last_name");
CREATE INDEX "medicine_name_search" ON "medicines" ("name");
CREATE INDEX "room_number_search" ON "rooms"("room_number");
