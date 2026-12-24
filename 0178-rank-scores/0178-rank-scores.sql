-- Write your PostgreSQL query statement below
WITH cte AS (
    SELECT 
    score,
    DENSE_RANK() OVER (ORDER BY score DESC) AS rank
    FROM Scores
)
SELECT 
score,
rank
FROM cte;
