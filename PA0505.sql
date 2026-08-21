use TrainingAcademyDB;

SELECT 
    StudentID,
    CONCAT(FirstName, ' ', LastName) AS FullName,
    UPPER(CONCAT(FirstName, ' ', LastName)) AS UppercaseName,
    LOWER(Email) AS NormalizedEmail,
    LENGTH(Email) AS EmailLength,
    LEFT(FirstName, 1) AS FirstInitial,
    RIGHT(Email, 6) AS EmailDomainEnd,
    SUBSTRING(City, 1, 3) AS CityCode,
    REPLACE(City, 'Kimberley', 'KBY') AS CityAbbreviation,
    TRIM(City) AS CleanedCity

FROM Students;