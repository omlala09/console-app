-- Schema & seed data for the Advanced SQL showcase.
-- Written for SQL Server syntax (T-SQL) since it demonstrates the widest
-- range of features (stored procs, triggers, functions). Minor tweaks
-- needed for MySQL/PostgreSQL — noted inline where relevant.

CREATE TABLE departments (
    id INT PRIMARY KEY,
    name VARCHAR(50),
    location VARCHAR(50)
);

CREATE TABLE employees (
    id INT PRIMARY KEY,
    name VARCHAR(50),
    department_id INT,
    salary DECIMAL(10, 2),
    hire_date DATE,
    FOREIGN KEY (department_id) REFERENCES departments(id)
);

CREATE TABLE salary_audit (
    id INT IDENTITY(1,1) PRIMARY KEY,
    employee_id INT,
    old_salary DECIMAL(10, 2),
    new_salary DECIMAL(10, 2),
    changed_at DATETIME DEFAULT GETDATE()
);

INSERT INTO departments VALUES
(1, 'Engineering', 'Delhi'),
(2, 'Sales', 'Mumbai'),
(3, 'HR', 'Delhi'),
(4, 'Marketing', 'Bangalore');

INSERT INTO employees VALUES
(1, 'Aarav', 1, 85000, '2021-03-15'),
(2, 'Diya', 1, 92000, '2020-07-01'),
(3, 'Kabir', 2, 60000, '2022-01-10'),
(4, 'Meera', 2, 65000, '2019-11-20'),
(5, 'Vihaan', 3, 55000, '2023-02-28'),
(6, 'Ishaan', 4, 70000, '2021-09-05'),
(7, 'Ananya', 1, 78000, '2022-06-18'),
(8, 'Rohan', 3, 58000, '2020-04-12');
