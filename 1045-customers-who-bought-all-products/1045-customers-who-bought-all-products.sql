-- Write your PostgreSQL query statement below
WITH cte AS (
    SELECT
    customer_id,
    COUNT(DISTINCT product_key) AS cnt_cus
    FROM Customer
    GROUP BY customer_id
), cte2 AS (
    SELECT
    COUNT(*) AS cnt_product 
    FROM Product
)
SELECT
customer_id
FROM cte
CROSS JOIN cte2 WHERE cnt_cus = cnt_product;