use TrainingAcademyDB;

SELECT 
    CONCAT(E.FirstName, ' ', E.LastName) AS Employee,
    CONCAT(M.FirstName, ' ', M.LastName) AS Manager
FROM Employees AS E
INNER JOIN Employees AS M 
    ON E.ManagerID = M.EmployeeID;