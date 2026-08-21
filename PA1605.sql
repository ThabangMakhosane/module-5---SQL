USE TrainingAcademyDB;

IF OBJECT_ID('dbo.Enrollments', 'U') IS NULL
BEGIN
    CREATE TABLE dbo.Enrollments (
        EnrollmentID INT IDENTITY(1,1) PRIMARY KEY,
        StudentID INT NOT NULL,
        CourseID INT NOT NULL,
        FinalMark DECIMAL(5,2) NULL,
        Status VARCHAR(20) DEFAULT 'Enrolled'
    );