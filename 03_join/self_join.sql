--- 1
SELECT employees_new.name AS employees,
  managers.name AS managers
FROM employees AS managers
RIGHT JOIN employees AS employees_new
  ON employees_new.manager_id = managers.employee_id;

--- 2
SELECT employees_new.name AS employees,
  managers.name AS managers
FROM employees AS managers
INNER JOIN employees AS employees_new
  ON employees_new.manager_id = managers.employee_id;

--- 3
SELECT employees_new.name AS employees,
  managers.name AS managers
FROM employees AS managers
INNER JOIN employees AS employees_new
  ON employees_new.manager_id = managers.employee_id
WHERE managers.name = 'Anna';

--- 4
SELECT employees_new.name AS employees,
  managers.name AS managers
FROM employees AS managers
INNER JOIN employees AS employees_new
  ON employees_new.manager_id = managers.employee_id
WHERE managers.name != 'Anna';

--- 5
SELECT managers.name AS managers,
  COUNT(employees_new.name) AS employees
FROM employees AS managers
INNER JOIN employees AS employees_new
  ON employees_new.manager_id = managers.employee_id
GROUP BY managers.name
  HAVING employees > 0;
