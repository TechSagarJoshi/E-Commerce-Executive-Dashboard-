CREATE SCHEMA ecommerce;
SET search_path TO ecommerce;

CREATE TABLE orders (
    row_id INT,
    order_id VARCHAR(30),
    order_date DATE,
    ship_date DATE,
    ship_mode VARCHAR(50),
    customer_id VARCHAR(30),
    customer_name VARCHAR(150),
    segment VARCHAR(50),
    city VARCHAR(100),
    state VARCHAR(100),
    country VARCHAR(100),
    postal_code VARCHAR(20),
    market VARCHAR(50),
    region VARCHAR(100),
    product_id VARCHAR(50),
    category VARCHAR(100),
    sub_category VARCHAR(100),
    product_name TEXT,
    sales NUMERIC(12,2),
    quantity INT,
    discount NUMERIC(5,2),
    profit NUMERIC(12,2),
    shipping_cost NUMERIC(12,2),
    order_priority VARCHAR(30),
    delivery_days INT,
    order_year INT,
    order_month VARCHAR(20),
    order_quarter INT,
    profit_margin NUMERIC(10,2),
    customer_type VARCHAR(20),
    discount_flag VARCHAR(20),
    loss_order VARCHAR(20),
    average_selling_price NUMERIC(12,2),
    profit_percentage NUMERIC(12,2)
);
SELECT * FROM orders;
SELECT COUNT(*) 
FROM orders;

-- DATASET OVERVIEW
SELECT
    COUNT(*) AS total_orders,
    COUNT(DISTINCT order_id) AS unique_orders,
    COUNT(DISTINCT customer_id) AS unique_customers,
    COUNT(DISTINCT product_id) AS unique_products
FROM ecommerce.orders;

-- OVERALL BUSINESS KPIS
SELECT
    ROUND(SUM(sales),2) AS total_sales,
    ROUND(SUM(profit),2) AS total_profit,
    ROUND(AVG(profit_margin),2) AS avg_profit_margin,
    ROUND(AVG(delivery_days),2) AS avg_delivery_days
FROM ecommerce.orders;

-- SALES BY CATEGORY
SELECT
    category,
    ROUND(SUM(sales),2) AS total_sales
FROM ecommerce.orders
GROUP BY category
ORDER BY total_sales DESC;

-- PROFIT BY CATEGORY
select category, round(sum(profit),2) as total_profit
from ecommerce.orders
group by category
order by total_profit desc;

-- TOP 10 CUSTOMERS
select customer_name, round(sum(sales),2) as total_sales
from ecommerce.orders
group by customer_name
order by total_sales desc
limit 10;

-- Sales by Sub-Category
select * from ecommerce.orders;
select sub_category, round(sum(sales),2) total_sales
from ecommerce.orders 
group by sub_category
order by total_sales desc;

-- Top 10 Products by Sales
select product_name, round(sum(sales),2) as total_sales
from ecommerce.orders
group by product_name
order by total_sales desc
limit 10;

-- Top 10 Products by Profit
select product_name, round(sum(profit),2) as total_profit
from ecommerce.orders
group by product_name
order by total_profit desc
limit 10;

-- Top 10 Customers
select customer_name, round(sum(sales),2) as total_sales
from ecommerce.orders
group by customer_name
order by total_sales DESC 
limit 10;

-- Top 10 Cities by Sales
select city, round(sum(sales),2) as total_sales
from ecommerce.orders
group by city
order by total_sales desc
limit 10;

-- Top Countries by Sales
select country, round(sum(sales),2) as total_sales
from ecommerce.orders
group by country
order by total_sales desc
limit 10;

-- Sales by Market
select market, round(sum(sales),2) as total_sales
from ecommerce.orders
group by market
order by total_sales desc;

-- Profit by Market
select market, round(sum(profit),2) as total_profit
from ecommerce.orders
group by market
order by total_profit desc;

-- Sales by Customer Segment
select segment, round(sum(sales),2) as total_sales
from ecommerce.orders
group by segment
order by total_sales desc;

-- Category Performance
select category, count(*) as total_orders, round(sum(sales),2) as total_sales, round(sum(profit),2) as total_profit
from ecommerce.orders
group by category
order by total_orders, total_sales, total_profit desc;

-- Customer Type Analysis
select customer_type, count(*) as total_orders, 
round(sum(sales),2) as total_sales, 
round(sum(profit),2) as total_profit
from ecommerce.orders
group by customer_type
order by total_orders, total_sales, total_profit desc;

-- Discount Analysis
select discount_flag, 
count(*) as total_orders, 
round(sum(sales),2) as total_sales, 
round(sum(profit),2) as total_profit
from ecommerce.orders
group by discount_flag
order by total_orders, total_sales, total_profit desc;

-- Orders with Profit Greater Than 500
select order_id, customer_id, profit from ecommerce.orders
where profit > 500
order by profit desc;

-- Orders with Loss 
select order_id, loss_order 
from ecommerce.orders
where loss_order = 'Loss';

select order_id, sales, profit 
from ecommerce.orders
where profit < 0
order by profit, sales; 

-- Sales Between 500 and 2000 High-Value Orders
select order_id, sales from ecommerce.orders
where sales between 500 and 2000;

-- Orders from Specific Markets Categories with Sales Above 1 Million
select market, count(*) as total_order, 
round(sum(sales),2) as total_sale 
from ecommerce.orders
where market in ('US', 'EU')
group by market
having round(sum(sales),2) > 100000 
order by total_sale, total_order desc;
select market from ecommerce.orders;

-- Customer Names Starting with 'A' Customers with More Than 20 Orders
select customer_name, count(order_id) as total_orders from ecommerce.orders
where customer_name like 'A%'
group by customer_name
having count(order_id) > 20
order by total_orders;

-- Products Containing "Chair" Monthly Sales
select product_name, order_month, round(sum(sales),2) as total_sale from ecommerce.orders
where product_name like '%Chair%'
group by product_name, order_month
order by round(sum(sales),2);

-- Category Performance Quarterly Sales
select order_quarter, count(*) as total_order, 
round(sum(sales),2) as total_sale, 
round(sum(profit),2) as total_profit 
from ecommerce.orders
group by order_quarter
order by total_order desc, total_sale, total_profit;

-- High-Value Orders Top 5 Longest Product Names
select * from 
(select product_name, order_id, sales, 
length(product_name) as name_length,
case when sales >= 1000 then 'High_value'
else 'Regular'
end as order_category
from ecommerce.orders ) as new
where order_category = 'High_value'
order by name_length 
desc limit 10;

-- Categories with Sales Above 1 Million Customer Name in Uppercase
select category, upper(customer_name) as customer_name, round(sum(sales),2) as total_sales
from ecommerce.orders group by category, customer_name
having round(sum(sales),2) > 10000
order by total_sales desc;

-- Customers with More Than 20 Orders Customer Initials
select customer_name, left(customer_name,1) as initial, count(order_id) as total_order from ecommerce.orders
group by customer_name, initial
having count(order_id) > 20
order by total_order desc;

-- Monthly Sales 
select order_Year, order_month, round(sum(sales),2) as total_sale
from ecommerce.orders
group by order_year, order_month
order by order_month, total_sale desc;

-- Quarterly Sales
select order_quarter, round(sum(sales),2) as total_sale
from ecommerce.orders
group by order_quarter
order by total_sale desc;

-- Top 5 Longest Product Names
select product_name, length(product_name) as name_length
from ecommerce.orders
order by name_length desc
limit 10;

-- Customer Name in Uppercase
select customer_name, upper(customer_name) as capital_name
from ecommerce.orders;

-- Customer Initials
select customer_name, left(customer_name,1) as initial
from ecommerce.orders;

-- Find the Top 5 Customers by Sales
with customer_sales as (
select customer_id, customer_name, round(sum(sales),2) as total_sales
from ecommerce.orders group by customer_id, customer_name
)
select * from customer_sales
order by total_sales desc
limit 5;

-- Row Number
select product_name, round(sum(sales),2) as total_sales,
row_number() over(
order by round(sum(sales),2) desc
) as row_num from ecommerce.orders
group by product_name;

-- Rank
select product_name, round(sum(sales),2) as total_sales,
rank () over(
order by round(sum(sales),2) desc
) as row_num from ecommerce.orders
group by product_name;

-- Dense Rank
select product_name, round(sum(sales),2) as total_sales,
dense_rank() over(
order by round(sum(sales),2) desc
) as row_num from ecommerce.orders
group by product_name;

-- Rank Products Within Each Category
select category, product_name, round(sum(sales),2) as total_sales,
row_number() over(partition by category order by round(sum(sales),2) desc) as row_num
from ecommerce.orders
group by category, product_name;

-- Running Total of Sales
SELECT order_date,
ROUND(SUM(sales),2) AS daily_sales,
ROUND(SUM(SUM(sales)) OVER(ORDER BY order_date), 2) AS running_sales
FROM ecommerce.orders
GROUP BY order_date
ORDER BY order_date;

-- Previous Day Sales (LAG)
select order_date, 
round(sum(sales),2) as daily_sales,
lag(round(sum(sales),2)) 
over(order by order_date) as previous_sale
from ecommerce.orders
group by order_date
order by order_date;

-- Next Day Sales (LEAD)
select order_date,
round(sum(sales),2) as daily_sales,
lead(round(sum(sales),2))
over(order by order_date) as next_day_sale
from ecommerce.orders
group by order_date
order by order_date;

-- Month-over-Month Sales Difference
WITH monthly_sales AS (
    SELECT
        order_year,
        order_month,
        MIN(order_date) AS month_start,
        ROUND(SUM(sales),2) AS total_sales
    FROM ecommerce.orders
    GROUP BY order_year, order_month
)
SELECT
    order_year,
    order_month,
    total_sales,
    LAG(total_sales)
        OVER(ORDER BY month_start) AS previous_month_sales,
    total_sales -
    LAG(total_sales)
        OVER(ORDER BY month_start) AS sales_difference
FROM monthly_sales
ORDER BY month_start;

-- Top 3 Products in Each Category
WITH ranked_products AS (
    SELECT
        category,
        product_name,
        ROUND(SUM(sales),2) AS total_sales,
        ROW_NUMBER() OVER(
            PARTITION BY category
            ORDER BY SUM(sales) DESC
        ) AS rn
    FROM ecommerce.orders
    GROUP BY category, product_name
)
SELECT *
FROM ranked_products
WHERE rn <= 3;


















