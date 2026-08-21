USE TrainingAcademyDB;

DELIMITER //

DROP PROCEDURE IF EXISTS DisplayNumbersOneToTen //

CREATE PROCEDURE DisplayNumbersOneToTen()
BEGIN
    DECLARE v_Counter INT DEFAULT 1;

    -- Temporary table to collect and display generated numbers
    DROP TEMPORARY TABLE IF EXISTS NumberSequence;
    CREATE TEMPORARY TABLE NumberSequence (SequenceNumber INT);

    WHILE v_Counter <= 10 DO
        INSERT INTO NumberSequence (SequenceNumber) VALUES (v_Counter);
        SET v_Counter = v_Counter + 1;
    END WHILE;

    -- Output result
    SELECT SequenceNumber FROM NumberSequence;
    DROP TEMPORARY TABLE IF EXISTS NumberSequence;
END //

DROP PROCEDURE IF EXISTS ApplyBonusMarksBatch //

CREATE PROCEDURE ApplyBonusMarksBatch()
BEGIN
    DECLARE v_Index INT DEFAULT 1;
    DECLARE v_TotalRecords INT DEFAULT 0;
    DECLARE v_CurrentEnrollmentID INT;

    -- Total count of records to loop through
    SELECT COUNT(*) INTO v_TotalRecords FROM Enrollments;

    WHILE v_Index <= v_TotalRecords DO
        
        -- Get EnrollmentID for current row position
        SELECT EnrollmentID INTO v_CurrentEnrollmentID
        FROM Enrollments
        ORDER BY EnrollmentID
        LIMIT 1 OFFSET v_Index - 1;

        UPDATE Enrollments
        SET FinalMark = LEAST(100.00, FinalMark + 5.00)
        WHERE EnrollmentID = v_CurrentEnrollmentID;

        SET v_Index = v_Index + 1;
        
    END WHILE;

    SELECT CONCAT('Successfully updated ', v_TotalRecords, ' enrollment records.') AS StatusMessage;
END //

DELIMITER ;

-- Execute Task 1: Display 1 to 10
CALL DisplayNumbersOneToTen();

CALL ApplyBonusMarksBatch();