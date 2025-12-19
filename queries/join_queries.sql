-- =========================
-- INTERMEDIATE QUERIES
-- =========================

-- 1. Patient appointment history
SELECT
    p.patient_name,
    a.appointment_time,
    a.status,
    d.doctor_name
FROM patients p
JOIN appointments a ON p.patient_id = a.patient_id
JOIN doctors d ON a.doctor_id = d.doctor_id
ORDER BY p.patient_name, a.appointment_time;

-- 2. Doctor daily schedule (today)
SELECT
    d.doctor_name,
    a.appointment_time
FROM doctors d
JOIN appointments a ON d.doctor_id = a.doctor_id
WHERE DATE(a.appointment_time) = CURDATE()
ORDER BY a.appointment_time;

-- 3. Department-wise appointment count
SELECT
    dept.department_name,
    COUNT(*) AS total_appointments
FROM departments dept
JOIN doctors d ON dept.department_id = d.department_id
JOIN appointments a ON d.doctor_id = a.doctor_id
GROUP BY dept.department_name;

-- 4. Pending bills
SELECT bill_id, total_amount
FROM bills
WHERE status = 'PENDING';
