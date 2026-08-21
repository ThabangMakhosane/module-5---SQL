use TrainingAcademyDB;

CREATE VIEW vw_StudentResults AS
SELECT 
    S.StudentID,
    CONCAT(S.FirstName, ' ', S.LastName) AS FullName,
    C.CourseName,
    E.FinalMark,
    E.Status                            AS EnrollmentStatus
FROM Students AS S
INNER JOIN Enrollments AS E ON S.StudentID = E.StudentID
INNER JOIN Courses AS C ON E.CourseID = C.CourseID;

SELECT * 
FROM vw_StudentResults;

SELECT 
    FullName, 
    CourseName, 
    FinalMark, 
    EnrollmentStatus
FROM vw_StudentResults
WHERE FinalMark >= 50;