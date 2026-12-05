
CREATE TABLE language_categories (
    category_id INTEGER PRIMARY KEY,
    category TEXT
);

CREATE TABLE time_periods (
    period_id INTEGER PRIMARY KEY,
    period TEXT
);

CREATE TABLE languages (
    language_id INTEGER PRIMARY KEY,
    language_name TEXT
);

INSERT INTO language_categories VALUES
(1, 'Literature'),
(2, 'News'),
(3, 'Poetry'),
(4, 'Folklore');

INSERT INTO time_periods VALUES
(1, '1900-1950'),
(2, '1951-2000'),
(3, '2001-2026');

INSERT INTO languages VALUES
(1, 'Ossetian'),
(2, 'Russian');
