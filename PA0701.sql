use TrainingAcademyDB;

SELECT 
    StudentID,
    CONCAT(FirstName, ' ', LastName)                 AS FullName,
    UPPER(FirstName)                                 AS UppercaseFirstName,
    LOWER(Email)                                     AS CleanEmail,
    LENGTH(Email)                                    AS EmailLength,
    SUBSTRING(City, 1, 3)                            AS CityCode,
    NOW()                                            AS CurrentDateTime,
    TIMESTAMPDIFF(YEAR, RegistrationDate, CURDATE()) AS YearsRegistered,
    DATE_ADD(RegistrationDate, INTERVAL 1 YEAR)      AS RenewalDate,
    DAYNAME(RegistrationDate)                        AS RegDayOfWeek,
    ABS(-150.00)                                     AS AbsoluteValue,
    ROUND(1250.789, 1)                               AS RoundedFee,
    CEIL(89.2)                                       AS CeilingValue, -- Returns 90
    FLOOR(89.8)                                      AS FloorValue,   -- Returns 89
    IFNULL(Phone, 'No Phone Provided')               AS ContactNumber,
    COALESCE(Phone, Email, 'No Contact Info')        AS PrimaryContact,
    IF(StudentStatus = 'Active', 'Valid', 'Hold')    AS AccountStatus,
    CAST(RegistrationDate AS CHAR)                   AS DateAsString,
    DATE_FORMAT(RegistrationDate, '%d/%m/%Y')        AS UKFormattedDate -- DD/MM/YYYY format

FROM Students;