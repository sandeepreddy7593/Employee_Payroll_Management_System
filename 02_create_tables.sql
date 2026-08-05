-- =====================================================
-- Employee Payroll Management System
-- File: 02_create_tables.sql
-- =====================================================

USE employee_payroll;

-- =====================================================
-- 1. Departments Table
-- =====================================================

CREATE TABLE Departments (
    department_id INT AUTO_INCREMENT PRIMARY KEY,
    department_name VARCHAR(50) NOT NULL,
    manager_name VARCHAR(100)
);

-- =====================================================
-- 2. Designations Table
-- =====================================================

CREATE TABLE Designations (
    designation_id INT AUTO_INCREMENT PRIMARY KEY,
    designation_name VARCHAR(100) NOT NULL UNIQUE
);

-- =====================================================
-- 3. Employees Table
-- =====================================================

CREATE TABLE Employees (
    employee_id INT AUTO_INCREMENT PRIMARY KEY,
    first_name VARCHAR(50) NOT NULL,
    last_name VARCHAR(50) NOT NULL,
    gender ENUM('Male','Female','Other') NOT NULL,
    date_of_birth DATE NOT NULL,
    email VARCHAR(100) NOT NULL UNIQUE,
    phone VARCHAR(15) UNIQUE,
    hire_date DATE NOT NULL,
    department_id INT NOT NULL,
    designation_id INT,
    basic_salary DECIMAL(10,2) NOT NULL,

    CONSTRAINT fk_department
        FOREIGN KEY (department_id)
        REFERENCES Departments(department_id),

    CONSTRAINT fk_designation
        FOREIGN KEY (designation_id)
        REFERENCES Designations(designation_id)
);

-- =====================================================
-- 4. Attendance Table
-- =====================================================

CREATE TABLE Attendance (
    attendance_id INT AUTO_INCREMENT PRIMARY KEY,
    employee_id INT NOT NULL,
    attendance_date DATE NOT NULL,
    status ENUM('Present','Absent','Leave') NOT NULL,

    CONSTRAINT fk_attendance_employee
        FOREIGN KEY (employee_id)
        REFERENCES Employees(employee_id),

    CONSTRAINT unique_attendance
        UNIQUE(employee_id, attendance_date)
);

-- =====================================================
-- 5. Payroll Table
-- =====================================================

CREATE TABLE Payroll (
    payroll_id INT AUTO_INCREMENT PRIMARY KEY,
    employee_id INT NOT NULL,
    payroll_month DATE NOT NULL,
    bonus DECIMAL(10,2) DEFAULT 0,
    deductions DECIMAL(10,2) DEFAULT 0,
    net_salary DECIMAL(10,2) NOT NULL,

    CONSTRAINT fk_payroll_employee
        FOREIGN KEY (employee_id)
        REFERENCES Employees(employee_id)
);