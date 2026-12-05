
CREATE TABLE students_full (
    student_id INTEGER PRIMARY KEY,
    name TEXT,
    city TEXT,
    age INTEGER
);

CREATE TABLE courses_full (
    course_id INTEGER PRIMARY KEY,
    course_name TEXT,
    category TEXT,
    price INTEGER
);

CREATE TABLE enrollments_full (
    enrollment_id INTEGER PRIMARY KEY,
    student_id INTEGER,
    course_id INTEGER,
    grade REAL,
    status TEXT
);

INSERT INTO students_full VALUES
(1, 'Anna', 'Berlin', 19),
(2, 'Mark', 'Paris', 21),
(3, 'Sofia', 'Rome', 20),
(4, 'Daniel', 'Berlin', 22),
(5, 'Emma', 'Madrid', 18),
(6, 'Lucas', 'Paris', 23);

INSERT INTO courses_full VALUES
(101, 'Python Basics', 'Programming', 120),
(102, 'SQL Analytics', 'Data', 150),
(103, 'Statistics', 'Mathematics', 100),
(104, 'Data Engineering', 'Data', 200),
(105, 'Web Development', 'Programming', 130),
(106, 'Machine Learning', 'Data', 250);

INSERT INTO enrollments_full VALUES
(1, 1, 101, 92, 'completed'),
(2, 1, 102, 88, 'completed'),
(3, 2, 102, 76, 'completed'),
(4, 3, 103, 95, 'completed'),
(5, 7, 104, 81, 'completed'),
(6, 4, 107, 90, 'completed'),
(7, 2, 104, 0, 'cancelled');
