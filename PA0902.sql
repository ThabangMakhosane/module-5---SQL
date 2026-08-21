use TrainingAcademyDB;

SELECT 
    StudentID,
    FinalMark
FROM Enrollments
WHERE FinalMark = (
    SELECT MAX(FinalMark) 
    FROM Enrollments
);

SELECT 
    S.StudentID,
    CONCAT(S.FirstName, ' ', S.LastName) AS StudentName,
    E.FinalMark,
    (SELECT ROUND(AVG(FinalMark), 2) FROM Enrollments) AS AcademyAverageMark
FROM Students AS S
INNER JOIN Enrollments AS E ON S.StudentID = E.StudentID;

SELECT 
    StudentID,
    FirstName,
    LastName,
    City
FROM Students
WHERE StudentID IN (
    SELECT DISTINCT StudentID 
    FROM Enrollments
);
select

    CourseID,
    CourseCode,
    CourseName
FROM Courses
WHERE CourseID NOT IN (
    SELECT DISTINCT CourseID 
    FROM Enrollments 
    WHERE CourseID IS NOT NULL -- Prevents NULL issues with NOT IN
);

SELECT 
    StudentID,
    FirstName,
    LastName,
    Email
FROM Students
WHERE StudentID NOT IN (
    SELECT DISTINCT StudentID 
    FROM Payments 
    WHERE StudentID IS NOT NULL
);