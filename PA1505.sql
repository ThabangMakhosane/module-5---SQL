USE TrainingAcademyDB;

CREATE OR REPLACE VIEW StudentData AS
SELECT * FROM Students;

SELECT 
    StudentID,
    FirstName,
    LastName,
    Email,
    City
FROM StudentData
WHERE City = 'Kimberley';