-- Tier 1
-- 1
-- SELECT title, price
-- FROM books
-- ORDER BY price DESC;

-- 2
-- SELECT title, publication_year
-- FROM books
-- WHERE publication_year > 2000;

-- 3
-- SELECT *
-- FROM customers
-- WHERE country = "USA";

-- 4
-- SELECT DISTINCT country
-- FROM customers;

-- 5
-- SELECT title, price
-- FROM books
-- ORDER BY price
-- LIMIT 5;

-- 6
-- SELECT *
-- FROM books
-- WHERE title LIKE '%Foundation%';

-- 7
-- SELECT *
-- FROM books
-- WHERE stock_quantity = 0;

-- Tier 2
-- 8
-- SELECT COUNT(*)
-- FROM books;

-- 9
-- SELECT ROUND(AVG(price), 2)
-- FROM books;

-- 10
-- SELECT MAX(price), MIN(price)
-- FROM books;

-- 11
-- SELECT COUNT(DISTINCT genre_id)
-- FROM books;

-- SELECT DISTINCT b.genre_id, g.name
-- FROM books b
-- INNER JOIN genres g ON b.genre_id = g.genre_id;

-- 12
-- SELECT genre_id, SUM(stock_quantity)
-- FROM books
-- GROUP BY genre_id;

-- 13
-- SELECT genre_id, SUM(stock_quantity)
-- FROM books
-- GROUP BY genre_id
-- HAVING SUM(stock_quantity) > 3;

-- 14
-- SELECT status, COUNT(status) AS count
-- FROM orders
-- GROUP BY status;

-- 15
-- SELECT b.title, a.first_name, a.last_name
-- FROM books b
-- INNER JOIN authors a ON b.author_id = a.author_id;

-- 16
-- SELECT b.title, g.name
-- FROM books b
-- INNER JOIN genres g ON b.genre_id = g.genre_id;

-- 17
-- SELECT o.order_id, o.order_date, c.first_name, c.last_name
-- FROM orders o
-- INNER JOIN customers c ON o.customer_id = c.customer_id;

-- 18
-- SELECT b.title, oi.quantity, oi.unit_price
-- FROM books b
-- INNER JOIN order_items oi ON b.book_id = oi.book_id;

-- 19
-- SELECT a.first_name, a.last_name, COUNT(b.book_id) AS Books_Wrote
-- FROM authors a
-- LEFT JOIN books b ON a.author_id = b.author_id
-- GROUP BY a.author_id;

-- 20
-- SELECT c.first_name, c.last_name, COUNT(o.order_id) AS Order_Count
-- FROM customers c
-- LEFT JOIN orders o ON c.customer_id = o.customer_id
-- GROUP BY c.customer_id;

-- 21
-- SELECT b.title, ROUND(AVG(r.rating), 1) AS Rating
-- FROM books b
-- INNER JOIN reviews r ON b.book_id = r.book_id
-- GROUP BY b.book_id;

-- 22
-- SELECT *
-- FROM books
-- WHERE price > (SELECT AVG(price) FROM books);

-- 23
-- SELECT *
-- FROM books
-- WHERE book_id NOT IN (SELECT book_id FROM order_items);

-- 24
-- SELECT *
-- FROM customers
-- WHERE customer_id NOT IN (SELECT customer_id FROM orders);

-- 25
-- SELECT b.title, reviews_count.total_reviews
-- FROM (
--     SELECT r.book_id, COUNT(r.rating) AS total_reviews
--     FROM reviews r
--     GROUP BY r.book_id
-- ) AS reviews_count
-- INNER JOIN books b ON b.book_id = reviews_count.book_id
-- ORDER BY total_reviews DESC
-- LIMIT 1;

-- Tier 5
-- 26
-- SELECT b.title, sums_count.sum_sold
-- FROM (
--     SELECT oi.book_id, SUM(oi.quantity) AS sum_sold
--     FROM order_items oi
--     GROUP BY oi.book_id
-- ) AS sums_count
-- INNER JOIN books b ON b.book_id = sums_count.book_id
-- ORDER BY sum_sold DESC
-- LIMIT 1;

-- 27
-- SELECT b.title, b.book_id, sums_count.sum_sold, b.price * sums_count.sum_sold AS total_revenue
-- FROM (
--     SELECT oi.book_id, SUM(oi.quantity) AS sum_sold
--     FROM order_items oi
--     GROUP BY oi.book_id
-- ) AS sums_count
-- INNER JOIN books b ON b.book_id = sums_count.book_id
-- ORDER BY sum_sold DESC;

-- 28
-- Choose to leave out by using Inner Join
-- SELECT
--     c.first_name,
--     c.last_name,
--     customer_info.total_prices
-- FROM (
--     SELECT
--         o.customer_id,
--         SUM(combined_orders.combined_prices) AS total_prices
--     FROM (
--         SELECT
--             oi.order_id,
--             SUM(oi.unit_price) AS combined_prices
--         FROM order_items oi
--         GROUP BY oi.order_id
--     ) AS combined_orders
--     INNER JOIN orders o ON o.order_id = combined_orders.order_id
--     GROUP BY o.customer_id
-- ) AS customer_info
-- INNER JOIN customers c ON c.customer_id = customer_info.customer_id
-- ORDER BY total_prices DESC;

-- 29
-- SELECT a.first_name, a.last_name, rating_info.ratings
-- FROM (
--     SELECT b.author_id, ROUND(AVG(average_ratings.rating_per_book), 2) AS ratings
--     FROM (
--         SELECT r.book_id, AVG(r.rating) AS rating_per_book
--         FROM reviews r
--         GROUP BY r.book_id
--     ) AS average_ratings
--     INNER JOIN books b ON average_ratings.book_id = b.book_id
--     GROUP BY b.author_id
-- ) AS rating_info
-- INNER JOIN authors a ON a.author_id = rating_info.author_id
-- ORDER BY ratings DESC
-- LIMIT 1;

-- 30
-- SELECT title_maxs.title, g.name, title_maxs.prices
-- FROM (
--     SELECT b.title, b.genre_id, max_info.maxs AS prices
--     FROM (
--         SELECT b.genre_id, MAX(b.price) AS maxs
--         FROM books b
--         GROUP BY b.genre_id
--     ) AS max_info
--     INNER JOIN books b ON max_info.maxs = b.price AND max_info.genre_id = b.genre_id
-- ) AS title_maxs
-- INNER JOIN genres g ON title_maxs.genre_id = g.genre_id;