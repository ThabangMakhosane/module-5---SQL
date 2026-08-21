use TrainingAcademyDB;

select 
	C.CourseCode,
    C.CourseFee,
    MAX(E.FinalMark) as Highest_Mark,
    MIN(E.FinalMark) as Lowest_Mark,
    round(avg(E.FinalMark,2)) as Average_Mark,
    count(E.Erollments) as Number_Of_Students
    From courses as C
    inner join enrollments as E
		ON C.CourseID = E.CourseID
GROUP BY 
    C.CourseCode, 
    C.CourseFee;
    
select 
	count(PaymentID) as Amount_Of_Transactions,
    sum(Payment_Fee) as TotalAmount
from payments;