-- checking if dataset uploaded correctly
select *
from customers;

select *
from products;

-- changing orderdate to date cloumn
select OrderDate, str_to_date(OrderDate, "%Y-%m-%d")
from orders_2023;

update orders_2023
set OrderDate = str_to_date(OrderDate, "%Y-%m-%d");

alter table orders_2023
modify column OrderDate DATE;

select OrderDate, str_to_date(OrderDate, "%Y-%m-%d")
from orders_2024;


update orders_2024
set OrderDate = str_to_date(OrderDate, "%Y-%m-%d");

alter table orders_2024
modify column OrderDate DATE;


select OrderDate, str_to_date(OrderDate, '%c/%e/%Y')
from orders_2025;

update orders_2025
set OrderDate = str_to_date(OrderDate, '%c/%e/%Y');

alter table orders_2025
modify column OrderDate DATE;


alter table customers
modify column CustomerJoinDate DATE;


-- creating cte

with all_orders as
(

select OrderID,
CustomerID,
ProductID,
OrderDate,
Quantity,
Revenue,
COGS
from orders_2023

union all

select OrderID,
CustomerID,
ProductID,
OrderDate,
Quantity,
Revenue,
COGS
from orders_2024

union all

select OrderID,
CustomerID,
ProductID,
OrderDate,
Quantity,
Revenue,
COGS
from orders_2025)
select 
a.OrderID,
a.CustomerID,
c.Region,
a.ProductID,
p.ProductCategory,
c.CustomerJoinDate,
p.ProductCategory,
a.OrderDate,
DATE_ADD(a.OrderDate, INTERVAL -WEEKDAY(a.OrderDate) DAY) as week_date,
p.ProductName,
a.Quantity,
p.Price,
p.Base_Cost,
a.Revenue,
round(a.Revenue - a.COGS,2) as Profit,
a.COGS
from all_orders a
join customers c
on a.CustomerID = c.CustomerID
join products p
on a.ProductID = p.ProductID;