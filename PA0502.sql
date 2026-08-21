use TrainingAcademyDB;

SELECT 
    -- 1. System Date & Time Functions
    CAST(GETDATE() AS DATE)                    AS CurrentDateOnly,
    SYSDATETIME()                             AS CurrentDateTimeFull,

    -- 2. Student Registration Dates
    S.StudentID,
    CONCAT(S.FirstName, ' ', S.LastName)      AS StudentName,
    S.RegistrationDate                        AS RawRegistrationDate,
    FORMAT(S.RegistrationDate, 'dd-MMM-yyyy')  AS FormattedRegistrationDate,

    -- 3. Lecturer Hire Dates
    L.LecturerID,
    CONCAT(L.FirstName, ' ', L.LastName)      AS LecturerName,
    L.HireDate                                AS RawHireDate,
    DATEDIFF(YEAR, L.HireDate, GETDATE())     AS YearsEmployed

FROM Students AS S
CROSS JOIN Lecturers AS L;