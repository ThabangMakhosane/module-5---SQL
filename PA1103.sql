USE TrainingAcademyDB;

SELECT 
    S.StudentID, S.FirstName, S.LastName, C.CourseCode, C.CourseName, E.FinalMark
FROM Students S
INNER JOIN Enrollments E ON S.StudentID = E.StudentID
INNER JOIN Courses C ON E.CourseID = C.CourseID;

SELECT 
    S.StudentID, S.FirstName, S.LastName, C.CourseCode, C.CourseName, E.FinalMark
FROM Students S
LEFT JOIN Enrollments E ON S.StudentID = E.StudentID
LEFT JOIN Courses C ON E.CourseID = C.CourseID;