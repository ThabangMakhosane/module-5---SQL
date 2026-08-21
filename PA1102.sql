USE TrainingAcademyDB;

SELECT City FROM Students
UNION
SELECT City FROM Venues;

SELECT City FROM Students
UNION ALL
SELECT City FROM Venues;