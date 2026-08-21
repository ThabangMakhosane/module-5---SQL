USE TrainingAcademyDB;

SELECT 
    EnrollmentID,
    StudentID,
    CourseID,
    FinalMark,
    CASE 
        WHEN FinalMark >= 75 THEN 'Distinction'
        WHEN FinalMark >= 60 THEN 'Competent'
        WHEN FinalMark >= 50 THEN 'Pass'
        WHEN FinalMark IS NULL THEN 'Pending'
        ELSE 'Not Yet Competent'
    END AS ResultCategory
FROM Enrollments;