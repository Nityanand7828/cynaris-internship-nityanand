-- day 1 sql fundamentals ( select, from, where)

use cynaris_sales;

-- Q1: Show Order ID, Customer Name, City and Sales
select `order id`, `customer name`,city,sales
from orders;


-- Q2: Show orders from the West region
select `order id`,`customer name`,region
from orders
where region = 'west';



-- Q3: Show orders where Sales is greater than 1000
select `order id`, sales 
from orders
where sales > 1000;



-- Q4: Show Furniture orders that made a loss (Profit < 0)
select `order id`,category, profit
from orders
where category = 'furniture' and profit < 0;



-- Q5: Show orders from Consumer or Corporate segment
select `order id`,`customer name`,segment
from orders
where segment = 'consumer' or segment = 'corporate';



-- Q6: Show orders where Ship Mode is not Standard Class
select `order id`,`ship mode`
from orders
where `ship mode`!= 'standard class';



-- Q7: Show customers whose name starts with A

select `customer name`
from orders
where `customer name` like 'A%';



-- Q8: Show orders from California, Texas or New York
select `order id`, state
from orders
where state in ('california','texas', 'new york');



-- Q9: Show orders where Sales is between 100 and 500
select `order id`,sales
from orders
where sales between 100 and 500;



-- Q10: Show orders where Postal Code is missing
select `order id`,`postal code`
from orders
where `postal code` is null;
