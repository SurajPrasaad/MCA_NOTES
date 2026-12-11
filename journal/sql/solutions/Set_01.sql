-- ============================================================================
-- MTCA23104: RDBMS Practical - Set 1
-- Oracle SQL Solutions
-- ============================================================================

-- 1. Create the Simple DEPARTMENT Table.
CREATE TABLE DEPARTMENT (
    dept_no   NUMBER(4),
    dept_name VARCHAR2(30),
    location  VARCHAR2(30)
);

-- 2. Display structure of department table.
DESC DEPARTMENT;

-- 3. Insert records into Department Table.
INSERT INTO DEPARTMENT VALUES (10, 'ACCOUNTING', 'NY');
INSERT INTO DEPARTMENT VALUES (20, 'ADMIN', 'NY');
INSERT INTO DEPARTMENT VALUES (30, 'TRG', 'CHICAGO');
INSERT INTO DEPARTMENT VALUES (40, 'EDP', 'DALLAS');
INSERT INTO DEPARTMENT VALUES (110, 'ANALYTICS', 'BOSTON');
COMMIT;

-- 4. Display all records of Department table.
SELECT * FROM DEPARTMENT;

-- 5. Display all department belonging to location 'NY'.
SELECT * FROM DEPARTMENT WHERE location = 'NY';

-- 6. Display details of Department 10.
SELECT * FROM DEPARTMENT WHERE dept_no = 10;

-- 7. List all department names starting with 'A'.
SELECT dept_name FROM DEPARTMENT WHERE dept_name LIKE 'A%';

-- 8. List all departments whose number is between 1 and 100.
SELECT * FROM DEPARTMENT WHERE dept_no BETWEEN 1 AND 100;

-- 9. Delete 'TRG' department.
DELETE FROM DEPARTMENT WHERE dept_name = 'TRG';

-- 10. Change department name 'EDP' to 'IT'.
UPDATE DEPARTMENT SET dept_name = 'IT' WHERE dept_name = 'EDP';
COMMIT;
