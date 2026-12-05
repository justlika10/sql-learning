--- 1
SELECT customers_left.name, orders_left.order_date
FROM customers_left
LEFT JOIN orders_left
  ON customers_left.customer_id = orders_left.customer_id;

--- 2
SELECT customers_left.name, order_items_left.order_id, order_items_left.product
FROM customers_left
LEFT JOIN orders_left
  ON customers_left.customer_id = orders_left.customer_id
LEFT JOIN order_items_left
  ON order_items_left.order_id = orders_left.order_id;

--- 3
SELECT customers_left.name,  order_items_left.product
FROM customers_left
LEFT JOIN orders_left
  ON customers_left.customer_id = orders_left.customer_id
LEFT JOIN order_items_left
  ON order_items_left.order_id = orders_left.order_id;

--- 4
SELECT customers_left.name
FROM customers_left
LEFT JOIN orders_left
  ON customers_left.customer_id = orders_left.customer_id
LEFT JOIN order_items_left
  ON order_items_left.order_id = orders_left.order_id
WHERE order_items_left.product IS NULL
GROUP BY name
  HAVING COUNT(orders_left.order_date) > 0;

--- 5
SELECT customers_left.name, COUNT(orders_left.order_id)
FROM customers_left
LEFT JOIN orders_left
  ON customers_left.customer_id = orders_left.customer_id
GROUP BY name;

--- 6
SELECT customers_left.name, SUM(order_items_left.price * order_items_left.quantity)
FROM customers_left
LEFT JOIN orders_left
  ON customers_left.customer_id = orders_left.customer_id
LEFT JOIN order_items_left
  ON order_items_left.order_id = orders_left.order_id
GROUP BY name;

--- 7
SELECT customers_left.city AS city,
  COUNT(orders_left.order_id) AS count
FROM customers_left
LEFT JOIN orders_left
  ON customers_left.customer_id = orders_left.customer_id
LEFT JOIN order_items_left
  ON order_items_left.order_id = orders_left.order_id
GROUP BY city;

--- 8
SELECT customers_left.name, 
  COUNT(DISTINCT order_items_left.product),
  SUM(order_items_left.price * order_items_left.quantity)
FROM customers_left
LEFT JOIN orders_left
  ON customers_left.customer_id = orders_left.customer_id
LEFT JOIN order_items_left
  ON order_items_left.order_id = orders_left.order_id
GROUP BY name;

--- 9
SELECT customers_left.name
FROM customers_left
LEFT JOIN orders_left
  ON customers_left.customer_id = orders_left.customer_id
LEFT JOIN order_items_left
  ON order_items_left.order_id = orders_left.order_id
GROUP BY name
  HAVING COUNT(DISTINCT order_items_left.product) = 0
  AND COUNT(orders_left.order_id) > 0;