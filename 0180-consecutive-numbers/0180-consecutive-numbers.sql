-- Write your PostgreSQL query statement below
WITH cte AS (
    SELECT
    num,
    LAG(num,1) OVER(ORDER BY id) AS num1,
    LAG(num,2) OVER(ORDER BY id) AS num2
    FROM Logs
)

SELECT DISTINCT
num AS ConsecutiveNums
FROM cte
WHERE num = num1 AND num = num2;