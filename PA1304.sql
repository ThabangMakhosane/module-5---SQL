USE TrainingAcademyDB;

SELECT Department, CourseCode, SUM(FeeAmount) AS TotalRevenue 
FROM Payments GROUP BY Department, CourseCode
UNION ALL
-- 2. Department subtotals
SELECT Department, NULL, SUM(FeeAmount) 
FROM Payments GROUP BY Department
UNION ALL
-- 3. CourseCode subtotals
SELECT NULL, CourseCode, SUM(FeeAmount) 
FROM Payments GROUP BY CourseCode
UNION ALL
-- 4. Grand Total
SELECT NULL, NULL, SUM(FeeAmount) 
FROM Payments;