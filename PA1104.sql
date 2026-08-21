USE TrainingAcademyDB;

SELECT DISTINCT City 
FROM Students AS S
WHERE NOT EXISTS (
    SELECT 1 FROM Venues AS V WHERE V.City = S.City
);

SELECT DISTINCT S.City 
FROM Students AS S
INNER JOIN Venues AS V ON S.City = V.City;