-- Write your PostgreSQL query statement below
WITH cte AS (
    SELECT
    id,
    recordDate,
    temperature,
    LAG(temperature) OVER(ORDER BY recordDate) AS prev,
    LAG(recordDate) OVER(ORDER BY recordDate) AS prev_d
    FROM Weather
)
SELECT
id
FROM cte
WHERE temperature > prev AND recordDate-prev_d = 1;