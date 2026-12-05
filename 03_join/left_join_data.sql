
CREATE TABLE customers_left (
    customer_id INTEGER PRIMARY KEY,
    name TEXT,
    city TEXT
);

CREATE TABLE orders_left (
    order_id INTEGER PRIMARY KEY,
    customer_id INTEGER,
    order_date TEXT
);

CREATE TABLE order_items_left (
    item_id INTEGER PRIMARY KEY,
    order_id INTEGER,
    product TEXT,
    quantity INTEGER,
    price INTEGER
);

INSERT INTO customers_left VALUES
(1, 'Anna', 'Berlin'),
(2, 'Mark', 'Paris'),
(3, 'Sofia', 'Rome'),
(4, 'Daniel', 'Berlin'),
(5, 'Emma', 'Madrid'),
(6, 'Lucas', 'Paris'),
(7, 'Olivia', 'Rome'),
(8, 'Noah', 'Berlin');

INSERT INTO orders_left VALUES
(101, 1, '2026-10-01'),
(102, 1, '2026-10-05'),
(103, 2, '2026-10-02'),
(104, 3, '2026-10-03'),
(105, 5, '2026-10-06'),
(106, 7, '2026-10-11'),
(107, 7, '2026-10-12');

INSERT INTO order_items_left VALUES
(1, 101, 'Laptop', 1, 900),
(2, 101, 'Mouse', 2, 30),
(3, 102, 'Phone', 1, 700),
(4, 103, 'Desk', 1, 250),
(5, 104, 'Headphones', 2, 120),
(6, 105, 'Tablet', 1, 350),
(7, 106, 'Keyboard', 2, 75),
(8, 107, 'Monitor', 1, 300);