use TrainingAcademyDB;

SELECT 
    E.EnrollmentID,
    CONCAT(S.FirstName, ' ', S.LastName) AS StudentName,
    E.FinalMark,

    IIF(E.FinalMark IS NULL, 'Pending', 
        IIF(E.FinalMark >= 50, 'Pass', 'Fail')
    ) AS QuickResult,

    CASE 
        WHEN E.FinalMark IS NULL THEN 'Grade Not Entered'
        WHEN E.FinalMark >= 75   THEN 'Distinction'
        WHEN E.FinalMark >= 50   THEN 'Pass'
        ELSE 'Fail'
    END AS AcademicStatus,

    CHOOSE(E.SemesterCode, 'Semester 1', 'Semester 2', 'Summer Session') AS SemesterName

FROM Enrollments AS E
INNER JOIN Students AS S ON E.StudentID = S.StudentID;