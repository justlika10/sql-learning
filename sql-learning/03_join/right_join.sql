--- 1
SELECT students_right.name, courses_right.course_name
FROM students_right
RIGHT JOIN enrollments_right
  ON enrollments_right.student_id = students_right.student_id
RIGHT JOIN courses_right
  ON courses_right.course_id = enrollments_right.course_id;

--- 2
SELECT courses_right.course_name, students_right.name, enrollments_right.grade
FROM enrollments_right
RIGHT JOIN students_right
  ON students_right.student_id = enrollments_right.student_id
INNER JOIN courses_right
  ON courses_right.course_id = enrollments_right.course_id;

--- 3
SELECT courses_right.course_name, courses_right.category, students_right.name
FROM enrollments_right
RIGHT JOIN students_right
  ON students_right.student_id = enrollments_right.student_id
INNER JOIN courses_right
  ON courses_right.course_id = enrollments_right.course_id;

--- 4
SELECT courses_right.course_name, students_right.name
FROM enrollments_right
RIGHT JOIN students_right
  ON students_right.student_id = enrollments_right.student_id
RIGHT JOIN courses_right
  ON courses_right.course_id = enrollments_right.course_id
WHERE enrollments_right.enrollment_id IS NULL;

--- 5
SELECT courses_right.course_name, enrollments_right.grade
FROM enrollments_right
RIGHT JOIN students_right
  ON students_right.student_id = enrollments_right.student_id
RIGHT JOIN courses_right
  ON courses_right.course_id = enrollments_right.course_id
WHERE enrollments_right.grade > 85;

--- 6
SELECT courses_right.course_name, COUNT(enrollments_right.enrollment_id)
FROM enrollments_right
RIGHT JOIN students_right
  ON students_right.student_id = enrollments_right.student_id
RIGHT JOIN courses_right
  ON courses_right.course_id = enrollments_right.course_id
GROUP By courses_right.course_name;

--- 7
SELECT courses_right.category, AVG(enrollments_right.grade)
FROM enrollments_right
RIGHT JOIN students_right
  ON students_right.student_id = enrollments_right.student_id
RIGHT JOIN courses_right
  ON courses_right.course_id = enrollments_right.course_id
WHERE enrollments_right.status = 'completed'
GROUP BY courses_right.category;

--- 8
SELECT courses_right.course_name, COUNT(DISTINCT students_right.student_id)
FROM enrollments_right
RIGHT JOIN students_right
  ON students_right.student_id = enrollments_right.student_id
RIGHT JOIN courses_right
  ON courses_right.course_id = enrollments_right.course_id
GROUP BY courses_right.course_name;

--- 9
SELECT courses_right.category, COUNT(enrollments_right.enrollment_id)
FROM enrollments_right
RIGHT JOIN students_right
  ON students_right.student_id = enrollments_right.student_id
RIGHT JOIN courses_right
  ON courses_right.course_id = enrollments_right.course_id
GROUP BY courses_right.category
  HAVING COUNT(enrollments_right.enrollment_id) > 2;

--- 10
SELECT courses_right.course_name, students_right.name
FROM students_right
RIGHT JOIN enrollments_right
  ON students_right.student_id = enrollments_right.student_id
RIGHT JOIN courses_right
  ON courses_right.course_id = enrollments_right.course_id
GROUP BY courses_right.course_name
  HAVING COUNT(enrollments_right.enrollment_id) = 0;
