--- 1
SELECT students.name, courses.course_name
FROM students
INNER JOIN enrollments
  ON enrollments.student_id = students.student_id
INNER JOIN courses
  ON enrollments.course_id = courses.course_id
ORDER BY students.name ASC;

--- 2
SELECT students.name, courses.course_name, courses.price
FROM students
INNER JOIN enrollments
  ON enrollments.student_id = students.student_id
INNER JOIN courses
  ON enrollments.course_id = courses.course_id
WHERE courses.category = 'Data';

--- 3
SELECT students.name, courses.course_name, enrollments.grade
FROM students
INNER JOIN enrollments
  ON enrollments.student_id = students.student_id
INNER JOIN courses
  ON enrollments.course_id = courses.course_id
WHERE enrollments.grade > 85;

--- 4
SELECT students.name, students.city, courses.course_name
FROM students
INNER JOIN enrollments
  ON enrollments.student_id = students.student_id
INNER JOIN courses
  ON enrollments.course_id = courses.course_id
WHERE students.city = 'Berlin';

--- 5
SELECT students.name
FROM students
INNER JOIN enrollments
    ON enrollments.student_id = students.student_id
INNER JOIN courses
    ON courses.course_id = enrollments.course_id
WHERE courses.course_name = 'Python Basics' OR courses.course_name = 'Data Engineering'
GROUP BY students.name
  HAVING COUNT(DISTINCT courses.course_name) = 2;

--- 6
SELECT courses.course_name, AVG(enrollments.grade)
FROM courses
INNER JOIN enrollments
  ON enrollments.course_id = courses.course_id
WHERE enrollments.status = 'completed'
GROUP BY courses.course_name;

--- 7
SELECT students.name, courses.course_name
FROM students
INNER JOIN enrollments
  ON enrollments.student_id = students.student_id
INNER JOIN courses
  ON enrollments.course_id = courses.course_id
WHERE enrollments.status = 'completed' AND enrollments.grade > 85 AND courses.category = 'Mathematics';

--- 8
SELECT students.name, COUNT(enrollments.enrollment_id), AVG(enrollments.grade)
FROM students
INNER JOIN enrollments
  ON enrollments.student_id = students.student_id
INNER JOIN courses
  ON enrollments.course_id = courses.course_id
WHERE enrollments.status= 'completed'
GROUP BY students.name
  HAVING COUNT(DISTINCT enrollments.course_id) >= 2 AND AVG(enrollments.grade) > 80;

--- 9
SELECT students.city, COUNT(enrollments.enrollment_id)
FROM students
INNER JOIN enrollments
  ON enrollments.student_id = students.student_id
INNER JOIN courses
  ON enrollments.course_id = courses.course_id 
WHERE enrollments.status = 'completed' AND courses.category = 'Data'
GROUP BY students.city
ORDER BY COUNT(enrollments.enrollment_id) DESC 
  LIMIT 1;