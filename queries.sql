--Show all tables
SELECT name FROM sqlite_master WHERE type='table';

--View customers
SELECT * FROM pelanggan;

--Filter orders
SELECT * FROM orders WHERE c3 > 100;

--Total spending per customer (Group By)
SELECT c2 AS customer_id, SUM(c3) AS total_spent
FROM orders
GROUP BY c2;

--Join customers with orders (JOIN)
SELECT p.c2 AS customer_name, o.c3 AS order_amount
FROM pelanggan p
INNER JOIN orders o
ON p.c1 = o.c2;

--Subquery
SELECT customer_id, total_spent
FROM (
    SELECT c2 AS customer_id, SUM(c3) AS total_spent
    FROM orders
    GROUP BY c2
)
WHERE total_spent > 500;

--Create View
CREATE VIEW customer_summary AS
SELECT c2 AS customer_id, SUM(c3) AS total_spent
FROM orders
GROUP BY c2;

SELECT * FROM customer_summary;
