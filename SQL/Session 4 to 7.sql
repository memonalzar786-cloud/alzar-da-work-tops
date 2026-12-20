CREATE DATABASE coaching_class_db;
USE coaching_class_db;

CREATE TABLE class_marks (
    mark_id INT PRIMARY KEY,
    student_name VARCHAR(50),
    batch VARCHAR(20),
    subject VARCHAR(30),
    marks_out_of_100 INT,
    attendance_pct INT,
    exam_date DATE
);


INSERT INTO class_marks
(mark_id, student_name, batch, subject, marks_out_of_100, attendance_pct, exam_date)
VALUES
(1, 'Aarav', 'Morning', 'Maths', 85, 92, '2026-09-05'),
(2, 'Aarav', 'Morning', 'Science', 78, 92, '2026-09-10'),
(3, 'Aarav', 'Morning', 'English', 88, 92, '2026-09-15'),

(4, 'Aisha', 'Morning', 'Maths', 92, 95, '2026-09-05'),
(5, 'Aisha', 'Morning', 'Science', 89, 95, '2026-09-10'),
(6, 'Aisha', 'Morning', 'English', 94, 95, '2026-09-15'),

(7, 'Rohan', 'Morning', 'Maths', 65, 75, '2026-09-05'),
(8, 'Rohan', 'Morning', 'Science', 72, 75, '2026-09-10'),
(9, 'Rohan', 'Morning', 'English', 68, 75, '2026-09-15'),

(10, 'Anushka', 'Morning', 'Maths', 90, 96, '2026-10-05'),
(11, 'Anushka', 'Morning', 'Science', 82, 96, '2026-10-10'),
(12, 'Anushka', 'Morning', 'English', 86, 96, '2026-10-15'),

(13, 'Ishan', 'Evening', 'Maths', 55, 65, '2026-08-05'),
(14, 'Ishan', 'Evening', 'Science', 62, 65, '2026-08-10'),
(15, 'Ishan', 'Evening', 'English', 70, 65, '2026-08-15'),

(16, 'Meera', 'Evening', 'Maths', 76, 88, '2026-09-20'),
(17, 'Meera', 'Evening', 'Science', 80, 88, '2026-09-22'),
(18, 'Meera', 'Evening', 'English', 74, 88, '2026-09-25'),

(19, 'Kabir', 'Evening', 'Maths', 35, 60, '2026-08-20'),
(20, 'Kabir', 'Evening', 'Science', 42, 60, '2026-08-22'),
(21, 'Kabir', 'Evening', 'English', 28, 60, '2026-08-25'),

(22, 'Ashwin', 'Weekend', 'Maths', 88, 90, '2026-10-05'),
(23, 'Ashwin', 'Weekend', 'Science', 91, 90, '2026-10-10'),
(24, 'Ashwin', 'Weekend', 'English', 85, 90, '2026-10-15'),

(25, 'Diya', 'Weekend', 'Maths', 58, 70, '2026-09-05'),
(26, 'Diya', 'Weekend', 'Science', 65, 70, '2026-09-10'),
(27, 'Diya', 'Weekend', 'English', 62, 70, '2026-09-15'),

(28, 'Neha', 'Weekend', 'Maths', 72, 82, '2026-09-20'),
(29, 'Neha', 'Weekend', 'Science', 68, 82, '2026-09-22'),
(30, 'Neha', 'Weekend', 'English', 75, 82, '2026-09-25');

SELECT * FROM class_marks;


--- session 4 ---

select count(*) from class_marks;

select student_name, subject, marks_out_of_100
from class_marks
where student_name like "A%"
or student_name like "%sh%";

select student_name, subject, marks_out_of_100
from class_marks
where student_name like "_____";

select mark_id, student_name, marks_out_of_100
from class_marks
where marks_out_of_100 between 60 and 80
and exam_date between '26-09-01' and '2026-09-30';

select * from class_marks
where subject in ('Maths', 'Science')
and batch in ('Moring' , 'Weekend')
and marks_out_of_100 >= 75;

--- session 5 ---

select distinct student_name
from class_marks;

select distinct batch, subject
from class_marks;

select student_name, subject, marks_out_of_100
from class_marks
order by marks_out_of_100 desc, student_name asc;

select student_name , subject, marks_out_of_100
from class_marks
where subject = "Maths"
order By marks_out_of_100 desc
limit 5;

select student_name , subject, marks_out_of_100
from class_marks
where subject = "Maths"
order By marks_out_of_100 desc
limit 5 offset 5 ;

select student_name, subject, attendance_pct
from class_marks
order by attendance_pct asc
limit 3;

select 
     count(*) as total_papers,
     sum(marks_out_of_100) as total_marks,
     round(avg(marks_out_of_100),2) as avg_marks,
     min(marks_out_of_100) as lowest_mark,
     max(marks_out_of_100) as highest_mark
From class_marks ;

--- session 6 ---

select 
min(attendance_pct) as lowest_attendance,
max(attendance_pct) as highest_attendance,
round(avg(attendance_pct),1) as avg_attendance
from class_marks
where batch = "Evening";

select count(*) as paper_below_35
from class_marks
where marks_out_of_100 < 35;

select 
round(avg(marks_out_of_100 >= 75) *100,2)
as distinction_pct
from class_marks;

select 
batch,
count(*) as papers,
round(avg(marks_out_of_100), 1) as avg_marks,
max(marks_out_of_100) as best_mark
from class_marks
group by batch
order by avg_marks desc;

--- Session 7 ---

select 
subject,
batch,
count(*) as papers,
round(avg(marks_out_of_100), 1) as avg_marks
from class_marks
group by subject, batch;

select 
subject,
batch,
count(*) as papers,
round(avg(marks_out_of_100), 1) as avg_marks
from class_marks
group by subject, batch
having avg(marks_out_of_100) >= 60
and count(*) >= 3;

select 
batch,
count(*) as papers,
round(avg(attendance_pct),1) as avg_attendance
from class_marks
where exam_date >= '2026-09-01'
group by batch
having avg(attendance_pct) > 70;

select 
student_name,
count(*) as papers,
round(avg(marks_out_of_100),2) as avg_marks,
max(marks_out_of_100) as best_mark
from class_marks
group by student_name
having avg(marks_out_of_100) >= 70
order by avg_marks desc
limit 5;





