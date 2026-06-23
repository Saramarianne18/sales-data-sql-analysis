CREATE TABLE sales_data (
    ordernumber INTEGER,
    quantityordered INTEGER,
    priceeach NUMERIC(10,2),
    orderlinenumber INTEGER,
    sales NUMERIC(10,2),
    orderdate TIMESTAMP,
    status VARCHAR(50),
    qtr_id INTEGER,
    month_id INTEGER,
    year_id INTEGER,
    productline VARCHAR(100),
    msrp INTEGER,
    productcode VARCHAR(50),
    customername VARCHAR(255),
    phone VARCHAR(100),
    addressline1 VARCHAR(255),
    addressline2 VARCHAR(255),
    city VARCHAR(100),
    state VARCHAR(100),
    postalcode VARCHAR(50),
    country VARCHAR(100),
    territory VARCHAR(100),
    contactlastname VARCHAR(100),
    contactfirstname VARCHAR(100),
    dealsize VARCHAR(50)
);

-- verifying data
SELECT *
FROM sales_data
LIMIT 10;

-- understanding the data
SELECT COUNT(*)
FROM sales_data;


-- basic sql query
SELECT COUNT(*) AS total_records
FROM sales_data;

--Sales from USA
SELECT *
FROM sales_data
WHERE country='USA';

--orders by highest sales
SELECT ordernumber,
       customername,
       sales
FROM sales_data
ORDER BY sales DESC;

--total revenue
SELECT ROUND(SUM(sales),2)
FROM sales_data;

-- avg sales
SELECT ROUND(AVG(sales),2)
FROM sales_data;

-- Total customers
SELECT COUNT(DISTINCT customername)
FROM sales_data;

-- Business quiz
--top 10 customers
SELECT customername,
       ROUND(SUM(sales),2) AS revenue
FROM sales_data
GROUP BY customername
ORDER BY revenue DESC
LIMIT 10;

--revenue by country
SELECT country,
       ROUND(SUM(sales),2) AS revenue
FROM sales_data
GROUP BY country
ORDER BY revenue DESC;


-- top product lines
SELECT productline,
       ROUND(SUM(sales),2) AS revenue
FROM sales_data
GROUP BY productline
ORDER BY revenue DESC;


-- sales by year
SELECT year_id,
       ROUND(SUM(sales),2) AS revenue
FROM sales_data
GROUP BY year_id
ORDER BY year_id;

--sales by month
SELECT month_id,
       ROUND(SUM(sales),2) AS revenue
FROM sales_data
GROUP BY month_id
ORDER BY revenue DESC;


-- advanced business analysis
-- which cities generate the most revenue
--top cities by revenue

SELECT city,
       ROUND(SUM(sales),2) AS revenue
FROM sales_data
GROUP BY city
ORDER BY revenue DESC
LIMIT 10;

-- Top 10 Customers by Order Volume
-- who places the most orders
-- top 10 customers
SELECT customername,
       COUNT(ordernumber) AS total_orders
FROM sales_data
GROUP BY customername
ORDER BY total_orders DESC
LIMIT 10;


-- Revenue by Deal Size
-- Which deal size contributes most to revenue?
SELECT dealsize,
       ROUND(SUM(sales),2) AS revenue
FROM sales_data
GROUP BY dealsize
ORDER BY revenue DESC;


-- revenue by territory
SELECT territory,
       ROUND(SUM(sales),2) AS revenue
FROM sales_data
GROUP BY territory
ORDER BY revenue DESC;


-- Customer behabior analysis
-- avg customer spend
SELECT customername,
       ROUND(AVG(sales),2) AS avg_spend
FROM sales_data
GROUP BY customername
ORDER BY avg_spend DESC
LIMIT 10;

-- repeat customers
SELECT customername,
       COUNT(*) AS purchases
FROM sales_data
GROUP BY customername
HAVING COUNT(*) > 20
ORDER BY purchases DESC;


-- Product performance analysis
-- top 10 products by revenue
SELECT productcode,
       ROUND(SUM(sales),2) AS revenue
FROM sales_data
GROUP BY productcode
ORDER BY revenue DESC
LIMIT 10

-- top products by quantity sold
SELECT productcode,
       SUM(quantityordered) AS quantity_sold
FROM sales_data
GROUP BY productcode
ORDER BY quantity_sold DESC
LIMIT 10;

-- product line performance
SELECT productline,
       COUNT(*) AS transactions,
       ROUND(SUM(sales),2) AS revenue
FROM sales_data
GROUP BY productline
ORDER BY revenue DESC;


--customer revenue ranking 
SELECT customername,
       ROUND(SUM(sales),2) AS revenue,
       RANK() OVER (
           ORDER BY SUM(sales) DESC
       ) AS customer_rank
FROM sales_data
GROUP BY customername;


--revenue ranking by country
SELECT country,
       ROUND(SUM(sales),2) AS revenue,
       RANK() OVER (
           ORDER BY SUM(sales) DESC
       ) AS revenue_rank
FROM sales_data
GROUP BY country;