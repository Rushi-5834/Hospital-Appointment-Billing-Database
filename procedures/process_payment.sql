DELIMITER //

CREATE PROCEDURE process_payment (
    IN p_payment_id INT,
    IN p_bill_id INT,
    IN p_amount INT
)
BEGIN
    DECLARE v_total INT;
    DECLARE v_paid INT;

    SELECT total_amount INTO v_total
    FROM bills WHERE bill_id = p_bill_id;

    SELECT IFNULL(SUM(amount), 0)
    INTO v_paid
    FROM payments WHERE bill_id = p_bill_id;

    IF v_paid + p_amount > v_total THEN
        SIGNAL SQLSTATE '45000'
        SET MESSAGE_TEXT = 'Payment exceeds bill amount';
    END IF;

    INSERT INTO payments
    VALUES (p_payment_id, p_bill_id, CURRENT_TIMESTAMP, p_amount);
END //

DELIMITER ;
