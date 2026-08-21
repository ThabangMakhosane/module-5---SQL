USE TrainingAcademyDB;

SELECT 
    C.CourseCode,
    C.CourseName,
    
    COUNT(CASE WHEN E.Status = 'Enrolled'  THEN 1 END) AS Enrolled_Count,
    COUNT(CASE WHEN E.Status = 'Completed' THEN 1 END) AS Completed_Count,
    COUNT(CASE WHEN E.Status = 'Withdrawn' THEN 1 END) AS Withdrawn_Count,
    
    COUNT(E.EnrollmentID) AS Total_Enrollments,
    
    ROUND(AVG(CASE WHEN E.Status = 'Completed' THEN E.FinalMark END), 2) AS Completed_AvgMark

FROM Courses AS C
LEFT JOIN Enrollments AS E ON C.CourseID = E.CourseID
GROUP BY C.CourseID, C.CourseCode, C.CourseName
ORDER BY C.CourseCode;