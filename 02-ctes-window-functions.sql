-- 02: CTEs & Window Functions

-- CTE: readable, named temporary result set
WITH DeptAvgSalary AS (
    SELECT department_id, AVG(salary) AS avg_salary
    FROM employees
    GROUP BY department_id
)
SELECT e.name, e.salary, d.avg_salary
FROM employees e
JOIN DeptAvgSalary d ON e.department_id = d.department_id
WHERE e.salary > d.avg_salary;

-- Recursive CTE example: generate a number sequence 1-10
WITH NumberSeries AS (
    SELECT 1 AS n
    UNION ALL
    SELECT n + 1 FROM NumberSeries WHERE n < 10
)
SELECT n FROM NumberSeries;

-- Window Functions: rank employees by salary within each department
SELECT
    name,
    department_id,
    salary,
    RANK() OVER (PARTITION BY department_id ORDER BY salary DESC) AS salary_rank,
    ROW_NUMBER() OVER (PARTITION BY department_id ORDER BY salary DESC) AS row_num,
    LAG(salary) OVER (PARTITION BY department_id ORDER BY hire_date) AS prev_hire_salary,
    SUM(salary) OVER (PARTITION BY department_id) AS dept_total_salary
FROM employees;
