CREATE DATABASE IF NOT EXISTS music_store_db;
USE music_store_db;

-- 1. album
SELECT *
FROM album;

SELECT COUNT(*)
FROM album;

-- 2. album2
SELECT *
FROM album2;

SELECT COUNT(*)
FROM album2;

-- 3. artist

SELECT *
FROM artist;

SELECT COUNT(*)
FROM artist;

-- 4. customer

SELECT *
FROM customer;

SELECT COUNT(*)
FROM customer;

-- 5. employee

SELECT *
FROM employee;

SELECT COUNT(*)
FROM employee;

-- 6. genre

SELECT *
FROM genre;

SELECT COUNT(*)
FROM genre;

-- 7. invoice

SELECT *
FROM invoice;

SELECT COUNT(*)
FROM invoice;

-- 8. invoice_line

SELECT *
FROM invoice_line;

SELECT COUNT(*)
FROM invoice_line;

-- 9. media_type

SELECT *
FROM media_type;

SELECT COUNT(*)
FROM media_type;

-- 10. playlist

SELECT *
FROM playlist;

SELECT COUNT(*)
FROM playlist;

-- 11. playlist_track

SELECT *
FROM playlist_track;

SELECT COUNT(*)
FROM playlist_track;

-- 12. track

SELECT *
FROM track;

SELECT COUNT(*)
FROM track;



-- ------------------------------------------------------------------------------------------------

## Questions Based on the given data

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