use TrainingAcademyDB;

SELECT S.StudentID, CONCAT(S.FirstName, ' ', S.LastName) AS StudentName, E.FinalMark
FROM Enrollments AS E
INNER JOIN Students AS S ON E.StudentID = S.StudentID
ORDER BY E.FinalMark DESC
LIMIT 5;