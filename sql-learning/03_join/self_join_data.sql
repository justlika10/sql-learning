CREATE TABLE employees (
    employee_id INTEGER PRIMARY KEY,
    name TEXT,
    manager_id INTEGER
);

INSERT INTO employees VALUES
(1, 'Anna', NULL),
(2, 'Mark', 1),
(3, 'Sofia', 1),
(4, 'Daniel', 2),
(5, 'Emma', 2),
(6, 'Lucas', 3),
(7, 'Olivia', 3),
(8, 'Noah', 1);