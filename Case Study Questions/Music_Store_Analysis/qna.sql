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

-- 1. Find how much amount spent by each customer on artists? Write a query to return
-- customer name, artist name and total spent.

SELECT *
FROM invoice;

SELECT *
FROM customer;

SELECT *
FROM artist;

SELECT CONCAT(c.first_name,' ',c.last_name) AS customer_name,
	   a.name AS artist_name,
       ROUND(SUM(il.unit_price * il.quantity),2) AS total_spent
FROM customer c
JOIN invoice i
ON c.customer_id = i.customer_id
JOIN invoice_line il
ON i.invoice_id = il.invoice_id
JOIN track t
ON il.track_id = t.track_id
JOIN album ab
ON t.album_id = ab.album_id
JOIN artist a
ON ab.artist_id = a.artist_id
GROUP BY customer_name, artist_name
ORDER BY total_spent DESC;

-- OR

WITH customer_spent_artist 
AS
(SELECT a.artist_id,
        a.name,
        ROUND(SUM(il.unit_price * il.quantity),2) AS customer_spend
FROM invoice_line il
JOIN track t
ON il.track_id = t.track_id
JOIN album ab
ON t.album_id = ab.album_id
JOIN artist a
ON ab.artist_id = a.artist_id
GROUP BY a.artist_id, a.name
ORDER BY customer_spend DESC
)
SELECT CONCAT(c.first_name,' ',c.last_name) AS customer_name,	
       a.name,
       ROUND(SUM(il.unit_price * il.quantity),2) AS customer_spend
FROM customer c
JOIN invoice i
ON c.customer_id = i.customer_id
JOIN invoice_line il
ON i.invoice_id = il.invoice_id
JOIN track t
ON il.track_id = t.track_id
JOIN album ab
ON t.album_id = ab.album_id
JOIN customer_spent_artist a
ON ab.artist_id = a.artist_id
GROUP BY customer_name, a.name
ORDER BY customer_spend DESC;

-- 2. We want to find out the most popular music Genre for each country. We determine the most popular genre as the genre with the highest amount of purchases.
-- Write a query that returns each country along with the top Genre. 
-- For countries where the maximum number of purchases is shared return all Genres

-- this question can be solved using CTE

WITH max_purchases
AS
(
SELECT c.country,
	   g.name,
       COUNT(*) AS purchases
FROM customer c
JOIN invoice i
ON c.customer_id = i.customer_id
JOIN invoice_line il
ON i.invoice_id = il.invoice_id
JOIN track t
ON il.track_id = t.track_id
JOIN genre g
ON t.genre_id = g.genre_id
GROUP BY c.country, g.genre_id, g.name
),

ranked_genres
AS
(
SELECT *,
	   RANK() OVER(
			  PARTITION BY country
              ORDER BY purchases DESC
       ) AS rnk
FROM max_purchases
)
SELECT country,
	   name,
       purchases
FROM ranked_genres
WHERE rnk = 1
ORDER BY country;

-- 3. Write a query that determines the customer that has spent the most on music for each country. 
-- Write a query that returns the country along with the top customer and how much they spent.
-- For countries where the top amount spent is shared, provide all customers who spent this amount.

-- expected attributes (country		top_customer	 spent)

WITH top_customer_spent
AS
(
SELECT DISTINCT c.country,
       CONCAT(c.first_name,' ',c.last_name) AS customer_name,
       ROUND(SUM(il.quantity * il.unit_price),2) AS customer_spend
FROM customer c
JOIN invoice i
ON c.customer_id = i.customer_id
JOIN invoice_line il
ON i.invoice_id = il.invoice_id
GROUP BY 1,2
ORDER BY customer_spend DESC
),

ranked_cust_spend
AS
(
SELECT *,
	   RANK() OVER(
			  PARTITION BY c.country
              ORDER BY c.customer_spend DESC
       ) AS rnk
FROM top_customer_spent c
)

SELECT c.country,
       c.customer_name,
       c.customer_spend
FROM ranked_cust_spend c
WHERE c.rnk = 1;




	   





