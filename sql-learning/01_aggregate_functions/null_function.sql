--- 1
SELECT COUNT(*)
FROM customer_orders;

--- 2
SELECT COUNT(*)
FROM customer_orders
WHERE amount IS NOT NULL;

--- 3
SELECT SUM(amount)
FROM customer_orders;

--- 4
SELECT AVG(amount)
FROM customer_orders;

--- 5
SELECT COUNT(order_id)
FROM customer_orders
WHERE amount IS NULL;

--- 6
SELECT COUNT(order_id)
FROM customer_orders
WHERE discount IS NOT NULL;

--- 7
SELECT COUNT(amount)
FROM customer_orders
WHERE city = 'Berlin';

--- 8
SELECT AVG(amount)
FROM customer_orders
WHERE amount IS NOT NULL;

--- 9
SELECT customer, COALESCE(amount, 0) AS amount
FROM customer_orders;

--- 10
SELECT COUNT(*)
FROM customer_orders
WHERE amount IS NULL;

--- 11
SELECT MAX(amount)
FROM customer_orders
WHERE CITY = 'Rome';