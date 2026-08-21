USE TrainingAcademyDB;

DELIMITER //

DROP PROCEDURE IF EXISTS SafeInsertEnrollment //

CREATE PROCEDURE SafeInsertEnrollment(
    IN p_StudentID INT,
    IN p_CourseID INT,
    IN p_FinalMark DECIMAL(5,2)
)
BEGIN
    DECLARE EXIT HANDLER FOR 1452
    BEGIN
        -- Rollback and return custom error details
        SELECT 
            'ERROR' AS ExecutionStatus,
            CONCAT('Failed to insert enrollment: StudentID ', p_StudentID, ' does not exist.') AS ErrorMessage;
    END;

    INSERT INTO Enrollments (StudentID, CourseID, FinalMark, Status)
    VALUES (p_StudentID, p_CourseID, p_FinalMark, 'Enrolled');

    SELECT 'SUCCESS' AS ExecutionStatus, 'Enrollment recorded successfully.' AS ErrorMessage;

END //

DELIMITER ;

CALL SafeInsertEnrollment(99999, 1, 85.00);