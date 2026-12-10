-- Cynaris Internship | Week 1 | Day 4: SQL Subqueries & CTEs


use cynaris_sales;

-- Q1. Find the order id and sales of all orders whose sales are greater than the average sales.

select `order id`,sales
from orders
where sales > (select avg(sales)
              from orders)
              limit 10;
             
             
              
-- Q2. Find the order id, region and sales of all orders whose sales are greater than the average sales of their own region.	

select o.`order id`,o.sales,o.region
from orders as o
where o.sales > (select avg(i.sales)
                 from orders as i
                 where i.region = o.region)
limit 10;



-- Q3. Rewrite Q1 using a CTE: find the order id and sales of all orders whose sales are greater than
-- the average sales of all orders.

with avg_table as(
select avg(sales) as avg_sales
from orders
)
select `order id`, sales
from orders
where sales > (select avg_sales from avg_table)
limit 10;


-- Q4. Find the regions whose total sales are greater than the average of all regions' total sales.

with region_sales as (
select region, sum(sales) as total_sales
from orders
group by region
),
region_average as (
select  avg(total_sales) as avg_total
from region_sales
)
select region,total_sales
from region_sales
where total_sales > (select avg_total from region_average)
limit 10;