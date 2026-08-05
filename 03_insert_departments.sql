-- =====================================================
-- Employee Payroll Management System
-- File: 03_insert_departments.sql
-- =====================================================

USE employee_payroll;

INSERT INTO Departments
(department_name, manager_name)
VALUES
('IT', 'Ravi Kumar'),
('HR', 'Priya Sharma'),
('Finance', 'Amit Verma'),
('Sales', 'Neha Reddy'),
('Marketing', 'Arjun Patel');

-- Verify Data
SELECT * FROM Departments;