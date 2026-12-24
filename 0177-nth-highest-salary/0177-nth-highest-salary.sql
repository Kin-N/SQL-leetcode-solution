CREATE OR REPLACE FUNCTION NthHighestSalary(N INT) RETURNS TABLE (Salary INT) AS $$
BEGIN
  RETURN QUERY (
    WITH ranked AS (
      SELECT
        e.salary AS sal,
        DENSE_RANK() OVER (ORDER BY e.salary DESC) AS rnk
      FROM Employee e
    )
    SELECT MAX(sal)
    FROM ranked
    WHERE rnk = N
  );
END;
$$ LANGUAGE plpgsql;