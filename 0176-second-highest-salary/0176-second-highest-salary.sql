-- Write your PostgreSQL query statement below
WITH highest_salary AS(
    SELECT
    salary,
    DENSE_RANK() OVER(ORDER BY salary DESC) AS rank
    FROM Employee
)
SELECT 
MAX(salary) AS SecondHighestSalary
FROM highest_salary
WHERE rank = 2;