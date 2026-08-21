USE TrainingAcademyDB;

-- Rollback Demonstration
START TRANSACTION;

    UPDATE Enrollments SET FinalMark = 95.00 WHERE EnrollmentID = 1;
    SELECT EnrollmentID, FinalMark FROM Enrollments WHERE EnrollmentID = 1; -- Modified

ROLLBACK;

SELECT EnrollmentID, FinalMark FROM Enrollments WHERE EnrollmentID = 1; -- Restored

-- Commit Demonstration
START TRANSACTION;

    UPDATE Enrollments SET FinalMark = 88.00 WHERE EnrollmentID = 1;

COMMIT;