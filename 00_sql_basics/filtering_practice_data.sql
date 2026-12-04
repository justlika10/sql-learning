
-- Dataset: University Students
-- Topic: Filtering Practice

CREATE TABLE university_students (
    name TEXT,
    city TEXT,
    major TEXT,
    age INTEGER,
    gpa REAL
);

INSERT INTO university_students (
    name,
    city,
    major,
    age,
    gpa
)
VALUES
('Anna', 'Berlin', 'Computer Science', 19, 3.8),
('Mark', 'Paris', 'Physics', 21, 3.4),
('Sofia', 'Rome', 'Mathematics', 20, 3.9),
('Daniel', 'Berlin', 'Computer Science', 22, 3.2),
('Emma', 'Paris', 'Mathematics', 19, 3.7),
('Lucas', 'Rome', 'Physics', 21, 3.6),
('Olivia', 'Berlin', 'Physics', 20, 3.9),
('Noah', 'Paris', 'Computer Science', 18, 3.1),
('Mia', 'Rome', 'Mathematics', 22, 3.3),
('James', 'Berlin', 'Mathematics', 20, 3.6),
('Lily', 'Paris', 'Physics', 21, 3.8),
('Alex', 'Rome', 'Computer Science', 19, 3.5);
