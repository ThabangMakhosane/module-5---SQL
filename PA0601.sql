use TrainingAcademyDB;

INSERT INTO Students (FirstName, LastName, City, RegistrationDate, StudentStatus)
VALUES ('Thabo', 'Molefe', 'Kimberley', '2026-08-19', 'Active');

SELECT StudentID, FirstName, LastName, City, StudentStatus
FROM Students
WHERE City = 'Kimberley';

UPDATE Students
SET StudentStatus = 'Graduated',
    City = 'Cape Town'
WHERE StudentID = 101;

DELETE FROM Students
WHERE StudentID = 101;

INSERT INTO Students (StudentID, FirstName, LastName, City)
VALUES (101, 'Thabo', 'Molefe', 'Gqeberha')
ON DUPLICATE KEY UPDATE
    FirstName = VALUES(FirstName),
    LastName  = VALUES(LastName),
    City      = VALUES(City);

CALL sp_GetActiveStudentsByCity('Kimberley');