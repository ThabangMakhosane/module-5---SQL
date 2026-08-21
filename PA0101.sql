CREATE DATABASE TrainingAcademyDB;
USE TrainingAcademyDB;

-- 1. Departments Table
CREATE TABLE Departments (
    DepartmentID INT PRIMARY KEY,
    DepartmentName VARCHAR(100),
    Location VARCHAR(250)
);

-- 2. Students Table
CREATE TABLE Students (
    StudentID INT PRIMARY KEY,
    FirstName VARCHAR(50),
    LastName VARCHAR(50),
    Email VARCHAR(125),
    PhoneNumber VARCHAR(15),
    DateOfBirth DATE,
    RegistrationDate DATE,
    City VARCHAR(50),
    Status VARCHAR(20) DEFAULT 'Active'
);

-- 3. Courses Table
CREATE TABLE Courses (
    CourseID INT PRIMARY KEY,
    CourseName VARCHAR(50),
    DepartmentID INT,
    DurationMonths INT,
    CourseFee DECIMAL(10,2)
);

-- 4. Lecturers Table
CREATE TABLE Lecturers (
    LecturerID BIGINT PRIMARY KEY,
    FirstName VARCHAR(50),
    LastName VARCHAR(50),
    DepartmentID INT,
    Email VARCHAR(100),
    Salary DECIMAL(10,2),
    HireDate DATE
);

-- 5. Enrollments Table
CREATE TABLE Enrollments (
    EnrollmentID INT PRIMARY KEY,
    StudentID INT,
    CourseID INT,
    EnrollmentDate DATE,
    FinalMark INT,
    EnrollmentStatus VARCHAR(50)
);

-- 6. Payments Table
CREATE TABLE Payments (
    PaymentID INT PRIMARY KEY,
    StudentID INT,
    Amount DECIMAL(10,2),
    PaymentDate DATE,
    
    PaymentMethod VARCHAR(20)
);

-- 7. Employees Table
CREATE TABLE Employees (
    EmployeeID INT PRIMARY KEY,
    FirstName VARCHAR(50),
    LastName VARCHAR(50),
    ManagerID INT,
    DepartmentID INT,
    Salary DECIMAL(10,2)
);

-- Departments
INSERT INTO Departments (DepartmentID, DepartmentName, Location) 
VALUES
(101, 'Computer Science', 'Building A, Floor 2'),
(102, 'Mathematics', 'Building B, Floor 1'),
(103, 'Business Administration', 'Building C, Floor 3');

-- Students
INSERT INTO Students (StudentID, FirstName, LastName, PhoneNumber, DateOfBirth, RegistrationDate, City, Status, Email)
VALUES
(20221968, 'Jabu', 'Khoza', '0783295482', '1996-09-28', '2020-02-01', 'Kimberley', 'Active', "jabukhoza@gmail.com"),
(20151678, 'Thabiso', 'Mokwena', '0824561379', '1996-02-21', '2015-02-01', 'Bloemfontein', 'Active', "thabisomokwena@gmail.com"),
(20261996, 'Kobus', 'Van Zyl', '0623578829', '2000-12-30', '2026-02-01', 'Johannesburg', 'Active',"kobusvanzyl@gmail.com"),
(20097319, 'Rebecca', 'Oliphant', '0845138426', '1986-11-21', '2009-02-01', 'Cape Town', 'Active',"rebeccaoliphant@gmail.com"),
(20191123, 'Xolani', 'Khumalo', '0813344986', '2004-06-19', '2019-02-01', 'Kimberley', 'Active',"xolanikhumalo@gmail.com");

-- Courses
INSERT INTO Courses (CourseID, CourseName, DepartmentID, DurationMonths, CourseFee)
VALUES
(301, 'Database Systems', 101, 6, 4500.00),
(302, 'Calculus I', 102, 4, 3800.00),
(303, 'Financial Accounting', 103, 12, 4200.00),
(304, 'Web Development', 101, 6, 4800.00);

-- Lecturers
INSERT INTO Lecturers (LecturerID, FirstName, LastName, DepartmentID, Email, Salary, HireDate)
VALUES
(40400105329, 'Kagisho', 'Sithole', 101, 'kagishosithole@gmail.com', 45000.00, '2015-02-01'),
(30400124659, 'Lerato', 'Mofokeng', 102, 'lerato.mofokeng@gmail.com', 35000.00, '2015-02-01'),
(40400148652, 'Jacob', 'Van Wyk', 101, 'jacobvanwyk@gmail.com', 42000.00, '2026-02-01'),
(11400173196, 'Thabiso', 'Oliphant', 103, 'thabisooliphant@gmail.com', 38000.00, '2009-02-01'),
(10400175199, 'Brian', 'Khumalo', 101, 'brainkhumalo@gmail.com', 40000.00, '2019-02-01');

-- Enrollments
INSERT INTO Enrollments (EnrollmentID, StudentID, CourseID, EnrollmentDate, FinalMark, EnrollmentStatus) 
VALUES
(501, 20221968, 301, '2026-01-15', 78, 'Passed'),
(502, 20151678, 302, '2026-01-16', 65, 'Passed'),
(503, 20261996, 301, '2026-01-18', 42, 'Failed'),
(504, 20097319, 303, '2026-01-20', 88, 'Passed'),
(505, 20191123, 304, '2026-01-22', NULL, 'In Progress');

-- Payments
INSERT INTO Payments (PaymentID, StudentID, Amount, PaymentDate, PaymentMethod) 
VALUES
(601, 20221968, 4500.00, '2026-01-15', 'Credit Card'),
(602, 20151678, 3800.00, '2026-01-16', 'EFT'),
(603, 20261996, 2250.00, '2026-01-18', 'Cash'),
(604, 20097319, 4200.00, '2026-01-20', 'Credit Card'),
(605, 20191123, 2400.00, '2026-01-22', 'EFT');

-- Employees
INSERT INTO Employees (EmployeeID, FirstName, LastName, ManagerID, DepartmentID, Salary) 
VALUES
(1, 'Alice', 'Smith', NULL, 101, 85000.00),
(2, 'Bob', 'Jones', 1, 101, 62000.00),
(3, 'Charlie', 'Brown', NULL, 102, 88000.00),
(4, 'Diana', 'Prince', 3, 102, 59000.00),
(5, 'Evan', 'Wright', NULL, 103, 91000.00);

-- display all tables in the database:
SHOW TABLES;

-- filter and sort employees:
SELECT * FROM Employees      -- Selects all columns from the Employees table
WHERE Salary > 35000.00      -- Filters for employees earning more than 35,000
ORDER BY Salary DESC;        -- Sorts the output from highest to lowest salary
