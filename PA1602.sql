USE TrainingAcademyDB;

DELIMITER //

DROP PROCEDURE IF EXISTS DemonstrationTryCatchEquivalent //

CREATE PROCEDURE DemonstrationTryCatchEquivalent()
BEGIN
    DECLARE v_mysql_errno INT;
    DECLARE v_message_text VARCHAR(255);
    DECLARE v_sqlstate VARCHAR(5);
    DECLARE EXIT HANDLER FOR SQLEXCEPTION
    BEGIN

        GET DIAGNOSTICS CONDITION 1
            v_mysql_errno = MYSQL_ERRNO,
            v_message_text = MESSAGE_TEXT,
            v_sqlstate = RETURNED_SQLSTATE;

        SELECT 
            v_mysql_errno   AS ErrorNumber,
            v_sqlstate      AS SQL_State,
            'High'          AS Severity, 
            v_message_text  AS ErrorMessage;
    END;

    SELECT 
        StudentID, 
        FirstName, 
        (100 / 0) AS InvalidCalculation 
    FROM Students;

END //

DELIMITER ;

CALL DemonstrationTryCatchEquivalent();