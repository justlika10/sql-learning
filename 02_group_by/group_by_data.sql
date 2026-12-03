--- 1
SELECT category
FROM website_visits
GROUP BY category
HAVING COUNT(category) > 3;

--- 2
SELECT country, SUM(duration_sec)
FROM website_visits
GROUP BY country
HAVING SUM(duration_sec) > 500;

--- 3
SELECT category
FROM website_visits
GROUP BY category
HAVING AVG(clicks) > 4;

--- 4
SELECT country
FROM website_visits
GROUP BY country
HAVING MAX(duration_sec) > 250;

--- 5
SELECT category
FROM website_visits
GROUP BY category
HAVING MIN(duration_sec) < 100;

--- 6
SELECT country
FROM website_visits
GROUP BY country
HAVING COUNT(category) > 3 AND AVG(duration_sec) < 200;

--- 7
SELECT country
FROM website_visits
WHERE duration_sec > 100
GROUP BY country
HAVING SUM(duration_sec) > 400;

--- 8
SELECT category
FROM website_visits
GROUP BY category
HAVING COUNT(category) > 3 AND SUM(clicks) > 20;

--- 9
SELECT country, COUNT(category), AVG(duration_sec)
FROM website_visits
GROUP BY country
HAVING COUNT(category) > 3
ORDER BY AVG(duration_sec) DESC;