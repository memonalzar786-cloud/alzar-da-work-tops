CREATE DATABASE fest_registrations_db;
USE fest_registrations_db;

CREATE TABLE online_registrations (
    reg_id INT PRIMARY KEY,
    student_name VARCHAR(100),
    college VARCHAR(100),
    event_name VARCHAR(100),
    fee_inr INT,
    reg_date DATE
);

CREATE TABLE counter_registrations (
    reg_id INT PRIMARY KEY,
    student_name VARCHAR(100),
    college VARCHAR(100),
    event_name VARCHAR(100),
    fee_inr INT,
    reg_date DATE
);

INSERT INTO online_registrations VALUES
(1, 'Amit', 'Sunrise Arts College', 'Dance', 200, '2026-12-01'),
(2, 'Rahul', 'City Commerce College', 'Singing', 300, '2026-12-02'),
(3, 'Priya', 'Sunrise Arts College', 'Drama', 150, '2026-12-03'),
(4, 'Neha', 'Modern Science College', 'Dance', 250, '2026-12-04'),
(5, 'Karan', 'City Commerce College', 'Photography', 400, '2026-12-05'),
(6, 'Pooja', 'Modern Science College', 'Singing', 350, '2026-12-06'),
(7, 'Rohit', 'Sunrise Arts College', 'Coding', 500, '2026-12-07'),
(8, 'Sneha', 'City Commerce College', 'Drama', 100, '2026-12-08'),
(9, 'Jay', 'Modern Science College', 'Coding', 200, '2026-12-09'),
(10, 'Meera', 'Sunrise Arts College', 'Photography', 300, '2026-12-10'),
(11, 'Vikas', 'City Commerce College', 'Dance', 450, '2026-12-11'),
(12, 'Riya', 'Modern Science College', 'Drama', 250, '2026-12-12');

INSERT INTO counter_registrations VALUES
(101, 'Amit', 'Sunrise Arts College', 'Dance', 200, '2026-12-13'),
(102, 'Rahul', 'City Commerce College', 'Singing', 300, '2026-12-13'),
(103, 'Priya', 'Sunrise Arts College', 'Drama', 150, '2026-12-14'),
(104, 'Neha', 'Modern Science College', 'Dance', 250, '2026-12-14'),
(105, 'Arjun', 'City Commerce College', 'Coding', 400, '2026-12-15'),
(106, 'Kavya', 'Sunrise Arts College', 'Singing', 350, '2026-12-15'),
(107, 'Dev', 'Modern Science College', 'Photography', 500, '2026-12-16'),
(108, 'Nisha', 'City Commerce College', 'Drama', 100, '2026-12-16'),
(109, 'Manav', 'Sunrise Arts College', 'Dance', 200, '2026-12-17'),
(110, 'Isha', 'Modern Science College', 'Coding', 300, '2026-12-17'),
(111, 'Varun', 'City Commerce College', 'Singing', 450, '2026-12-18'),
(112, 'Tina', 'Sunrise Arts College', 'Drama', 250, '2026-12-18');

SELECT * FROM online_registrations;
SELECT * FROM counter_registrations;

select 
     reg_id,
     student_name,
     college,
     event_name,
     fee_inr,
     reg_date,
     "online" as source
from online_registrations
union all
select  
     reg_id,
     student_name,
     college,
     event_name,
     fee_inr,
     reg_date,
     "Counter" as source
from counter_registrations
order by reg_date;

CREATE TABLE workshop_registrations (
    student_name VARCHAR(100),
    reg_id INT PRIMARY KEY,
    event_name VARCHAR(100),
    college VARCHAR(100),
    reg_date DATE,
    fee_inr INT
);

INSERT INTO workshop_registrations VALUES
('Aarav', 201, 'Python Workshop', 'Sunrise Arts College', '2026-12-19', 300),
('Diya', 202, 'Excel Workshop', 'City Commerce College', '2026-12-20', 250),
('Mihir', 203, 'Power BI Workshop', 'Modern Science College', '2026-12-21', 400),
('Khushi', 204, 'SQL Workshop', 'Sunrise Arts College', '2026-12-22', 350),
('Parth', 205, 'Python Workshop', 'City Commerce College', '2026-12-23', 500),
('Anaya', 206, 'Excel Workshop', 'Modern Science College', '2026-12-24', 150);

select 
reg_id,
student_name,
college,
event_name,
fee_inr,
reg_date,
"online" as source
from online_registrations
union all
select 
reg_id,
student_name,
college,
event_name,
fee_inr,
reg_date,
"Workshop" as source
from workshop_registrations
order by reg_date;








