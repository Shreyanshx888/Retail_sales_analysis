-- sql retail sales project--

-- database and table creation 
CREATE DATABASE sql_project;
SHOW DATABASES;
USE sql_project;
SELECT * FROM sales;
CREATE TABLE sales(
transaction_id INT PRIMARY KEY,
sales_date DATE,
sales_time TIME,
customer_id INT,
gender VARCHAR(15),
age INT NULL,
category VARCHAR(15),
quantity INT,
 price_per_unit INT,
 cogs FLOAT,
 total_sales FLOAT
 );
-- insertion of data 
-- right click on Talbes under sql_project section click on data import with wizard 

 SHOW TABLES;
 DESC sales;
 SELECT * FROM sales;

-- data cleaning 
 SELECT COUNT(*) FROM sales;
 SELECT * FROM sales WHERE sales_date IS NULL OR sales_time IS NULL OR customer_id IS NULL OR gender IS NULL OR age IS NULL OR category IS NULL OR quantity IS NULL OR price_per_unit IS NULL OR cogs IS NULL OR total_sales IS NULL;
 -- data exploration 
 -- how many sales we have?
 SELECT COUNT(*) AS total_sale FROM sales;
 
 -- how many customer we have? 155 unique

 DESC sales;
 -- how many orders placed by each customer 
 SELECT COUNT(*) AS 'total sales' FROM sales GROUP BY customer_id; 
 SELECT COUNT(*) FROM sales GROUP BY customer_id;
 SELECT COUNT(DISTINCT(customer_id)) AS 'total sales' FROM sales ;
 -- I WANT TO KNOW ABOUT UNIQUE CATEGORY? 3
 SELECT DISTINCT category FROM sales; #UNIQUE CATEGORY NAMES
 SELECT COUNT(DISTINCT (category)) FROM sales; # COUNT
 -- data analysis starts
  -- Q.1 write a sql query to retrieve all the columns  for sales made on '2022-11-05'
SELECT * FROM sales WHERE sales_date ='2022-11-05';
-- how many orders are placed on 2022-11-05
select count(*) from sales where sales_date = '2022-11-05';
-- write a sql query to retrieve all the columns for sales where category is 'clothing' and the quantity sold is more than 3 in the month of nov-2022
SELECT sales_date,category FROM sales WHERE sales_date='2022-11-01' AND category='Clothing';
SELECT sales_date,category,quantity FROM sales WHERE sales_date BETWEEN '2022-11-01' AND '2022-11-30' AND category='Clothing' ORDER BY sales_date;
SELECT sales_date,category FROM sales WHERE sales_date ='2022-11-30' AND category='Clothing' ;
select quantity from sales where quantity>3;SELECT sales_date,category,quantity FROM sales WHERE sales_date BETWEEN '2022-11-01' AND '2022-11-30' AND category='Clothing' AND quantity>=4 ORDER BY sales_date;
    
-- write a query to calculate total sales for each category
SELECT SUM(total_sales) ,category FROM sales GROUP BY category;

-- write a query to find the average age of customers who purchased items from the 'beauty' category
SELECT ROUND(AVG(age)) FROM sales WHERE category= 'Beauty';

-- WRITE A QUERY TO FIND ALL THE TRANSACTION WHERE THE TOTAL SALES IS MORE THAN 1000
SELECT * FROM  sales  WHERE total_sales>1000;

-- write a sql query to find the total no of transaction made by each gender by each category

SELECT COUNT(transaction_id),gender,category FROM sales GROUP BY gender,category ORDER BY 1;

-- write a sql query to calculate the average sales for each month. find out best selling month in each year
SELECT YEAR(sales_date) AS 'year' FROM sales;
select MONTH(sales_date) FROM sales;
SELECT MONTH(sales_date) ,AVG(total_sales) AS 'AVG_SALES' FROM sales GROUP BY MONTH(sales_date);
SELECT MONTHNAME(sales_date) ,AVG(total_sales) AS 'AVG_SALES' FROM sales GROUP BY MONTHNAME(sales_date);
SELECT MONTH(sales_date) ,AVG(total_sales) AS 'AVG_SALES',YEAR(sales_date) FROM sales GROUP BY MONTH(sales_date), YEAR(sales_date) ORDER BY 2 DESC LIMIT 2 ;
SELECT DISTINCT YEAR(sales_date) FROM sales;

-- WRITE A SQL QUERY TO FIND THE TOP 5 CUSTOMERS BASED ON THE HIGHEST TOTAL SALES?
 SELECT DISTINCT * FROM sales ORDER BY total_sales DESC LIMIT 5;
 
 -- write a sql query to find the number of unique customer who purchased item for each category?
 SELECT COUNT(customer_id),category FROM sales GROUP BY category; # not unique costomer
 SELECT COUNT(DISTINCT(customer_id)),category FROM sales GROUP BY category;
 -- write a sql query to create each shift and number of orders?
 select sales_time,count(transaction_id) from sales where sales_time<='12:00' group by sales_time;
 
 SELECT sales_time,COUNT(transaction_id),
  CASE 
    WHEN TIME(sales_time) BETWEEN '06:00:00' AND '11:59:59' THEN 'Morning'
    WHEN TIME(sales_time) BETWEEN '12:00:00' AND '16:59:59' THEN 'Afternoon'
    WHEN TIME(sales_time) BETWEEN '17:00:00' AND '23:59:59' THEN 'Evening' 
    ELSE 'Unknown'
END AS shift 
FROM sales GROUP BY shift,sales_time;