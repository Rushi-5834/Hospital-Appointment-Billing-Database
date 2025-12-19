DELIMITER //

CREATE PROCEDURE add_bill_service (
    IN p_bill_service_id INT,
    IN p_bill_id INT,
    IN p_service_id INT,
    IN p_quantity INT
)
BEGIN
    INSERT INTO bill_services
    VALUES (p_bill_service_id, p_bill_id, p_service_id, p_quantity);
END //

DELIMITER ;
