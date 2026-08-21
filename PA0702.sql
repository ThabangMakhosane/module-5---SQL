use TrainingAcademyDB;

SELECT 
    CAST(CourseFee AS CHAR(20)) AS FeeAsString_CAST,
    CONVERT(CourseFee, CHAR(20)) AS FeeAsString_CONVERT,
    DATE_FORMAT(RegistrationDate, '%d/%m/%Y') AS FormattedRegDate_UK,     -- DD/MM/YYYY
    DATE_FORMAT(RegistrationDate, '%m/%d/%Y') AS FormattedRegDate_US,     -- MM/DD/YYYY
    -- 3. Convert a suitable character value (CHAR) to a numeric value
    CAST('1500.50' AS DECIMAL(10,2)) AS TextToDecimal_CAST,
    CONVERT('250', SIGNED) AS TextToInteger_CONVERT
FROM Courses AS C
CROSS JOIN Students AS S;