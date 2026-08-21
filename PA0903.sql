use TrainingAcademyDB;

SELECT 
    S.StudentID,
    S.FirstName,
    S.LastName,
    S.City
FROM Students AS S
WHERE EXISTS (
    -- Correlated Subquery: References outer table alias (S.StudentID)
    SELECT 1 
    FROM Enrollments AS E
    WHERE E.StudentID = S.StudentID
);


-- -------------------------------------------------------------
-- 2. NOT EXISTS: Display students with NO enrollments
-- -------------------------------------------------------------
SELECT 
    S.StudentID,
    S.FirstName,
    S.LastName,
    S.Email
FROM Students AS S
WHERE NOT EXISTS (
    -- Correlated Subquery: Checks if NO matching student row exists
    SELECT 1 
    FROM Enrollments AS E
    WHERE E.StudentID = S.StudentID
);


-- -------------------------------------------------------------
-- 3. CORRELATED SUBQUERY WITH OUTER VALUE CALCULATION
-- Display students whose FinalMark is HIGHER than the average mark 
-- for their specific course.
-- -------------------------------------------------------------
SELECT 
    S.StudentID,
    CONCAT(S.FirstName, ' ', S.LastName) AS StudentName,
    E.CourseID,
    E.FinalMark
FROM Students AS S
INNER JOIN Enrollments AS E ON S.StudentID = E.StudentID
WHERE E.FinalMark > (
    -- Correlated Subquery: Calculates average for the specific CourseID 
    -- from the outer loop row (E.CourseID)
    SELECT AVG(InnerE.FinalMark)
    FROM Enrollments AS InnerE
    WHERE InnerE.CourseID = E.CourseID
);