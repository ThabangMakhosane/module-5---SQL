USE TrainingAcademyDB;

DELIMITER //

DROP PROCEDURE IF EXISTS SafeTransactionDemo //

CREATE PROCEDURE SafeTransactionDemo()
BEGIN
    DECLARE EXIT HANDLER FOR SQLEXCEPTION
    BEGIN
        ROLLBACK;
        SELECT 'Error encountered: Transaction rolled back successfully.' AS AuditMessage;
    END;

    START TRANSACTION;

        UPDATE Enrollments SET FinalMark = 78.00 WHERE EnrollmentID = 1;
        
        -- Intentional error: Invalid string assignment to decimal column
        UPDATE Enrollments SET FinalMark = 'INVALID_NUMBER' WHERE EnrollmentID = 2;

    COMMIT;
END //

DELIMITER ;

CALL SafeTransactionDemo();