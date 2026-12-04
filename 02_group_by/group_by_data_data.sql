
-- Dataset: Website Visits
-- Topic: GROUP BY and HAVING

CREATE TABLE website_visits (
    visit_id INTEGER,
    page TEXT,
    category TEXT,
    country TEXT,
    duration_sec INTEGER,
    clicks INTEGER
);

INSERT INTO website_visits (
    visit_id, page, category, country, duration_sec, clicks
)
VALUES
(1, 'Home', 'Main', 'Germany', 120, 4),
(2, 'Products', 'Shopping', 'France', 240, 8),
(3, 'About', 'Main', 'Germany', 90, 2),
(4, 'Laptop', 'Shopping', 'Poland', 300, 10),
(5, 'Contact', 'Support', 'France', 60, 1),
(6, 'Phone', 'Shopping', 'Germany', 180, 6),
(7, 'FAQ', 'Support', 'Poland', 150, 3),
(8, 'Home', 'Main', 'France', 200, 5),
(9, 'Tablet', 'Shopping', 'Germany', 270, 9),
(10, 'Contact', 'Support', 'Germany', 80, 2),
(11, 'Laptop', 'Shopping', 'France', 360, 12),
(12, 'About', 'Main', 'Poland', 110, 3),
(13, 'FAQ', 'Support', 'Germany', 130, 4),
(14, 'Phone', 'Shopping', 'Poland', 210, 7),
(15, 'Home', 'Main', 'Germany', 160, 5);
