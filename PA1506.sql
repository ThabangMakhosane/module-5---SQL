USE TrainingAcademyDB;

DELIMITER //

DROP PROCEDURE IF EXISTS CheckAveragePerformance //

CREATE PROCEDURE CheckAveragePerformance()
BEGIN

    DECLARE v_AvgMark DECIMAL(5,2);

  
    SELECT AVG(FinalMark) INTO v_AvgMark FROM Enrollments;

    IF v_AvgMark >= 50.00 THEN
        SELECT 
            v_AvgMark AS CalculatedAverage,
            'Pass' AS AcademicStatus;
    ELSE
        SELECT 
            v_AvgMark AS CalculatedAverage,
            'Not Yet Competent' AS AcademicStatus;
    END IF;

END //

DELIMITER ;

CALL CheckAveragePerformance();