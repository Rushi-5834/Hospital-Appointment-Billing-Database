CREATE VIEW vw_admin_dashboard AS
SELECT
    a.appointment_id,
    a.appointment_time,
    a.status,
    p.patient_name,
    d.doctor_name,
    dept.department_name
FROM appointments a
JOIN patients p ON a.patient_id = p.patient_id
JOIN doctors d ON a.doctor_id = d.doctor_id
JOIN departments dept ON d.department_id = dept.department_id;
