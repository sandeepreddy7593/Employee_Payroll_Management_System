-- =====================================================
-- Employee Payroll Management System
-- File: 04_insert_designations.sql
-- =====================================================

USE employee_payroll;

INSERT INTO Designations
(designation_name)
VALUES
('Software Engineer'),
('Senior Software Engineer'),
('Data Analyst'),
('HR Executive'),
('Finance Analyst'),
('Sales Executive'),
('Marketing Executive'),
('Team Lead');

-- Verify Data
SELECT * FROM Designations;