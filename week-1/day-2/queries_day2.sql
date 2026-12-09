-- Day 2: SQL Joins (INNER, LEFT, RIGHT, FULL OUTER)
USE sakila;

USE sakila;

SELECT * FROM film LIMIT 5;
SELECT * FROM inventory LIMIT 5;


-- Q1: INNER JOIN film with inventory

select film.film_id,film.title,inventory.inventory_id
from film 
inner join inventory
on film.film_id = inventory.film_id
limit 10;


-- Q2: LEFT JOIN film with inventory

select film.film_id, film.title, inventory.inventory_id
from film
left join inventory
on film.film_id = inventory.film_id
limit 10;



-- Q3: Films with no copy in inventory

select film.film_id, film.title
from film
left join inventory
on film.film_id = inventory.film_id
where inventory.inventory_id is null;


-- Q4: RIGHT JOIN film with inventory

select film.film_id, film.title, inventory.inventory_id
from film
right join inventory
on film.film_id = inventory.film_id
limit 10;



-- Q5: FULL OUTER JOIN (emulated with UNION in MySQL)

select film.film_id, film.title, inventory.inventory_id
from film
left join inventory
on film.film_id = inventory.film_id

union

select film.film_id, film.title, inventory.inventory_id
from film
right join inventory
on film.film_id = inventory.film_id;


-- Q6: Self join - pairs of films with the same length

select f1.title, f2.title, f1.length
from film as f1
inner join film as f2
on f1.length = f2.length and f1.film_id < f2.film_id
limit 10;


-- Q7a: Duplicate rows caused by JOIN (film 1 appears once per copy)
select film.film_id, film.title
from film
inner join inventory
on film.film_id = inventory.film_id
where film.film_id = 1;


-- Q7b: Fix duplicates with DISTINCT

select distinct film.film_id, film.title
from film
inner join inventory
on film.film_id = inventory.film_id
where film.film_id = 1;
 
 
-- Q7c: One row per film with number of copies

select film.film_id, film.title, count(inventory.inventory_id) as copies
from film
inner join inventory
on film.film_id = inventory.film_id
where film.film_id = 1
group by film.film_id, film.title;


-- Q8: INNER JOIN rewritten with table aliases
select f.film_id, f.title, i.inventory_id
from film as f
inner join inventory as i
on f.film_id = i.film_id
limit 10;




