use TrainingAcademyDB;

SELECT 
    StudentID,
    FirstName,
    LastName,
    Department
FROM Students
ORDER BY StudentID ASC
LIMIT 5 OFFSET 0;

SELECT 
    StudentID,
    FirstName,
    LastName,
    Department
FROM Students
ORDER BY StudentID ASC
LIMIT 5 OFFSET 5;