USE TrainingAcademyDB;

SELECT 
    StudentID,
    CourseID,
    FinalMark,
    
    LAG(FinalMark, 1) OVER(
        PARTITION BY StudentID 
        ORDER BY CourseID
    ) AS PreviousCourseMark,
    
    LEAD(FinalMark, 1) OVER(
        PARTITION BY StudentID 
        ORDER BY CourseID
    ) AS NextCourseMark,
    
    -- 3. FIRST_VALUE: Retrieves the LOWEST FinalMark for that student
    FIRST_VALUE(FinalMark) OVER(
        PARTITION BY StudentID 
        ORDER BY FinalMark ASC
    ) AS LowestMark,
    
    LAST_VALUE(FinalMark) OVER(
        PARTITION BY StudentID 
        ORDER BY FinalMark ASC
        ROWS BETWEEN UNBOUNDED PRECEDING AND UNBOUNDED FOLLOWING
    ) AS HighestMark

FROM Enrollments
ORDER BY StudentID, CourseID;