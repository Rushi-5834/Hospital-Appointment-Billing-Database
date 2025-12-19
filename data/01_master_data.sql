-- =========================
-- DEPARTMENTS
-- =========================
INSERT INTO departments VALUES (1, 'Cardiology');
INSERT INTO departments VALUES (2, 'Neurology');
INSERT INTO departments VALUES (3, 'Orthopedics');
INSERT INTO departments VALUES (4, 'General Medicine');

-- =========================
-- DOCTORS
-- =========================
INSERT INTO doctors VALUES (101, 'Dr. Amit Sharma', 1, 800);
INSERT INTO doctors VALUES (102, 'Dr. Neha Verma', 2, 900);
INSERT INTO doctors VALUES (103, 'Dr. Raj Malhotra', 3, 700);
INSERT INTO doctors VALUES (104, 'Dr. Pooja Kulkarni', 4, 600);

-- =========================
-- MEDICAL SERVICES
-- =========================
INSERT INTO medical_services VALUES (201, 'ECG Test', 500);
INSERT INTO medical_services VALUES (202, 'MRI Scan', 3500);
INSERT INTO medical_services VALUES (203, 'X-Ray', 700);
INSERT INTO medical_services VALUES (204, 'Blood Test', 300);
select * from departments;
select * from doctors;