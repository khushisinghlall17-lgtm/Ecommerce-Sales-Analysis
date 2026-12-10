Drop table if exists superstore;
CREATE TABLE  if not exists superstore (
    row_id INT,
    order_id VARCHAR(50),
    order_date DATE,
    ship_date DATE,
    ship_mode VARCHAR(50),
    customer_id VARCHAR(50),
    customer_name VARCHAR(100),
    segment VARCHAR(50),
    country VARCHAR(50),
    city VARCHAR(100),
    state VARCHAR(100),
    postal_code VARCHAR(20),
    region VARCHAR(50),
    product_id VARCHAR(50),
    category VARCHAR(50),
    sub_category VARCHAR(50),
    product_name TEXT,
    sales NUMERIC(12,4),
    quantity INT,
    discount NUMERIC(5,2),
    profit NUMERIC(12,4)
)

select count(*) from superstore;

select *
from superstore
limit 10;

select sum(sales)
from superstore;

select avg(sales)
from superstore;

select max(sales)
from superstore;

select count(sales)
from superstore;

SELECT COUNT(DISTINCT order_id)
FROM superstore;

SELECT SUM(sales), category
FROM superstore
GROUP BY category;

SELECT category, SUM(sales) AS total_sales
FROM superstore
GROUP BY category;

SELECT AVG(profit), category
FROM superstore
GROUP BY category;

SELECT SUM(quantity), category
FROM superstore
GROUP BY category;

SELECT category, COUNT(DISTINCT order_id) AS total_orders
FROM superstore
GROUP BY category;

SELECT MAX(sales), region
FROM superstore
GROUP BY region;

SELECT MIN(profit), category
FROM superstore
GROUP BY category;

SELECT region, category, SUM(sales) AS total_sales
FROM superstore
GROUP BY region, category;

SELECT SUM(sales), state
FROM superstore
GROUP BY state;

SELECT segment, SUM(profit)
FROM superstore
GROUP BY segment;

SELECT ship_mode, AVG(sales)
FROM superstore
GROUP BY ship_mode;

SELECT region, COUNT(DISTINCT order_id) AS total_orders
FROM superstore
GROUP BY region;

SELECT segment, SUM(sales), AVG(sales)
FROM superstore
GROUP BY segment;

SELECT region, SUM(quantity)
FROM superstore
GROUP BY region;

SELECT COUNT(DISTINCT customer_name), segment
FROM superstore
GROUP BY segment;

SELECT sub_category, MAX(profit) AS highest_profit
FROM superstore
GROUP BY sub_category;

SELECT ship_mode, MIN(sales)
FROM superstore
GROUP BY ship_mode;

SELECT order_id, sales
FROM superstore
WHERE sales > (
    SELECT AVG(sales)
    FROM superstore
);

SELECT order_id, sales
FROM superstore
WHERE sales BETWEEN 100 AND 500;

SELECT order_id, sales, profit
FROM superstore
WHERE sales > 1000 AND profit > 0;

SELECT order_id, sales, profit
FROM superstore
WHERE profit < 0;

SELECT order_id, discount, sales
FROM superstore
WHERE discount = 0;

SELECT order_id, discount, sales
FROM superstore
WHERE discount >= 0.20;

SELECT order_id, order_date, sales
FROM superstore
WHERE order_date BETWEEN '2017-01-01' AND '2017-12-31';

SELECT order_id, order_date, ship_date
FROM superstore
WHERE ship_date <= order_date + INTERVAL '4 days';

SELECT order_id, order_date, ship_date
FROM superstore
WHERE ship_date BETWEEN order_date AND order_date + INTERVAL '4 days';

SELECT
    order_id,
    profit,
    CASE
        WHEN profit > 0 THEN 'Profit'
        WHEN profit < 0 THEN 'Loss'
        ELSE 'No Profit No Loss'
    END AS profit_status
FROM superstore;

SELECT
    order_id,
    discount,
    CASE
        WHEN discount = 0 THEN 'No Discount'
        WHEN discount > 0 AND discount < 0.20 THEN 'Low Discount'
        WHEN discount >= 0.20 THEN 'High Discount'
    END AS discount_status
FROM superstore;

SELECT
    customer_id,
    customer_name,
    SUM(sales) AS total_sales
FROM superstore
GROUP BY customer_id, customer_name
HAVING SUM(sales) > (
    SELECT AVG(customer_total)
    FROM (
        SELECT SUM(sales) AS customer_total
        FROM superstore
        GROUP BY customer_id
    ) AS customer_sales
);

SELECT customer_id, customer_name
FROM superstore
WHERE customer_id NOT IN (
    SELECT DISTINCT customer_id
    FROM superstore
    WHERE order_date BETWEEN '2017-01-01' AND '2017-12-31'
);

SELECT
    customer_id,
    customer_name,
    SUM(sales) AS total_sales
FROM superstore
GROUP BY customer_id, customer_name
HAVING SUM(sales) > 10000;

SELECT
    customer_id,
    customer_name,
    SUM(sales) AS total_sales
FROM superstore
GROUP BY customer_id, customer_name
ORDER BY total_sales DESC
LIMIT 5;

SELECT
    sub_category,
    SUM(profit) AS total_profit
FROM superstore
GROUP BY sub_category
ORDER BY total_profit DESC
LIMIT 3;

