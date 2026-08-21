USE TrainingAcademyDB;

START TRANSACTION;

    UPDATE Enrollments SET FinalMark = 85.00 WHERE EnrollmentID = 1;

    INSERT INTO Enrollments (StudentID, CourseID, FinalMark) 
    VALUES (99999, 1, 90.00);

    UPDATE Enrollments SET FinalMark = 90.00 WHERE EnrollmentID = 2;

COMMIT;
