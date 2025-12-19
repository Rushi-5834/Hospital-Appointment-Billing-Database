
-- =========================
-- DEPARTMENTS
-- =========================
CREATE TABLE departments (
    department_id INT PRIMARY KEY,
    department_name VARCHAR(100) NOT NULL
) ENGINE=InnoDB;

-- =========================
-- DOCTORS
-- =========================
CREATE TABLE doctors (
    doctor_id INT PRIMARY KEY,
    doctor_name VARCHAR(100) NOT NULL,
    department_id INT NOT NULL,
    consultation_fee INT
) ENGINE=InnoDB;

-- =========================
-- PATIENTS
-- =========================
CREATE TABLE patients (
    patient_id INT PRIMARY KEY,
    patient_name VARCHAR(100) NOT NULL,
    phone VARCHAR(15),
    gender CHAR(1),
    dob DATE
) ENGINE=InnoDB;

-- =========================
-- APPOINTMENTS
-- =========================
CREATE TABLE appointments (
    appointment_id INT PRIMARY KEY,
    patient_id INT NOT NULL,
    doctor_id INT NOT NULL,
    appointment_time DATETIME NOT NULL,
    status VARCHAR(20)
) ENGINE=InnoDB;

-- =========================
-- BILLS
-- =========================
CREATE TABLE bills (
    bill_id INT PRIMARY KEY,
    appointment_id INT NOT NULL,
    bill_date DATETIME DEFAULT CURRENT_TIMESTAMP,
    total_amount INT,
    status VARCHAR(20)
) ENGINE=InnoDB;

-- =========================
-- MEDICAL SERVICES
-- =========================
CREATE TABLE medical_services (
    service_id INT PRIMARY KEY,
    service_name VARCHAR(100) NOT NULL,
    service_cost INT
) ENGINE=InnoDB;

-- =========================
-- BILL SERVICES (JUNCTION)
-- =========================
CREATE TABLE bill_services (
    bill_service_id INT PRIMARY KEY,
    bill_id INT NOT NULL,
    service_id INT NOT NULL,
    quantity INT
) ENGINE=InnoDB;

-- =========================
-- PAYMENTS
-- =========================
CREATE TABLE payments (
    payment_id INT PRIMARY KEY,
    bill_id INT NOT NULL,
    payment_date DATETIME DEFAULT CURRENT_TIMESTAMP,
    amount INT
) ENGINE=InnoDB;
