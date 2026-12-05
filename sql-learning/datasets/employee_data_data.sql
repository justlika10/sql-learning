
-- Dataset: Employees
-- Topic: Aggregate Functions

CREATE TABLE employees (
    employee_id INTEGER PRIMARY KEY,
    name TEXT,
    department TEXT,
    city TEXT,
    salary INTEGER,
    age INTEGER,
    experience_years INTEGER
);

INSERT INTO employees (
    employee_id, name, department, city,
    salary, age, experience_years
)
VALUES
(1, 'Anna', 'IT', 'Berlin', 4500, 25, 3),
(2, 'Mark', 'Finance', 'Paris', 5200, 32, 8),
(3, 'Sofia', 'IT', 'Rome', 4800, 28, 5),
(4, 'Daniel', 'HR', 'Berlin', 3900, 35, 10),
(5, 'Emma', 'Marketing', 'Paris', 4200, 27, 4),
(6, 'Lucas', 'IT', 'Berlin', 6000, 29, 7),
(7, 'Olivia', 'Finance', 'Rome', 5500, 41, 15),
(8, 'Noah', 'IT', 'Paris', 5100, 24, 2),
(9, 'Mia', 'HR', 'Berlin', 3700, 30, 6),
(10, 'James', 'Marketing', 'Rome', 4600, 26, 3),
(11, 'Lily', 'Finance', 'Berlin', 5800, 38, 12),
(12, 'Alex', 'IT', 'Rome', 4900, 31, 9);
