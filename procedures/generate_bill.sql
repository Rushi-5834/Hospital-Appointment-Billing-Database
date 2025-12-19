DELIMITER //

CREATE PROCEDURE generate_bill (
    IN p_bill_id INT,
    IN p_appointment_id INT
)
BEGIN
    INSERT INTO bills
    VALUES (p_bill_id, p_appointment_id, CURRENT_TIMESTAMP, 0, 'PENDING');
END //

DELIMITER ;
