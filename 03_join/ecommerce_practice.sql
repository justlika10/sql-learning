--- 1
SELECT customers.name, orders.order_date
FROM customers
INNER JOIN orders
  ON customers.customer_id = orders.customer_id
ORDER BY customers.name ASC;

--- 2
SELECT customers.name, products.product_name, products.price
FROM customers
INNER JOIN orders
  ON customers.customer_id = orders.customer_id
INNER JOIN order_items
  ON orders.order_id = order_items.order_id
INNER JOIN products
  ON products.product_id = order_items.product_id
WHERE products.category = 'Electronics';

--- 3
SELECT customers.name, products.product_name, order_items.quantity
FROM customers
INNER JOIN orders
  ON customers.customer_id = orders.customer_id
INNER JOIN order_items
  ON orders.order_id = order_items.order_id
INNER JOIN products
  ON products.product_id = order_items.product_id
WHERE orders.status = 'completed';

--- 4
SELECT products.product_name, SUM(products.price * order_items.quantity)
FROM customers
INNER JOIN orders
  ON customers.customer_id = orders.customer_id
INNER JOIN order_items
  ON orders.order_id = order_items.order_id
INNER JOIN products
  ON products.product_id = order_items.product_id
WHERE orders.status = 'completed'
GROUP BY products.product_name;

--- 5
SELECT customers.name, COUNT(DISTINCT order_items.order_id)
FROM customers
INNER JOIN orders
  ON customers.customer_id = orders.customer_id
INNER JOIN order_items
  ON orders.order_id = order_items.order_id
INNER JOIN products
  ON products.product_id = order_items.product_id
WHERE orders.status = 'completed'
GROUP BY customers.name;

--- 6
SELECT products.category, SUM(order_items.quantity)
FROM customers
INNER JOIN orders
  ON customers.customer_id = orders.customer_id
INNER JOIN order_items
  ON orders.order_id = order_items.order_id
INNER JOIN products
  ON products.product_id = order_items.product_id
GROUP BY products.category
  HAVING SUM(order_items.quantity) > 5;

--- 7
SELECT customers.city, AVG(products.price)
FROM customers
INNER JOIN orders
  ON customers.customer_id = orders.customer_id
INNER JOIN order_items
  ON orders.order_id = order_items.order_id
INNER JOIN products
  ON products.product_id = order_items.product_id
WHERE orders.status = 'completed'
GROUP BY customers.city;

--- 8
SELECT customers.name, COUNT(DISTINCT products.product_name)
FROM customers
INNER JOIN orders
  ON customers.customer_id = orders.customer_id
INNER JOIN order_items
  ON orders.order_id = order_items.order_id
INNER JOIN products
  ON products.product_id = order_items.product_id
GROUP BY customers.name
  HAVING COUNT(DISTINCT products.product_name) >= 3;

--- 9
SELECT customers.city, SUM(products.price*order_items.quantity)
FROM customers
INNER JOIN orders
  ON customers.customer_id = orders.customer_id
INNER JOIN order_items
  ON orders.order_id = order_items.order_id
INNER JOIN products
  ON products.product_id = order_items.product_id
WHERE orders.status != 'cancelled'
GROUP BY customers.city
ORDER BY SUM(products.price*order_items.quantity) DESC 
  LIMIT 1;

--- 10
SELECT products.category AS category, 
      COUNT(DISTINCT order_items.order_id) AS total_orders,
      SUM(order_items.quantity) AS total_products_sold,
      SUM(products.price * order_items.quantity) AS total_revenue,
      AVG(products.price) AS average_price,
      COUNT(DISTINCT customers.customer_id) AS unique_customers
FROM customers
INNER JOIN orders
  ON customers.customer_id = orders.customer_id
INNER JOIN order_items
  ON orders.order_id = order_items.order_id
INNER JOIN products
  ON products.product_id = order_items.product_id
WHERE orders.status = 'completed'
GROUP BY category
  HAVING total_revenue > 300
ORDER BY total_revenue DESC;