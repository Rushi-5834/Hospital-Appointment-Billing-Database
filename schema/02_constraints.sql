

-- UNIQUE CONSTRAINTS
ALTER TABLE departments
ADD CONSTRAINT uq_department_name UNIQUE (department_name);

ALTER TABLE patients
ADD CONSTRAINT uq_patient_phone UNIQUE (phone);

ALTER TABLE medical_services
ADD CONSTRAINT uq_service_name UNIQUE (service_name);

-- CHECK CONSTRAINTS
ALTER TABLE patients
ADD CONSTRAINT chk_gender CHECK (gender IN ('M', 'F'));

ALTER TABLE appointments
ADD CONSTRAINT chk_appointment_status
CHECK (status IN ('BOOKED', 'CANCELLED', 'COMPLETED'));

ALTER TABLE bills
ADD CONSTRAINT chk_bill_status
CHECK (status IN ('PENDING', 'PAID'));

ALTER TABLE doctors
ADD CONSTRAINT chk_consultation_fee CHECK (consultation_fee > 0);

ALTER TABLE medical_services
ADD CONSTRAINT chk_service_cost CHECK (service_cost > 0);

ALTER TABLE bill_services
ADD CONSTRAINT chk_quantity CHECK (quantity > 0);

ALTER TABLE payments
ADD CONSTRAINT chk_payment_amount CHECK (amount > 0);

-- FOREIGN KEY CONSTRAINTS
ALTER TABLE doctors
ADD CONSTRAINT fk_doctor_department
FOREIGN KEY (department_id)
REFERENCES departments(department_id);

ALTER TABLE appointments
ADD CONSTRAINT fk_appt_patient
FOREIGN KEY (patient_id)
REFERENCES patients(patient_id);

ALTER TABLE appointments
ADD CONSTRAINT fk_appt_doctor
FOREIGN KEY (doctor_id)
REFERENCES doctors(doctor_id);

ALTER TABLE bills
ADD CONSTRAINT fk_bill_appointment
FOREIGN KEY (appointment_id)
REFERENCES appointments(appointment_id);

ALTER TABLE bill_services
ADD CONSTRAINT fk_bs_bill
FOREIGN KEY (bill_id)
REFERENCES bills(bill_id);

ALTER TABLE bill_services
ADD CONSTRAINT fk_bs_service
FOREIGN KEY (service_id)
REFERENCES medical_services(service_id);

ALTER TABLE payments
ADD CONSTRAINT fk_payment_bill
FOREIGN KEY (bill_id)
REFERENCES bills(bill_id);
