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

-- -------------------------------------------------------------------------------------------------------------

-- More Schemas for Practice

CREATE DATABASE IF NOT EXISTS salesdb;
USE salesdb;

-- customer schema

CREATE TABLE `customers` (
  `customerid` INT NOT NULL PRIMARY KEY,
  `firstname` VARCHAR(50),
  `lastname` VARCHAR(50),
  `country` VARCHAR(50),
  `score` INT
) ENGINE=InnoDB;

INSERT INTO `customers` (`customerid`,`firstname`,`lastname`,`country`,`score`) VALUES
  (1, 'Jossef', 'Goldberg', 'Germany', 350),
  (2, 'Kevin', 'Brown', 'USA', 900),
  (3, 'Mary', NULL, 'USA', 750),
  (4, 'Mark', 'Schwarz', 'Germany', 500),
  (5, 'Anna', 'Adams', 'USA', NULL);
  
  -- employees schema
  
CREATE TABLE `employees` (
  `employeeid` INT NOT NULL PRIMARY KEY,
  `firstname` VARCHAR(50),
  `lastname` VARCHAR(50),
  `department` VARCHAR(50),
  `birthdate` DATE,
  `gender` CHAR(1),
  `salary` INT,
  `managerid` INT,
  INDEX (`managerid`),
  CONSTRAINT `fk_employees_manager`
    FOREIGN KEY (`managerid`)
    REFERENCES `employees` (`employeeid`)
    ON DELETE SET NULL
) ENGINE=InnoDB;

INSERT INTO `employees` (`employeeid`,`firstname`,`lastname`,`department`,`birthdate`,`gender`,`salary`,`managerid`) VALUES
  (1, 'Frank', 'Lee', 'Marketing', '1988-12-05', 'M', 55000, NULL),
  (2, 'Kevin', 'Brown', 'Marketing', '1972-11-25', 'M', 65000, 1),
  (3, 'Mary', NULL, 'Sales', '1986-01-05', 'F', 75000, 1),
  (4, 'Michael', 'Ray', 'Sales', '1977-02-10', 'M', 90000, 2),
  (5, 'Carol', 'Baker', 'Sales', '1982-02-11', 'F', 55000, 3);

-- products schema

CREATE TABLE `products` (
  `productid` INT NOT NULL PRIMARY KEY,
  `product` VARCHAR(50),
  `category` VARCHAR(50),
  `price` INT
) ENGINE=InnoDB;

INSERT INTO `products` (`productid`,`product`,`category`,`price`) VALUES
  (101, 'Bottle', 'Accessories', 10),
  (102, 'Tire', 'Accessories', 15),
  (103, 'Socks', 'Clothing', 20),
  (104, 'Caps', 'Clothing', 25),
  (105, 'Gloves', 'Clothing', 30);
  
-- orders schema

CREATE TABLE `orders` (
  `orderid` INT NOT NULL PRIMARY KEY,
  `productid` INT,
  `customerid` INT,
  `salespersonid` INT,
  `orderdate` DATE,
  `shipdate` DATE,
  `orderstatus` VARCHAR(50),
  `shipaddress` VARCHAR(255),
  `billaddress` VARCHAR(255),
  `quantity` INT,
  `sales` INT,
  `creationtime` TIMESTAMP,
  INDEX (`productid`),
  INDEX (`customerid`),
  INDEX (`salespersonid`),
  CONSTRAINT `fk_orders_product`
    FOREIGN KEY (`productid`)
    REFERENCES `products` (`productid`)
    ON DELETE SET NULL,
  CONSTRAINT `fk_orders_customer`
    FOREIGN KEY (`customerid`)
    REFERENCES `customers` (`customerid`)
    ON DELETE SET NULL,
  CONSTRAINT `fk_orders_employee`
    FOREIGN KEY (`salespersonid`)
    REFERENCES `employees` (`employeeid`)
    ON DELETE SET NULL
) ENGINE=InnoDB;

INSERT INTO `orders` (
  `orderid`,`productid`,`customerid`,`salespersonid`,
  `orderdate`,`shipdate`,`orderstatus`,`shipaddress`,
  `billaddress`,`quantity`,`sales`,`creationtime`
) VALUES
  (1, 101, 2, 3, '2025-01-01', '2025-01-05', 'Delivered', '9833 Mt. Dias Blv.', '1226 Shoe St.', 1, 10, '2025-01-01 12:34:56'),
  (2, 102, 3, 3, '2025-01-05', '2025-01-10', 'Shipped', '250 Race Court', NULL, 1, 15, '2025-01-05 23:22:04'),
  (3, 101, 1, 5, '2025-01-10', '2025-01-25', 'Delivered', '8157 W. Book', '8157 W. Book', 2, 20, '2025-01-10 18:24:08'),
  (4, 105, 1, 3, '2025-01-20', '2025-01-25', 'Shipped', '5724 Victory Lane', '', 2, 60, '2025-01-20 05:50:33'),
  (5, 104, 2, 5, '2025-02-01', '2025-02-05', 'Delivered', NULL, NULL, 1, 25, '2025-02-01 14:02:41'),
  (6, 104, 3, 5, '2025-02-05', '2025-02-10', 'Delivered', '1792 Belmont Rd.', NULL, 2, 50, '2025-02-06 15:34:57'),
  (7, 102, 1, 1, '2025-02-15', '2025-02-27', 'Delivered', '136 Balboa Court', '', 2, 30, '2025-02-16 06:22:01'),
  (8, 101, 4, 3, '2025-02-18', '2025-02-27', 'Shipped', '2947 Vine Lane', '4311 Clay Rd', 3, 90, '2025-02-18 10:45:22'),
  (9, 101, 2, 3, '2025-03-10', '2025-03-15', 'Shipped', '3768 Door Way', '', 2, 20, '2025-03-10 12:59:04'),
  (10, 102, 3, 5, '2025-03-15', '2025-03-20', 'Shipped', NULL, NULL, 0, 60, '2025-03-16 23:25:15');

-- orders_archive schema

CREATE TABLE `orders_archive` (
  `orderid` INT,
  `productid` INT,
  `customerid` INT,
  `salespersonid` INT,
  `orderdate` DATE,
  `shipdate` DATE,
  `orderstatus` VARCHAR(50),
  `shipaddress` VARCHAR(255),
  `billaddress` VARCHAR(255),
  `quantity` INT,
  `sales` INT,
  `creationtime` TIMESTAMP,
  INDEX (`productid`),
  INDEX (`customerid`),
  INDEX (`salespersonid`)
) ENGINE=InnoDB;

INSERT INTO `orders_archive` (
  `orderid`,`productid`,`customerid`,`salespersonid`,
  `orderdate`,`shipdate`,`orderstatus`,`shipaddress`,
  `billaddress`,`quantity`,`sales`,`creationtime`
) VALUES
  (1, 101, 2, 3, '2024-04-01', '2024-04-05', 'Shipped', '123 Main St', '456 Billing St', 1, 10, '2024-04-01 12:34:56'),
  (2, 102, 3, 3, '2024-04-05', '2024-04-10', 'Shipped', '456 Elm St', '789 Billing St', 1, 15, '2024-04-05 23:22:04'),
  (3, 101, 1, 4, '2024-04-10', '2024-04-25', 'Shipped', '789 Maple St', '789 Maple St', 2, 20, '2024-04-10 18:24:08'),
  (4, 105, 1, 3, '2024-04-20', '2024-04-25', 'Shipped', '987 Victory Lane', '', 2, 60, '2024-04-20 05:50:33'),
  (4, 105, 1, 3, '2024-04-20', '2024-04-25', 'Delivered', '987 Victory Lane', '', 2, 60, '2024-04-20 14:50:33'),
  (5, 104, 2, 5, '2024-05-01', '2024-05-05', 'Shipped', '345 Oak St', '678 Pine St', 1, 25, '2024-05-01 14:02:41'),
  (6, 104, 3, 5, '2024-05-05', '2024-05-10', 'Delivered', '543 Belmont Rd.', NULL, 2, 50, '2024-05-06 15:34:57'),
  (6, 104, 3, 5, '2024-05-05', '2024-05-10', 'Delivered', '543 Belmont Rd.', '3768 Door Way', 2, 50, '2024-05-07 13:22:05'),
  (6, 101, 3, 5, '2024-05-05', '2024-05-10', 'Delivered', '543 Belmont Rd.', '3768 Door Way', 2, 50, '2024-05-12 20:36:55'),
  (7, 102, 3, 5, '2024-06-15', '2024-06-20', 'Shipped', '111 Main St', '222 Billing St', 0, 60, '2024-06-16 23:25:15');


-- customers , employees, products, orders, orders_archive

SELECT *
FROM customers;

SELECT *
FROM employees;

SELECT *
FROM products;

SELECT *
FROM orders;

SELECT *
FROM orders_archive;

-- 1. Find total Sales per Customer

SELECT o.customerid,
	   SUM(o.sales) AS total_sales
FROM orders o
GROUP BY o.customerid;



