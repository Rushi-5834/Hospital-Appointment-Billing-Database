CREATE VIEW vw_pending_payments AS
SELECT
    b.bill_id,
    p.patient_name,
    b.total_amount,
    IFNULL(SUM(pay.amount),0) AS paid_amount,
    b.total_amount - IFNULL(SUM(pay.amount),0) AS pending_amount
FROM bills b
JOIN appointments a ON b.appointment_id = a.appointment_id
JOIN patients p ON a.patient_id = p.patient_id
LEFT JOIN payments pay ON b.bill_id = pay.bill_id
WHERE b.status = 'PENDING'
GROUP BY b.bill_id, p.patient_name, b.total_amount;
