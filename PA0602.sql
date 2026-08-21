use TrainingAcademyDB;

INSERT INTO Students (FirstName, LastName, City, RegistrationDate, StudentStatus)
VALUES ('Aphiwe', 'Nkosi', 'Kimberley', '2026-08-19', 'Active');

INSERT INTO StudentArchive (StudentID, FirstName, LastName, City)
SELECT StudentID, FirstName, LastName, City
FROM Students
WHERE StudentStatus = 'Inactive';

UPDATE Students
SET City = 'Cape Town',
    StudentStatus = 'Graduated'
WHERE StudentID = 105;

UPDATE Enrollments AS E
INNER JOIN Courses AS C ON E.CourseID = C.CourseID
SET E.FinalMark = LEAST(E.FinalMark * 1.05, 100.00)
WHERE C.CourseName = 'Computer Science';

DELETE FROM StudentArchive
WHERE City = 'Kimberley';