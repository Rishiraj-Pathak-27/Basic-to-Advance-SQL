-- ------------------------------------------------------------------------------------------------

## Questions Based on the given data

-- Easy Level

-- 1) Who is the senior most employee based on job title?

SELECT *
FROM employee e
ORDER BY e.levels DESC
LIMIT 1;

-- 2) Which countries have the most Invoices?

SELECT i.billing_country,
	   COUNT(*) AS total_invoices
FROM invoice i
GROUP BY i.billing_country
ORDER BY total_invoices DESC
LIMIT 1;

-- 3) What are top 3 values of total invoice?

SELECT i.total
FROM invoice i
ORDER BY i.total DESC
LIMIT 3;



-- 4) Which city has the best customers? We would like to throw a promotional Music Festival in the city we made the most money. 
-- Write a query that returns one city that has the highest sum of invoice totals. 
-- Return both the city name & sum of all invoice totals

SELECT i.billing_city,
	   SUM(i.total) AS invoice_total
FROM invoice i
GROUP BY i.billing_city
ORDER BY invoice_total
LIMIT 1;

-- Q5: Who is the best customer? The customer who has spent the most money will be declared the best customer. 
-- Write a query that returns the person who has spent the most money.

SELECT *
FROM customer;

SELECT cust_rank.customer_id,
	   cust_rank.rnk
FROM
(SELECT i.customer_id,
	   RANK() OVER(PARTITION BY i.customer_id ORDER BY i.invoice_id) AS rnk  
FROM invoice i) AS cust_rank
WHERE cust_rank.rnk > 1;

SELECT i.customer_id,
	   COUNT(*) cust_id_count
FROM invoice i
GROUP BY i.customer_id
HAVING cust_id_count > 1;

-- final query

SELECT i.customer_id,
	   c.first_name, 
       c.last_name,
	   ROUND(SUM(i.total),2) AS total_spend
FROM invoice i
JOIN customer c
ON i.customer_id = c.customer_id
GROUP BY i.customer_id, c.first_name, c.last_name
ORDER BY total_spend DESC
LIMIT 1;

SELECT COUNT(DISTINCT i.customer_id)
FROM invoice i; -- 59 is the distinct customers

-- --------------------------------------------------------------------------------------------------------

-- Moderate Level

-- 1. Write query to return the email, first name, last name, & Genre of all Rock Music
-- listeners. Return your list ordered alphabetically by email starting with A

SELECT DISTINCT c.email,
	   c.first_name, 
       c.last_name,
       g.name
FROM customer c
JOIN invoice i
ON c.customer_id = i.customer_id
JOIN invoice_line il
ON i.invoice_id = il.invoice_id
JOIN track t
ON il.track_id = t.track_id
JOIN genre g
ON t.genre_id = g.genre_id
WHERE g.name = 'Rock'
ORDER BY email;

-- 2.Let's invite the artists who have written the most rock music in our dataset.
-- Write a query that returns the Artist name and total track count of the top 10 rock bands 

DESCRIBE artist;
DESCRIBE track;

SELECT *
FROM artist;

SELECT *
FROM track;

SELECT a.artist_id,
	   a.name AS artist_name,
	   COUNT(*) AS total_track_count
FROM artist a
JOIN album a2
ON a.artist_id = a2.artist_id
JOIN track t
ON a2.album_id = t.album_id
JOIN genre g
ON t.genre_id = g.genre_id
WHERE g.name LIKE 'Rock'
GROUP BY a.artist_id, a.name
ORDER BY total_track_count DESC
LIMIT 10;

-- 3. Return all the track names that have a song length longer than the average song length.
-- Return the Name and Milliseconds for each track. Order by the song length with the longest songs listed first

SELECT *
FROM track;

DESCRIBE track;

SELECT DISTINCT t.name AS song_name,
	   t.milliseconds AS song_length
FROM track t
WHERE t.milliseconds > (
	SELECT AVG(t2.milliseconds) AS avg_song_length
	FROM track t2
)
ORDER BY t.milliseconds DESC;

-- -----------------------------------------------------------------------------------------

-- Advance Level
