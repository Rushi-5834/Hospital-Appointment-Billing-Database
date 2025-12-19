DELIMITER //

CREATE PROCEDURE register_patient (
    IN p_patient_id INT,
    IN p_name VARCHAR(100),
    IN p_phone VARCHAR(15),
    IN p_gender CHAR(1),
    IN p_dob DATE
)
BEGIN
    INSERT INTO patients
    VALUES (p_patient_id, p_name, p_phone, p_gender, p_dob);
END //

DELIMITER ;
