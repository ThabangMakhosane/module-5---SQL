use TrainingAcademyDB;

SELECT 
    E.EnrollmentID,
    S.StudentID,
    S.FirstName,
    S.LastName AS StudentSurname,
    E.CourseID,
    E.FinalMark
FROM Enrollments AS E
INNER JOIN Students AS S 
    ON E.StudentID = S.StudentID
ORDER BY 
    E.FinalMark DESC,     -- 1. Highest FinalMark first
    S.LastName ASC;       -- 2. Student surname alphabetically