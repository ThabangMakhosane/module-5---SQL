USE TrainingAcademyDB;

SELECT 
    StudentID,
    CourseID,
    FinalMark,
    ROUND(AVG(FinalMark) OVER(PARTITION BY CourseID), 2) AS CourseAvgMark,
    COUNT(StudentID) OVER(PARTITION BY CourseID) AS TotalEnrolledInCourse,
    MAX(FinalMark) OVER(PARTITION BY CourseID) AS CourseMaxMark,
    SUM(FinalMark) OVER(
        PARTITION BY StudentID 
        ORDER BY CourseID
        ROWS BETWEEN UNBOUNDED PRECEDING AND CURRENT ROW
    ) AS RunningTotalMarks

FROM Enrollments
ORDER BY CourseID, FinalMark DESC;