-- ============================================================================
-- MTCA23104: RDBMS Practical - Set 15 (EMP & DEPT PL/SQL Block)
-- Oracle SQL & PL/SQL Solutions
-- ============================================================================

CREATE TABLE DEPT (
    deptno NUMBER(4) CONSTRAINT pk_dept15 PRIMARY KEY,
    deptnm VARCHAR2(30) NOT NULL
);

CREATE TABLE EMP (
    empno      NUMBER(5) CONSTRAINT pk_emp15 PRIMARY KEY,
    empnm      VARCHAR2(50) NOT NULL,
    empadd     VARCHAR2(100),
    salary     NUMBER(10, 2),
    date_birth DATE,
    joindt     DATE NOT NULL,
    deptno     NUMBER(4) CONSTRAINT fk_emp15_dept REFERENCES DEPT (deptno)
);

-- PL/SQL block: takes Department name as input and displays all employees
-- of this department who have been working for the last five years (>= 5 years).
SET SERVEROUTPUT ON;
DECLARE
    v_deptnm DEPT.deptnm%TYPE := '&dept_name';
BEGIN
    DBMS_OUTPUT.PUT_LINE('Employees in ' || v_deptnm || ' working >= 5 years:');
    FOR rec IN (
        SELECT e.empno, e.empnm, e.joindt
        FROM EMP e
        JOIN DEPT d ON e.deptno = d.deptno
        WHERE UPPER(d.deptnm) = UPPER(v_deptnm)
          AND MONTHS_BETWEEN(SYSDATE, e.joindt) / 12 >= 5
    ) LOOP
        DBMS_OUTPUT.PUT_LINE(
            'EmpNo: ' || rec.empno || ' | Name: ' || rec.empnm ||
            ' | Join Date: ' || TO_CHAR(rec.joindt, 'DD-MON-YYYY')
        );
    END LOOP;
END;
/
