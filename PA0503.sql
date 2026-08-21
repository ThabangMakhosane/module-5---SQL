use TrainingAcademyDB;

SELECT 
    LecturerID,
    CONCAT(FirstName, ' ', LastName) AS LecturerName,
    HireDate,

    -- 1. DATEDIFF & GETDATE: Calculate total years worked for the academy
    DATEDIFF(YEAR, HireDate, GETDATE()) AS YearsEmployed,

    -- 2. DATENAME: Extract the day of the week they were hired (e.g., 'Monday')
    DATENAME(WEEKDAY, HireDate) AS HireDayOfWeek,

    -- 3. EOMONTH: Find the final day of the month they were hired
    EOMONTH(HireDate) AS HireMonthEndDate,

    -- 4. DATEADD & SYSDATETIME: Calculate their upcoming 5-year work anniversary
    DATEADD(YEAR, 5, HireDate) AS FiveYearAnniversary,
    
    -- Additional metadata using YEAR & MONTH
    YEAR(HireDate) AS HireYear,
    MONTH(HireDate) AS HireMonth

FROM Lecturers
ORDER BY YearsEmployed DESC;