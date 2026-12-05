--- 1
SELECT students_full.name, enrollments_full.enrollment_id
FROM students_full
FULL OUTER JOIN enrollments_full
  ON students_full.student_id = enrollments_full.student_id;

--- 2
SELECT courses_full.course_name, enrollments_full.grade
FROM courses_full
FULL OUTER JOIN enrollments_full
  ON courses_full.course_id = enrollments_full.course_id;

--- 3
SELECT students_full.name,
  courses_full.course_name, 
  enrollments_full.grade,
  enrollments_full.status
FROM courses_full
FULL OUTER JOIN enrollments_full
  ON courses_full.course_id = enrollments_full.course_id
FULL OUTER JOIN students_full
  ON enrollments_full.student_id = students_full.student_id;

--- 4
SELECT students_full.name, COUNT(enrollments_full.enrollment_id)
FROM students_full
FULL OUTER JOIN enrollments_full
  ON enrollments_full.student_id = students_full.student_id
GROUP BY students_full.name
  HAVING COUNT(enrollments_full.enrollment_id) = 0;

--- 5 
SELECT enrollments_full.enrollment_id, students_full.name
  FROM enrollments_full
FULL OUTER JOIN students_full
  ON enrollments_full.student_id = students_full.student_id
GROUP BY enrollments_full.enrollment_id
  HAVING students_full.name IS NULL;

--- 6
SELECT courses_full.course_name, courses_full.category
FROM courses_full
FULL OUTER JOIN enrollments_full
  ON enrollments_full.course_id = courses_full.course_id
GROUP BY courses_full.course_name
  HAVING COUNT(enrollments_full.enrollment_id) = 0;

--- 7
SELECT courses_full.course_name, COUNT(enrollments_full.enrollment_id)
FROM courses_full
FULL OUTER JOIN enrollments_full
  ON enrollments_full.course_id = courses_full.course_id
GROUP BY courses_full.course_name;

--- 8
SELECT courses_full.category, AVG(enrollments_full.grade)
FROM courses_full
FULL OUTER JOIN enrollments_full
  ON enrollments_full.course_id = courses_full.course_id
WHERE enrollments_full.status = 'completed'
GROUP BY courses_full.category;

--- 9
SELECT courses_full.category,COUNT(enrollments_full.enrollment_id)
FROM courses_full
FULL OUTER JOIN enrollments_full
  ON enrollments_full.course_id = courses_full.course_id
GROUP BY courses_full.category
  HAVING COUNT(enrollments_full.enrollment_id) > 2;

---10
SELECT CASE
        WHEN students_full.name IS NULL THEN 'No student'
        ELSE students_full.name
    END AS student_name,

    CASE
        WHEN courses_full.course_name IS NULL THEN 'No course'
        ELSE courses_full.course_name
    END AS course_name,

    enrollments_full.grade,
    enrollments_full.status
FROM students_full
FULL OUTER JOIN enrollments_full
  ON students_full.student_id = enrollments_full.student_id
FULL OUTER JOIN courses_full
  ON courses_full.course_id = enrollments_full.course_id;