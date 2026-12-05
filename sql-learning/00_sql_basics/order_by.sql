--- 1
SELECT *
FROM online_store
ORDER BY price ASC;

--- 2
SELECT *
FROM online_store
ORDER BY quantity DESC;

---3 
SELECT product, category, price
FROM online_store
ORDER BY product ASC;

--- 4
SELECT product
FROM online_store
ORDER BY price DESC
LIMIT 3;

--- 5
SELECT product
FROM online_store
ORDER BY price ASC
LIMIT 5;

--- 6
SELECT product
FROM online_store
ORDER BY category ASC, price DESC;

--- 7
SELECT product
FROM online_store
ORDER BY price DESC, quantity DESC
LIMIT 3;

--- 8
SELECT product
FROM online_store
WHERE city = 'Berlin'
ORDER BY price DESC
LIMIT 2;

--- 9
SELECT product, city, price, quantity
FROM online_store
ORDER BY quantity DESC, price ASC
LIMIT 4;
