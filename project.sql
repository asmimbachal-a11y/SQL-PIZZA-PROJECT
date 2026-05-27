create database pizza;
use pizza;
select*from ps;

#Q1 Find Total Revenue
select round(sum(total_price)) as `total revenue`
from ps;

#Q2 FIND AVG ORDER VALUE
select round(sum(total_price))/count(distinct `order_id`) as `average order value`
from ps;

#Q3 FIND TOTAL PIZZA SOLD
select (sum(quantity)) as `total pizzas sold`
from ps;

#Q4 FIND TOTAL ORDERS
select round(count(distinct order_id)) as `total orders` from ps;

#Q5 FIND AVG PIZZA PER ORDER
select sum(quantity)/count(distinct order_id) as `average pizzas per order` from ps;

# FIND  % OF SALES BY PIZZA CATEGORY
select pizza_category, round(sum(total_price),2) as total_revenue,
round(sum(total_price)*100/(select sum(total_price) from ps),2) as pct
from ps group by pizza_category;
(select sum(total_price) from ps);

#Q7 total pizzas sold by category
select pizza_category, round(sum(quantity)) as `total pizzas sold` from ps group by pizza_category
order by `total pizzas sold` asc;

#top 5 pizzas by total revenue
select pizza_name, sum(total_price) as `total revenue` from ps group by pizza_name
order by `total revenue` desc limit 5;

#bottom 5 by revenue
select pizza_name, sum(total_price) as `total revenue` from ps group by pizza_name
order by `total revenue` asc limit 5;

#top 5 by quantity
select pizza_name, sum(quantity) as `total quantity` from ps group by pizza_name
order by `total quantity` asc limit 5;

#BOTTOM 5 by quantity
select pizza_name, sum(quantity) as `total quantity` from ps group by pizza_name
order by `total quantity` desc limit 5;

#top 5 pizzas by order id
select pizza_name, count(distinct(order_id)) as `total orders` from ps group by pizza_name
order by `total orders` asc limit 5;

#top 5 by total orders
select pizza_name, count(distinct(order_id)) as `total orders` from ps group by pizza_name
order by `total orders` desc limit 5;

#% of sales by pizza size
select pizza_size, round(sum(total_price),2) as total_revenue,
round(sum(total_price)*100/(select sum(total_price) from ps),2) as pct
from ps group by pizza_size;




