-- =====================================================
-- Employee Payroll Management System
-- File: 10_indexes.sql
-- Purpose: Create indexes to improve query performance
-- =====================================================

USE employee_payroll;

-- =====================================================
-- Index 1
-- Improve department-based searches and joins
-- =====================================================

CREATE INDEX idx_department
ON Employees(department_id);

-- =====================================================
-- Index 2
-- Improve payroll month filtering
-- =====================================================

CREATE INDEX idx_payroll_month
ON Payroll(payroll_month);

-- =====================================================
-- Index 3
-- Improve attendance date searches
-- =====================================================

CREATE INDEX idx_attendance_date
ON Attendance(attendance_date);

-- =====================================================
-- Verify Indexes
-- =====================================================

SHOW INDEX FROM Employees;

SHOW INDEX FROM Payroll;

SHOW INDEX FROM Attendance;