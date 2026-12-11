-- ============================================================================
-- MTCA23104: RDBMS Practical - Set 2
-- Oracle SQL Solutions
-- ============================================================================

-- 1 & 2. Create DEPT table with dept_no as primary key, dept_name unique.
CREATE TABLE DEPARTMENT (
    dept_no   NUMBER(4) CONSTRAINT pk_dept PRIMARY KEY,
    dept_name VARCHAR2(30) CONSTRAINT uq_dept_name UNIQUE NOT NULL,
    location  VARCHAR2(30)
);

-- Create EMPLOYEE table initially (constraints added in step 3 & 4 as directed)
CREATE TABLE EMPLOYEE (
    emp_id      NUMBER(5),
    emp_name    VARCHAR2(50) NOT NULL,
    birth_date  DATE,
    gender      VARCHAR2(10),
    dept_no     NUMBER(4),
    address     VARCHAR2(100),
    designation VARCHAR2(20),
    salary      NUMBER(10, 2),
    experience  NUMBER(4, 1),
    email       VARCHAR2(60)
);

-- 3. Modify Employee table by adding constraints:
-- emp_id primary key, dept_no foreign key, salary > 0, email has '@' and '.',
-- designation in allowed list.
ALTER TABLE EMPLOYEE ADD CONSTRAINT pk_emp PRIMARY KEY (emp_id);
ALTER TABLE EMPLOYEE ADD CONSTRAINT fk_emp_dept FOREIGN KEY (dept_no) REFERENCES DEPARTMENT (dept_no);
ALTER TABLE EMPLOYEE ADD CONSTRAINT chk_emp_sal CHECK (salary > 0);
ALTER TABLE EMPLOYEE ADD CONSTRAINT chk_emp_email CHECK (email LIKE '%@%.%');
ALTER TABLE EMPLOYEE ADD CONSTRAINT chk_emp_desig CHECK (
    LOWER(designation) IN ('manager', 'clerk', 'leader', 'analyst', 'designer', 'coder', 'tester')
);

-- Note: Oracle CHECK constraints cannot use SYSDATE directly, so age > 18 years
-- is enforced via a BEFORE INSERT OR UPDATE trigger:
CREATE OR REPLACE TRIGGER trg_emp_age_check
BEFORE INSERT OR UPDATE ON EMPLOYEE
FOR EACH ROW
BEGIN
    IF MONTHS_BETWEEN(SYSDATE, :NEW.birth_date) / 12 <= 18 THEN
        RAISE_APPLICATION_ERROR(-20001, 'Employee age must be greater than 18 years.');
    END IF;
END;
/

-- 4. Add 'Male' or 'Female' constraint in gender field and display structure.
ALTER TABLE EMPLOYEE ADD CONSTRAINT chk_emp_gender CHECK (gender IN ('Male', 'Female'));
DESC EMPLOYEE;

-- 5. Insert proper data (at least 5 appropriate records) in all tables.
INSERT INTO DEPARTMENT VALUES (10, 'IT', 'Surat');
INSERT INTO DEPARTMENT VALUES (20, 'MBA', 'Vadodara');
INSERT INTO DEPARTMENT VALUES (30, 'HR', 'Ahmedabad');
INSERT INTO DEPARTMENT VALUES (40, 'FINANCE', 'Mumbai');
INSERT INTO DEPARTMENT VALUES (50, 'R&D', 'Pune');

INSERT INTO EMPLOYEE VALUES (101, 'Anita', DATE '1995-05-15', 'Female', 10, 'Surat', 'coder', 4500, 3.0, 'anita@mail.com');
INSERT INTO EMPLOYEE VALUES (102, 'Asha', DATE '1992-12-10', 'Female', 20, 'Vadodara', 'manager', 12000, 6.5, 'asha@mail.com');
INSERT INTO EMPLOYEE VALUES (103, 'Rahul', DATE '1998-03-22', 'Male', 10, 'Surat', 'tester', 3000, 0.5, 'rahul@mail.com');
INSERT INTO EMPLOYEE VALUES (104, 'Priya', DATE '1990-07-08', 'Female', 40, 'Mumbai', 'analyst', 8000, 7.0, 'priya@mail.com');
INSERT INTO EMPLOYEE VALUES (105, 'Karan', DATE '1999-11-19', 'Male', 30, 'Ahmedabad', 'clerk', 2500, 0.8, 'karan@mail.com');
COMMIT;

-- 6. Describe the structure of table created.
DESC DEPARTMENT;
DESC EMPLOYEE;

-- 7. List all records of each table in ascending order.
SELECT * FROM DEPARTMENT ORDER BY dept_no ASC;
SELECT * FROM EMPLOYEE ORDER BY emp_id ASC;

-- 8. Delete the department whose location is Ahmedabad.
-- (Delete child rows first if foreign key has no ON DELETE CASCADE)
DELETE FROM EMPLOYEE WHERE dept_no IN (SELECT dept_no FROM DEPARTMENT WHERE location = 'Ahmedabad');
DELETE FROM DEPARTMENT WHERE location = 'Ahmedabad';

-- 9. Display female employee list.
SELECT * FROM EMPLOYEE WHERE gender = 'Female';

-- 10. Display Department name wise employee Names.
SELECT d.dept_name, e.emp_name
FROM DEPARTMENT d
JOIN EMPLOYEE e ON d.dept_no = e.dept_no
ORDER BY d.dept_name, e.emp_name;

-- 11. Find the names of the employee who has a salary less than 5000 and greater than 2000.
SELECT emp_name FROM EMPLOYEE WHERE salary > 2000 AND salary < 5000;

-- 12. Display the names and the designation of all female employees in descending order.
SELECT emp_name, designation
FROM EMPLOYEE
WHERE gender = 'Female'
ORDER BY emp_name DESC;

-- 13. Display the names of all the employees whose names start with 'A' and end with 'A'.
SELECT emp_name
FROM EMPLOYEE
WHERE UPPER(emp_name) LIKE 'A%A';

-- 14. Find the name of employee and salary for those who have obtained minimum salary.
SELECT emp_name, salary
FROM EMPLOYEE
WHERE salary = (SELECT MIN(salary) FROM EMPLOYEE);

-- 15. Add 10% raise in salary of all employees whose department is 'IT'.
UPDATE EMPLOYEE
SET salary = salary * 1.10
WHERE dept_no = (SELECT dept_no FROM DEPARTMENT WHERE dept_name = 'IT');

-- 16. Count the total number of employees of the 'IT' department.
SELECT COUNT(*) AS it_emp_count
FROM EMPLOYEE e
JOIN DEPARTMENT d ON e.dept_no = d.dept_no
WHERE d.dept_name = 'IT';

-- 17. List all employees who were born in the current month.
SELECT *
FROM EMPLOYEE
WHERE EXTRACT(MONTH FROM birth_date) = EXTRACT(MONTH FROM SYSDATE);

-- 18. Print the record of employee and dept table as "Employee works in department 'MBA'".
SELECT e.emp_name || ' works in department ''' || d.dept_name || '''' AS emp_dept_info
FROM EMPLOYEE e
JOIN DEPARTMENT d ON e.dept_no = d.dept_no
WHERE d.dept_name = 'MBA';

-- 19. List names of employees who are fresher's (less than 1 year of experience).
SELECT emp_name FROM EMPLOYEE WHERE experience < 1;

-- 20. List department wise names of employees who have more than 5 years of experience.
SELECT d.dept_name, e.emp_name, e.experience
FROM DEPARTMENT d
JOIN EMPLOYEE e ON d.dept_no = e.dept_no
WHERE e.experience > 5
ORDER BY d.dept_name, e.emp_name;

-- 21. Create Sequence to generate department ID.
CREATE SEQUENCE dept_id_seq
START WITH 60
INCREMENT BY 10
NOCACHE
NOCYCLE;

-- 22. List department having no employees.
SELECT d.*
FROM DEPARTMENT d
LEFT JOIN EMPLOYEE e ON d.dept_no = e.dept_no
WHERE e.emp_id IS NULL;
