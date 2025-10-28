-- SQL Retail Sales Analysis - P1
CREATE DATABASE sql_project_p2;

-- CREATE TABLE
DROP TABLE IF EXISTS retail_sales;
CREATE TABLE retail_sales
			(
			transaction_id INT PRIMARY KEY,
			sale_date DATE,
			sale_time TIME,
			costumer_id INT,
			gender VARCHAR(15),
			age INT,
			category VARCHAR(15),
			quantity INT,
			price_per_unit FLOAT,
			cogs FLOAT,
			total_sale FLOAT
			)

---------------- DATA EXPLORATION
SELECT * FROM retail_sales
LIMIT 10

SELECT COUNT(*) AS total_records 
FROM retail_sales

-- How to deal with nan values
SELECT *
FROM retail_sales 
WHERE 
	transaction_id IS NULL 
	OR
	sale_date IS NULL 
	OR
	sale_time IS NULL 
	OR
	costumer_id IS NULL 
	OR
	gender IS NULL 
	OR
	age IS NULL 
	OR
	category IS NULL 
	OR
	quantity IS NULL 
	OR
	price_per_unit IS NULL 
	OR
	cogs IS NULL 
	OR
	total_sale IS NULL


-- Lets delete null rows
DELETE FROM retail_sales
WHERE 
	transaction_id IS NULL 
	OR
	sale_date IS NULL 
	OR
	sale_time IS NULL 
	OR
	costumer_id IS NULL 
	OR
	gender IS NULL 
	OR
	age IS NULL 
	OR
	category IS NULL 
	OR
	quantity IS NULL 
	OR
	price_per_unit IS NULL 
	OR
	cogs IS NULL 
	OR
	total_sale IS NULL

-- How many sales we have
SELECT COUNT(*) AS total_records FROM retail_sales 

-- How many costumers we have?
SELECT COUNT(DISTINCT(costumer_id)) AS total_costumers
FROM retail_sales

-- Categories?
SELECT DISTINCT(category) FROM retail_sales


---------------- DATA ANALYSIS & BUSSINESS KEY PROBLEMS
-- Q.1 Write a QSL query to retrieve all columns for sales made on '2022-11-05'

SELECT * 
FROM retail_sales
WHERE sale_date = '2022-11-05'

-- Q.2 Write a SQL query to retrieve all transactions where the category is 'Clothings' 
-- and quantity sold is more than 2 in the month of Nov-2022?

SELECT * 
FROM retail_sales
WHERE 
	category = 'Clothing'
	AND
	TO_CHAR(sale_date, 'YYYY-MM') = '2022-11'
	AND
	quantity >= 2

-- Q.3 Write a SQL query to calculate the total sales for each category

SELECT category, 
	   SUM(total_sale) as net_sale,
	   COUNT(*) as total_orders
FROM retail_sales
GROUP BY 1 

-- Q.4 Write a SQL query to find the average age of the customers who purchased
-- items from 'Beauty' category.

SELECT category,
	   AVG(age) AS avg_age,
	   COUNT(*) AS total_records 
FROM retail_sales
GROUP BY category
HAVING category = 'Beauty'

-- Q.5 Write a SQL query to find all transactions where the total_sale is greater than 1000

SELECT * 
FROM retail_sales
WHERE total_sale > 1000

-- Q.6 Write a SQL query to find the total number of transactions made
-- by each gender in each category

SELECT category,
	   gender,
	   COUNT(*) as total
FROM retail_sales
GROUP BY category, gender

-- Q.7 Write a SQL query to calculate the average sale for each month. Find the best selling month
-- in each year

SELECT *
FROM
(SELECT 
	   EXTRACT (YEAR FROM sale_date) AS sale_year,
	   EXTRACT (MONTH FROM sale_date) AS sale_month,
	   AVG(total_sale) AS avg_total_sale,
	   RANK() OVER(PARTITION BY EXTRACT (YEAR FROM sale_date) ORDER BY AVG(total_sale) DESC) AS sale_rank
FROM retail_sales
GROUP 
	BY
	sale_year,
	sale_month) as t1
WHERE t1.sale_rank = 1 


-- Q.8 Write a query to find the top 5 costumers based on the highest total sales

SELECT costumer_id,
	   SUM(total_sale),
	   RANK() OVER(ORDER BY SUM(total_sale) DESC) AS costumer_rank
FROM retail_sales
GROUP 
	BY
	costumer_id
LIMIT 5

--Q.9 Write a query to find the number of unique costumers who purchased items from each category

SELECT category, 
	   COUNT(DISTINCT(costumer_id))
FROM retail_sales
GROUP 
	BY
	category

-- Q.10 Write a SQL query to create each shift and number of orders (Example Morning <=12,
-- Afternoon between 12 & 17, Evening > 17)

SELECT t1.time_shift,
	   COUNT(*)
FROM
(SELECT *,
	   CASE 
	   		WHEN EXTRACT (HOUR FROM sale_time) <= 12 THEN 'Morning'
			WHEN EXTRACT (HOUR FROM sale_time) > 12 AND EXTRACT (HOUR FROM sale_time) < 17 THEN 'Afternoon'
	        ELSE 'Evening'
	   END AS time_shift
FROM retail_sales) AS t1
GROUP 
	BY
	time_shift

-- End of Project 


	
	 
	 

