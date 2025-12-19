-- ============================================================
-- FINAL DATABASE VERIFICATION / HEALTH CHECK
-- ============================================================
-- Purpose:
-- Confirms that all core tables exist and contain data
-- after full project execution.
-- ============================================================

SELECT
    (SELECT COUNT(*) FROM patients)     AS patients,
    (SELECT COUNT(*) FROM doctors)      AS doctors,
    (SELECT COUNT(*) FROM appointments) AS appointments,
    (SELECT COUNT(*) FROM bills)        AS bills,
    (SELECT COUNT(*) FROM payments)     AS payments;
