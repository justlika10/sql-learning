--- 1
SELECT name
FROM university_students
WHERE gpa > 3.5;

--- 2
SELECT name
FROM university_students
WHERE city = 'Berlin';

--- 3
SELECT name
FROM university_students
WHERE age >= 19 AND age <= 21;

--- 4
SELECT name
FROM university_students
WHERE (city = 'Berlin' OR city = 'Paris') AND major = 'Computer Science';

--- 5
SELECT name
FROM university_students
WHERE gpa > 3.0 AND NOT gpa < 3.8;

--- 6
SELECT name
FROM university_students
WHERE NOT city = 'Rome' AND major = 'Physics';

--- 7
SELECT name
FROM university_students
WHERE (city = 'Berlin' OR city = 'Rome') AND gpa > 3.5;

--- 8
SELECT name
FROM university_students
WHERE NOT city = 'Paris' AND (major = 'Mathematics' OR major = 'Physics');

--- 9
SELECT name
FROM university_students
WHERE (age < 21 AND gpa > 3.0) OR (city = 'Berlin' AND major = 'Computer Science');