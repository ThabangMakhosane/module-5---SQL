use TrainingAcademyDB;

SELECT 
    C.CourseCode,
    C.CourseName,
    CourseAverages.AvgMark
FROM Courses AS C
INNER JOIN (
    -- DERIVED TABLE: Calculates average mark per course
    SELECT 
        CourseID,
        ROUND(AVG(FinalMark), 2) AS AvgMark
    FROM Enrollments
    GROUP BY CourseID
) AS CourseAverages ON C.CourseID = CourseAverages.CourseID
WHERE CourseAverages.AvgMark >= 60;