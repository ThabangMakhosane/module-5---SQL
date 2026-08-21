USE TrainingAcademyDB;

DELIMITER //

CREATE PROCEDURE sp_StudentEnrollments(IN p_StudentID INT)
BEGIN
    SELECT 
        E.EnrollmentID,
        E.StudentID,
        CONCAT(S.FirstName, ' ', S.LastName) AS StudentName,
        C.CourseCode,
        C.CourseName,
        E.FinalMark,
        E.Status AS EnrollmentStatus
    FROM Enrollments AS E
    INNER JOIN Students AS S ON E.StudentID = S.StudentID
    INNER JOIN Courses AS C ON E.CourseID = C.CourseID
    WHERE E.StudentID = p_StudentID;
END //

DELIMITER ;

CALL sp_StudentEnrollments(1);