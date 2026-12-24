-- Write your PostgreSQL query statement below
WITH cte AS (
    SELECT 
    player_id,
    event_date AS d,
    LAG(event_date) OVER(PARTITION BY player_id ORDER BY event_date) AS prev,
    ROW_NUMBER() OVER(PARTITION BY player_id ORDER BY event_date) AS rnk
    FROM Activity
)
SELECT 
ROUND(1.0* SUM(CASE WHEN rnk = 2 AND d - prev = 1 THEN 1 ELSE 0 END)/COUNT( DISTINCT player_id),2) AS fraction
FROM cte;