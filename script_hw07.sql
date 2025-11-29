-- 1
USE hw03;
SELECT id, date, YEAR(date) AS year, MONTH(date) AS month, DAY(date) as day
FROM orders;

-- 2
USE hw03;
SELECT id, date, DATE_ADD(date, INTERVAL 1 DAY) AS date_plus_one
FROM orders;

-- 3
USE hw03;
SELECT id, date,
    UNIX_TIMESTAMP(date) AS timestamp_seconds
FROM orders;

-- 4
USE hw03;
SELECT COUNT(*) AS rows_in_range
FROM orders
WHERE date BETWEEN '1996-07-10 00:00:00' AND '1996-10-08 00:00:00';

-- 5
USE hw03;
SELECT id, date, JSON_OBJECT ("id", id, "date", date) AS json_object
FROM orders;



