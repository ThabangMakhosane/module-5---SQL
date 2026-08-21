USE TrainingAcademyDB;

SELECT 
    CourseID,
    StudentID,
    FinalMark,
    ROW_NUMBER() OVER(PARTITION BY CourseID ORDER BY FinalMark DESC) AS RowNum,
    RANK()       OVER(PARTITION BY CourseID ORDER BY FinalMark DESC) AS MarkRank,
    DENSE_RANK() OVER(PARTITION BY CourseID ORDER BY FinalMark DESC) AS DenseMarkRank
FROM Enrollments;