

-- Prevent full table scan during appointment conflict check
CREATE INDEX idx_appointment_doctor_time
ON appointments (doctor_id, appointment_time);

-- Speed up billing joins
CREATE INDEX idx_bill_appointment
ON bills (appointment_id);

-- Speed up bill service aggregation
CREATE INDEX idx_bill_services_bill
ON bill_services (bill_id);

-- Speed up payment aggregation
CREATE INDEX idx_payment_bill
ON payments (bill_id);

-- Speed up doctor department lookup
CREATE INDEX idx_doctor_department
ON doctors (department_id);
