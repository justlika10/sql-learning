
-- Dataset: Online Store
-- Topic: ORDER BY and LIMIT

CREATE TABLE online_store (
    order_id INTEGER,
    product TEXT,
    category TEXT,
    city TEXT,
    price INTEGER,
    quantity INTEGER
);

INSERT INTO online_store (
    order_id,
    product,
    category,
    city,
    price,
    quantity
)
VALUES
(1, 'Laptop', 'Electronics', 'Berlin', 900, 2),
(2, 'Headphones', 'Electronics', 'Paris', 120, 5),
(3, 'Desk', 'Furniture', 'Berlin', 250, 3),
(4, 'Chair', 'Furniture', 'Rome', 80, 8),
(5, 'Phone', 'Electronics', 'Paris', 700, 4),
(6, 'Lamp', 'Home', 'Rome', 45, 10),
(7, 'Bookshelf', 'Furniture', 'Berlin', 180, 2),
(8, 'Tablet', 'Electronics', 'Rome', 350, 6),
(9, 'Notebook', 'Stationery', 'Paris', 5, 20),
(10, 'Monitor', 'Electronics', 'Berlin', 300, 3);
