USE TrainingAcademyDB;

SELECT 
    EnrollmentID,
    StudentID,
    FinalMark,
    CASE Status
        WHEN 'Enrolled'  THEN 'In Progress'
        WHEN 'Completed' THEN 'Academic Transcript Finalized'
        WHEN 'Deferred'  THEN 'Pending Deferred Exam'
        ELSE 'Status Unknown'
    END AS StatusCategory
FROM Enrollments;

SELECT 
    EnrollmentID,
    StudentID,
    FinalMark,
    CASE 
        WHEN FinalMark >= 75.00 THEN 'Distinction'
        WHEN FinalMark >= 50.00 THEN 'Pass'
        WHEN FinalMark IS NOT NULL THEN 'Not Yet Competent'
        ELSE 'Ungraded'
    END AS PerformanceCategory
FROM Enrollments;