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

--- session 16 ---
 
USE gym_membership_db;

CREATE TABLE member_contacts (
    member_id INT PRIMARY KEY,
    full_name VARCHAR(100),
    member_code VARCHAR(50)
);

INSERT INTO member_contacts VALUES
(1, ' rEKHA patel ', ' gym-ahd-0007'),
(2, 'RAHUL SHAH', 'gym_ahd_0012'),
(3, ' neha joshi', ' Gym-Ahd-0025 '),
(4, 'AMIT mehta ', 'gym_ahd_0031'),
(5, ' priyA desai ', 'gym-ahd-0044'),
(6, 'KARAN shah', ' Gym_ahd_0056'),
(7, ' simran patel ', 'gym-ahd-0062'),
(8, 'DEV shah', 'gym_ahd_0078'),
(9, ' pooja mehta ', 'GYM-AHD-0085'),
(10, 'NIKHIL joshi', 'gym_ahd_0091'),
(11, ' riya desai ', ' Gym-Ahd-0103'),
(12, 'HARSH patel ', 'gym_ahd_0115');

SELECT * FROM member_contacts;

select 
member_id,
concat(
upper(left(trim(full_name),1)),
lower(substr(trim(full_name),2))
) as clean_name
from member_contacts;

select 
member_id,
upper(
replace(
trim(member_code),
'_',
'-'
)
)as clean_code,
substr(
upper(replace(trim(member_code), '_ ', '-')),
5,
3
) as branch_code,
right(
upper(replace(
trim(member_code), '_','-')),
4
)as serial_no
from member_contacts;

SELECT
member_id,
CONCAT(
        UPPER(LEFT(TRIM(full_name), 1)),
        LOWER(SUBSTR(TRIM(full_name), 2))
) AS clean_name,
UPPER(
        REPLACE(TRIM(member_code), '_', '-')
    ) AS clean_code,
CONCAT(
CONCAT(
UPPER(LEFT(TRIM(full_name), 1)),
LOWER(SUBSTR(TRIM(full_name), 2))
        ),
        ' (',
SUBSTR(
UPPER(REPLACE(TRIM(member_code), '_', '-')),
5,
3
),
')'
) AS label
FROM member_contacts;

--- session 17 ---

USE gym_membership_db;

CREATE TABLE gym_activity (
    member_id INT PRIMARY KEY,
    visits_last_30_days INT,
    monthly_fee_inr INT,
    FOREIGN KEY (member_id) REFERENCES members(member_id)
);

INSERT INTO gym_activity VALUES
(1, 20, 1800),
(2, 12, 1500),
(3, 3, 1000),
(4, 18, 2200),
(5, 7, 1200),
(6, 25, 2500),
(7, 2, 900),
(8, 15, 1700),
(9, 0, 800),
(10, 22, 2000),
(11, 9, 1400),
(12, 4, 1100),
(13, 17, 1900),
(14, 1, 1000),
(15, 28, 2400);

SELECT * FROM gym_activity;

select member_id,
case
when visits_last_30_days >= 16 then "regular"
when visits_last_30_days >=8 then "occasional"
else "Dormant"
end as engagement
from gym_activity;

SELECT
    CASE
        WHEN monthly_fee_inr < 1200 THEN 'Basic'
        WHEN monthly_fee_inr < 1800 THEN 'Standard'
        ELSE 'Premium'
    END AS fee_category,
    COUNT(member_id) AS total_members,
    SUM(monthly_fee_inr) AS total_fees
FROM gym_activity
GROUP BY fee_category;

select 
     m.member_name,
     case
        when g.visits_last_30_days < 4 then "Churn risk"
        when g.visits_last_30_days < 8 then "Watch"
        else "Healthy"
	  end as risk_label
from members as m
inner join gym_activity as g
on m.member_id = g.member_id 
order by g.visits_last_30_days asc;



 




