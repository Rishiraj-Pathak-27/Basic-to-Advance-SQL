CREATE DATABASE IF NOT EXISTS cte;
USE cte;

-- CTE or Common Table Expressions are the way to create a virtual table having few attributes which helps to perform some operations.
-- We can use a CTE into our main query to provide support for performing some operations.
-- CTE uses WITH clause.
-- CTE creates a temporary table that is only executable while the query is executing.
-- Also known as Sub-Query Factoring.

# SYNTAX OF CTE:

-- WITH cte_name 
-- AS
-- (SELECT query)
-- SELECT *
-- FROM cte_name;

-- Example:

-- emp table

CREATE TABLE emp
( emp_ID INT
, emp_NAME VARCHAR(50)
, SALARY INT);

INSERT INTO emp VALUES(101, 'MOHAN', 40000);
INSERT INTO emp VALUES(102, 'JAMES', 50000);
INSERT INTO emp VALUES(103, 'ROBIN', 60000);
INSERT INTO emp VALUES(104, 'CAROL', 70000);
INSERT INTO emp VALUES(105, 'ALICE', 80000);
INSERT INTO emp VALUES(106, 'JIMMY', 90000);

-- sales table

CREATE TABLE sales
(
	store_id  		INT,
	store_name  	VARCHAR(50),
	product			VARCHAR(50),
	quantity		INT,
	cost			INT
);

INSERT INTO sales VALUES
(1, 'Apple Originals 1','iPhone 12 Pro', 1, 1000),
(1, 'Apple Originals 1','MacBook pro 13', 3, 2000),
(1, 'Apple Originals 1','AirPods Pro', 2, 280),
(2, 'Apple Originals 2','iPhone 12 Pro', 2, 1000),
(3, 'Apple Originals 3','iPhone 12 Pro', 1, 1000),
(3, 'Apple Originals 3','MacBook pro 13', 1, 2000),
(3, 'Apple Originals 3','MacBook Air', 4, 1100),
(3, 'Apple Originals 3','iPhone 12', 2, 1000),
(3, 'Apple Originals 3','AirPods Pro', 3, 280),
(4, 'Apple Originals 4','iPhone 12 Pro', 2, 1000),
(4, 'Apple Originals 4','MacBook pro 13', 1, 2500);


SELECT *
FROM emp;

SELECT *
FROM sales;

-- 1. Fetch Employees who earns more than average salary of all employees

# Normal Query

SELECT *
FROM emp e
WHERE e.salary > (
	  SELECT AVG(e2.salary)
      FROM emp e2
);

# CTE Query

WITH avg_sal (avg_sal)  #  <-- this is the column_name
AS
(
SELECT CAST(AVG(e.salary) AS SIGNED)
FROM emp e
)
SELECT *
FROM emp e, avg_sal av
WHERE e.salary > av.avg_sal;

# OR

WITH avg_sal
AS
(
SELECT AVG(e.salary) 
FROM emp e
)
SELECT e.*
FROM emp e
WHERE e.salary > (
			SELECT AVG(e2.salary)
            FROM emp e2
);

-- 2. Find the stores who's sales were better than the average sales across all stores.

SELECT *
FROM sales;

# Normal Approach

-- 1) Total sales of each store. <-- total_sales.

SELECT s.store_id,
       SUM(s.cost) AS total_sales_per_store
FROM sales s
GROUP BY s.store_id;

-- 2) Find the avg sales with respect to all the stores. <-- avg_sales

SELECT CAST(AVG(sales_per_store.total_sales) AS SIGNED) AS avg_sales_for_all_stores
FROM (
SELECT s.store_id,
       SUM(s.cost) AS total_sales
FROM sales s
GROUP BY s.store_id
) sales_per_store;

-- 3) Find the stores where total_sales > avg_sales_for_all_stores of all stores.

SELECT *
FROM (
	SELECT s.store_id,
       SUM(s.cost) AS total_sales_per_store
	FROM sales s
	GROUP BY s.store_id
) total_sales 

JOIN 

(SELECT CAST(AVG(sales_per_store.total_sales) AS SIGNED) AS avg_sales_for_all_stores
FROM (
SELECT s.store_id,
       SUM(s.cost) AS total_sales
FROM sales s
GROUP BY s.store_id
) sales_per_store) avg_sales

ON total_sales.total_sales_per_store > avg_sales.avg_sales_for_all_stores;

-- above approach was not too good and does not provide good performance, as the subquery executes repeatedly it will take a lot of time to get executed

# Using CTE

WITH total_sales
AS
(SELECT *
FROM (
	SELECT s.store_id,
       SUM(s.cost) AS total_sales_per_store
	FROM sales s
	GROUP BY s.store_id
) ts),

avg_sales
AS
(SELECT CAST(AVG(total_sales_per_store) AS SIGNED) AS avg_sales_for_all_stores
FROM total_sales)

SELECT *
FROM total_sales ts
JOIN avg_sales avs
ON ts.total_sales_per_store > avs.avg_sales_for_all_stores;




















