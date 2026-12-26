CREATE DATABASE tiffin_service_db;
USE tiffin_service_db;

CREATE TABLE customers (
    customer_id INT PRIMARY KEY,
    customer_name VARCHAR(100),
    area VARCHAR(100),
    plan_type VARCHAR(50)
);

CREATE TABLE orders (
    order_id INT PRIMARY KEY,
    customer_id INT,
    order_date DATE,
    meal_type VARCHAR(50),
    amount_inr INT,
    FOREIGN KEY (customer_id) REFERENCES customers(customer_id)
);

INSERT INTO customers VALUES
(1, 'Amit', 'Maninagar', 'Monthly'),
(2, 'Rahul', 'Satellite', 'Weekly'),
(3, 'Priya', 'Bopal', 'Monthly'),
(4, 'Neha', 'Vastrapur', 'Weekly'),
(5, 'Karan', 'Navrangpura', 'Monthly'),
(6, 'Pooja', 'Gota', 'Daily'),
(7, 'Rohit', 'Thaltej', 'Monthly'),
(8, 'Sneha', 'Chandkheda', 'Weekly');

INSERT INTO orders VALUES
(101, 1, '2026-12-01', 'Lunch', 100),
(102, 2, '2026-12-01', 'Dinner', 150),
(103, 3, '2026-12-02', 'Lunch', 120),
(104, 4, '2026-12-02', 'Dinner', 180),
(105, 5, '2026-12-03', 'Lunch', 80),
(106, 6, '2026-12-03', 'Dinner', 140),
(107, 1, '2026-12-04', 'Dinner', 110),
(108, 2, '2026-12-04', 'Lunch', 90),
(109, 3, '2026-12-05', 'Dinner', 160),
(110, 4, '2026-12-05', 'Lunch', 130),
(111, 5, '2026-12-06', 'Dinner', 100),
(112, 6, '2026-12-06', 'Lunch', 170),
(113, 1, '2026-12-07', 'Lunch', 120),
(114, 2, '2026-12-07', 'Dinner', 80),
(115, 3, '2026-12-08', 'Lunch', 150),
(116, 4, '2026-12-08', 'Dinner', 140),
(117, 5, '2026-12-09', 'Lunch', 60),
(118, 6, '2026-12-09', 'Dinner', 180),
(119, 1, '2026-12-10', 'Dinner', 130),
(120, 2, '2026-12-10', 'Lunch', 110);

USE tiffin_service_db;

CREATE TABLE delivery_partners (
    partner_id INT PRIMARY KEY,
    partner_name VARCHAR(100),
    manager_id INT
);

INSERT INTO delivery_partners VALUES
(1, 'Amit', NULL),
(2, 'Rahul', NULL),
(3, 'Karan', 1),
(4, 'Neha', 1),
(5, 'Priya', 2),
(6, 'Rohit', 2),
(7, 'Pooja', 3),
(8, 'Sneha', 3);

CREATE TABLE meal_types (
    meal_id INT PRIMARY KEY,
    meal_name VARCHAR(50)
);

CREATE TABLE delivery_slots (
    slot_id INT PRIMARY KEY,
    slot_name VARCHAR(50)
);

INSERT INTO meal_types VALUES
(1, 'Veg'),
(2, 'Jain'),
(3, 'Diet');

INSERT INTO delivery_slots VALUES
(1, 'Lunch'),
(2, 'Dinner');

CREATE TABLE customer_feedback (
    feedback_id INT PRIMARY KEY,
    customer_id INT,
    rating INT
);

INSERT INTO customer_feedback VALUES
(1, 1, 5),
(2, 2, 4),
(3, 3, 5),
(4, 4, 3),
(5, 5, 4),
(6, 6, 5),
(7, 99, 2),
(8, 100, 1);


select * from customers;
select * from orders;
select * from delivery_partners;



-- session 8 ---

select 
    c.customer_name,
    c.area,
    o.order_date,
    o.meal_type,
    o.amount_inr
from customers c
inner join orders o
on c.customer_id = o.customer_id;

select 
    c.customer_name,
    c.area
from customers c
left join orders o
on c.customer_id = o.customer_id
where o.order_id is Null;

select 
    c.customer_name,
    c.area
from orders o
right join customers c
on o.customer_id = c.customer_id
where o.order_id is Null;

---  session 9 ---

select 
     p.partner_name,
     m.partner_name as manegar_name
from delivery_partners p
left join delivery_partners m
ON p.manager_id = m.partner_id;

select 
    m.meal_name,
    d.slot_name
from meal_types m
cross join delivery_slots d;

select 
    c.customer_id,
    c.customer_name,
    f.feedback_id,
    f.rating
from customers c
left join customer_feedback f
on c.customer_id = f.customer_id 
where f.feedback_id is null;

select 
    c.customer_id,
    c.customer_name,
    f.feedback_id,
    f.rating
from customers c
right join customer_feedback f
on c.customer_id = f.customer_id 
where c.customer_id is null;












