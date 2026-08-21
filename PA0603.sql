use TrainingAcademyDB;

INSERT INTO Students (FirstName, LastName, Email, City, RegistrationDate, StudentStatus)
VALUES ('Kagiso', 'Daniels', 'k.daniels@email.ac.za', 'Kimberley', '2026-08-19', 'Active');

SELECT * FROM Students 
WHERE Email = 'k.daniels@email.ac.za';

INSERT INTO Courses (CourseCode, CourseName, Credits, CourseFee)
VALUES ('CS102', 'Database Systems & SQL', 15, 4500.00);

SELECT * FROM Courses 
WHERE CourseCode = 'CS102';

INSERT INTO Enrollments (StudentID, CourseID, EnrollmentDate, FinalMark)
VALUES (
    (SELECT StudentID FROM Students WHERE Email = 'k.daniels@email.ac.za'),
    (SELECT CourseID FROM Courses WHERE CourseCode = 'CS102'),
    '2026-08-19',
    NULL
);

SELECT 
    E.EnrollmentID,
    CONCAT(S.FirstName, ' ', S.LastName) AS StudentName,
    C.CourseName,
    E.EnrollmentDate
FROM Enrollments AS E
INNER JOIN Students AS S ON E.StudentID = S.StudentID
INNER JOIN Courses AS C ON E.CourseID = C.CourseID
WHERE S.Email = 'k.daniels@email.ac.za';

INSERT INTO Payments (StudentID, PaymentDate, Amount, PaymentMethod)
VALUES (
    (SELECT StudentID FROM Students WHERE Email = 'k.daniels@email.ac.za'),
    '2026-08-19',
    4500.00,
    'EFT'
);

SELECT 
    P.PaymentID,
    CONCAT(S.FirstName, ' ', S.LastName) AS StudentName,
    P.PaymentDate,
    P.Amount,
    P.PaymentMethod
FROM Payments AS P
INNER JOIN Students AS S ON P.StudentID = S.StudentID
WHERE S.Email = 'k.daniels@email.ac.za';