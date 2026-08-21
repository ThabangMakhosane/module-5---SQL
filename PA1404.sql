USE TrainingAcademyDB;

DESCRIBE Students;

SHOW INDEX FROM Students;

SHOW DATABASES;

SELECT 
    table_schema AS DatabaseName,
    ROUND(SUM(data_length + index_length) / 1024 / 1024, 2) AS Size_MB
FROM information_schema.tables
GROUP BY table_schema;

SHOW CREATE PROCEDURE usp_GetStudentsByCity;
