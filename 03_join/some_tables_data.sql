
-- Dataset: Students and Courses
-- Topic: INNER JOIN Practice

CREATE TABLE students (
    student_id INTEGER PRIMARY KEY,
    name TEXT,
    city TEXT,
    age INTEGER
);

CREATE TABLE courses (
    course_id INTEGER PRIMARY KEY,
    course_name TEXT,
    category TEXT,
    price INTEGER
);

CREATE TABLE enrollments (
    enrollment_id INTEGER PRIMARY KEY,
    student_id INTEGER,
    course_id INTEGER,
    grade REAL,
    status TEXT
);

INSERT INTO students VALUES
(1, 'Anna', 'Berlin', 19),
(2, 'Mark', 'Paris', 21),
(3, 'Sofia', 'Rome', 20),
(4, 'Daniel', 'Berlin', 22),
(5, 'Emma', 'Madrid', 18),
(6, 'Lucas', 'Paris', 23),
(7, 'Olivia', 'Rome', 20),
(8, 'Noah', 'Berlin', 19);

INSERT INTO courses VALUES
(101, 'Python Basics', 'Programming', 120),
(102, 'SQL for Analytics', 'Data', 150),
(103, 'Statistics', 'Mathematics', 100),
(104, 'Data Engineering', 'Data', 200),
(105, 'Web Development', 'Programming', 130),
(106, 'Linear Algebra', 'Mathematics', 110);

INSERT INTO enrollments VALUES
(1, 1, 101, 92, 'completed'),
(2, 1, 102, 88, 'completed'),
(3, 1, 104, 95, 'completed'),
(4, 2, 102, 76, 'completed'),
(5, 2, 103, 81, 'completed'),
(6, 3, 101, 85, 'completed'),
(7, 3, 105, 90, 'completed'),
(8, 4, 104, 72, 'completed'),
(9, 4, 102, 68, 'completed'),
(10, 5, 103, 94, 'completed'),
(11, 5, 106, 89, 'completed'),
(12, 6, 101, 55, 'completed'),
(13, 6, 104, 61, 'completed'),
(14, 7, 102, 97, 'completed'),
(15, 7, 103, 93, 'completed'),
(16, 8, 105, 84, 'completed'),
(17, 8, 101, 79, 'completed'),
(18, 2, 104, 0, 'cancelled'),
(19, 6, 102, 0, 'cancelled'),
(20, 3, 104, 87, 'completed');
