-- Write your PostgreSQL query statement below
WITH cte AS (
  SELECT
    tiv_2016,
    COUNT(*) OVER (PARTITION BY tiv_2015)    AS cnt_2015,
    COUNT(*) OVER (PARTITION BY lat, lon)    AS cnt_city
  FROM Insurance
)
SELECT ROUND(SUM(tiv_2016)::numeric, 2) AS tiv_2016
FROM cte
WHERE cnt_2015 > 1
  AND cnt_city = 1;