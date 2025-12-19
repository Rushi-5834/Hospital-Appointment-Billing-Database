-- =========================
-- EXPLAIN PLAN BEFORE INDEX OPTIMIZATION
-- =========================

EXPLAIN
SELECT *
FROM appointments
WHERE doctor_id = 101;
