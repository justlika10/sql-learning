
-- Dataset: E-commerce
-- Topic: INNER JOIN Practice

CREATE TABLE customers (
    customer_id INTEGER PRIMARY KEY,
    name TEXT,
    city TEXT,
    age INTEGER
);

CREATE TABLE orders (
    order_id INTEGER PRIMARY KEY,
    customer_id INTEGER,
    order_date TEXT,
    status TEXT
);

CREATE TABLE products (
    product_id INTEGER PRIMARY KEY,
    product_name TEXT,
    category TEXT,
    price INTEGER
);

CREATE TABLE order_items (
    item_id INTEGER PRIMARY KEY,
    order_id INTEGER,
    product_id INTEGER,
    quantity INTEGER
);

INSERT INTO customers VALUES
(1, 'Anna', 'Berlin', 25),
(2, 'Mark', 'Paris', 31),
(3, 'Sofia', 'Rome', 22),
(4, 'Daniel', 'Berlin', 28),
(5, 'Emma', 'Madrid', 35),
(6, 'Lucas', 'Paris', 24),
(7, 'Olivia', 'Rome', 29),
(8, 'Noah', 'Berlin', 21);

INSERT INTO orders VALUES
(101, 1, '2026-10-01', 'completed'),
(102, 1, '2026-10-05', 'completed'),
(103, 2, '2026-10-02', 'completed'),
(104, 2, '2026-10-08', 'cancelled'),
(105, 3, '2026-10-03', 'completed'),
(106, 3, '2026-10-09', 'completed'),
(107, 4, '2026-10-04', 'completed'),
(108, 5, '2026-10-06', 'completed'),
(109, 5, '2026-10-10', 'completed'),
(110, 6, '2026-10-07', 'completed'),
(111, 7, '2026-10-11', 'completed'),
(112, 8, '2026-10-12', 'completed');

INSERT INTO products VALUES
(201, 'Laptop', 'Electronics', 900),
(202, 'Phone', 'Electronics', 700),
(203, 'Headphones', 'Electronics', 120),
(204, 'Desk', 'Furniture', 250),
(205, 'Chair', 'Furniture', 80),
(206, 'Bookshelf', 'Furniture', 180),
(207, 'Backpack', 'Accessories', 60),
(208, 'Watch', 'Accessories', 150),
(209, 'Keyboard', 'Electronics', 75),
(210, 'Lamp', 'Home', 45);

INSERT INTO order_items VALUES
(1, 101, 201, 1),
(2, 101, 203, 2),
(3, 102, 202, 1),
(4, 102, 209, 2),
(5, 103, 204, 1),
(6, 103, 205, 2),
(7, 104, 201, 1),
(8, 105, 207, 2),
(9, 105, 208, 1),
(10, 106, 203, 1),
(11, 106, 210, 3),
(12, 107, 202, 1),
(13, 107, 203, 1),
(14, 108, 206, 2),
(15, 108, 210, 1),
(16, 109, 201, 1),
(17, 109, 208, 2),
(18, 110, 205, 4),
(19, 110, 207, 1),
(20, 111, 202, 1),
(21, 111, 209, 1),
(22, 112, 204, 2),
(23, 112, 206, 1);
