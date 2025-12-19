-- =========================
-- APPOINTMENT + BILL TRANSACTION
-- =========================

START TRANSACTION;

-- Book appointment
INSERT INTO appointments
VALUES (6001, 1001, 101, '2025-01-15 10:30:00', 'BOOKED');

-- Generate bill
INSERT INTO bills
VALUES (9001, 6001, CURRENT_TIMESTAMP, 0, 'PENDING');

COMMIT;
