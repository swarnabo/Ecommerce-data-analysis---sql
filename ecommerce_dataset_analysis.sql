create database e_commerce_salesdata;

use e_commerce_salesdata;

create table customers(c_id int primary key,c_name varchar(20),email varchar(30),city varchar(30),signup_date date);

select * from customers;

select * from ecommerce_orders;

select * from ecommerce_order_items;

select * from ecommerce_products;

show tables;

-- orders placed in 2024 --
select * from ecommerce_orders where year(order_date) = 2024;

-- Monthly sales --
select month(order_date) as month,count(order_id) as orders
from ecommerce_orders group by month;

-- Monthly revenue trend --
select month(order_date) as month,sum(oi.total_amount) as revenue
from ecommerce_orders o join ecommerce_order_items oi 
on o.order_id = oi.order_id
group by month
order by month;

-- Total Revenue --
select sum(total_amount) from ecommerce_order_items;

-- Top Selling Products / most popular products--
select p.product_name,sum(oi.quantity) as units_sold from ecommerce_order_items oi
join ecommerce_products p on oi.product_id = p.product_id
group by p.product_name 
order by units_sold desc;

-- Revenue by city --
select c.city,sum(oi.total_amount) as revenue from customers c
join ecommerce_orders o on c.c_id = o.customer_id
join ecommerce_order_items oi on o.order_id = oi.order_id
group by c.city
order by revenue desc;

-- Top customers by spending --
select c.c_name,sum(oi.total_amount) as amount_spent from customers c
join ecommerce_orders o on c.c_id = o.customer_id
join ecommerce_order_items oi on o.order_id = oi.order_id
group by c.c_name 
order by amount_spent desc;

-- Revenue per Category --
select p.category,sum(oi.total_amount) as revenue from ecommerce_products p
join ecommerce_order_items oi on p.product_id = oi.product_id
group by p.category
order by revenue desc;

-- Average value of order items fro each product --
select p.product_name,avg(total_amount) as Avg_value
from ecommerce_products p join
ecommerce_order_items oi on p.product_id = oi.product_id
group by p.product_name
order by avg_value desc;

-- Average order value --
select avg(order_total)as average_order_value
from (select order_id,sum(total_amount)as order_total
from ecommerce_order_items
group by order_id) as order_totals;