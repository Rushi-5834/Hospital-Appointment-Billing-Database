# Hospital Appointment & Billing Database

A production-style SQL project that models real-world hospital appointment,
billing, and payment workflows using **pure database logic**.

This project demonstrates strong database design, business rule enforcement,
transaction handling, and advanced SQL skills. It is suitable for
**placements, internships, and freelance SQL developer roles**.

---

## Key Highlights

- Fully normalized relational schema (3NF)
- Real hospital entities: patients, doctors, departments, appointments, billing
- Business rules enforced at the database level using triggers
- Transaction-safe billing and payment processing
- Advanced SQL queries and analytical reports
- Performance optimization using indexes and EXPLAIN
- No frontend or backend dependency (database-only project)

---

## Tech Stack

- MySQL 8.x
- MySQL Stored Procedures
- MySQL Triggers
- MySQL Transactions
- MySQL Views and Indexing
- MySQL Workbench

---

## Project Structure

### Root
- **README.md** – Project documentation and execution guide

### docs/
- **project_overview.md** – High-level project description
- **er_diagram.txt** – ER diagram (textual representation)
- **business_rules.md** – Business rules enforced in the database
- **assumptions.md** – Design assumptions

### schema/
- **01_create_tables.sql** – Table creation scripts
- **02_constraints.sql** – Primary key, foreign key, and check constraints
- **03_indexes.sql** – Indexes for performance optimization

### data/
- **01_master_data.sql** – Departments, doctors, medical services
- **02_sample_patients.sql** – Sample patient records
- **03_sample_appointments.sql** – Sample appointments
- **04_sample_billing.sql** – Bills and payments data

### procedures/
- **register_patient.sql** – Patient registration procedure
- **book_appointment.sql** – Appointment booking procedure
- **generate_bill.sql** – Bill generation procedure
- **add_bill_service.sql** – Add services to a bill
- **process_payment.sql** – Payment processing with validation
- **cancel_appointment.sql** – Appointment cancellation logic

### triggers/
- **trg_prevent_double_booking.sql** – Prevent overlapping doctor appointments
- **trg_calculate_bill_total.sql** – Auto-calculate bill total
- **trg_update_bill_status.sql** – Auto-update bill status after payment

### views/
- **vw_admin_dashboard.sql** – Admin appointment overview
- **vw_doctor_revenue.sql** – Doctor-wise revenue summary
- **vw_pending_payments.sql** – Pending payments overview

### queries/
- **basic_queries.sql** – Simple SELECT queries
- **intermediate_queries.sql** – JOIN-based queries
- **advanced_reports.sql** – Aggregations and analytical reports

### transactions/
- **appointment_transaction.sql** – Appointment and billing transaction demo
- **payment_transaction.sql** – Payment rollback demonstration

### performance/
- **explain_plan_before.sql** – Query plan before indexing
- **explain_plan_after.sql** – Query plan after indexing
- **optimization_notes.md** – Performance tuning explanation
- **final_database_verification.sql** – Database health check query

### screenshots/

- **01_tables_created.png** – Table creation proof
- **02_constraints_applied.png** – Constraints applied
- **03_indexes_created.png** – Index creation
- **04_master_data.png** – Master data insertion
- **05_patients.png** – Patient records inserted
- **06_appointments.png** – Appointment records
- **07_bills.png** – Billing records
- **08_payments.png** – Payment records

- **09_procedures_created.png** – Stored procedures successfully created
- **10_triggers_created.png** – Triggers successfully created
- **11_double_booking_error.png** – Trigger enforcement (double booking prevention)

- **12_doctor_revenue.png** – Doctor-wise revenue view output
- **13_patient_appointment_history.png** – Patient appointment history report
- **14_department_revenue.png** – Department-wise revenue report
- **15_doctor_revenue_rankings.png** – Doctor revenue ranking report

- **16_transaction_commit.png** – Successful transaction commit
- **17_transaction_rollback.png** – Transaction rollback demonstration

- **18_explain_before.png** – EXPLAIN plan before optimization
- **19_explain_after.png** – EXPLAIN plan after optimization

- **20_final_database_verification.png** – Final database health and consistency check


---

## How to Run (From Scratch)

Follow these steps to execute the project from a clean MySQL setup using MySQL Workbench.

### Step 1: Create and Select Database
- CREATE DATABASE hospital_db;
- USE hospital_db;

### Step 2: Create Schema
Execute in order:
- schema/01_create_tables.sql
- schema/02_constraints.sql
- schema/03_indexes.sql

### Step 3: Load Sample Data
- data/01_master_data.sql
- data/02_sample_patients.sql
- data/03_sample_appointments.sql
- data/04_sample_billing.sql

### Step 4: Create Stored Procedures
- Execute all SQL files in the procedures/ directory

### Step 5: Create Triggers
- Execute all SQL files in the triggers/ directory

### Step 6: Create Views and Run Reports
- Execute files in views/
- Run queries from queries/

### Step 7: Test Transactions and Performance
- Execute files in transactions/
- Run EXPLAIN queries from performance/

---

## Validation and Proof

This project has been fully executed and validated using **MySQL Workbench**.
All execution proof is available in the **screenshots/** directory.

### Validation Coverage

- Table creation
- Constraint and index application
- Sample data insertion
- Stored procedure compilation
- Trigger-based business rule enforcement
- View creation and reporting
- Transaction handling (COMMIT and ROLLBACK)
- Performance optimization using EXPLAIN
- Final database consistency verification

---

## Notes

- All business logic is implemented at the database layer
- No frontend, backend, or API framework is used
- The project models real-world hospital workflows
- Designed with an enterprise and interview-ready mindset

---

## Author

**Rushikesh Mundaware**  
B.Tech (Information Technology)  
Aspiring SQL / Backend Developer
