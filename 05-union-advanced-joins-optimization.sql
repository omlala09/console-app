-- 05: UNION / UNION ALL, Advanced Joins, Query Optimization

-- UNION: combines results, removes duplicates
SELECT name, 'Employee' AS type FROM employees WHERE department_id = 1
UNION
SELECT name, 'Department' AS type FROM departments WHERE id = 1;

-- UNION ALL: combines results, KEEPS duplicates (faster — no dedup step)
SELECT name FROM employees WHERE salary > 80000
UNION ALL
SELECT name FROM employees WHERE department_id = 1;


-- Advanced joins
-- FULL OUTER JOIN: all employees + all departments, matched where possible
SELECT e.name, d.name AS department_name
FROM employees e
FULL OUTER JOIN departments d ON e.department_id = d.id;

-- SELF JOIN: compare employees within the same department
SELECT e1.name AS employee1, e2.name AS employee2, e1.department_id
FROM employees e1
JOIN employees e2
    ON e1.department_id = e2.department_id AND e1.id < e2.id;

-- CROSS JOIN: every employee paired with every department (Cartesian product)
SELECT e.name, d.name AS department_name
FROM employees e
CROSS JOIN departments d;


-- Query optimization notes (reference):
-- 1. The idx_employees_department_id index (see 04) speeds up this join:
SELECT e.name, d.name FROM employees e JOIN departments d ON e.department_id = d.id;

-- 2. Prefer EXISTS over IN for large subqueries when only checking existence.
-- 3. Avoid SELECT * in production queries — fetch only needed columns.
-- 4. Use EXPLAIN / EXECUTION PLAN to see whether an index is actually being used:
--    (SQL Server: SET SHOWPLAN_ALL ON;  MySQL/Postgres: EXPLAIN <query>;)
