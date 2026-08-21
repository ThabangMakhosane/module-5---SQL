USE TrainingAcademyDB;

CREATE TEMPORARY TABLE QuarterlyRevenue (
    CampusID INT,
    CampusName VARCHAR(50),
    Q1_Revenue DECIMAL(10,2),
    Q2_Revenue DECIMAL(10,2),
    Q3_Revenue DECIMAL(10,2),
    Q4_Revenue DECIMAL(10,2)
);

INSERT INTO QuarterlyRevenue VALUES 
(1, 'Main Campus', 15000.00, 18000.00, 12000.00, 20000.00),
(2, 'City Campus', 8000.00, 9500.00, 11000.00, 10500.00);