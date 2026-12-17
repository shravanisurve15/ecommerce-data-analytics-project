CREATE DATABASE ecommerce;
show DATABASES;
use ecommerce;
show TABLES;
Select * from orders;

-- Total Orders -- 
Select count(*) as Total_orders from orders;

-- Total Sales --
Select sum(Net_amount) as Total_Sales from orders;

-- Top Orders -- 
Select
Product, sum(net_amount) as sales
from orders
group by Product
order by sales desc;

-- Top Cities -- 
Select 
City, sum(net_amount) as sales
from orders
group by city
order by sales desc;

-- Monthly sales --
Select 
Order_Month , sum(net_amount) as sales
from orders
group by Order_Month
order by sales desc;

-- Highes Profit Products --

Select 
Product,
sum(profit) as profit
from orders
group by Product
order by profit desc;

-- Payment mode distribution --
Select 
payment_mode,
count(*) as Total_orders
from orders
group by payment_mode;

-- Cancelled order --
Select * from orders 
where order_status ='cancelled';

