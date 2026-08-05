-- =====================================================
-- Employee Payroll Management System
-- File: 06_generate_attendance.sql
-- Purpose: Automatically generate attendance records
--           for all employees using a cursor.
-- =====================================================

USE employee_payroll;

DROP PROCEDURE IF EXISTS GenerateAttendance;

DELIMITER $$

CREATE PROCEDURE GenerateAttendance()
BEGIN
    DECLARE done INT DEFAULT FALSE;
    DECLARE emp_id INT;
    DECLARE att_date DATE;
    DECLARE random_value DECIMAL(5,4);
    DECLARE attendance_status VARCHAR(10);

    DECLARE emp_cursor CURSOR FOR
        SELECT employee_id
        FROM Employees;

    DECLARE CONTINUE HANDLER FOR NOT FOUND
        SET done = TRUE;

    OPEN emp_cursor;

    employee_loop: LOOP

        FETCH emp_cursor INTO emp_id;

        IF done THEN
            LEAVE employee_loop;
        END IF;

        SET att_date = '2026-07-01';

        WHILE att_date <= '2026-07-30' DO

            SET random_value = RAND();

            IF random_value < 0.90 THEN
                SET attendance_status = 'Present';
            ELSEIF random_value < 0.95 THEN
                SET attendance_status = 'Absent';
            ELSE
                SET attendance_status = 'Leave';
            END IF;

            INSERT INTO Attendance
            (
                employee_id,
                attendance_date,
                status
            )
            VALUES
            (
                emp_id,
                att_date,
                attendance_status
            );

            SET att_date = DATE_ADD(att_date, INTERVAL 1 DAY);

        END WHILE;

    END LOOP;

    CLOSE emp_cursor;

END$$

DELIMITER ;

-- Execute
-- CALL GenerateAttendance();

-- Verify
-- SELECT COUNT(*) FROM Attendance;