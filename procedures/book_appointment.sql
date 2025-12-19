DELIMITER //

CREATE PROCEDURE book_appointment (
    IN p_appointment_id INT,
    IN p_patient_id INT,
    IN p_doctor_id INT,
    IN p_time DATETIME
)
BEGIN
    INSERT INTO appointments
    VALUES (p_appointment_id, p_patient_id, p_doctor_id, p_time, 'BOOKED');
END //

DELIMITER ;
