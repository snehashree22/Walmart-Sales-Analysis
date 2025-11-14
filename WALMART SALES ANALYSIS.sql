CREATE DATABASE IF NOT EXISTS salesDataWalmart;
CREATE TABLE IF NOT EXISTS sales(
    invoice_id VARCHAR(30) NOT NULL PRIMARY KEY,
    branch VARCHAR(5) NOT NULL,
    city VARCHAR(30) NOT NULL,
    customer_type VARCHAR(30) NOT NULL,
    gender VARCHAR(10) NOT NULL,
    product_line VARCHAR(100) NOT NULL,
    unit_price DECIMAL(10, 2) NOT NULL,
    quantity INT NOT NULL,
    VAT FLOAT(6, 4) NOT NULL,
    total DECIMAL(12, 4) NOT NULL,
    date DATETIME NOT NULL,
    time TIME NOT NULL,
    payment_method VARCHAR(15) NOT NULL,
    cogs DECIMAL(10, 2) NOT NULL,
    gross_margin_pct FLOAT(11, 9),
    gross_income DECIMAL(12, 4) NOT NULL,
    rating FLOAT(2, 1) 
    
);

-- ----------------------------------------------------------------
-- ------------------------- FEATURE ENGINEERING  ----------------
-- time_of_day

SELECT
	time,
    (CASE
	    WHEN time BETWEEN "00:00:00" AND "12:00:00" THEN "Morning"
        WHEN time BETWEEN "12:01:00" AND "16:00:00" THEN "Afternoon"
        ELSE "Evening"
	END 
    ) AS time_of_date
FROM sales;

ALTER TABLE sales ADD COLUMN time_of_day VARCHAR (20);
UPDATE sales
SET time_of_day = (
    CASE
	   WHEN time BETWEEN "00:00:00" AND "12:00:00" THEN "Morning"
	   WHEN time BETWEEN "12:01:00" AND "16:00:00" THEN "Afternoon"
	   ELSE "Evening"
	END 
);
-- --------DAY NAME
SELECT
     date,
     DAYNAME(date) AS day_name
FROM sales;

ALTER TABLE sales ADD COLUMN day_name VARCHAR(10);

UPDATE sales
SET day_name = DAYNAME(date);


-- ---------------------------------------------
 
-- month_name
SELECT 
	date,
    MONTHNAME(date)
FROM sales;

ALTER TABLE sales ADD COLUMN month_name VARCHAR(10);
UPDATE sales
SET month_name = MONTHNAME(date);
-- ------------------------------------
-- --------------Generic------------------
--  How many unique cities does the  data have?
SELECT 
     DISTINCT city 
FROM sales;
-- In which city is each branch?
SELECT 
     DISTINCT branch
FROM sales;

SELECT 
     DISTINCT city,
     branch
FROM sales;
    
-- ------------------- PRODUCT ---------------------------
-- How amny unique product lines does the data have?
SELECT 
     COUNT(DISTINCT product_line)
FROM sales;
 -- WHAT IS THE MOST COMMON PAYMENT METHOD--
 SELECT 
 payment_method,
 count(payment_method ) as cnt
 FROM sales
 GROUP BY payment_method
 ORDER BY cnt DESC;
-- What is the most selling product line?
SELECT 
 product_line,
 count(product_line ) as cnt
 FROM sales
 GROUP BY product_line
 ORDER BY cnt DESC;
 -- WHAT IS THE TOTAL REVENUE BY MONTH?--
 SELECT 
 month_name as month,
 sum(total) as total_revenue
 from sales
 GROUP BY month_name
 ORDER BY total_revenue DESC;
 -- WHAT MONTH HAD THE LARGEST COGS?
 SELECT 
 month_name AS month,
 sum(cogs) as cogs
 from sales
 group by month_name
 order by cogs DESC;
 
 -- WHAT PRODUCT LINE HAD THE LARGEST REVENUE?
 SELECT 
 PRODUCT_LINE,
 SUM(total) AS total_revenue
 from sales
 group by product_line
 order by total_revenue DESC;
 -- what is the city with the largest revenue?
 select
 branch
 city,
 sum(total)
 as total_revenue
from sales 
group by city, branch
ORDER BY TOTAL_REVENUE DESC;

-- WHAT PRODUCT LINE HAD THE LARGEST VAT?

SELECT
     product_line,
     AVG(VAT) AS avg_tax
FROM sales
GROUP BY product_line
ORDER BY avg_tax DESC;

-- WHICH  BRANCH SOLD MORE PRODUCTS THAN AVERAGE PRODUCT SOLD?
SELECT
     branch,
     sum(quantity) as qty
     from sales
     group by branch
     having sum(quantity) > (select avg(quantity) from sales);
     
     -- which is the most common product line by gender?
     select
     gender,
     product_line,
     count(gender) as total_cnt
     from sales
     group by gender, product_line
    ORDER by total_cnt DESC;
    
    -- WHAT IS THE AVG RATING OF EACH PRODUCT LINE?
    SELECT
    AVG( rating) as avg_rating,
    product_line
    from sales
    group by product_line
    order by avg_rating DESC;
     
     -- ---------SALES-------------------
     -- NUMBER OF SALES MADE IN EACH TIME OF THE DAY PER WEEKDAY
     SELECT 
     time_of_day,
     count(*) as total_sales
     from sales
     where day_name = "MONDAY"
     group by time_of_day
     order by total_sales DESC;
     
     -- WHICH OF THE CUSTOMER TYPES BRINGS THE MOST REVENUE?
     SELECT customer_type,
     sum(total) as total_revenue
     from sales
     group by customer_type
     order by total_revenue DESC;
     --  WHICH CITY HAS THE LARGEST TAX PERCENT/VAT ?
     SELECT
     CITY,
     AVG(VAT) AS VAT
     FROM sales
     GROUP BY CITY
     ORDER BY VAT DESC;
     
    -- WHICH CUSTOMER TYPE PAYS THE MOST IN VAT?
    SELECT
     CUSTOMER_TYPE,
     AVG(VAT) AS VAT
     FROM sales
     GROUP BY CUSTOMER_TYPE
     ORDER BY VAT DESC;
     
     -- --------------------CUSTOMER------------------------------------
    -- HOW MANY UNIQUE CUSTOMER TYPES DOES THE DATA HAVE?
    SELECT 
    DISTINCT customer_type
    FROM sales;
    -- HOW MANY  UNIQUE PAYMENT METHODS DOES THE DATA HAVE?
    SELECT
    distinct payment_method
    from sales;
    -- 
-- what is the most common customer type?
SELECT 
    customer_type,
    COUNT(*) AS customer_count
FROM 
    sales
GROUP BY 
    customer_type
ORDER BY 
    customer_count DESC
    limit 1;
    
    -- which customer type buys the most?
    select
    customer_type,
    count(*) as cstm_cnt
    from sales
    group by customer_type;

-- what is the gender of most of the customers?
select
gender,
count(*) as gender_cnt
from sales
group by gender
order by gender_cnt DESC;

-- WHAT IS THE GENDER DISTRIBUTION PER BRANCH?
select
gender,
count(*) as gender_cnt
from sales
WHERE branch = "B"
group by gender
order by gender_cnt DESC;

-- which time of the day do customer give most ratings?
select 
time_of_day,
avg(rating) as avg_rating
from sales
group by time_of_day
order by avg_rating desc;

-- WHICH TIME OF THE DAY DO CUSTOMERS GIVE MOST RATINGS PER BRANCH?
select 
time_of_day,
avg(rating) as avg_rating
from sales
WHERE branch = "C"
group by time_of_day
order by avg_rating desc;

-- WHICH DAY OF THE WEEK HAS THE BEST AVG RATINGS?
SELECT
DAY_NAME,
AVG(RATING) AS AVG_RATING
FROM SALES
GROUP BY DAY_NAME
ORDER BY AVG_RATING DESC;

-- WHICH DAY OF THE WEEK HAS THE BEST AVG RATINGS PER BRANCH?
SELECT
DAY_NAME,
AVG(RATING) AS AVG_RATING
FROM SALES
WHERE BRANCH = "A"
GROUP BY DAY_NAME
ORDER BY AVG_RATING DESC;



    






 


