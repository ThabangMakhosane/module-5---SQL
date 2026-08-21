USE TrainingAcademyDB;

DELIMITER //

DROP PROCEDURE IF EXISTS ControlFlowDemo //

CREATE PROCEDURE ControlFlowDemo()
BEGIN
    -- 1. DECLARE LOCAL VARIABLES
    DECLARE v_Counter INT DEFAULT 1;
    DECLARE v_CurrentMark DECIMAL(5,2);
    DECLARE v_MaxRecords INT;

    SELECT COUNT(*) INTO v_MaxRecords FROM Enrollments;

    DROP TEMPORARY TABLE IF EXISTS AuditLog;
    CREATE TEMPORARY TABLE AuditLog (
        LogID INT,
        Mark DECIMAL(5,2),
        StatusCategory VARCHAR(50)
    );

    processing_loop: WHILE v_Counter <= v_MaxRecords DO

        SELECT FinalMark INTO v_CurrentMark 
        FROM Enrollments 
        ORDER BY EnrollmentID 
        LIMIT 1 OFFSET v_Counter - 1;

        IF v_CurrentMark IS NULL THEN
            SET v_Counter = v_Counter + 1;
            ITERATE processing_loop; 
        END IF;

        IF v_CurrentMark >= 75.00 THEN
            INSERT INTO AuditLog VALUES (v_Counter, v_CurrentMark, 'Distinction - Passed');
        ELSEIF v_CurrentMark >= 50.00 THEN
            INSERT INTO AuditLog VALUES (v_Counter, v_CurrentMark, 'Standard - Passed');
        ELSE
            INSERT INTO AuditLog VALUES (v_Counter, v_CurrentMark, 'Failed');
        END IF;

        IF v_Counter >= 10 THEN
            LEAVE processing_loop; 
        END IF;

        SET v_Counter = v_Counter + 1;

    END WHILE processing_loop;
    SELECT * FROM AuditLog;
    DROP TEMPORARY TABLE IF EXISTS AuditLog;

END //

DELIMITER ;

CALL ControlFlowDemo();