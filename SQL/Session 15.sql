CREATE DATABASE gym_membership_db;
USE gym_membership_db;

CREATE TABLE members (
    member_id INT PRIMARY KEY,
    member_name VARCHAR(100),
    joined_on DATE,
    plan_months INT,
    last_visit DATE
);

INSERT INTO members VALUES
(1, 'Aarav', '2025-06-15', 12, '2026-11-10'),
(2, 'Diya', '2025-12-10', 12, '2026-11-12'),
(3, 'Rohan', '2026-06-05', 6, '2026-11-08'),
(4, 'Meera', '2026-07-20', 6, '2026-11-05'),
(5, 'Kabir', '2026-09-15', 3, '2026-11-14'),
(6, 'Anaya', '2026-08-01', 6, '2026-10-25'),
(7, 'Vivaan', '2026-10-01', 3, '2026-11-11'),
(8, 'Ishita', '2026-09-01', 3, '2026-10-20'),
(9, 'Arjun', '2026-10-15', 1, '2026-11-13'),
(10, 'Sana', '2026-05-10', 6, '2026-11-01'),
(11, 'Reyansh', '2026-04-01', 12, '2026-10-15'),
(12, 'Kiara', '2026-11-01', 1, '2026-11-15'),
(13, 'Dev', '2026-09-20', 3, '2026-11-09'),
(14, 'Myra', '2026-03-15', 12, '2026-10-30'),
(15, 'Advik', '2026-10-01', 3, '2026-11-07');

SELECT * FROM members;

select 
member_name,
year(joined_on) as join_year,
month(joined_on) as join_month,
day(joined_on) as join_day,
now() as checked_at,
date(now()) as today_only
from members;

SELECT
member_name,
DATE_ADD(joined_on, INTERVAL plan_months MONTH) AS expiry_date,
DATE_SUB(
DATE_ADD(joined_on, INTERVAL plan_months MONTH),
INTERVAL 7 DAY
) AS reminder_date
FROM members;

select 
member_name,
date_add(joined_on, interval plan_months month) as expiry_date,
datediff(
date_add(joined_on, interval plan_months month),
"2026-11-30"
) as days_left
from members
where date_add(joined_on, interval plan_months month) > '2026-11-30'
and date_add(joined_on, interval plan_months month)
<= date_add("2026-11-30", interval 30 day);