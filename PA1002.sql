use TrainingAcademyDB;

SELECT 
    S.StudentID,
    S.FirstName,
    S.LastName,
    Summary.TotalCourses,
    Summary.AverageMark
FROM Students AS S
INNER JOIN (
    SELECT 
        StudentID,
        COUNT(CourseID)          AS TotalCourses,
        ROUND(AVG(FinalMark), 2) AS AverageMark
    FROM Enrollments
    GROUP BY StudentID
) AS Summary ON S.StudentID = Summary.StudentID
WHERE Summary.TotalCourses > 1;

SELECT 
    C.CourseCode,
    C.CourseName,
    CourseStats.EnrolledCount,
    CourseStats.HighestScore
FROM Courses AS C
INNER JOIN (
    -- DERIVED TABLE: Calculates metrics per course
    SELECT 
        CourseID,
        COUNT(StudentID) AS EnrolledCount,
        MAX(FinalMark)   AS HighestScore
    FROM Enrollments
    GROUP BY CourseID
) AS CourseStats ON C.CourseID = CourseStats.CourseID
WHERE CourseStats.HighestScore >= 80.00;