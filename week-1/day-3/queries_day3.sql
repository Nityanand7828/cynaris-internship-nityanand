-- Day 3: SQL Aggregations (GROUP BY & HAVING) 
 
 USE cynaris_sales;

-- Q1.Count the total number of rows in the orders table.

select count(*)
from orders;

-- Q2. Calculate the total sales across all orders.
select sum(sales)
from orders;

-- Q3. Calculate the average profit per order row.
select avg(profit)
from orders;

-- Q4. Find the highest and the lowest sales value in the orders table.
select max(sales),min(sales)
from orders;

-- Q5. Find the total sales for each region.
select region,sum(sales)
from orders
group by region;

-- Q6. Find the number of order rows and the average profit for each category.
-- Hint: GROUP BY category, with COUNT(*) and AVG(profit) in the SELECT

select category,count(*),avg(profit)
from orders
group by category;

-- Q7. Find the total sales for each combination of region and category.
select region,category,sum(sales) as total_sales
from orders
group by region,category;

-- Q8. Find the regions whose total sales are greater than 500000.

select region ,sum(sales) as total_sales
from orders
group by region
having total_sales > 500000;

-- Q9. Find the total sales for each month (month number 1 to 12).


select `order date`, str_to_date(`order date`,'%m/%d/%Y') as monthly,sum(sales)as total_sales
from orders
group by monthly
order by monthly;


-- Q10. Show order id, region, sales, and next to each row the total sales of that row's region.

select `order id`, region, sales,
sum(sales) over(partition by region ) as region_total
from orders
limit 10;
