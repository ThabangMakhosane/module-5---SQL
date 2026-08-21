USE TrainingAcademyDB;

-- 1. Session Variables (Global/Session scope - No DECLARE needed)
SET @DefaultCity = 'Kimberley';
SELECT COUNT(*) INTO @TotalStudents FROM Students WHERE City = @DefaultCity;

-- Output session variable results
SELECT @DefaultCity AS SelectedCity, @TotalStudents AS StudentCount;

DELIMITER //

DROP PROCEDURE IF EXISTS VariableAndBatchDemo //

CREATE PROCEDURE VariableAndBatchDemo()
BEGIN
    DECLARE v_PassMark DECIMAL(5,2);
    DECLARE v_StudentCount INT;
    DECLARE v_MaxMark DECIMAL(5,2);
    SET v_PassMark = 50.00;
    SELECT COUNT(*), MAX(FinalMark)
    INTO v_StudentCount, v_MaxMark
    FROM Enrollments
    WHERE FinalMark >= v_PassMark;

    -- Output results
    SELECT 
        v_PassMark AS PassThreshold,
        v_StudentCount AS StudentsPassed,
        v_MaxMark AS TopMarkAchieved;
END //

-- Reset delimiter back to default semicolon
DELIMITER ;
CALL VariableAndBatchDemo();