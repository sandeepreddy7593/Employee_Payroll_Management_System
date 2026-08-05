-- =====================================================
-- Employee Payroll Management System
-- File: 07_generate_payroll.sql
-- Purpose: Automatically generate payroll records
--           for all employees using a cursor.
-- =====================================================

USE employee_payroll;

-- Remove existing procedure if it exists
DROP PROCEDURE IF EXISTS GeneratePayroll;

DELIMITER $$

CREATE PROCEDURE GeneratePayroll()
BEGIN
    DECLARE done INT DEFAULT FALSE;
    DECLARE emp_id INT;
    DECLARE emp_salary DECIMAL(10,2);
    DECLARE emp_designation INT;

    DECLARE payroll_date DATE;
    DECLARE bonus_amt DECIMAL(10,2);
    DECLARE deduction_amt DECIMAL(10,2);
    DECLARE net_salary_amt DECIMAL(10,2);

    -- Cursor to fetch employee details
    DECLARE emp_cursor CURSOR FOR
        SELECT employee_id, basic_salary, designation_id
        FROM Employees;

    -- Handler to stop cursor when all records are processed
    DECLARE CONTINUE HANDLER FOR NOT FOUND
        SET done = TRUE;

    OPEN emp_cursor;

    employee_loop: LOOP

        FETCH emp_cursor
        INTO emp_id, emp_salary, emp_designation;

        IF done THEN
            LEAVE employee_loop;
        END IF;

        -- Generate payroll for three months
        SET payroll_date = '2026-07-01';

        WHILE payroll_date <= '2026-09-01' DO

            -- Calculate bonus based on designation
            CASE emp_designation

                WHEN 1 THEN
                    SET bonus_amt = FLOOR(1000 + RAND()*2001);

                WHEN 2 THEN
                    SET bonus_amt = FLOOR(3000 + RAND()*2001);

                WHEN 3 THEN
                    SET bonus_amt = FLOOR(1500 + RAND()*2001);

                WHEN 4 THEN
                    SET bonus_amt = FLOOR(1000 + RAND()*1501);

                WHEN 5 THEN
                    SET bonus_amt = FLOOR(2000 + RAND()*1501);

                WHEN 6 THEN
                    SET bonus_amt = FLOOR(2500 + RAND()*3501);

                WHEN 7 THEN
                    SET bonus_amt = FLOOR(1500 + RAND()*2501);

                WHEN 8 THEN
                    SET bonus_amt = FLOOR(5000 + RAND()*3001);

                ELSE
                    SET bonus_amt = 1000;

            END CASE;

            -- Random deductions
            SET deduction_amt = FLOOR(500 + RAND()*1501);

            -- Calculate net salary
            SET net_salary_amt =
                emp_salary +
                bonus_amt -
                deduction_amt;

            -- Insert payroll record
            INSERT INTO Payroll
            (
                employee_id,
                payroll_month,
                bonus,
                deductions,
                net_salary
            )
            VALUES
            (
                emp_id,
                payroll_date,
                bonus_amt,
                deduction_amt,
                net_salary_amt
            );

            -- Move to next month
            SET payroll_date =
                DATE_ADD(payroll_date, INTERVAL 1 MONTH);

        END WHILE;

    END LOOP;

    CLOSE emp_cursor;

END$$

DELIMITER ;

-- =====================================================
-- Execute Procedure
-- =====================================================

CALL GeneratePayroll();

-- =====================================================
-- Verification Queries
-- =====================================================

-- Total Payroll Records
SELECT COUNT(*) AS total_payroll_records
FROM Payroll;

-- View Payroll Data
SELECT *
FROM Payroll
LIMIT 10;