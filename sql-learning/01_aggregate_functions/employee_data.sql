--- 1
SELECT COUNT(*)
FROM employees;

--- 2
SELECT SUM(salary)
FROM employees;

--- 3
SELECT AVG(salary)
FROM employees;

--- 4
SELECT MAX(salary)
FROM employees;

--- 5
SELECT MIN(salary)
FROM employees;

--- 6
SELECT COUNT(*)
FROM employees
WHERE department ='IT';

--- 7
SELECT AVG(age)
FROM employees;

--- 8
SELECT SUM(salary)
FROM employees
WHERE city ='Berlin';

--- 9
SELECT MAX(experience_years)
FROM employees
WHERE age < 30;