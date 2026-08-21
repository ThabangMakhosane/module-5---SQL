use TrainingAcademyDB;

SELECT 
    StudentID,
    CourseID,
    FinalMark
FROM Enrollments
WHERE FinalMark > (
    SELECT AVG(FinalMark) 
    FROM Enrollments 
    WHERE FinalMark IS NOT NULL
);

SELECT 
    CourseID,
    CourseName,
    CourseFee
FROM Courses
WHERE CourseID IN (
    SELECT DISTINCT CourseID 
    FROM Enrollments
);

SELECT 
    StudentID,
    FirstName,
    LastName,
    City
FROM Students
WHERE StudentID NOT IN (
    SELECT DISTINCT StudentID 
    FROM Enrollments 
    WHERE StudentID IS NOT NULL
);

SELECT 
    E1.StudentID,
    E1.CourseID,
    E1.FinalMark
FROM Enrollments AS E1
WHERE E1.FinalMark > (
    SELECT AVG(E2.FinalMark)
    FROM Enrollments AS E2
    WHERE E2.CourseID = E1.CourseID
);