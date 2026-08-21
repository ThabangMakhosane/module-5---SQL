use TrainingAcademyDB;

select 
S.FirstName,
S.LastName,
C.CourseName,
E.EnrollmentDate,
E.FinalMark
From Student as S
left join Enrollments as E
on S.StudentID = E.StudentID;

SELECT 
    S.StudentID,
    S.FirstName,
    S.LastName,
    E.EnrollmentID,
    E.CourseID,
    E.EnrollmentDate,
    E.EnrollmentStatus
FROM Enrollments AS E
RIGHT JOIN Students AS S 
    ON E.StudentID = S.StudentID;
    
SELECT 
    S.StudentID,
    S.FirstName,
    S.LastName,
    S.City
FROM Students AS S
LEFT JOIN Enrollments AS E 
    ON S.StudentID = E.StudentID
WHERE E.EnrollmentID IS NULL;
