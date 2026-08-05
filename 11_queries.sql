-- =====================================================
-- Employee Payroll Management System
-- File: 11_queries.sql
-- Purpose: SQL Interview Practice Queries
-- =====================================================

USE employee_payroll;

-- =====================================================
-- BASIC QUERIES
-- =====================================================

-- Query 1
-- Display all employees

SELECT *
FROM Employees;


-- Query 2
-- Display employee names with department names

SELECT
    CONCAT(e.first_name,' ',e.last_name) AS employee_name,
    d.department_name
FROM Employees e
JOIN Departments d
ON e.department_id = d.department_id;


-- Query 3
-- Display employees earning more than ₹50,000

SELECT
    employee_id,
    first_name,
    last_name,
    basic_salary
FROM Employees
WHERE basic_salary > 50000;


-- Query 4
-- Display employees hired after 2024

SELECT
    employee_id,
    first_name,
    hire_date
FROM Employees
WHERE hire_date > '2024-12-31';


-- Query 5
-- Display employees from the IT department

SELECT
    CONCAT(e.first_name,' ',e.last_name) AS employee_name
FROM Employees e
JOIN Departments d
ON e.department_id = d.department_id
WHERE d.department_name='IT';


-- Query 6
-- Display employees ordered by salary (Highest First)

SELECT
    first_name,
    basic_salary
FROM Employees
ORDER BY basic_salary DESC;


-- Query 7
-- Display the Top 5 highest-paid employees

SELECT
    first_name,
    basic_salary
FROM Employees
ORDER BY basic_salary DESC
LIMIT 5;


-- Query 8
-- Count total employees

SELECT COUNT(*) AS total_employees
FROM Employees;


-- Query 9
-- Display unique designations

SELECT DISTINCT designation_name
FROM Designations;


-- Query 10
-- Display employees hired in 2025

SELECT
    first_name,
    hire_date
FROM Employees
WHERE YEAR(hire_date)=2025;


-- =====================================================
-- JOIN QUERIES
-- =====================================================

-- Query 11
-- Display employee name, department, designation and salary

SELECT
    CONCAT(e.first_name,' ',e.last_name) AS employee_name,
    d.department_name,
    dg.designation_name,
    e.basic_salary
FROM Employees e
JOIN Departments d
ON e.department_id = d.department_id
JOIN Designations dg
ON e.designation_id = dg.designation_id;


-- Query 12
-- Display employee payroll details

SELECT
    CONCAT(e.first_name,' ',e.last_name) AS employee_name,
    p.payroll_month,
    p.bonus,
    p.deductions,
    p.net_salary
FROM Payroll p
JOIN Employees e
ON p.employee_id = e.employee_id
ORDER BY employee_name, payroll_month;


-- Query 13
-- Display attendance details with employee names

SELECT
    CONCAT(e.first_name,' ',e.last_name) AS employee_name,
    a.attendance_date,
    a.status
FROM Attendance a
JOIN Employees e
ON a.employee_id = e.employee_id
ORDER BY employee_name, attendance_date;


-- Query 14
-- Display department-wise employee count

SELECT
    d.department_name,
    COUNT(e.employee_id) AS total_employees
FROM Departments d
LEFT JOIN Employees e
ON d.department_id = e.department_id
GROUP BY d.department_name;


-- Query 15
-- Display average salary by department

SELECT
    d.department_name,
    ROUND(AVG(e.basic_salary),2) AS average_salary
FROM Departments d
JOIN Employees e
ON d.department_id = e.department_id
GROUP BY d.department_name;


-- Query 16
-- Display highest salary in each department

SELECT
    d.department_name,
    MAX(e.basic_salary) AS highest_salary
FROM Departments d
JOIN Employees e
ON d.department_id = e.department_id
GROUP BY d.department_name;


-- Query 17
-- Display employees who received a bonus greater than ₹3000

SELECT
    CONCAT(e.first_name,' ',e.last_name) AS employee_name,
    p.payroll_month,
    p.bonus
FROM Payroll p
JOIN Employees e
ON p.employee_id = e.employee_id
WHERE p.bonus > 3000;


-- Query 18
-- Display total payroll amount by month

SELECT
    payroll_month,
    SUM(net_salary) AS total_payroll
FROM Payroll
GROUP BY payroll_month
ORDER BY payroll_month;


-- Query 19
-- Display employee attendance summary

SELECT
    CONCAT(e.first_name,' ',e.last_name) AS employee_name,
    SUM(a.status='Present') AS present_days,
    SUM(a.status='Absent') AS absent_days,
    SUM(a.status='Leave') AS leave_days
FROM Attendance a
JOIN Employees e
ON a.employee_id = e.employee_id
GROUP BY e.employee_id;


-- Query 20
-- Display employees with department managers

SELECT
    CONCAT(e.first_name,' ',e.last_name) AS employee_name,
    d.department_name,
    d.manager_name
FROM Employees e
JOIN Departments d
ON e.department_id = d.department_id;


-- =====================================================
-- AGGREGATE & HAVING QUERIES
-- =====================================================

-- Query 21
-- Display the total salary paid to all employees

SELECT
    SUM(basic_salary) AS total_salary
FROM Employees;


-- Query 22
-- Display the average salary of all employees

SELECT
    ROUND(AVG(basic_salary),2) AS average_salary
FROM Employees;


-- Query 23
-- Display the minimum and maximum salary

SELECT
    MIN(basic_salary) AS minimum_salary,
    MAX(basic_salary) AS maximum_salary
FROM Employees;


-- Query 24
-- Display the total number of employees in each designation

SELECT
    dg.designation_name,
    COUNT(e.employee_id) AS total_employees
FROM Employees e
JOIN Designations dg
ON e.designation_id = dg.designation_id
GROUP BY dg.designation_name;


-- Query 25
-- Display departments having more than 3 employees

SELECT
    d.department_name,
    COUNT(e.employee_id) AS total_employees
FROM Departments d
JOIN Employees e
ON d.department_id = e.department_id
GROUP BY d.department_name
HAVING COUNT(e.employee_id) > 3;


-- Query 26
-- Display departments with an average salary greater than ₹50,000

SELECT
    d.department_name,
    ROUND(AVG(e.basic_salary),2) AS average_salary
FROM Departments d
JOIN Employees e
ON d.department_id = e.department_id
GROUP BY d.department_name
HAVING AVG(e.basic_salary) > 50000;


-- Query 27
-- Display the total bonus paid in each month

SELECT
    payroll_month,
    SUM(bonus) AS total_bonus
FROM Payroll
GROUP BY payroll_month
ORDER BY payroll_month;


-- Query 28
-- Display the total deductions in each month

SELECT
    payroll_month,
    SUM(deductions) AS total_deductions
FROM Payroll
GROUP BY payroll_month
ORDER BY payroll_month;


-- Query 29
-- Display the average net salary for each month

SELECT
    payroll_month,
    ROUND(AVG(net_salary),2) AS average_net_salary
FROM Payroll
GROUP BY payroll_month
ORDER BY payroll_month;


-- Query 30
-- Display the total Present, Absent and Leave records

SELECT
    status,
    COUNT(*) AS total_records
FROM Attendance
GROUP BY status;


-- =====================================================
-- SUBQUERIES & CTE QUERIES
-- =====================================================

-- Query 31
-- Display employees earning more than the average salary

SELECT
    employee_id,
    first_name,
    last_name,
    basic_salary
FROM Employees
WHERE basic_salary >
(
    SELECT AVG(basic_salary)
    FROM Employees
);

--------------------------------------------------------

-- Query 32
-- Display employees with the highest salary

SELECT
    employee_id,
    first_name,
    last_name,
    basic_salary
FROM Employees
WHERE basic_salary =
(
    SELECT MAX(basic_salary)
    FROM Employees
);

--------------------------------------------------------

-- Query 33
-- Display employees with the lowest salary

SELECT
    employee_id,
    first_name,
    last_name,
    basic_salary
FROM Employees
WHERE basic_salary =
(
    SELECT MIN(basic_salary)
    FROM Employees
);

--------------------------------------------------------

-- Query 34
-- Display employees working in the IT department

SELECT
    first_name,
    last_name
FROM Employees
WHERE department_id =
(
    SELECT department_id
    FROM Departments
    WHERE department_name='IT'
);

--------------------------------------------------------

-- Query 35
-- Display employees whose salary is greater than
-- the average salary of their department

SELECT
    e.first_name,
    e.last_name,
    e.basic_salary,
    d.department_name
FROM Employees e
JOIN Departments d
ON e.department_id=d.department_id
WHERE e.basic_salary >
(
    SELECT AVG(e2.basic_salary)
    FROM Employees e2
    WHERE e2.department_id=e.department_id
);

--------------------------------------------------------

-- Query 36
-- Display departments having the maximum number of employees

SELECT
    department_name,
    total_employees
FROM
(
    SELECT
        d.department_name,
        COUNT(e.employee_id) AS total_employees
    FROM Departments d
    LEFT JOIN Employees e
    ON d.department_id=e.department_id
    GROUP BY d.department_name
) t
WHERE total_employees =
(
    SELECT MAX(total_count)
    FROM
    (
        SELECT COUNT(*) AS total_count
        FROM Employees
        GROUP BY department_id
    ) x
);

--------------------------------------------------------

-- Query 37
-- CTE:
-- Display employees earning above average salary

WITH AvgSalary AS
(
    SELECT AVG(basic_salary) avg_sal
    FROM Employees
)

SELECT
    first_name,
    last_name,
    basic_salary
FROM Employees,
AvgSalary
WHERE basic_salary > avg_sal;

--------------------------------------------------------

-- Query 38
-- CTE:
-- Department-wise employee count

WITH DepartmentCount AS
(
    SELECT
        department_id,
        COUNT(*) total_emp
    FROM Employees
    GROUP BY department_id
)

SELECT
    d.department_name,
    dc.total_emp
FROM DepartmentCount dc
JOIN Departments d
ON dc.department_id=d.department_id;

--------------------------------------------------------

-- Query 39
-- Display employees who never took Leave

SELECT DISTINCT
    CONCAT(e.first_name,' ',e.last_name) AS employee_name
FROM Employees e
WHERE e.employee_id NOT IN
(
    SELECT employee_id
    FROM Attendance
    WHERE status='Leave'
);

--------------------------------------------------------

-- Query 40
-- Display employees whose net salary is above
-- the average net salary

SELECT DISTINCT
    CONCAT(e.first_name,' ',e.last_name) AS employee_name,
    p.net_salary
FROM Payroll p
JOIN Employees e
ON p.employee_id=e.employee_id
WHERE p.net_salary >
(
    SELECT AVG(net_salary)
    FROM Payroll
);


-- =====================================================
-- WINDOW FUNCTION QUERIES
-- =====================================================

-- Query 41
-- Rank employees based on salary

SELECT
    employee_id,
    first_name,
    last_name,
    basic_salary,
    RANK() OVER(ORDER BY basic_salary DESC) AS salary_rank
FROM Employees;

--------------------------------------------------------

-- Query 42
-- Dense Rank employees based on salary

SELECT
    employee_id,
    first_name,
    last_name,
    basic_salary,
    DENSE_RANK() OVER(ORDER BY basic_salary DESC) AS salary_rank
FROM Employees;

--------------------------------------------------------

-- Query 43
-- Row Number for employees ordered by salary

SELECT
    employee_id,
    first_name,
    last_name,
    basic_salary,
    ROW_NUMBER() OVER(ORDER BY basic_salary DESC) AS row_num
FROM Employees;

--------------------------------------------------------

-- Query 44
-- Top 3 highest-paid employees in each department

SELECT *
FROM
(
    SELECT
        e.employee_id,
        CONCAT(e.first_name,' ',e.last_name) AS employee_name,
        d.department_name,
        e.basic_salary,
        ROW_NUMBER() OVER(
            PARTITION BY e.department_id
            ORDER BY e.basic_salary DESC
        ) AS rn
    FROM Employees e
    JOIN Departments d
    ON e.department_id = d.department_id
) t
WHERE rn <= 3;

--------------------------------------------------------

-- Query 45
-- Running total of payroll

SELECT
    payroll_month,
    employee_id,
    net_salary,
    SUM(net_salary) OVER(
        ORDER BY payroll_month, employee_id
    ) AS running_total
FROM Payroll;

--------------------------------------------------------

-- Query 46
-- Previous month's salary using LAG()

SELECT
    employee_id,
    payroll_month,
    net_salary,
    LAG(net_salary)
    OVER(
        PARTITION BY employee_id
        ORDER BY payroll_month
    ) AS previous_month_salary
FROM Payroll;

--------------------------------------------------------

-- Query 47
-- Next month's salary using LEAD()

SELECT
    employee_id,
    payroll_month,
    net_salary,
    LEAD(net_salary)
    OVER(
        PARTITION BY employee_id
        ORDER BY payroll_month
    ) AS next_month_salary
FROM Payroll;

--------------------------------------------------------

-- Query 48
-- Department-wise salary ranking

SELECT
    CONCAT(e.first_name,' ',e.last_name) AS employee_name,
    d.department_name,
    e.basic_salary,
    RANK() OVER(
        PARTITION BY d.department_name
        ORDER BY e.basic_salary DESC
    ) AS department_rank
FROM Employees e
JOIN Departments d
ON e.department_id=d.department_id;

--------------------------------------------------------

-- Query 49
-- Compare employee salary with department average

SELECT
    CONCAT(e.first_name,' ',e.last_name) AS employee_name,
    d.department_name,
    e.basic_salary,
    ROUND(
        AVG(e.basic_salary)
        OVER(PARTITION BY d.department_name),
        2
    ) AS department_average_salary
FROM Employees e
JOIN Departments d
ON e.department_id=d.department_id;

--------------------------------------------------------

-- Query 50
-- Highest-paid employee in each department

SELECT *
FROM
(
    SELECT
        CONCAT(e.first_name,' ',e.last_name) AS employee_name,
        d.department_name,
        e.basic_salary,
        ROW_NUMBER() OVER(
            PARTITION BY d.department_name
            ORDER BY e.basic_salary DESC
        ) AS rn
    FROM Employees e
    JOIN Departments d
    ON e.department_id=d.department_id
) t
WHERE rn = 1;