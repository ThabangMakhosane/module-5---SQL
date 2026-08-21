USE TrainingAcademyDB;

DELIMITER //

DROP PROCEDURE IF EXISTS SafeEnrollStudent //

CREATE PROCEDURE SafeEnrollStudent(
    IN p_StudentID INT,
    IN p_CourseID INT,
    IN p_FinalMark DECIMAL(5,2)
)
BEGIN

    DECLARE v_rollback BOOL DEFAULT FALSE;

    DECLARE EXIT HANDLER FOR SQLEXCEPTION
    BEGIN

        ROLLBACK;
        
        SELECT 
            'FAILED' AS ExecutionStatus,
            'Transaction aborted: Invalid data operation or foreign key constraint violation.' AS Message;
    END;

    START TRANSACTION;

        IF p_FinalMark < 0.00 OR p_FinalMark > 100.00 THEN
            SIGNAL SQLSTATE '45000'
            SET MESSAGE_TEXT = 'Invalid FinalMark range.';
        END IF;

        INSERT INTO Enrollments (StudentID, CourseID, FinalMark, Status)
        VALUES (p_StudentID, p_CourseID, p_FinalMark, 'Enrolled');

    COMMIT;

    SELECT 
        'SUCCESS' AS ExecutionStatus,
        'Student successfully enrolled.' AS Message;

END //

DELIMITER ;

CALL SafeEnrollStudent(99999, 1, 85.00);

CALL SafeEnrollStudent(1, 1, 105.00);