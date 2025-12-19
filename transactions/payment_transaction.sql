-- =========================
-- PAYMENT TRANSACTION (ROLLBACK DEMO)
-- =========================

START TRANSACTION;

-- Attempt payment
INSERT INTO payments
VALUES (16001, 8001, CURRENT_TIMESTAMP, 500);

-- Simulate failure
ROLLBACK;
