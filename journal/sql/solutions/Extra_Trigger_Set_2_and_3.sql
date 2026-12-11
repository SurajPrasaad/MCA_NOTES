-- ============================================================================
-- MTCA23104: RDBMS Practical - LAB Sheets Extra Trigger Queries (Set 2 and 3)
-- Oracle PL/SQL Trigger Solutions
-- ============================================================================

-- TRIGGER QUERY EXTRA SET 2 (SC Table)
-- 1. Create a trigger on the SC table that prevents the deletion of records where the marks are greater than 90.
CREATE OR REPLACE TRIGGER trg_sc_prevent_del_gt90
BEFORE DELETE ON SC
FOR EACH ROW
BEGIN
    IF :OLD.marks > 90 THEN
        RAISE_APPLICATION_ERROR(-20021, 'Cannot delete record where marks are greater than 90.');
    END IF;
END;
/

-- 2. Create a trigger on the SC table that automatically displays a message whenever a student's marks are updated for any course.
CREATE OR REPLACE TRIGGER trg_sc_marks_update_msg
AFTER UPDATE OF marks ON SC
FOR EACH ROW
BEGIN
    DBMS_OUTPUT.PUT_LINE(
        'Marks updated for RollNo ' || :NEW.rollno || ', CourseNo ' || :NEW.courseno ||
        ': Old Marks = ' || :OLD.marks || ', New Marks = ' || :NEW.marks
    );
END;
/

-- TRIGGER QUERY EXTRA SET 3 (EMP Table)
-- 1. Create a trigger on the EMP table to prevent inserting or updating an employee's salary with a value less than or equal to zero.
CREATE OR REPLACE TRIGGER trg_emp_sal_gt_zero
BEFORE INSERT OR UPDATE OF salary ON EMP
FOR EACH ROW
BEGIN
    IF :NEW.salary <= 0 THEN
        RAISE_APPLICATION_ERROR(-20022, 'Employee salary must be greater than zero.');
    END IF;
END;
/

-- 2. Create a trigger on the EMP table that automatically displays a message whenever an employee record is deleted.
CREATE OR REPLACE TRIGGER trg_emp_delete_msg
AFTER DELETE ON EMP
FOR EACH ROW
BEGIN
    DBMS_OUTPUT.PUT_LINE(
        'Employee record deleted -> EmpNo: ' || :OLD.empno || ', Name: ' || :OLD.empnm
    );
END;
/
