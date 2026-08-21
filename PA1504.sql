USE TrainingAcademyDB;

DELIMITER //

DROP PROCEDURE IF EXISTS usp_SearchStudentsDynamic //

CREATE PROCEDURE usp_SearchStudentsDynamic(
    IN p_City VARCHAR(50),
    IN p_MinMark DECIMAL(5,2)
)
BEGIN
    SET @sql_query = 'SELECT 
                        S.StudentID,
                        CONCAT(S.FirstName, " ", S.LastName) AS StudentName,
                        S.City,
                        E.FinalMark
                      FROM Students AS S
                      INNER JOIN Enrollments AS E ON S.StudentID = E.StudentID
                      WHERE S.City = ? AND E.FinalMark >= ?;';

    SET @param_city = p_City;
    SET @param_minmark = p_MinMark;

    PREPARE stmt FROM @sql_query;

    EXECUTE stmt USING @param_city, @param_minmark;

    DEALLOCATE PREPARE stmt;

END //

DELIMITER ;

CALL usp_SearchStudentsDynamic('Kimberley', 60.00);