DELIMITER //

CREATE PROCEDURE cancel_appointment (
    IN p_appointment_id INT
)
BEGIN
    DECLARE v_bill_id INT;
    DECLARE v_paid INT;

    SELECT bill_id INTO v_bill_id
    FROM bills WHERE appointment_id = p_appointment_id;

    SELECT IFNULL(SUM(amount),0)
    INTO v_paid
    FROM payments WHERE bill_id = v_bill_id;

    IF v_paid > 0 THEN
        SIGNAL SQLSTATE '45000'
        SET MESSAGE_TEXT = 'Cannot cancel paid appointment';
    END IF;

    DELETE FROM bill_services WHERE bill_id = v_bill_id;
    DELETE FROM bills WHERE bill_id = v_bill_id;

    UPDATE appointments
    SET status = 'CANCELLED'
    WHERE appointment_id = p_appointment_id;
END //

DELIMITER ;
