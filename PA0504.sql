use TrainingAcademyDB;

SELECT 
    CONCAT(S.FirstName, ' ', S.LastName) AS StudentFullName,
    S.Email,
    S.City,
    C.CourseName
FROM Students AS S
INNER JOIN Enrollments AS E 
    ON S.StudentID = E.StudentID
INNER JOIN Courses AS C 
    ON E.CourseID = C.CourseID;