-- =====================================================
-- Employee Payroll Management System
-- File: 08_views.sql
-- Purpose: Create reusable views for reporting
-- =====================================================

USE employee_payroll;

-- =====================================================
-- View 1 : Employee Details
-- =====================================================

CREATE OR REPLACE VIEW EmployeeDetails AS
SELECT
    e.employee_id,
    CONCAT(e.first_name,' ',e.last_name) AS employee_name,
    d.department_name,
    dg.designation_name,
    e.basic_salary,
    e.email,
    e.phone,
    e.hire_date
FROM Employees e
JOIN Departments d
    ON e.department_id = d.department_id
JOIN Designations dg
    ON e.designation_id = dg.designation_id;


-- =====================================================
-- View 2 : Attendance Summary
-- =====================================================

CREATE OR REPLACE VIEW AttendanceSummary AS
SELECT
    employee_id,
    COUNT(*) AS total_days,
    SUM(status='Present') AS present_days,
    SUM(status='Absent') AS absent_days,
    SUM(status='Leave') AS leave_days
FROM Attendance
GROUP BY employee_id;


-- =====================================================
-- View 3 : Payroll Report
-- =====================================================

CREATE OR REPLACE VIEW PayrollReport AS
SELECT
    p.payroll_id,
    CONCAT(e.first_name,' ',e.last_name) AS employee_name,
    d.department_name,
    dg.designation_name,
    p.payroll_month,
    e.basic_salary,
    p.bonus,
    p.deductions,
    p.net_salary
FROM Payroll p
JOIN Employees e
    ON p.employee_id = e.employee_id
JOIN Departments d
    ON e.department_id = d.department_id
JOIN Designations dg
    ON e.designation_id = dg.designation_id;


-- =====================================================
-- View 4 : Department Salary Summary
-- =====================================================

CREATE OR REPLACE VIEW DepartmentSalarySummary AS
SELECT
    d.department_name,
    COUNT(e.employee_id) AS total_employees,
    AVG(e.basic_salary) AS average_salary,
    MIN(e.basic_salary) AS minimum_salary,
    MAX(e.basic_salary) AS maximum_salary
FROM Departments d
LEFT JOIN Employees e
    ON d.department_id = e.department_id
GROUP BY d.department_name;


-- =====================================================
-- View 5 : Employee Attendance Report
-- =====================================================

CREATE OR REPLACE VIEW EmployeeAttendanceReport AS
SELECT
    CONCAT(e.first_name,' ',e.last_name) AS employee_name,
    d.department_name,
    a.attendance_date,
    a.status
FROM Attendance a
JOIN Employees e
    ON a.employee_id = e.employee_id
JOIN Departments d
    ON e.department_id = d.department_id;


-- =====================================================
-- Verification Queries
-- =====================================================

-- Employee Details
SELECT * FROM EmployeeDetails;

-- Attendance Summary
SELECT * FROM AttendanceSummary;

-- Payroll Report
SELECT * FROM PayrollReport;

-- Department Salary Summary
SELECT * FROM DepartmentSalarySummary;

-- Employee Attendance Report
SELECT * FROM EmployeeAttendanceReport;