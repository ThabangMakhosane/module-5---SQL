USE TrainingAcademyDB;

SELECT City FROM Students
UNION
SELECT City FROM Venues;