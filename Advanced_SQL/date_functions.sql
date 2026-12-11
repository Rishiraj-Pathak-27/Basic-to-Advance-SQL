-- date representation
-- YYYY-MM-DD 

-- time representation
-- HH:MM:SS

-- concatenating it forms timestamp or datetime

CREATE DATABASE IF NOT EXISTS datetime;
USE datetime;

CREATE TABLE orders
(
order_id INT PRIMARY KEY,
product_id INT,
customer_id INT,
salesPerson_id INT,
order_date DATE,
ship_date DATE,
order_status VARCHAR(50),
ship_address VARCHAR(255),
bill_address VARCHAR(255),
quantity INT,
sales INT,
creation_time DATETIME
);

INSERT INTO orders VALUES
(1, 101, 201, 301, '2026-01-02', '2026-01-04', 'Delivered', '12 MG Road, Pune', '12 MG Road, Pune', 2, 1500, '2026-01-02 09:15:22.1234567'),
(2, 104, 205, 302, '2026-01-03', '2026-01-05', 'Delivered', '45 Linking Rd, Mumbai', '45 Linking Rd, Mumbai', 1, 850, '2026-01-03 10:30:11.4567890'),
(3, 102, 210, 301, '2026-01-04', '2026-01-06', 'Delivered', '78 Brigade Rd, Bengaluru', '78 Brigade Rd, Bengaluru', 5, 4500, '2026-01-04 11:45:00.0000000'),
(4, 108, 202, 303, '2026-01-05', '2026-01-08', 'Delivered', '23 Park St, Kolkata', '23 Park St, Kolkata', 3, 2100, '2026-01-05 14:20:33.9876543'),
(5, 105, 215, 304, '2026-01-06', '2026-01-09', 'Delivered', '89 Anna Salai, Chennai', '89 Anna Salai, Chennai', 4, 3200, '2026-01-06 16:05:45.1112223'),
(6, 103, 208, 302, '2026-01-07', '2026-01-10', 'Delivered', '14 Banjara Hills, Hyderabad', '14 Banjara Hills, Hyderabad', 2, 1800, '2026-01-07 08:50:12.3334445'),
(7, 110, 212, 305, '2026-01-08', '2026-01-11', 'Delivered', '56 Connaught Place, Delhi', '56 Connaught Place, Delhi', 1, 1200, '2026-01-08 12:10:55.5556667'),
(8, 101, 219, 301, '2026-01-09', '2026-01-12', 'Delivered', '34 Civil Lines, Nagpur', '34 Civil Lines, Nagpur', 6, 4500, '2026-01-09 15:40:19.7778889'),
(9, 107, 204, 303, '2026-01-10', '2026-01-13', 'Delivered', '67 Sector 17, Chandigarh', '67 Sector 17, Chandigarh', 2, 1400, '2026-01-10 17:25:40.9990001'),
(10, 106, 220, 304, '2026-01-11', '2026-01-14', 'Delivered', '90 SG Highway, Ahmedabad', '90 SG Highway, Ahmedabad', 3, 2700, '2026-01-11 09:05:18.2468101'),
(11, 109, 203, 305, '2026-01-12', '2026-01-15', 'Delivered', '11 MI Road, Jaipur', '11 MI Road, Jaipur', 4, 3600, '2026-01-12 10:15:29.1357913'),
(12, 102, 211, 302, '2026-01-13', '2026-01-16', 'Delivered', '22 Hazratganj, Lucknow', '22 Hazratganj, Lucknow', 1, 900, '2026-01-13 13:35:47.8642097'),
(13, 104, 214, 301, '2026-01-14', '2026-01-17', 'Delivered', '33 Residency Rd, Indore', '33 Residency Rd, Indore', 5, 4250, '2026-01-14 16:50:02.1928374'),
(14, 108, 207, 303, '2026-01-15', '2026-01-18', 'Delivered', '44 Frazer Rd, Patna', '44 Frazer Rd, Patna', 2, 1400, '2026-01-15 11:20:14.5647382'),
(15, 105, 216, 304, '2026-01-16', '2026-01-19', 'Delivered', '55 Marine Drive, Kochi', '55 Marine Drive, Kochi', 3, 2400, '2026-01-16 14:45:36.9182736'),
(16, 103, 209, 305, '2026-01-17', '2026-01-20', 'Delivered', '66 VIP Rd, Surat', '66 VIP Rd, Surat', 7, 6300, '2026-01-17 09:55:48.3746591'),
(17, 110, 218, 302, '2026-01-18', '2026-01-21', 'Delivered', '77 Rajpur Rd, Dehradun', '77 Rajpur Rd, Dehradun', 2, 2400, '2026-01-18 12:30:59.8273645'),
(18, 101, 206, 301, '2026-01-19', '2026-01-22', 'Delivered', '88 Mall Rd, Shimla', '88 Mall Rd, Shimla', 1, 750, '2026-01-19 15:10:21.6473829'),
(19, 107, 213, 303, '2026-01-20', '2026-01-23', 'Delivered', '99 Wardha Rd, Nagpur', '99 Wardha Rd, Nagpur', 4, 2800, '2026-01-20 17:40:32.1029384'),
(20, 106, 217, 304, '2026-01-21', '2026-01-24', 'Delivered', '10 FC Road, Pune', '10 FC Road, Pune', 2, 1800, '2026-01-21 08:25:43.5647381'),
(21, 109, 201, 305, '2026-01-22', '2026-01-25', 'Delivered', '12 MG Road, Pune', '15 Koregaon Park, Pune', 3, 2700, '2026-01-22 10:50:54.9283746'),
(22, 102, 205, 302, '2026-01-23', '2026-01-26', 'Delivered', '45 Linking Rd, Mumbai', '45 Linking Rd, Mumbai', 6, 5400, '2026-01-23 13:15:05.3847562'),
(23, 104, 210, 301, '2026-01-24', '2026-01-27', 'Delivered', '78 Brigade Rd, Bengaluru', '78 Brigade Rd, Bengaluru', 2, 1700, '2026-01-24 16:35:16.7485920'),
(24, 108, 202, 303, '2026-01-25', '2026-01-28', 'Delivered', '23 Park St, Kolkata', '23 Park St, Kolkata', 1, 700, '2026-01-25 11:05:27.1928375'),
(25, 105, 215, 304, '2026-01-26', '2026-01-29', 'Delivered', '89 Anna Salai, Chennai', '89 Anna Salai, Chennai', 5, 4000, '2026-01-26 14:20:38.5647389'),
(26, 103, 208, 305, '2026-01-27', '2026-01-30', 'Delivered', '14 Banjara Hills, Hyderabad', '14 Banjara Hills, Hyderabad', 3, 2700, '2026-01-27 09:45:49.9182734'),
(27, 110, 212, 302, '2026-01-28', '2026-01-31', 'Delivered', '56 Connaught Place, Delhi', '56 Connaught Place, Delhi', 4, 4800, '2026-01-28 12:55:00.3746598'),
(28, 101, 219, 301, '2026-01-29', '2026-02-01', 'Delivered', '34 Civil Lines, Nagpur', '34 Civil Lines, Nagpur', 2, 1500, '2026-01-29 15:10:11.8273641'),
(29, 107, 204, 303, '2026-01-30', '2026-02-02', 'Delivered', '67 Sector 17, Chandigarh', '67 Sector 17, Chandigarh', 1, 700, '2026-01-30 17:30:22.6473825'),
(30, 106, 220, 304, '2026-01-31', '2026-02-03', 'Delivered', '90 SG Highway, Ahmedabad', '90 SG Highway, Ahmedabad', 8, 7200, '2026-01-31 08:40:33.1029389'),
(31, 109, 203, 305, '2026-02-01', '2026-02-04', 'Delivered', '11 MI Road, Jaipur', '11 MI Road, Jaipur', 2, 1800, '2026-02-01 10:05:44.5647386'),
(32, 102, 211, 302, '2026-02-02', '2026-02-05', 'Delivered', '22 Hazratganj, Lucknow', '22 Hazratganj, Lucknow', 3, 2700, '2026-02-02 13:25:55.9283742'),
(33, 104, 214, 301, '2026-02-03', '2026-02-06', 'Delivered', '33 Residency Rd, Indore', '33 Residency Rd, Indore', 4, 3400, '2026-02-03 16:45:06.3847567'),
(34, 108, 207, 303, '2026-02-04', '2026-02-07', 'Cancelled', '44 Frazer Rd, Patna', '44 Frazer Rd, Patna', 1, 700, '2026-02-04 11:15:17.7485923'),
(35, 105, 216, 304, '2026-02-05', '2026-02-08', 'Delivered', '55 Marine Drive, Kochi', '55 Marine Drive, Kochi', 2, 1600, '2026-02-05 14:35:28.1928378'),
(36, 103, 209, 305, '2026-02-06', '2026-02-09', 'Delivered', '66 VIP Rd, Surat', '66 VIP Rd, Surat', 5, 4500, '2026-02-06 09:50:39.5647384'),
(37, 110, 218, 302, '2026-02-07', '2026-02-10', 'Shipped', '77 Rajpur Rd, Dehradun', '77 Rajpur Rd, Dehradun', 3, 3600, '2026-02-07 12:10:50.9182739'),
(38, 101, 206, 301, '2026-02-08', '2026-02-11', 'Shipped', '88 Mall Rd, Shimla', '88 Mall Rd, Shimla', 4, 3000, '2026-02-08 15:25:01.3746593'),
(39, 107, 213, 303, '2026-02-09', '2026-02-12', 'Shipped', '99 Wardha Rd, Nagpur', '99 Wardha Rd, Nagpur', 2, 1400, '2026-02-09 17:45:12.8273647'),
(40, 106, 217, 304, '2026-02-10', '2026-02-13', 'Shipped', '10 FC Road, Pune', '10 FC Road, Pune', 1, 900, '2026-02-10 08:15:23.6473821'),
(41, 109, 201, 305, '2026-02-11', '2026-02-14', 'Shipped', '12 MG Road, Pune', '12 MG Road, Pune', 6, 5400, '2026-02-11 10:35:34.1029386'),
(42, 102, 205, 302, '2026-02-12', '2026-02-15', 'Shipped', '45 Linking Rd, Mumbai', '45 Linking Rd, Mumbai', 2, 1800, '2026-02-12 13:55:45.5647383'),
(43, 104, 210, 301, '2026-02-13', NULL, 'Processing', '78 Brigade Rd, Bengaluru', '78 Brigade Rd, Bengaluru', 3, 2550, '2026-02-13 16:05:56.9283749'),
(44, 108, 202, 303, '2026-02-14', NULL, 'Processing', '23 Park St, Kolkata', '23 Park St, Kolkata', 4, 2800, '2026-02-14 11:25:07.3847564'),
(45, 105, 215, 304, '2026-02-15', NULL, 'Processing', '89 Anna Salai, Chennai', '89 Anna Salai, Chennai', 1, 800, '2026-02-15 14:40:18.7485928'),
(46, 103, 208, 305, '2026-02-16', NULL, 'Pending', '14 Banjara Hills, Hyderabad', '14 Banjara Hills, Hyderabad', 2, 1800, '2026-02-16 09:10:29.1928372'),
(47, 110, 212, 302, '2026-02-17', NULL, 'Pending', '56 Connaught Place, Delhi', '56 Connaught Place, Delhi', 5, 6000, '2026-02-17 12:30:40.5647387'),
(48, 101, 219, 301, '2026-02-18', NULL, 'Pending', '34 Civil Lines, Nagpur', '34 Civil Lines, Nagpur', 3, 2250, '2026-02-18 15:50:51.9182731'),
(49, 107, 204, 303, '2026-02-19', NULL, 'Pending', '67 Sector 17, Chandigarh', '67 Sector 17, Chandigarh', 2, 1400, '2026-02-19 17:05:02.3746595'),
(50, 106, 220, 304, '2026-02-20', NULL, 'Pending', '90 SG Highway, Ahmedabad', '90 SG Highway, Ahmedabad', 4, 3600, '2026-02-20 08:30:13.8273649');

SELECT * FROM orders;

## Types of dates in sql

-- 1) in table dates 

SELECT o.order_id,
       o.creation_time
FROM orders o;

-- 2) hardcoded string dates

SELECT o.order_id,
	   o.creation_time,
       '2026-12-27' HardCoded
FROM orders o;

# Types of date functions

## current date functions

-- # 1) NOW() - retrieves current timestamp at the time of executing the query

SELECT o.order_id,
	   o.creation_time,
       '2026-12-27' AS HardCoded,
       NOW() AS Today
FROM orders o;

-- # 2) CURDATE() - retrieves the current date at the moment of executing the query

SELECT CURDATE()
FROM orders;

-- # 3) CURTIME() - retrieves the current time at the moment of executing the query.

SELECT CURTIME() 
FROM orders;

-- --------------------------------------------------------------------------

### Part Extraction Date Functions

-- used to extract the date affirmations

-- # 1) DAY(date) - retrieves the current day from the given date.

SELECT o.creation_time,
	   DAY(o.creation_time) AS creation_day
FROM orders o;

-- # 2) MONTH(date) - retrieves the current month from the given date.

SELECT o.creation_time,
	   MONTH(o.creation_time) AS creation_month
FROM orders o;

-- # 3) YEAR(date) - retrieves the current year from the given date.

SELECT o.creation_time,
	   YEAR(o.creation_time) AS creation_year
FROM orders o;

