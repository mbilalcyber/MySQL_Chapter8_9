/*
================================================================================
Title:       Chapter 8 & 9 Assignment - Data Types and Functions
Programmers: Muhammad Bilal
Date:        December 9, 2026
Database:    sakila
================================================================================
*/

-- Query 1.A: Generate a new lowercase userid for all customers

SELECT 
    customer_id,
    first_name,
    last_name,
    LOWER(CONCAT(LEFT(first_name, 2), '_', LEFT(last_name, 5), customer_id)) AS userid
FROM 
    customer;

-- Query 1.B: Generate a new company email using Query 1.A as an inline view

SELECT 
    sub.*,
    CONCAT(sub.userid, '@sakila.org') AS new_email
FROM 
    (
        SELECT 
            customer_id,
            first_name,
            last_name,
            LOWER(CONCAT(LEFT(first_name, 2), '_', LEFT(last_name, 5), customer_id)) AS userid
        FROM 
            customer
    ) AS sub
ORDER BY 
    sub.first_name, 
    sub.last_name;

-- Query 2: Display rental quarter, week and formatted 12 hour time sorted by rental date

SELECT 
    rental_date,
    QUARTER(rental_date) AS rental_quarter,
    WEEK(rental_date) AS rental_week,
    TIME_FORMAT(rental_date, '%l:%i %p') AS rental_time
FROM 
    rental
ORDER BY 
    rental_date;

-- Query 3.A: Calculated the original due date and day of week for all unreturned rentals

SELECT 
    r.rental_id,
    r.customer_id,
    r.rental_date,
    f.rental_duration,
    DATE_ADD(r.rental_date, INTERVAL f.rental_duration DAY) AS due_date,
    DAYOFWEEK(DATE_ADD(r.rental_date, INTERVAL f.rental_duration DAY)) AS due_date_dow
FROM 
    rental AS r
    INNER JOIN inventory AS i 
        ON r.inventory_id = i.inventory_id
    INNER JOIN film AS f 
        ON i.film_id = f.film_id
WHERE 
    r.return_date IS NULL;

-- Query 3.B: Adjusted due dates falling on a weekend (Saturday +2 days, Sunday +1 day) using Query 3.A as a subquery

SELECT 
    sub.*,
    CASE sub.due_date_dow
        WHEN 7 THEN DATE_ADD(sub.due_date, INTERVAL 2 DAY) -- Saturday
        WHEN 1 THEN DATE_ADD(sub.due_date, INTERVAL 1 DAY) -- Sunday
        ELSE sub.due_date
    END AS new_due_date
FROM 
    (
        SELECT 
            r.rental_id,
            r.customer_id,
            r.rental_date,
            f.rental_duration,
            DATE_ADD(r.rental_date, INTERVAL f.rental_duration DAY) AS due_date,
            DAYOFWEEK(DATE_ADD(r.rental_date, INTERVAL f.rental_duration DAY)) AS due_date_dow
        FROM 
            rental AS r
            INNER JOIN inventory AS i 
                ON r.inventory_id = i.inventory_id
            INNER JOIN film AS f 
                ON i.film_id = f.film_id
        WHERE 
            r.return_date IS NULL
    ) AS sub
WHERE 
    sub.due_date_dow IN (1, 7)
ORDER BY 
    sub.rental_id;

