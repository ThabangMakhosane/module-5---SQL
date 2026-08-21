USE TrainingAcademyDB;

START TRANSACTION;

    UPDATE Enrollments SET FinalMark = 80.00 WHERE EnrollmentID = 1;

    SAVEPOINT Step1Completed;

    UPDATE Enrollments SET FinalMark = 20.00 WHERE EnrollmentID = 2;

    -- Rollback to savepoint
    ROLLBACK TO SAVEPOINT Step1Completed;

COMMIT;