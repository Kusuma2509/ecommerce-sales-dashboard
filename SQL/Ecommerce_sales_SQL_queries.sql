CREATE DATABASE ecommerce_project;
USE ecommerce_project;
CREATE TABLE orders (
    row_id INT,
    order_id VARCHAR(50),
    order_date DATE,
    ship_date DATE,
    customer_name VARCHAR(100),
    segment VARCHAR(50),
    country VARCHAR(50),
    city VARCHAR(50),
    state VARCHAR(50),
    region VARCHAR(50),
    category VARCHAR(50),
    sub_category VARCHAR(50),
    product_name VARCHAR(255),
    sales FLOAT,
    quantity INT,
    profit FLOAT
);
SELECT * FROM orders;


SELECT SUM(sales) AS total_sales
FROM orders;                                                 -- calculates total revenue


SELECT SUM(profit) AS total_profit
FROM orders;                                                    -- calculates total profit


SELECT region,
       SUM(sales) AS total_sales
FROM orders
GROUP BY region
ORDER BY total_sales DESC;                                        -- highest revenue regions


SELECT category,
       SUM(profit) AS total_profit
FROM orders
GROUP BY category
ORDER BY total_profit DESC;                                        -- most profitable categories


SELECT `Product Name`,
       sales
FROM orders
ORDER BY sales DESC
LIMIT 10;                                                           -- best selling products


SELECT MONTH(`Order Date`) AS month,
       SUM(sales) AS monthly_sales
FROM orders
GROUP BY month
ORDER BY month;     											 -- monthly sales performance


SELECT state,
       SUM(profit) AS total_profit
FROM orders
GROUP BY state
ORDER BY total_profit DESC
LIMIT 10;                                                         -- top profitable states


SELECT AVG(sales) AS average_sales
FROM orders;                                                       -- average order value


SELECT `Product Name`,
       sales,
       profit
FROM orders
WHERE profit > 500
ORDER BY profit DESC;                                               -- highly profitable products


SELECT region,
       COUNT(*) AS total_orders
FROM orders
GROUP BY region
ORDER BY total_orders DESC;                                         -- regions with highest orders


