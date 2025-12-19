-- =========================
-- ADVANCED REPORTS
-- =========================

-- 1. Department-wise revenue
SELECT
    dept.department_name,
    SUM(b.total_amount) AS revenue
FROM departments dept
JOIN doctors d ON dept.department_id = d.department_id
JOIN appointments a ON d.doctor_id = a.doctor_id
JOIN bills b ON a.appointment_id = b.appointment_id
WHERE b.status = 'PAID'
GROUP BY dept.department_name
ORDER BY revenue DESC;

-- 2. Doctor-wise earnings
SELECT
    d.doctor_name,
    SUM(b.total_amount) AS earnings
FROM doctors d
JOIN appointments a ON d.doctor_id = a.doctor_id
JOIN bills b ON a.appointment_id = b.appointment_id
WHERE b.status = 'PAID'
GROUP BY d.doctor_name;

-- 3. Most used medical services
SELECT
    ms.service_name,
    COUNT(bs.service_id) AS usage_count
FROM medical_services ms
JOIN bill_services bs ON ms.service_id = bs.service_id
GROUP BY ms.service_name
ORDER BY usage_count DESC;

-- 4. Monthly revenue trend
SELECT
    DATE_FORMAT(b.bill_date, '%Y-%m') AS month,
    SUM(b.total_amount) AS monthly_revenue
FROM bills b
WHERE b.status = 'PAID'
GROUP BY DATE_FORMAT(b.bill_date, '%Y-%m')
ORDER BY month;

-- 5. Rank doctors by revenue (window function)
SELECT
    doctor_name,
    earnings,
    RANK() OVER (ORDER BY earnings DESC) AS revenue_rank
FROM (
    SELECT
        d.doctor_name,
        SUM(b.total_amount) AS earnings
    FROM doctors d
    JOIN appointments a ON d.doctor_id = a.doctor_id
    JOIN bills b ON a.appointment_id = b.appointment_id
    WHERE b.status = 'PAID'
    GROUP BY d.doctor_name
) ranked_doctors;
