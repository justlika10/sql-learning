
-- Dataset: Products
-- Topic: DISTINCT

CREATE TABLE products (
    product_name TEXT,
    category TEXT,
    city TEXT,
    price INTEGER,
    stock INTEGER
);

INSERT INTO products (
    product_name, category, city, price, stock
)
VALUES
('Laptop', 'Electronics', 'Berlin', 900, 15),
('Phone', 'Electronics', 'Paris', 700, 20),
('Desk', 'Furniture', 'Berlin', 250, 10),
('Chair', 'Furniture', 'Rome', 80, 25),
('Headphones', 'Electronics', 'Berlin', 120, 30),
('Lamp', 'Home', 'Paris', 45, 40),
('Bookshelf', 'Furniture', 'Berlin', 180, 10),
('Tablet', 'Electronics', 'Rome', 350, 15),
('Notebook', 'Stationery', 'Paris', 5, 100),
('Monitor', 'Electronics', 'Berlin', 300, 20),
('Sofa', 'Furniture', 'Rome', 600, 5),
('Keyboard', 'Electronics', 'Paris', 75, 30);
