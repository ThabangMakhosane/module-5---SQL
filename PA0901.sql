use TrainingAcademyDB;

SELECT 
    S.StudentID,
    CONCAT(S.FirstName, ' ', S.LastName) AS StudentName,
    E.FinalMark
FROM Students AS S
INNER JOIN Enrollments AS E ON S.StudentID = E.StudentID
WHERE E.FinalMark > (
    SELECT AVG(FinalMark) 
    FROM Enrollments
);
