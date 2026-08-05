-- =====================================================
-- Employee Payroll Management System
-- File: 05_insert_employees.sql
-- =====================================================

USE employee_payroll;

INSERT INTO Employees
(first_name, last_name, gender, date_of_birth, email, phone, hire_date, department_id, designation_id, basic_salary)
VALUES
('Sandeep', 'Palle', 'Male', '2003-03-15', 'sandeep.palle@abctech.com', '9876500001', '2025-06-15', 1, 1, 50000.00),

('Rahul', 'Sharma', 'Male', '2001-07-20', 'rahul.sharma@abctech.com', '9876500002', '2024-02-10', 1, 2, 75000.00),

('Priya', 'Reddy', 'Female', '2002-11-05', 'priya.reddy@abctech.com', '9876500003', '2025-01-20', 2, 4, 45000.00),

('Arjun', 'Patel', 'Male', '2000-09-18', 'arjun.patel@abctech.com', '9876500004', '2023-08-01', 3, 5, 60000.00),

('Neha', 'Singh', 'Female', '2002-04-22', 'neha.singh@abctech.com', '9876500005', '2025-03-10', 4, 6, 40000.00),

('Kiran', 'Kumar', 'Male', '2001-12-10', 'kiran.kumar@abctech.com', '9876500006', '2024-07-05', 5, 7, 42000.00),

('Anjali', 'Verma', 'Female', '2003-01-14', 'anjali.verma@abctech.com', '9876500007', '2025-04-18', 1, 3, 55000.00),

('Vikram', 'Rao', 'Male', '2001-06-25', 'vikram.rao@abctech.com', '9876500008', '2024-09-15', 1, 8, 90000.00),

('Sneha', 'Iyer', 'Female', '2002-08-30', 'sneha.iyer@abctech.com', '9876500009', '2025-05-12', 3, 5, 60000.00),

('Manoj', 'Das', 'Male', '2000-10-08', 'manoj.das@abctech.com', '9876500010', '2023-11-25', 2, 4, 45000.00),

('Akhil', 'Reddy', 'Male', '2001-05-18', 'akhil.reddy@abctech.com', '9876500011', '2024-06-12', 1, 1, 50000.00),

('Divya', 'Nair', 'Female', '2002-02-14', 'divya.nair@abctech.com', '9876500012', '2025-02-18', 1, 3, 55000.00),

('Rohit', 'Gupta', 'Male', '2000-11-23', 'rohit.gupta@abctech.com', '9876500013', '2023-09-05', 1, 2, 75000.00),

('Pooja', 'Sharma', 'Female', '2002-07-08', 'pooja.sharma@abctech.com', '9876500014', '2025-01-08', 1, 1, 50000.00),

('Nikhil', 'Joshi', 'Male', '2001-03-27', 'nikhil.joshi@abctech.com', '9876500015', '2024-08-20', 1, 8, 90000.00),

('Meghana', 'Rao', 'Female', '2002-10-16', 'meghana.rao@abctech.com', '9876500016', '2025-03-15', 2, 4, 45000.00),

('Harish', 'Kumar', 'Male', '2000-12-30', 'harish.kumar@abctech.com', '9876500017', '2023-10-01', 2, 4, 45000.00),

('Anusha', 'Reddy', 'Female', '2003-04-12', 'anusha.reddy@abctech.com', '9876500018', '2025-06-01', 3, 5, 60000.00),

('Suresh', 'Patel', 'Male', '2001-09-10', 'suresh.patel@abctech.com', '9876500019', '2024-04-10', 3, 5, 60000.00),

('Kavya', 'Menon', 'Female', '2002-06-19', 'kavya.menon@abctech.com', '9876500020', '2025-05-20', 4, 6, 40000.00),

('Deepak', 'Yadav', 'Male', '2001-08-22', 'deepak.yadav@abctech.com', '9876500021', '2024-07-15', 4, 6, 40000.00),

('Ramesh', 'Naidu', 'Male', '2000-04-09', 'ramesh.naidu@abctech.com', '9876500022', '2023-06-18', 5, 7, 42000.00),

('Swathi', 'Krishna', 'Female', '2002-09-11', 'swathi.krishna@abctech.com', '9876500023', '2025-02-25', 5, 7, 42000.00),

('Ajay', 'Mishra', 'Male', '2001-01-30', 'ajay.mishra@abctech.com', '9876500024', '2024-11-05', 1, 1, 50000.00),

('Bhavana', 'Reddy', 'Female', '2003-02-21', 'bhavana.reddy@abctech.com', '9876500025', '2025-07-01', 1, 3, 55000.00);

-- =====================================================
-- Verify Employee Data
-- =====================================================

SELECT COUNT(*) AS total_employees
FROM Employees;

SELECT * FROM Employees;