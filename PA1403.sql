USE TrainingAcademyDB;

DELIMITER //

DROP PROCEDURE IF EXISTS usp_GetStudentsByCity //

CREATE PROCEDURE usp_GetStudentsByCity(
    IN p_City VARCHAR(50)
)
BEGIN
    SELECT 
        StudentID,
        FirstName,
        LastName,
        Email,
        City
    FROM Students
    WHERE City = p_City;
END //

DROP PROCEDURE IF EXISTS usp_GetStudentsByMinMark //

CREATE PROCEDURE usp_GetStudentsByMinMark(
    IN p_MinMark DECIMAL(5,2)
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
    WHERE E.FinalMark >= p_MinMark
    ORDER BY E.FinalMark DESC;
END //

DELIMITER ;

CALL usp_GetStudentsByCity('Kimberley');

CALL usp_GetStudentsByMinMark(75.00);