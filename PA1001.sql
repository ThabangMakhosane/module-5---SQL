use TrainingAcademyDB;

WITH CoursePerformanceCTE AS (
    SELECT 
        CourseID,
        COUNT(StudentID)           AS TotalEnrolled,
        ROUND(AVG(FinalMark), 2)   AS AvgMark,
        MAX(FinalMark)             AS HighestMark
    FROM Enrollments
    GROUP BY CourseID
)
SELECT 
    C.CourseCode,
    C.CourseName,
    CTE.TotalEnrolled,
    CTE.AvgMark,
    CTE.HighestMark
FROM Courses AS C
INNER JOIN CoursePerformanceCTE AS CTE ON C.CourseID = CTE.CourseID
WHERE CTE.AvgMark >= 60.00;

SELECT 
    StudentStats.StudentID,
    S.FirstName,
    S.LastName,
    StudentStats.CoursesTaken,
    StudentStats.OverallAverage
FROM (
    SELECT 
        StudentID,
        COUNT(CourseID)          AS CoursesTaken,
        ROUND(AVG(FinalMark), 2) AS OverallAverage
    FROM Enrollments
    GROUP BY StudentID
) AS StudentStats
INNER JOIN Students AS S ON StudentStats.StudentID = S.StudentID
WHERE StudentStats.CoursesTaken > 1;

CREATE VIEW vw_StudentEnrollmentSummary AS
SELECT 
    S.StudentID,
    CONCAT(S.FirstName, ' ', S.LastName) AS StudentName,
    S.City,
    C.CourseName,
    E.FinalMark
FROM Students AS S
INNER JOIN Enrollments AS E ON S.StudentID = E.StudentID
INNER JOIN Courses AS C ON E.CourseID = C.CourseID;

SELECT 
    StudentName, 
    CourseName, 
    FinalMark
FROM vw_StudentEnrollmentSummary
WHERE City = 'Cape Town';

CREATE TEMPORARY TABLE Temp_HighScorers AS
SELECT StudentID, CourseID, FinalMark
FROM Enrollments
WHERE FinalMark >= 75.00;

SELECT * FROM Temp_HighScorers;
DROP TEMPORARY TABLE Temp_HighScorers;