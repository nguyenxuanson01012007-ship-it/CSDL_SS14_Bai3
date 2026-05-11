DROP PROCEDURE IF EXISTS TransferBed;

DELIMITER //
CREATE PROCEDURE TransferBed(
    IN p_patient_id INT,
    IN p_new_bed_id INT
)
BEGIN
    START TRANSACTION;
    UPDATE Beds 
    SET patient_id = NULL 
    WHERE patient_id = p_patient_id;

    UPDATE Beds 
    SET patient_id = p_patient_id 
    WHERE bed_id = p_new_bed_id;
    IF ROW_COUNT() > 0 THEN
        COMMIT;
    ELSE
        ROLLBACK;
    END IF;
END //
DELIMITER ;