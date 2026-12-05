--- Task 1
SELECT * 
FROM transport;
--- Task 2
SELECT route_id, stop_name 
FROM transport;

--- Task 3
SELECT *
FROM transport
WHERE delay_min > 10;

--- Task 4
SELECT *
FROM transport
WHERE passengers <= 20;

--- Task 5
SELECT *
FROM transport
WHERE route_id = 'R1';

--- Task 6
SELECT route_id
FROM transport
WHERE passengers > 25 AND delay_min > 10;

--- Task 7
SELECT route_id
FROM transport
WHERE route_id = 'R2' OR passengers > 30;

--- Task 8
SELECT *
FROM transport
WHERE NOT route_id = 'R1';

---Task 9
SELECT *
FROM transport
WHERE delay_min > 8 AND delay_min <= 18 AND passengers > 20;

---Task  10
SELECT route_id, stop_name, MAX(passengers)
FROM transport
WHERE passengers = (SELECT MAX(passengers) FROM transport)
ORDER BY passengers DESC
LIMIT 3;
