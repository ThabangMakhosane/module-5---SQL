use TrainingAcademyDB;

SELECT StudentID, FirstName, LastName, Email, Phone
FROM Students
WHERE Phone IS NULL;

SELECT EnrollmentID, StudentID, CourseID, FinalMark
FROM Enrollments
WHERE FinalMark IS NOT NULL;

SELECT 
    StudentID,
    CONCAT(FirstName, ' ', LastName) AS StudentName,

    ISNULL(Phone, 'No Phone Number') AS DirectPhone,

    COALESCE(Phone, Email, 'No Contact Info Provided') AS PrimaryContact,

    COALESCE(FinalMark, 0.00) AS GradeDisplay

FROM Students AS S
LEFT JOIN Enrollments AS E ON S.StudentID = E.StudentID;