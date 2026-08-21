USE TrainingAcademyDB;

select 
S.StudentID,
S.FirstName,
S.LastName,
C.CourseName,
E.EnrollmentDate,
E.FinalMark
From Students AS S
inner join Enrollments as E
On S.StudentID = E.StudentID
inner join Courses as C
on C.CourseID = E.CourseID
