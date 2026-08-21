use TrainingAcademyDB;

SELECT 
    C.CourseCode,
    C.CourseName,
    ROUND(AVG(E.FinalMark), 2) AS Average_Final_Mark
FROM Courses AS C
INNER JOIN Enrollments AS E 
    ON C.CourseID = E.CourseID
GROUP BY 
    C.CourseCode,
    C.CourseName
HAVING 
    AVG(E.FinalMark) >= 60;

select
    C.CourseCode,
    C.CourseName,
    COUNT(E.StudentID) AS Student_Count
FROM Courses AS C
INNER JOIN Enrollments AS E 
    ON C.CourseID = E.CourseID
GROUP BY 
    C.CourseCode,
    C.CourseName
HAVING 
    COUNT(E.StudentID) > 3;