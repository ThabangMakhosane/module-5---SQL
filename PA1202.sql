USE TrainingAcademyDB;

SELECT 
    StudentID,
    CourseID,
    FinalMark,
    ROW_NUMBER() OVER(ORDER BY FinalMark DESC) AS RowNum,
    RANK()       OVER(ORDER BY FinalMark DESC) AS MarkRank,
    DENSE_RANK() OVER(ORDER BY FinalMark DESC) AS DenseMarkRank,
    NTILE(4)     OVER(ORDER BY FinalMark DESC) AS MarkQuartile

FROM Enrollments
ORDER BY FinalMark DESC;