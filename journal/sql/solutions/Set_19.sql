-- ============================================================================
-- MTCA23104: RDBMS Practical - Set 19 (Cursors, Function & Procedure)
-- Oracle SQL & PL/SQL Solutions
-- ============================================================================

CREATE TABLE Employee (
    eid    NUMBER(5) CONSTRAINT pk_emp19 PRIMARY KEY,
    fname  VARCHAR2(30) NOT NULL,
    lname  VARCHAR2(30) NOT NULL,
    salary NUMBER(10, 2) CHECK (salary >= 0)
);

-- 1. Function using a Cursor FOR Loop to calculate and return total paid salary to all employees.
CREATE OR REPLACE FUNCTION fn_total_paid_salary
RETURN NUMBER
IS
    v_total NUMBER(12, 2) := 0;
    CURSOR c_emp IS
        SELECT salary FROM Employee;
BEGIN
    FOR rec IN c_emp LOOP
        v_total := v_total + NVL(rec.salary, 0);
    END LOOP;
    RETURN v_total;
END;
/

-- 2. Procedure: calculate & display total paid salary for employees whose fname starts with
--    a character passed as parameter to the procedure and hence to the cursor.
CREATE OR REPLACE PROCEDURE sp_total_salary_by_initial (p_start_char IN CHAR)
IS
    v_total NUMBER(12, 2) := 0;
    CURSOR c_emp_char (cp_ch CHAR) IS
        SELECT salary
        FROM Employee
        WHERE UPPER(fname) LIKE UPPER(cp_ch) || '%';
BEGIN
    FOR rec IN c_emp_char(p_start_char) LOOP
        v_total := v_total + NVL(rec.salary, 0);
    END LOOP;

    DBMS_OUTPUT.PUT_LINE(
        'Total salary for employees starting with ''' || UPPER(p_start_char) || ''': ' || v_total
    );
END;
/
