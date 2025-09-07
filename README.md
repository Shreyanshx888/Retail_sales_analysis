# SQL Retail Sales Analysis Project

## 📌 Project Overview
This project focuses on analyzing retail sales data using SQL.  
The dataset contains transactional information such as sales date, time, customer demographics, product categories, and sales amounts.  

The goal is to clean the data, explore it, and answer key business questions through SQL queries.

---

## 🛠️ Database Setup
```sql
CREATE DATABASE sql_project;
USE sql_project;

CREATE TABLE sales (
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
```
Data is inserted using the import wizard in MySQL Workbench.

---

## 🔍 Data Cleaning
- Checked for **missing values** in all columns.
- Verified **row counts** after data load.

```sql
SELECT COUNT(*) FROM sales;
SELECT * FROM sales
WHERE sales_date IS NULL OR sales_time IS NULL OR customer_id IS NULL
   OR gender IS NULL OR age IS NULL OR category IS NULL
   OR quantity IS NULL OR price_per_unit IS NULL
   OR cogs IS NULL OR total_sales IS NULL;
```

---

## 📊 Data Exploration & Analysis
### Key Insights:
1. **Total Sales & Customers**
   - Total sales transactions
   - Unique customers
   - Orders per customer

2. **Category Analysis**
   - Number of unique categories
   - Total sales per category
   - Unique customers per category

3. **Time-Based Analysis**
   - Sales on specific dates
   - Monthly average sales & best-selling month
   - Shift-based sales (Morning, Afternoon, Evening)

4. **Customer Demographics**
   - Average age of customers per category
   - Gender vs Category sales distribution
   - Top 5 customers by sales

---

## 📈 Example Queries
- Sales on a specific date:
```sql
SELECT * FROM sales WHERE sales_date = '2022-11-05';
```

- Total sales per category:
```sql
SELECT category, SUM(total_sales) 
FROM sales
GROUP BY category;
```

- Shift analysis:
```sql
SELECT 
  COUNT(transaction_id) AS total_orders,
  CASE 
    WHEN TIME(sales_time) BETWEEN '06:00:00' AND '11:59:59' THEN 'Morning'
    WHEN TIME(sales_time) BETWEEN '12:00:00' AND '16:59:59' THEN 'Afternoon'
    WHEN TIME(sales_time) BETWEEN '17:00:00' AND '23:59:59' THEN 'Evening' 
    ELSE 'Unknown'
  END AS shift
FROM sales
GROUP BY shift;
```

---

## 🚀 Key Learnings
- Practical application of **SQL queries for business analytics**
- Hands-on experience with **data cleaning, grouping, aggregation, and filtering**
- Ability to derive **insights on sales performance, customer behavior, and product categories**
