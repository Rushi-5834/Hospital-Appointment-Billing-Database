-- =========================
-- BASIC QUERIES
-- =========================

-- 1. List all patients
SELECT * FROM patients;

-- 2. List doctors with departments
SELECT d.doctor_name, dept.department_name
FROM doctors d
JOIN departments dept
ON d.department_id = dept.department_id;

-- 3. All appointments
SELECT appointment_id, appointment_time, status
FROM appointments;

-- 4. Only booked appointments
SELECT *
FROM appointments
WHERE status = 'BOOKED';

-- 5. Medical services list
SELECT service_name, service_cost
FROM medical_services;
