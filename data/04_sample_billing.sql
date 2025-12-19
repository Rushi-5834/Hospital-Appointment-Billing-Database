-- =========================
-- BILLS
-- =========================
INSERT INTO bills VALUES
(8001, 5002, CURRENT_TIMESTAMP, 0, 'PENDING');

INSERT INTO bills VALUES
(8002, 5003, CURRENT_TIMESTAMP, 0, 'PENDING');

-- =========================
-- BILL SERVICES
-- =========================
INSERT INTO bill_services VALUES (10001, 8001, 201, 1);
INSERT INTO bill_services VALUES (10002, 8001, 204, 2);

INSERT INTO bill_services VALUES (10003, 8002, 202, 1);
INSERT INTO bill_services VALUES (10004, 8002, 203, 1);

-- =========================
-- PAYMENTS
-- =========================
INSERT INTO payments VALUES
(15001, 8001, CURRENT_TIMESTAMP, 500);

INSERT INTO payments VALUES
(15002, 8001, CURRENT_TIMESTAMP, 600);

INSERT INTO payments VALUES
(15003, 8002, CURRENT_TIMESTAMP, 4200);
