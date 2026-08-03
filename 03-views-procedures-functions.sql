-- 03: Views, Stored Procedures, Functions

-- VIEW: a saved, reusable query
CREATE VIEW vw_EmployeeDetails AS
SELECT e.id, e.name, e.salary, d.name AS department_name, d.location
FROM employees e
JOIN departments d ON e.department_id = d.id;

-- Usage:
SELECT * FROM vw_EmployeeDetails WHERE location = 'Delhi';


-- STORED PROCEDURE: encapsulates reusable logic + parameters
CREATE PROCEDURE sp_GetEmployeesByDepartment
    @DepartmentId INT
AS
BEGIN
    SELECT name, salary, hire_date
    FROM employees
    WHERE department_id = @DepartmentId
    ORDER BY salary DESC;
END;

-- Usage:
EXEC sp_GetEmployeesByDepartment @DepartmentId = 1;


-- FUNCTION: reusable scalar computation
CREATE FUNCTION fn_AnnualBonus (@Salary DECIMAL(10,2))
RETURNS DECIMAL(10,2)
AS
BEGIN
    RETURN @Salary * 0.10; -- 10% annual bonus
END;

-- Usage:
SELECT name, salary, dbo.fn_AnnualBonus(salary) AS bonus
FROM employees;
