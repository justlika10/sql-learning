--- 1
SELECT language_categories.category, time_periods.period
FROM language_categories
CROSS JOIN time_periods;

--- 2
SELECT languages.language_name, language_categories.category
FROM language_categories
CROSS JOIN languages;

--- 3
SELECT languages.language_name, language_categories.category, time_periods.period
FROM language_categories
CROSS JOIN languages
CROSS JOIN time_periods;

--- 4
SELECT COUNT(*) AS all_combinations
FROM language_categories
CROSS JOIN time_periods;

--- 5
SELECT COUNT(*)
FROM language_categories
CROSS JOIN languages
CROSS JOIN time_periods;

--- 6.1
SELECT languages.language_name, time_periods.period
FROM languages
CROSS JOIN time_periods
ORDER BY languages.language_name;
--- 6.2
SELECT time_periods.period, languages.language_name
FROM time_periods
CROSS JOIN languages
ORDER BY time_periods.period;

--- 7
SELECT language_categories.category, time_periods.period
FROM language_categories
CROSS JOIN time_periods
WHERE  CAST(SUBSTR(time_periods.period, 1, 4) AS INTEGER) > 1950;

--- 8
SELECT languages.language_name, language_categories.category
FROM language_categories
CROSS JOIN languages
WHERE language_categories.category = 'Literature' OR language_categories.category = 'Poetry';

--- 9
SELECT languages.language_name, COUNT(*)
FROM language_categories
CROSS JOIN languages
GROUP BY languages.language_name;

--- 10
SELECT COUNT(*)
FROM languages
CROSS JOIN language_categories
CROSS JOIN time_periods;