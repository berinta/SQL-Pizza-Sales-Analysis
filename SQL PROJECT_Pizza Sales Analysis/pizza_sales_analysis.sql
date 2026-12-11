CREATE DATABASE pizza_sales;

USE pizza_sales;


-- ============================================
-- PROJECT: PIZZA SALES ANALYSIS
-- DATABASE: MySQL
-- ============================================

-- Select your database before executing.
-- Example: USE pizza_sales;


-- 1. Total number of orders placed
SELECT
    COUNT(order_id) AS total_orders
FROM orders;


-- 2. Total revenue generated from pizza sales
SELECT
    ROUND(SUM(od.quantity * p.price), 2) AS total_revenue
FROM order_details od
JOIN pizzas p
    ON p.pizza_id = od.pizza_id;


-- 3. Identify the highest-priced pizza
SELECT
    pt.name AS pizza_name,
    p.price
FROM pizza_types pt
JOIN pizzas p
    ON pt.pizza_type_id = p.pizza_type_id
ORDER BY p.price DESC
LIMIT 1;


-- 4. Most common pizza size ordered
SELECT
    p.size,
    SUM(od.quantity) AS total_quantity
FROM pizzas p
JOIN order_details od
    ON p.pizza_id = od.pizza_id
GROUP BY p.size
ORDER BY total_quantity DESC;


-- 5. Top 5 most ordered pizza types
SELECT
    pt.name AS pizza_name,
    SUM(od.quantity) AS total_quantity
FROM pizza_types pt
JOIN pizzas p
    ON pt.pizza_type_id = p.pizza_type_id
JOIN order_details od
    ON od.pizza_id = p.pizza_id
GROUP BY pt.name
ORDER BY total_quantity DESC
LIMIT 5;


-- 6. Total quantity of each pizza category ordered
SELECT
    pt.category,
    SUM(od.quantity) AS total_quantity
FROM pizza_types pt
JOIN pizzas p
    ON pt.pizza_type_id = p.pizza_type_id
JOIN order_details od
    ON od.pizza_id = p.pizza_id
GROUP BY pt.category
ORDER BY total_quantity DESC;


-- 7. Distribution of orders by hour
SELECT
    HOUR(time) AS order_hour,
    COUNT(order_id) AS total_orders
FROM orders
GROUP BY HOUR(time)
ORDER BY order_hour;



-- 8. Category-wise distribution of pizza types
SELECT
    category,
    COUNT(name) AS total_pizza_types
FROM pizza_types
GROUP BY category;


-- 9. Average number of pizzas ordered per day
SELECT
    ROUND(AVG(daily_quantity), 0) AS average_pizzas_per_day
FROM (
    SELECT
        o.order_date,
        SUM(od.quantity) AS daily_quantity
    FROM orders o
    JOIN order_details od
        ON o.order_id = od.order_id
    GROUP BY o.order_date
) AS daily_sales;


-- 10. Top 3 pizza types based on revenue
SELECT
    pt.name AS pizza_name,
    SUM(od.quantity * p.price) AS total_revenue
FROM pizza_types pt
JOIN pizzas p
    ON pt.pizza_type_id = p.pizza_type_id
JOIN order_details od
    ON od.pizza_id = p.pizza_id
GROUP BY pt.name
ORDER BY total_revenue DESC
LIMIT 3;


-- 11. Percentage contribution of each pizza type to total revenue
SELECT
    pt.name AS pizza_name,
    ROUND(
        SUM(od.quantity * p.price) * 100.0 /
        (
            SELECT SUM(od2.quantity * p2.price)
            FROM order_details od2
            JOIN pizzas p2
                ON p2.pizza_id = od2.pizza_id
        ), 2
    ) AS revenue_percentage
FROM pizza_types pt
JOIN pizzas p
    ON pt.pizza_type_id = p.pizza_type_id
JOIN order_details od
    ON od.pizza_id = p.pizza_id
GROUP BY pt.name
ORDER BY revenue_percentage DESC;


-- 12. Cumulative revenue generated over time
SELECT
    order_date,
    daily_revenue,
    SUM(daily_revenue) OVER (
        ORDER BY order_date
    ) AS cumulative_revenue
FROM (
    SELECT
        o.order_date,
        SUM(od.quantity * p.price) AS daily_revenue
    FROM orders o
    JOIN order_details od
        ON o.order_id = od.order_id
    JOIN pizzas p
        ON p.pizza_id = od.pizza_id
    GROUP BY o.order_date
) AS daily_sales;


-- 13. Top 3 most ordered pizza types based on revenue
-- for each pizza category

SELECT
    category,
    name AS pizza_name,
    revenue
FROM (
    SELECT
        category,
        name,
        revenue,
        RANK() OVER (
            PARTITION BY category
            ORDER BY revenue DESC
        ) AS ranking
    FROM (
        SELECT
            pt.category,
            pt.name,
            SUM(od.quantity * p.price) AS revenue
        FROM pizza_types pt
        JOIN pizzas p
            ON pt.pizza_type_id = p.pizza_type_id
        JOIN order_details od
            ON od.pizza_id = p.pizza_id
        GROUP BY pt.category, pt.name
    ) AS pizza_revenue
) AS ranked_pizzas
WHERE ranking <= 3
ORDER BY category, ranking;
