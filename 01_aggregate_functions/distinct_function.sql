--- 1
SELECT COUNT(DISTINCT category)
FROM products;

--- 2
SELECT COUNT(DISTINCT city)
FROM products;

--- 3
SELECT COUNT(DISTINCT price)
FROM products;

--- 4
SELECT AVG(DISTINCT price)
FROM products;

--- 5
SELECT SUM(DISTINCT stock)
FROM products;

--- 6
SELECT COUNT(DISTINCT product_name)
FROM products
WHERE city = 'Berlin';

--- 7
SELECT AVG(DISTINCT price)
FROM products
WHERE category = 'Furniture';

--- 8
SELECT COUNT(DISTINCT product_name)
FROM products
WHERE price > 100;
