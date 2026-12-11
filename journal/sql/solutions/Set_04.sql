-- ============================================================================
-- MTCA23104: RDBMS Practical - Set 4 (COMPANY Database)
-- Oracle SQL & PL/SQL Solutions
-- ============================================================================

CREATE TABLE DEPART (
    dept_no         NUMBER(4) CONSTRAINT pk_depart PRIMARY KEY,
    dept_name       VARCHAR2(30) CONSTRAINT uq_depart_name UNIQUE NOT NULL,
    total_employees NUMBER(4) DEFAULT 0,
    location        VARCHAR2(30)
);

CREATE TABLE EMPLOYEE (
    emp_id      NUMBER(5) CONSTRAINT pk_comp_emp PRIMARY KEY,
    emp_name    VARCHAR2(50) NOT NULL,
    birth_date  DATE,
    gender      VARCHAR2(10) CONSTRAINT chk_comp_gender CHECK (gender IN ('Male', 'Female')),
    dept_no     NUMBER(4) CONSTRAINT fk_comp_emp_dept REFERENCES DEPART (dept_no),
    address     VARCHAR2(100),
    designation VARCHAR2(30) NOT NULL,
    salary      NUMBER(10, 2) CONSTRAINT chk_comp_sal CHECK (salary > 0),
    experience  NUMBER(4, 1),
    email       VARCHAR2(60) CONSTRAINT uq_comp_email UNIQUE CHECK (email LIKE '%@%.%')
);

CREATE TABLE PROJECT (
    proj_id         NUMBER(5) CONSTRAINT pk_project PRIMARY KEY,
    type_of_project VARCHAR2(40) NOT NULL,
    status          VARCHAR2(20) CHECK (LOWER(status) IN ('pending', 'ongoing', 'completed')),
    start_date      DATE NOT NULL,
    emp_id          NUMBER(5) CONSTRAINT fk_proj_emp REFERENCES EMPLOYEE (emp_id)
);

-- Insert sample records (at least 5 in each table)
INSERT INTO DEPART VALUES (10, 'CIVIL', 2, 'Surat');
INSERT INTO DEPART VALUES (20, 'MCA', 2, 'Surat');
INSERT INTO DEPART VALUES (30, 'CE', 1, 'Ahmedabad');
INSERT INTO DEPART VALUES (40, 'IT', 1, 'Vadodara');
INSERT INTO DEPART VALUES (50, 'TEMP', 0, 'Rajkot');

INSERT INTO EMPLOYEE VALUES (1, 'Asha', DATE '1992-05-10', 'Female', 10, 'Surat', 'Engineer', 15000, 6, 'asha@comp.com');
INSERT INTO EMPLOYEE VALUES (2, 'Anita', DATE '1996-12-06', 'Female', 20, 'Surat', 'Developer', 18000, 3, 'anita@comp.com');
INSERT INTO EMPLOYEE VALUES (3, 'Rohan', DATE '1999-02-14', 'Male', 30, 'Ahmedabad', 'Analyst', 12000, 0.5, 'rohan@comp.com');
INSERT INTO EMPLOYEE VALUES (4, 'Kavya', DATE '1994-08-22', 'Female', 20, 'Surat', 'Manager', 25000, 7, 'kavya@comp.com');
INSERT INTO EMPLOYEE VALUES (5, 'Vikram', DATE '1997-11-01', 'Male', 10, 'Surat', 'Intern', 9000, 0.8, 'vikram@comp.com');

INSERT INTO PROJECT VALUES (101, 'Web App', 'ongoing', SYSDATE, 2);
INSERT INTO PROJECT VALUES (102, 'Bridge Design', 'completed', DATE '2025-01-10', 1);
INSERT INTO PROJECT VALUES (103, 'AI Chatbot', 'pending', DATE '2026-01-15', 4);
INSERT INTO PROJECT VALUES (104, 'ERP System', 'ongoing', SYSDATE, 3);
INSERT INTO PROJECT VALUES (105, 'Road Survey', 'completed', DATE '2024-06-20', 5);
COMMIT;

-- 1. Delete the department whose total number of employees is less than 1.
DELETE FROM DEPART WHERE total_employees < 1;

-- 2. Display the names and the designation of all female employees in descending order.
SELECT emp_name, designation
FROM EMPLOYEE
WHERE gender = 'Female'
ORDER BY emp_name DESC;

-- 3. Display the names of all the employees whose names start with 'A' and end with 'A'.
SELECT emp_name FROM EMPLOYEE WHERE UPPER(emp_name) LIKE 'A%A';

-- 4. Find the name of the employee and salary for those who had obtained minimum salary.
SELECT emp_name, salary
FROM EMPLOYEE
WHERE salary = (SELECT MIN(salary) FROM EMPLOYEE);

-- 5. Add 10% raise in salary of all employees whose department is 'CIVIL'.
UPDATE EMPLOYEE
SET salary = salary * 1.10
WHERE dept_no = (SELECT dept_no FROM DEPART WHERE dept_name = 'CIVIL');

-- 6. Count total number of employees of 'MCA' department.
SELECT COUNT(*) AS mca_emp_count
FROM EMPLOYEE e
JOIN DEPART d ON e.dept_no = d.dept_no
WHERE d.dept_name = 'MCA';

-- 7. List all employees who were born in the current month.
SELECT *
FROM EMPLOYEE
WHERE EXTRACT(MONTH FROM birth_date) = EXTRACT(MONTH FROM SYSDATE);

-- 8. Print the record of employee and dept table as "Employee works in department 'CE'".
SELECT e.emp_name || ' works in department ''' || d.dept_name || '''' AS info
FROM EMPLOYEE e
JOIN DEPART d ON e.dept_no = d.dept_no
WHERE d.dept_name = 'CE';

-- 9. List names of employees who are fresher's (less than 1 year of experience).
SELECT emp_name FROM EMPLOYEE WHERE experience < 1;

-- 10. List department wise names of employees who have more than 5 years of experience.
SELECT d.dept_name, e.emp_name
FROM DEPART d
JOIN EMPLOYEE e ON d.dept_no = e.dept_no
WHERE e.experience > 5
ORDER BY d.dept_name, e.emp_name;

-- 11. Function: return total number of projects based on status (pass status as parameter).
CREATE OR REPLACE FUNCTION fn_project_count_by_status (p_status IN VARCHAR2)
RETURN NUMBER
IS
    v_count NUMBER := 0;
BEGIN
    SELECT COUNT(*) INTO v_count
    FROM PROJECT
    WHERE LOWER(status) = LOWER(p_status);
    RETURN v_count;
END;
/

-- 12. Procedure: display list of projects which is going to start today.
CREATE OR REPLACE PROCEDURE sp_projects_starting_today
IS
BEGIN
    FOR rec IN (
        SELECT proj_id, type_of_project, status, emp_id
        FROM PROJECT
        WHERE TRUNC(start_date) = TRUNC(SYSDATE)
    ) LOOP
        DBMS_OUTPUT.PUT_LINE('Project ID: ' || rec.proj_id || ' | Type: ' || rec.type_of_project || ' | Status: ' || rec.status);
    END LOOP;
END;
/

-- 13. Trigger: do not allow insertion/updation/deletion into Project table if status is 'pending'.
CREATE OR REPLACE TRIGGER trg_block_pending_project
BEFORE INSERT OR UPDATE OR DELETE ON PROJECT
FOR EACH ROW
BEGIN
    IF INSERTING OR UPDATING THEN
        IF LOWER(:NEW.status) = 'pending' THEN
            RAISE_APPLICATION_ERROR(-20002, 'Cannot insert or update project with status pending.');
        END IF;
    END IF;
    IF DELETING OR UPDATING THEN
        IF LOWER(:OLD.status) = 'pending' THEN
            RAISE_APPLICATION_ERROR(-20003, 'Cannot update or delete project whose status is pending.');
        END IF;
    END IF;
END;
/
