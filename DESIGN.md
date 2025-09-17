# Design Document

By Ahmed Mohamady

Video overview: https://youtu.be/SWhEt14NbyI

## Scope
This database will be for a hospital. It will have the necessary entities to store and track patient information during their stay, as well as hospital employees, medicines in storage, and hospital rooms. As such, included in the database's scope is:

* Patients, including basic identifying information and admission and discharge dates
* Employees, including basic identifying information
* Care_Assignments, including the patient and the employee responsible for them
* Comments, from doctors/nurses pertaining to a patient
* Examinations, including the patient, the employee that examined them, the date of the examination, and the examination result
* Medicines, including basic information
* Medicine_Administration, including the medicine that was administered, the patient it was administered to, who administered it, the date, and the dosage
* Rooms, including basic information about the hospital room
* Room_Assignments, including the patient and the room they are staying in

Out of scope are elements like detailed information about diseases/conditions, medicinal usage and side effects, billing information, and other non-core attributes.

## Functional Requirements

This hospital database system supports the following functional requirements:

* Core Operations

- Add, update, view, and delete patients and employees
- Record and track patient examinations with results
- Enable staff to add comments about patient conditions
- Assign employees to care for patients with start/end dates

* Medicine Management

- Maintain medicine inventory with stock levels and expiration dates
- Record medicine administrations including dosage, timing, and administrator
- Track medicine usage and alert for low stock

* Room Management

- Assign patients to rooms and track occupancy
- Manage room availability and transfers
- View current room assignments

* Reporting

- View currently admitted patients and their caregivers
- Access patient care history and staff workloads

## Representation

### Entities

The database includes the following entities:

#### Patients

The `patients` table includes:

* `id`, which specifies the unique ID for the patient as an `INTEGER`. This column thus has the `PRIMARY KEY` constraint applied.
* `first_name`, which specifies the patient's first name as `TEXT`, given `TEXT` is appropriate for name fields.
* `last_name`, which specifies the patient's last name. `TEXT` is used for the same reason as `first_name`.
* `admission_date`, which specifies the date at which the patient was admitted to the hospital on, Dates are commonly represented using the `TEXT` datatype in SQLITE. Can be NULL if the patient hasn't been admitted yet, possibly if they just got an examination.
* `discharge_date`, which specifies the date at which the patient was discharged from the hospital on, `TEXT` is used for the same reason as `admission_date`. Can be NULL if the patient hasn't be discharged yet.

#### Employees

The `employees` table includes:

* `id`, which specifies the unique ID for the employee as an `INTEGER`. This column thus has the `PRIMARY KEY` constraint applied.
* `first_name`, which specifies the employees's first name as `TEXT`, given `TEXT` is appropriate for name fields.
* `last_name`, which specifies the employees's last name. `TEXT` is used for the same reason as `first_name`.
* `job_title`, which specifies the employee's job title within the hospital. `TEXT` is used given its appropriate for a title.
* `salary`, which specifies the salary of the employee. `INTEGER` is used given its usually a whole number.
* `employment_date`, which specifies the date at which the employee started working at the hospital, `TEXT` is used for the same reason as previous date attributes.

#### Comments

The `comments` table includes:

* `id`, which specifies the unique ID for the comment as an `INTEGER`. This column thus has the `PRIMARY KEY` constraint applied.
* `patient_id`, which is the ID of the patient as an `INTEGER`. This column thus has the `FOREIGN KEY` constraint applied, referencing the `id` column in the `patients` table to ensure data integrity.
* `employee_id`, which is the ID of the employee (e.g., nurse or doctor) who wrote the comment for the patient as an `INTEGER`. This column thus has the `FOREIGN KEY` constraint applied, referencing the `id` column in the `employees` table to ensure data integrity.
* `contents`, which contains the contents of the columns as `TEXT`, given that `TEXT` can still store long-form text.

#### Examinations

The `examinations` table includes:

* `id`, which specifies the unique ID for the examination entry as an `INTEGER`. This column thus has the `PRIMARY KEY` constraint applied.
* `patient_id`, which is the ID of the patient who was examined as an `INTEGER`. This column thus has the `FOREIGN KEY` constraint applied, referencing the `id` column in the `patients` table to ensure data integrity.
* `employee_id`, which is the ID of the employee (e.g., nurse or doctor) who examined the patient as an `INTEGER`. This column thus has the `FOREIGN KEY` constraint applied, referencing the `id` column in the `employees` table to ensure data integrity.
* `date`, which specifies the date at which the examination was performed. `TEXT` is used for the same reason as previous date attributes.
* `result`, which contains the result and diagonsis of the examination as `TEXT`, given that `TEXT` can still store short and long-form text.

#### Care_Assignments

The `care_assignments` table includes:

* `id`, which specifies the unique ID for the assignment entry as an `INTEGER`. This column thus has the `PRIMARY KEY` constraint applied.
* `patient_id`, which is the ID of the patient as an `INTEGER`. This column thus has the `FOREIGN KEY` constraint applied, referencing the `id` column in the `patients` table to ensure data integrity.
* `employee_id`, which is the ID of the employee (e.g., nurse or doctor) who was assigned to care for the patient as an `INTEGER`. This column thus has the `FOREIGN KEY` constraint applied, referencing the `id` column in the `employees` table to ensure data integrity.
* `start_date`, which specifies the date at which the employee was assigned to the patient. `TEXT` is used for the same reason as previous date attributes.
* `end_date`, which specifies the date at which the employee ended their assignment to the patient. `TEXT` is used for the same reason as previous date attributes. Can be NULL if the assignment hasn't ended yet.

#### Medicines

The `medicines` table includes:

* `id`, which specifies the unique ID for the medicine as an `INTEGER`. This column thus has the `PRIMARY KEY` constraint applied.
* `name`, which specifies the name of the medicine as `TEXT`, given `TEXT` is appropriate for name fields.
* `manufacturer`, which specifies the company that manufactures the medicine. `TEXT` is used given it's appropriate for company names.
* `batch_number`, which specifies the batch or lot number for tracking purposes. `TEXT` is used as batch numbers can contain letters and numbers.
* `expiration_date`, which specifies the date when the medicine expires, `TEXT` is used for the same reason as previous date attributes.
* `quantity_in_stock`, which specifies the current number of units available in inventory. `INTEGER` is used given it represents a count of items.
* `unit_type`, which specifies the unit of measurement for the medicine (e.g., tablets, ml, capsules). `TEXT` is used given it's appropriate for descriptive text.

#### Medicine_Administrations

The `medicine_adminstrations` table includes:

* `id`, which specifies the unique ID for the medicine administration as an `INTEGER`. This column thus has the `PRIMARY KEY` constraint applied.
* `medicine_id`, which is the ID of the medicine as an `INTEGER`. This column thus has the `FOREIGN KEY` constraint applied, referencing the `id` column in the `medicines` table to ensure data integrity.
* `patient_id`, which is the ID of the patient as an `INTEGER`. This column thus has the `FOREIGN KEY` constraint applied, referencing the `id` column in the `patients` table to ensure data integrity.
* `employee_id`, which is the ID of the employee (e.g., nurse or doctor) who administrated the medicine to the patient as an `INTEGER`. This column thus has the `FOREIGN KEY` constraint applied, referencing the `id` column in the `employees` table to ensure data integrity.
* `dosage`, which specifies the dosage strength of the medicine (e.g., 500mg, 10ml). `TEXT` is used as strength can include both numbers and units.
* `administration_time`, which specifies the date and time when the medicine was administrated, `TEXT` is used because it works with built-in datetime functions.

#### Rooms

The `rooms` table includes:

* `id`, which specifies the unique ID for the room as an `INTEGER`. This column thus has the `PRIMARY KEY` constraint applied.
* `room_number`, which specifies the room's number or identifier as `TEXT`, given room numbers can contain letters and numbers.
* `type`, which specifies the type or category of the room (e.g., General, ICU, Surgery). `TEXT` is used given it's appropriate for descriptive categories.
* `floor`, which specifies which floor of the hospital the room is located on. `INTEGER` is used as floor numbers are typically whole numbers.
* `capacity`, which specifies the maximum number of patients the room can accommodate. `INTEGER` is used given it represents a count.
* `availability_status`, which specifies the current status of the room (e.g., Available, Occupied, Maintenance). `TEXT` is used for status descriptions.

#### Room_Assignments

The `room_assignments` table includes:

* `id`, which specifies the unique ID for the room assignment as an `INTEGER`. This column thus has the `PRIMARY KEY` constraint applied.
* `patient_id`, which is the ID of the patient assigned to the room as an `INTEGER`. This column thus has the `FOREIGN KEY` constraint applied, referencing the `id` column in the `patients` table to ensure data integrity.
* `room_id`, which is the ID of the room that the patient was assigned to as an `INTEGER`. This column thus has the `FOREIGN KEY` constraint applied, referencing the `id` column in the `rooms` table to ensure data integrity.
* `assign_date`, which specifies the date at which the patient was assigned to the room on, Dates are commonly represented using the `TEXT` datatype in SQLITE.
* `leave_date`, which specifies the date at which the patient was no longer assigned to the room on, `TEXT` is used for the same reason as `admission_date`. Can be NULL if the patient hasn't left the room yet.

All columns are required and hence have the `NOT NULL` constraint applied where a `PRIMARY KEY` or `FOREIGN KEY` constraint is not unless otherwise specified.

### Relationships

The below entity relationship diagram describes the relationships among the entities in the database.

![ER Diagram](diagram.png)

As detailed by the diagram:

* One patient is capable of having 0 to many examinations. 0, if they haven't been examined yet, and many if they have been multiple times. Each examination is made by only one employee for only one patient. It is assumed that only one employee/doctor will be performing the examination not multiple at the same time.
* One patient is capable of having 0 to many comments written about their condition. Each comment is written by only one employee for only one patient.
* One patient is capable of having 0 to many employees assigned to them. 0, if they aren't staying at the hospital, possibly if they just got an examination and left, and many if they are staying and multiple nurses/doctors are assigned to them.
* One employee (e.g., nurse) is capable of being assigned to care for 0 to many patients.
* One patient is capable of having gotten 0 to many medicines administrated to them. Each administration is of only one medicine and done by only one employee to only one patient. It is assumed that only one employee is doing the medicine administration not multiple.
* One patient is capable of having been assigned to 0 rooms or many. 0, if they haven't ever stayed at the hospital and many if they stayed multiple times or changed rooms during their stay. Each room assignment is of only one room for only one patient.
* One employee is capable of performing 0 to many examinations. 0, if they haven't examined any patients yet (new employee), and many if they have examined multiple patients over time.
* One employee is capable of writing 0 to many comments about patients' conditions. 0, if they haven't written any comments yet, and many if they regularly document patient observations.
* One employee is capable of administering 0 to many medicines to patients. 0, if they don't have medication administration privileges or haven't administered any yet, and many if they regularly give medications to patients.
* One medicine is capable of being administered 0 to many times. 0, if it's new stock that hasn't been used yet, and many if it's been given to multiple patients or the same patient multiple times.

## Optimizations

Per the typical queries in `queries.sql`, it is common for users of the database to access the information about one patient or employee. For that reason, indexes are created on the `first_name` and `last_name` columns to speed the identification of patients and employees by those columns.

Similarly, it is also common practice for a user of the database to concerned with viewing data about a certain medicine. As such, an index is created on the `name` column in the `medicines` table to speed the identification of medicines by name.

When it comes to searching about rooms, it is also common to search by the room number as its more used than the id. As  As such, an index is created on the `room_number` column in the `rooms` table to speed the identification of rooms by room number.

## Limitations

* The database can not represent the scenario where multiple doctors are performing a single examination on a patient or if multiple employees (e.g., nurses) are administrating the medicine to one patient.
