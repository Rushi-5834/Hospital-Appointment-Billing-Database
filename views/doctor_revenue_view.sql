CREATE VIEW vw_doctor_revenue AS
SELECT
    d.doctor_name,
    SUM(b.total_amount) AS revenue
FROM doctors d
JOIN appointments a ON d.doctor_id = a.doctor_id
JOIN bills b ON a.appointment_id = b.appointment_id
WHERE b.status = 'PAID'
GROUP BY d.doctor_name;
