-- 04: Triggers, Transactions, Indexes, Constraints, ACID

-- TRIGGER: automatically logs salary changes to salary_audit
CREATE TRIGGER trg_LogSalaryChange
ON employees
AFTER UPDATE
AS
BEGIN
    INSERT INTO salary_audit (employee_id, old_salary, new_salary)
    SELECT i.id, d.salary, i.salary
    FROM inserted i
    JOIN deleted d ON i.id = d.id
    WHERE i.salary <> d.salary;
END;

-- Test it:
UPDATE employees SET salary = 95000 WHERE id = 1;
SELECT * FROM salary_audit;


-- TRANSACTION: demonstrates atomicity (ACID) — a salary transfer
-- between a raise and a deduction either both happen or neither does.
BEGIN TRANSACTION;

    UPDATE employees SET salary = salary + 5000 WHERE id = 3;
    UPDATE employees SET salary = salary - 5000 WHERE id = 4;

    -- If anything failed above, ROLLBACK would undo both updates,
    -- keeping the data Consistent even if one statement fails.
COMMIT TRANSACTION;
-- ROLLBACK TRANSACTION; -- would undo everything since BEGIN TRANSACTION


-- INDEX: speeds up lookups/filters on frequently queried columns
CREATE INDEX idx_employees_department_id ON employees(department_id);
CREATE INDEX idx_employees_salary ON employees(salary);

-- CONSTRAINTS: enforce data integrity at the database level
ALTER TABLE employees ADD CONSTRAINT chk_salary_positive CHECK (salary > 0);
ALTER TABLE employees ALTER COLUMN name VARCHAR(50) NOT NULL;

/*
  ACID PROPERTIES (reference notes, not executable):
  - Atomicity:   the transaction above either fully commits or fully rolls back
  - Consistency: constraints (chk_salary_positive, FKs) keep data valid
  - Isolation:   concurrent transactions don't see each other's uncommitted changes
  - Durability:  once COMMIT succeeds, the change survives a crash/restart

  NORMALIZATION (reference notes):
  - This schema is already in 3NF: departments and employees are separate
    tables (no repeating department name/location inside employees),
    and every non-key column depends only on the primary key.
*/
