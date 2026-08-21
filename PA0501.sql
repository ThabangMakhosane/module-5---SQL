use TrainingAcademyDB;

CREATE TABLE DemoStudentRecords (
    StudentID         INT AUTO_INCREMENT PRIMARY KEY, -- Auto-incrementing ID
    FirstName         VARCHAR(50) NOT NULL,           -- Standard ASCII text
    InternationalName NVARCHAR(100) NULL,             -- Unicode text
    TuitionFee        DECIMAL(10, 2) NOT NULL,        -- Currency
    DateOfBirth       DATE NOT NULL,                  -- Date only (YYYY-MM-DD)
    LastLoginTime     DATETIME(3) NOT NULL,           -- Date and time with milliseconds
    IsActive          BOOLEAN NOT NULL                -- Boolean (1 = True, 0 = False)
);

INSERT INTO DemoStudentRecords (
    FirstName, 
    InternationalName, 
    TuitionFee, 
    DateOfBirth, 
    LastLoginTime, 
    IsActive
)
VALUES 
(
    'Thabo', 
    'Thabo Molefe',               
    12500.50, 
    '2002-05-14', 
    NOW(3),                       -- Current date/time with milliseconds in MySQL
    TRUE                          -- Accepts TRUE/FALSE or 1/0
),
(
    'Sora', 
    '空 (Sora)',                  
    15000.00, 
    '2001-11-20', 
    '2026-08-19 09:30:00.123', 
    FALSE
);

-- Query the table
SELECT * FROM DemoStudentRecords;