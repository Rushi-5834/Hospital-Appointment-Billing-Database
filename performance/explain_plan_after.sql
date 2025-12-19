-- =========================
-- EXPLAIN PLAN AFTER INDEX OPTIMIZATION
-- =========================

EXPLAIN
SELECT *
FROM appointments
WHERE doctor_id = 101
AND appointment_time = '2025-01-10 10:00:00';
