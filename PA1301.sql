USE TrainingAcademyDB;

SELECT 
    S.StudentID,
    CONCAT(S.FirstName, ' ', S.LastName) AS StudentName,
    COUNT(E.CourseID) AS TotalEnrollments,
    
    COUNT(CASE WHEN E.Status = 'Completed' THEN 1 END) AS CompletedCount,
    COUNT(CASE WHEN E.Status = 'Enrolled'  THEN 1 END) AS ActiveCount,
    COUNT(CASE WHEN E.Status = 'Withdrawn' THEN 1 END) AS WithdrawnCount,
    ROUND(AVG(CASE WHEN E.Status = 'Completed' THEN E.FinalMark END), 2) AS CompletedAvgMark

FROM Students AS S
LEFT JOIN Enrollments AS E ON S.StudentID = E.StudentID
GROUP BY S.StudentID, S.FirstName, S.LastName;