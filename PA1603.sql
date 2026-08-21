USE TrainingAcademyDB;

DELIMITER //

DROP PROCEDURE IF EXISTS usp_UpdateStudentMark //

CREATE PROCEDURE usp_UpdateStudentMark(
    IN p_EnrollmentID INT,
    IN p_FinalMark DECIMAL(5,2)
)
BEGIN

    IF p_FinalMark < 0.00 OR p_FinalMark > 100.00 THEN
        SIGNAL SQLSTATE '45000'
        SET MESSAGE_TEXT = 'Invalid FinalMark: Score must be between 0 and 100.';
    ELSE

        UPDATE Enrollments
        SET FinalMark = p_FinalMark
        WHERE EnrollmentID = p_EnrollmentID;

        SELECT 'Final mark updated successfully.' AS ExecutionStatus;
    END IF;
END //

DELIMITER ;

CALL usp_UpdateStudentMark(1, 105.00);

CALL usp_UpdateStudentMark(1, 85.00);