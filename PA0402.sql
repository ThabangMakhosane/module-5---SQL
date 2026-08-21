use TrainingAcademyDB;

SELECT 
    StudentID,
    CONCAT(FirstName, ' ', LastName) AS StudentName,
    City,
    RegistrationDate,
    StudentStatus
FROM Students
WHERE StudentStatus = 'Active'
  AND City = 'Kimberley'
  AND RegistrationDate > '2024-01-01'
ORDER BY RegistrationDate ASC;