USE TrainingAcademyDB;

DELIMITER //

DROP PROCEDURE IF EXISTS usp_GetStudents //

CREATE PROCEDURE usp_GetStudents()
BEGIN
    SELECT 
        StudentID,
        FirstName,
        LastName,
        Email,
        City
    FROM Students;
END //

DELIMITER ;


CALL usp_GetStudents();