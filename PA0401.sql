use TrainingAcademyDB;

SELECT 
    StudentID,
    CONCAT(FirstName, ' ', LastName) AS StudentName,
    Department,
    FinalMark
FROM StudentGrades
WHERE Department = 'Computer Science' 
  AND FinalMark >= 50
ORDER BY FinalMark DESC;