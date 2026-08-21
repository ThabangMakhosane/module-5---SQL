USE TrainingAcademyDB;

DELIMITER //

DROP PROCEDURE IF EXISTS GetStudentEnrollmentHistory //

CREATE PROCEDURE GetStudentEnrollmentHistory(
    IN p_StudentID INT
)
BEGIN
    SELECT 
        S.StudentID,
        CONCAT(S.FirstName, ' ', S.LastName) AS StudentName,
        C.CourseCode,
        C.CourseName,
        E.FinalMark,
        E.Status
    FROM Students AS S
    INNER JOIN Enrollments AS E ON S.StudentID = E.StudentID
    INNER JOIN Courses AS C     ON E.CourseID  = C.CourseID
    WHERE S.StudentID = p_StudentID;
END //

DELIMITER ;

CALL GetStudentEnrollmentHistory(1);