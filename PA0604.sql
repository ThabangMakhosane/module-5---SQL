use TrainingAcademyDB;

UPDATE Students
SET Phone = '0821234567',
    City = 'Cape Town'
WHERE StudentID = 101;

SELECT StudentID, FirstName, LastName, Phone, City 
FROM Students 
WHERE StudentID = 101;

UPDATE Enrollments
SET Status = 'Completed'
WHERE EnrollmentID = 501;

SELECT EnrollmentID, StudentID, CourseID, Status 
FROM Enrollments 
WHERE EnrollmentID = 501;

DELETE FROM Payments
WHERE PaymentID = 999;

SELECT * FROM Payments 
WHERE PaymentID = 999;

CREATE TEMPORARY TABLE AssessmentGrades (
    AssessmentID INT PRIMARY KEY,
    StudentID INT NOT NULL,
    Score DECIMAL(5,2) NOT NULL
);

INSERT INTO AssessmentGrades (AssessmentID, StudentID, Score) 
VALUES (1, 101, 65.00);

INSERT INTO AssessmentGrades (AssessmentID, StudentID, Score)
VALUES (1, 101, 85.50)
ON DUPLICATE KEY UPDATE
    Score = VALUES(Score);

INSERT INTO AssessmentGrades (AssessmentID, StudentID, Score)
VALUES (2, 102, 92.00)
ON DUPLICATE KEY UPDATE
    Score = VALUES(Score);

SELECT * FROM AssessmentGrades;

DROP TEMPORARY TABLE AssessmentGrades;