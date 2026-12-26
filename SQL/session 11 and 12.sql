CREATE DATABASE two_wheeler_db;
USE two_wheeler_db;

CREATE TABLE listings (
    listing_id INT PRIMARY KEY,
    brand VARCHAR(50),
    model VARCHAR(50),
    year INT,
    kms_driven INT,
    price_inr INT,
    city VARCHAR(50)
);

INSERT INTO listings VALUES
(1, 'Velora', 'V100', 2020, 18000, 65000, 'Ahmedabad'),
(2, 'Velora', 'V125', 2021, 12000, 75000, 'Surat'),
(3, 'Velora', 'V150', 2019, 25000, 55000, 'Vadodara'),
(4, 'Velora', 'V200', 2022, 10000, 95000, 'Rajkot'),
(5, 'Velora', 'V250', 2020, 30000, 60000, 'Ahmedabad'),

(6, 'Motrix', 'M100', 2018, 35000, 40000, 'Surat'),
(7, 'Motrix', 'M125', 2020, 20000, 70000, 'Vadodara'),
(8, 'Motrix', 'M150', 2022, 15000, 110000, 'Rajkot'),
(9, 'Motrix', 'M200', 2023, 8000, 130000, 'Ahmedabad'),
(10, 'Motrix', 'M250', 2021, 18000, 85000, 'Surat'),

(11, 'Roadix', 'R100', 2016, 45000, 20000, 'Vadodara'),
(12, 'Roadix', 'R125', 2016, 38000, 35000, 'Rajkot'),
(13, 'Roadix', 'R150', 2019, 28000, 50000, 'Ahmedabad'),
(14, 'Roadix', 'R200', 2021, 16000, 80000, 'Surat'),
(15, 'Roadix', 'R250', 2024, 5000, 150000, 'Vadodara'),

(16, 'Zentro', 'Z100', 2018, 32000, 45000, 'Rajkot'),
(17, 'Zentro', 'Z125', 2020, 22000, 68000, 'Ahmedabad'),
(18, 'Zentro', 'Z150', 2022, 14000, 100000, 'Surat'),
(19, 'Zentro', 'Z200', 2023, 9000, 125000, 'Vadodara'),
(20, 'Zentro', 'Z250', 2024, 4000, 140000, 'Rajkot');

SELECT * FROM listings;

--- session 11 ---

select 
listing_id,
brand,
model,
price_inr,
price_inr - (select avg(price_inr) from listings) as gap_from_avg_inr
from listings
where price_inr > (select avg(price_inr) from listings);

select 
listing_id,
brand,
model
year,
kms_driven,
price_inr,
city
from listings
where (brand, year) = (
select brand, year
from listings
order by price_inr
limit 1
);

select
    brand_avg.brand,
    brand_avg.avg_price_inr
from (
select brand,
round(avg(price_inr),2) as avg_price_inr
from listings
group by brand ) as brand_avg
where brand_avg.avg_price_inr > (
select avg(price_inr)
from listings);

--- session 12 ---

USE two_wheeler_db;

CREATE TABLE yearly_resales (
    sale_year INT,
    brand VARCHAR(50),
    units_sold INT
);

INSERT INTO yearly_resales VALUES
(2019, 'Velora', 120),
(2019, 'Motrix', 180),
(2019, 'Roadix', 90),

(2020, 'Velora', 150),
(2020, 'Motrix', 200),
(2020, 'Roadix', 110),

(2021, 'Velora', 180),
(2021, 'Motrix', 220),
(2021, 'Roadix', 140),

(2022, 'Velora', 210),
(2022, 'Motrix', 250),
(2022, 'Roadix', 160),

(2023, 'Velora', 240),
(2023, 'Motrix', 280),
(2023, 'Roadix', 190),

(2024, 'Velora', 270),
(2024, 'Motrix', 320),
(2024, 'Roadix', 220),

(2025, 'Velora', 300),
(2025, 'Motrix', 350),
(2025, 'Roadix', 250);

with yearly_totals as (select
sale_year,
sum(units_sold) as total_units
from yearly_resales
group by sale_year
)
select * 
from yearly_totals
order by sale_year;

with yearly_totals as (
select 
sale_year,
sum(units_sold) as total_units
from yearly_resales
group by sale_year
)
select 
cur.sale_year,
cur.total_units as current_year_units,
prev.total_units as previous_year_units,
round(
(cur.total_units - prev.total_units) * 100.0 / prev.total_units,
1
) as yoy_growth_pct
from yearly_totals as cur
join yearly_totals as prev
on cur.sale_year = prev.sale_year +1
order by cur.sale_year;

with brand_totals as (
select brand,
sum(units_sold) as total_units
from yearly_resales
group by brand
),
top_brand as (
select 
brand,
total_units
from brand_totals
order by total_units desc
limit 1)
select 
top_brand.brand,
top_brand.total_units,
round(
top_brand.total_units * 100.0 /
(select	sum(units_sold) from yearly_resales),
2)
as sale_share_pct
from top_brand;

with recursive depreciation as (
select 
0 as age_years,
cast(80000 as decimal (10,2)) as value_inr
union all 
select
age_years + 1,
cast(value_inr * 0.88 as decimal (10,2))
from depreciation 
where age_years < 6)
select age_years,
value_inr
from depreciation
order by age_years;
