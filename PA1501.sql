USE TrainingAcademyDB;

DELIMITER //

DROP PROCEDURE IF EXISTS ProcessStudentMarks //

CREATE PROCEDURE ProcessStudentMarks()
BEGIN
    -- 1. DECLARE VARIABLES
    DECLARE v_Counter INT DEFAULT 1;
    DECLARE v_TotalStudents INT DEFAULT 0;
    DECLARE v_StudentMark DECIMAL(5,2);
    DECLARE v_GradeCategory VARCHAR(20);

    -- Create temporary table to store and display output results
    DROP TEMPORARY TABLE IF EXISTS StudentEvaluationResults;
    CREATE TEMPORARY TABLE StudentEvaluationResults (
        EvaluationID INT,
        FinalMark DECIMAL(5,2),
        GradeCategory VARCHAR(20)
    );

    -- Get total count for loop condition
    SELECT COUNT(*) INTO v_TotalStudents FROM Enrollments;

    -- 2. LOOP (WHILE Loop)
    WHILE v_Counter <= v_TotalStudents DO
        
        -- Fetch mark for current row position
        SELECT FinalMark INTO v_StudentMark 
        FROM Enrollments 
        ORDER BY EnrollmentID 
        LIMIT 1 OFFSET v_Counter - 1;

        -- 3. CONDITIONS (IF...ELSE IF...ELSE)
        IF v_StudentMark >= 75.00 THEN
            SET v_GradeCategory = 'Distinction';
        ELSEIF v_StudentMark >= 50.00 THEN
            SET v_GradeCategory = 'Pass';
        ELSE
            SET v_GradeCategory = 'Fail';
        END IF;

        -- Insert result into temporary output table
        INSERT INTO StudentEvaluationResults (EvaluationID, FinalMark, GradeCategory)
        VALUES (v_Counter, v_StudentMark, v_GradeCategory);

        -- Increment loop variable
        SET v_Counter = v_Counter + 1;
        
    END WHILE;

    -- 4. OUTPUT GENERATION
    SELECT 
        EvaluationID,
        FinalMark,
        GradeCategory
    FROM StudentEvaluationResults;

    -- Clean up temporary table
    DROP TEMPORARY TABLE IF EXISTS StudentEvaluationResults;

END //

DELIMITER ;

CALL ProcessStudentMarks();