use TrainingAcademyDB;

SELECT 
    D.DepartmentName,
    C.CourseName
FROM Departments AS D
CROSS JOIN Courses AS C;