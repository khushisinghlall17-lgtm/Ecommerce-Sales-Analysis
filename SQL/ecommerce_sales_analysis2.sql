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

SELECT
    COUNT(DISTINCT order_id) AS total_orders,
    COUNT(DISTINCT customer_id) AS unique_customers
FROM superstore;

SELECT
    region,
    SUM(sales) AS total_sales,
    SUM(profit) AS total_profit
FROM superstore
GROUP BY region
ORDER BY total_sales DESC;

SELECT
    region,
    ROUND(SUM(sales), 2) AS total_sales,
    ROUND(
        100.0 * SUM(sales) / SUM(SUM(sales)) OVER (), 2
    ) AS sales_contribution_pct
FROM superstore
GROUP BY region
ORDER BY total_sales DESC;

SELECT
    category,
    SUM(sales) AS total_sales,
    SUM(profit) AS total_profit,
    ROUND(
        100.0 * SUM(profit) / NULLIF(SUM(sales), 0), 2
    ) AS profit_margin_pct
FROM superstore
GROUP BY category
ORDER BY total_sales DESC;

SELECT
    sub_category,
    SUM(sales) AS total_sales,
    SUM(profit) AS total_profit
FROM superstore
GROUP BY sub_category
ORDER BY total_sales DESC;

SELECT
    product_name,
    SUM(sales) AS total_sales
FROM superstore
GROUP BY product_name
ORDER BY total_sales DESC
LIMIT 5;

SELECT
    segment,
    SUM(sales) AS total_sales,
    SUM(profit) AS total_profit
FROM superstore
GROUP BY segment
ORDER BY total_sales DESC;

SELECT
    ship_mode,
    COUNT(DISTINCT order_id) AS total_orders,
    ROUND(AVG(ship_date - order_date), 2) AS avg_shipping_days
FROM superstore
GROUP BY ship_mode
ORDER BY avg_shipping_days;

SELECT
    DATE_TRUNC('month', order_date)::DATE AS order_month,
    ROUND(SUM(sales), 2) AS total_sales
FROM superstore
GROUP BY order_month
ORDER BY order_month;



