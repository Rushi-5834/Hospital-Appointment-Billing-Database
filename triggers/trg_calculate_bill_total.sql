DELIMITER //

CREATE TRIGGER trg_calculate_bill_total
AFTER INSERT ON bill_services
FOR EACH ROW
BEGIN
    UPDATE bills
    SET total_amount = (
        SELECT SUM(ms.service_cost * bs.quantity)
        FROM bill_services bs
        JOIN medical_services ms
        ON bs.service_id = ms.service_id
        WHERE bs.bill_id = NEW.bill_id
    )
    WHERE bill_id = NEW.bill_id;
END //

DELIMITER ;
