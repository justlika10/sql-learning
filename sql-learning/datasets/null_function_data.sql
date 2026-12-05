
-- Dataset: Customer Orders
-- Topic: NULL and COALESCE

CREATE TABLE customer_orders (
    order_id INTEGER,
    customer TEXT,
    city TEXT,
    amount INTEGER,
    discount INTEGER
);

INSERT INTO customer_orders (
    order_id, customer, city, amount, discount
)
VALUES
(1, 'Anna', 'Berlin', 500, 50),
(2, 'Mark', 'Paris', NULL, 20),
(3, 'Sofia', 'Berlin', 700, NULL),
(4, 'Daniel', 'Rome', NULL, NULL),
(5, 'Emma', 'Paris', 300, 30),
(6, 'Lucas', 'Rome', 900, NULL),
(7, 'Olivia', 'Berlin', 450, 45),
(8, 'Noah', 'Paris', NULL, 15),
(9, 'Mia', 'Rome', 600, 60),
(10, 'James', 'Berlin', 800, NULL);
