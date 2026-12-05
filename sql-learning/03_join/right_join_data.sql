
-- Dataset: Students, Courses and Enrollments
-- Topic: RIGHT JOIN

CREATE TABLE students_right (
    student_id INTEGER PRIMARY KEY,
    name TEXT,
    city TEXT
);

CREATE TABLE courses_right (
    course_id INTEGER PRIMARY KEY,
    course_name TEXT,
    category TEXT,
    price INTEGER
);

CREATE TABLE enrollments_right (
    enrollment_id INTEGER PRIMARY KEY,
    student_id INTEGER,
    course_id INTEGER,
    grade REAL,
    status TEXT
);

INSERT INTO students_right VALUES
(1, 'Anna', 'Berlin'),
(2, 'Mark', 'Paris'),
(3, 'Sofia', 'Rome'),
(4, 'Daniel', 'Berlin'),
(5, 'Emma', 'Madrid'),
(6, 'Lucas', 'Paris');

INSERT INTO courses_right VALUES
(101, 'Python Basics', 'Programming', 120),
(102, 'SQL Analytics', 'Data', 150),
(103, 'Statistics', 'Mathematics', 100),
(104, 'Data Engineering', 'Data', 200),
(105, 'Web Development', 'Programming', 130),
(106, 'Machine Learning', 'Data', 250);

INSERT INTO enrollments_right VALUES
(1, 1, 101, 92, 'completed'),
(2, 1, 102, 88, 'completed'),
(3, 2, 102, 76, 'completed'),
(4, 3, 103, 95, 'completed'),
(5, 3, 104, 87, 'completed'),
(6, 2, 105, 84, 'completed'),
(7, 7, 101, 81, 'completed'),
(8, 8, 104, 90, 'completed'),
(9, 4, 106, 0, 'cancelled'),
(10, 5, 103, 89, 'completed');

