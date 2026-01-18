SELECT *FROM orders;

--Total revenue

SELECT SUM(total_amount) AS total_revenue
FROM orders;

-- Monthly revenue trend

SELECT
    MONTH(order_date) AS month,
    SUM(total_amount) AS total_revenue
FROM
    orders
GROUP BY MONTH(order_date)
ORDER BY month;

--Disable foreign key checks (for cleanup)

SET  FOREIGN_KEY_CHECKS = 0;

--Drop tables

DROP TABLE order_items;
DROP TABLE menu_items;

-- Enable foreign key checks back

set FOREIGN_KEY_CHECKS = 1;

--Rechecking order_itmes table after dropping and recreating

select* from order_items;

--Rechecking menu_itmes table after dropping and recreating

select* from menu_items;

--Top-selling menu item using Limit

SELECT
    mi.item_name, SUM(oi.quantity) AS total_quantity_sold
FROM
    order_items oi
        JOIN
    menu_items mi ON oi.item_id = mi.item_id
GROUP BY mi.item_id , mi.item_name
ORDER BY total_quantity_sold DESC
LIMIT 1;

select * from customers;
select* from orders;

-- Customer total spend and order count

select c.customer_name , sum(o.total_amount) as total_spend_amount , count(o.order_id) from orders o
join customers c on o.customer_id = c.customer_id
group by c.customer_name, c.customer_id
order by total_spend_amount DESC;

--Orders sorted by order_id

SELECT order_id, customer_id, order_date, total_amount
FROM orders
ORDER BY order_id;

--Detect duplicate orders

SELECT customer_id, order_date, total_amount, COUNT(*) AS cnt
FROM orders
GROUP BY customer_id, order_date, total_amount
HAVING cnt > 1;

--Delete duplicate orders using self join

SET SQL_SAFE_UPDATES = 0;

DELETE o1
FROM orders o1
JOIN orders o2
ON o1.customer_id = o2.customer_id
AND o1.order_date = o2.order_date
AND o1.total_amount = o2.total_amount
AND o1.order_id > o2.order_id;

SET SQL_SAFE_UPDATES = 1;

-- check all tables one by one

SELECT * from restaurants;
SELECT * from menu_items;
Select* from order_items;
select* from orders;
select * from customers;

-- Restaurant-wise revenue

SELECT
    restaurant_name, SUM(oi.quantity * mi.price) AS revenue
FROM
    restaurants r
        JOIN
    menu_items mi ON r.restaurant_id = mi.restaurant_id
        JOIN
    order_items oi ON mi.item_id = oi.item_id
        JOIN
    orders o ON oi.order_id = o.order_id
GROUP BY r.restaurant_id , r.restaurant_name
ORDER BY revenue DESC;

-- Calculating Average order value

SELECT sum(total_amount) / count(order_id) as avg_order_value from orders;

--Repeat customers

SELECT customer_name , count(o.order_id) as order_count from customers c
join orders o  on c.customer_id = o.customer_id
group by c.customer_name
having count( order_id)>1
order by order_count DESC;

select * from customers;

--City-wise order count and revenue

select city , COUNT(o.order_id) as order_count ,SUM(o.total_amount) as total_revenue from customers c
JOIN orders o on c.customer_id = o.customer_id
group by c.city
order by total_revenue DESC;

-- Customers with no orders based on city

SELECT customer_name , city from customers c
left join orders o on c.customer_id = o.customer_id
where o.order_id IS NULL;

-- menu item checks

select * from menu_items;

--Order items check

select * from order_items;

--Items never ordered

SELECT item_name from menu_items mi
left join order_items oi on mi.item_id = oi.item_id
where  oi.item_id is null;

--Customers who spent more than average

select customer_name,  SUM(o.total_amount) as total_Sspent_value from customers c
join orders o on c.customer_id = o.customer_id
group by c.customer_id,  c.customer_name
having sum(o.total_amount)>  ( Select avg(total_amount) from orders);