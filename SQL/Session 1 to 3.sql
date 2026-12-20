/*
Shop Name: Alzar Kirana Store
File Purpose: Practice SELECT, AS and Calculated Columns
Date: 19-12-2026
*/

-- KIRANA STORE DATABASE ASSIGNMENT
-- Shop Name: Sardar Super Market Kirana Store

CREATE DATABASE kirana_store_db;
USE kirana_store_db;

CREATE TABLE products (
    product_id INT PRIMARY KEY,
    product_name VARCHAR(100),
    category VARCHAR(50),
    unit_price_inr DECIMAL(8,2),
    stock_qty INT
);

INSERT INTO products VALUES
(1, 'Toor Dal', 'Pulses', 180.00, 15),
(2, 'Moong Dal', 'Pulses', 120.00, 25),
(3, 'Chana Dal', 'Pulses', 95.00, 10),
(4, 'Basmati Rice', 'Grains', 250.00, 12),
(5, 'Wheat Flour', 'Grains', 45.00, 50),
(6, 'Rice', 'Grains', 60.00, 18),
(7, 'Sunflower Oil', 'Oils', 160.00, 8),
(8, 'Mustard Oil', 'Oils', 190.00, 14),
(9, 'Groundnut Oil', 'Oils', 220.00, 30),
(10, 'Potato Chips', 'Snacks', 20.00, 45),
(11, 'Namkeen', 'Snacks', 80.00, 16),
(12, 'Biscuits', 'Snacks', 35.00, 60);

CREATE TABLE sales (
    sale_id INT AUTO_INCREMENT PRIMARY KEY,
    product_id INT,
    quantity INT,
    sale_date DATE
);

INSERT INTO sales (product_id, quantity, sale_date) VALUES
(1, 2, '2026-10-01'),
(2, 3, '2026-10-01'),
(4, 1, '2026-10-01'),
(3, 5, '2026-10-02'),
(5, 2, '2026-10-02'),
(7, 1, '2026-10-02'),
(8, 4, '2026-10-03'),
(9, 2, '2026-10-03'),
(10, 6, '2026-10-03'),
(11, 3, '2026-10-04'),
(12, 5, '2026-10-04'),
(1, 2, '2026-10-04'),
(4, 1, '2026-10-05'),
(6, 4, '2026-10-05'),
(2, 3, '2026-10-05');


SHOW TABLES;

--- Session 1 ---

DESCRIBE products;
DESCRIBE sales;
SELECT * FROM products;
SELECT * FROM sales;

--- Session 2 ---

select 
     product_name as item,
     category as section,
     unit_price_inr as 'Price (RS)'
from products;

select 
     product_name,
     unit_price_inr * stock_qty as stock_value_inr,
     unit_price_inr * 1.05 as price_after_5pct_hike
from products;

select * from Sales;

--- Session 3 ---

select product_name, category, stock_qty
from products
where stock_qty < 20;

select product_name, category, unit_price_inr
from products
where unit_price_inr >= 150; 

select * from products
where category = 'Pulses'
or category = 'Oils'
and unit_price_inr >= 150;

select * from sales
where not (sale_date = '2026-10-02')
and not (quantity = 1);









