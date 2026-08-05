-- =====================================================
-- Employee Payroll Management System
-- File: 09_triggers.sql
-- Purpose: Database Triggers
-- =====================================================

USE employee_payroll;

-- =====================================================
-- Trigger 1
-- Prevent Negative Net Salary
-- =====================================================

DROP TRIGGER IF EXISTS before_payroll_insert;

DELIMITER $$

CREATE TRIGGER before_payroll_insert
BEFORE INSERT ON Payroll
FOR EACH ROW
BEGIN
    IF NEW.net_salary < 0 THEN
        SIGNAL SQLSTATE '45000'
        SET MESSAGE_TEXT = 'Net Salary cannot be negative';
    END IF;
END$$

DELIMITER ;

-- =====================================================
-- Trigger 2
-- Prevent Future Hire Date
-- =====================================================

DROP TRIGGER IF EXISTS before_employee_insert;

DELIMITER $$

CREATE TRIGGER before_employee_insert
BEFORE INSERT ON Employees
FOR EACH ROW
BEGIN
    IF NEW.hire_date > CURDATE() THEN
        SIGNAL SQLSTATE '45000'
        SET MESSAGE_TEXT = 'Hire date cannot be in the future';
    END IF;
END$$

DELIMITER ;

-- =====================================================
-- Verification Queries
-- =====================================================

-- Test Trigger 1
-- Expected: Error - Net Salary cannot be negative

/*
INSERT INTO Payroll
(employee_id, payroll_month, bonus, deductions, net_salary)
VALUES
(1, '2026-10-01', 1000, 60000, -9000);
*/

-- Test Trigger 2
-- Expected: Error - Hire date cannot be in the future

/*
INSERT INTO Employees
(first_name, last_name, gender, date_of_birth, email, phone,
hire_date, department_id, designation_id, basic_salary)
VALUES
('Test', 'Employee', 'Male', '2001-01-01',
'test@test.com', '9999999999',
'2030-01-01', 1, 1, 50000);
*/
