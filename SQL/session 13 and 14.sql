CREATE DATABASE upi_payments_db;
USE upi_payments_db;

CREATE TABLE payments (
    payment_id INT PRIMARY KEY,
    sender_handle VARCHAR(100),
    merchant_category VARCHAR(50),
    amount_inr DECIMAL(10,2),
    paid_on DATE
);

INSERT INTO payments VALUES
(1, 'asha@fictbank', 'Food', 250, '2026-10-01'),
(2, 'asha@fictbank', 'Travel', 1200, '2026-10-03'),
(3, 'asha@fictbank', 'Shopping', 2500, '2026-10-06'),
(4, 'asha@fictbank', 'Bills', 1800, '2026-10-09'),

(5, 'rahul@fictbank', 'Food', 500, '2026-10-02'),
(6, 'rahul@fictbank', 'Travel', 800, '2026-10-05'),
(7, 'rahul@fictbank', 'Shopping', 3200, '2026-10-10'),
(8, 'rahul@fictbank', 'Bills', 2200, '2026-10-13'),

(9, 'neha@fictbank', 'Food', 500, '2026-10-04'),
(10, 'neha@fictbank', 'Travel', 450, '2026-10-07'),
(11, 'neha@fictbank', 'Shopping', 1500, '2026-10-12'),
(12, 'neha@fictbank', 'Bills', 3000, '2026-10-15'),

(13, 'amit@fictbank', 'Food', 120, '2026-10-08'),
(14, 'amit@fictbank', 'Travel', 2000, '2026-10-11'),
(15, 'amit@fictbank', 'Shopping', 4000, '2026-10-16'),
(16, 'amit@fictbank', 'Bills', 950, '2026-10-19'),

(17, 'riya@fictbank', 'Food', 350, '2026-10-14'),
(18, 'riya@fictbank', 'Travel', 650, '2026-10-17'),
(19, 'riya@fictbank', 'Shopping', 1800, '2026-10-20'),
(20, 'riya@fictbank', 'Bills', 400, '2026-10-23'),

(21, 'karan@fictbank', 'Food', 180, '2026-10-18'),
(22, 'karan@fictbank', 'Travel', 3500, '2026-10-21'),
(23, 'karan@fictbank', 'Shopping', 900, '2026-10-25'),
(24, 'karan@fictbank', 'Bills', 4000, '2026-10-29');

SELECT * FROM payments;

--- session 13 ---

select 
   payment_id,
   sender_handle,
   merchant_category,
   amount_inr,
   paid_on,
round(avg(amount_inr) over (), 2) as overall_avg,
round(amount_inr - avg(amount_inr)over(),2)
as diff_from_avg
from payments;

select 
payment_id,
sender_handle,
merchant_category,
amount_inr,
round(avg(amount_inr)over (
partition by merchant_category
  ),2
) as category_avg,
sum(amount_inr) over (
partition by merchant_category
) as category_total,
round(
amount_inr * 100.0/ 
 sum(amount_inr) over (
 partition by merchant_category
 ),2
 ) as category_share_pct
 from payments;
 
 select 
 sender_handle,
 paid_on,
 amount_inr,
 sum(amount_inr) over (
 partition by sender_handle
 order by paid_on , payment_id
 ) as running_total_inr
 from payments
 order by sender_handle, paid_on, payment_id;
 
 --- session 14 ---
 
 select 
 payment_id,
 sender_handle,
 merchant_category,
 amount_inr,
 paid_on,
 row_number () over (
 partition by sender_handle
 order by paid_on desc, payment_id desc
 ) as payment_no
 from payments;
 
 select
 payment_id,
 sender_handle,
 merchant_category,
 amount_inr,
 rank() over(
 partition by merchant_category
 order by amount_inr desc
 ) as payment_rank,
 dense_rank () over (
 partition by merchant_category
 order by amount_inr desc
 ) as dense_payment_rank
 from payments;
 
 with latest_payments as (
 select 
 sender_handle,
 paid_on,
 amount_inr,
 row_number() over (
 partition by sender_handle
 order by paid_on desc, payment_id desc 
 ) as payment_no
 from payments)
 select 
 sender_handle,
 paid_on,
 amount_inr
 from latest_payments
 where payment_no = 1;
 
 with category_ranking as (
 select payment_id,
 sender_handle,
 merchant_category,
 amount_inr,
 paid_on,
 dense_rank() over(
 partition by merchant_category
 order by amount_inr desc
 ) as amount_rank
 from payments
 )
 select 
 payment_id,
 sender_handle,
 merchant_category,
 amount_inr,
 paid_on,
 amount_rank
 from category_ranking
 where amount_rank <= 2
 order by merchant_category, amount_rank;
 
 
 
 
 

