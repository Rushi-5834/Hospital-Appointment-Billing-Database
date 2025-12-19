DELIMITER //

CREATE TRIGGER trg_update_bill_status
AFTER INSERT ON payments
FOR EACH ROW
BEGIN
    DECLARE v_total INT;
    DECLARE v_paid INT;

    SELECT total_amount INTO v_total
    FROM bills WHERE bill_id = NEW.bill_id;

    SELECT IFNULL(SUM(amount),0)
    INTO v_paid
    FROM payments WHERE bill_id = NEW.bill_id;

    IF v_paid >= v_total THEN
        UPDATE bills SET status = 'PAID'
        WHERE bill_id = NEW.bill_id;
    END IF;
END //

DELIMITER ;
