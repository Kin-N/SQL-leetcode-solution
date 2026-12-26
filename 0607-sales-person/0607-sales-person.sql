-- Write your PostgreSQL query statement below
WITH cte AS (
    SELECT
    o.com_id,
    o.sales_id AS red_id
    FROM Orders o 
    JOIN Company c ON c.com_id = o.com_id
    WHERE c.name = 'RED'
)
SELECT
s.name
FROM SalesPerson s
LEFT JOIN cte ON s.sales_id = cte.red_id
WHERE cte.red_id IS NULL;
