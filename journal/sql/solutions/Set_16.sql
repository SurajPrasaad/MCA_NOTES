-- ============================================================================
-- MTCA23104: RDBMS Practical - Set 16 (Salary Slip PL/SQL)
-- Oracle SQL & PL/SQL Solutions
-- ============================================================================

CREATE TABLE DEPT (
    DNO   NUMBER(4) CONSTRAINT pk_dept16 PRIMARY KEY,
    DNAME VARCHAR2(30) NOT NULL
);

CREATE TABLE EMPMAST (
    empno       NUMBER(5) CONSTRAINT pk_empmast PRIMARY KEY,
    name        VARCHAR2(50) NOT NULL,
    pfno        VARCHAR2(20) UNIQUE NOT NULL,
    empbasic    NUMBER(10, 2) CHECK (empbasic > 0),
    deptno      NUMBER(4) CONSTRAINT fk_empmast_dept REFERENCES DEPT (DNO),
    designation VARCHAR2(30) NOT NULL
);

INSERT INTO DEPT VALUES (10, 'IT');
INSERT INTO EMPMAST VALUES (101, 'Aarav Patel', 'PF1001', 30000, 10, 'Software Engineer');
COMMIT;

-- Print Salary Slip:
-- Rules: HRA = 15% of basic, DA = 50% of basic, Medical = 100, PF = 8.33% of basic
SET SERVEROUTPUT ON;
DECLARE
    v_empno   EMPMAST.empno%TYPE := &empno;
    v_name    EMPMAST.name%TYPE;
    v_pfno    EMPMAST.pfno%TYPE;
    v_basic   EMPMAST.empbasic%TYPE;
    v_desig   EMPMAST.designation%TYPE;
    v_dname   DEPT.DNAME%TYPE;
    v_hra     NUMBER(10, 2);
    v_da      NUMBER(10, 2);
    v_med     NUMBER(10, 2) := 100;
    v_pf      NUMBER(10, 2);
    v_gross   NUMBER(10, 2);
    v_net     NUMBER(10, 2);
BEGIN
    SELECT e.name, e.pfno, e.empbasic, e.designation, d.DNAME
    INTO v_name, v_pfno, v_basic, v_desig, v_dname
    FROM EMPMAST e
    JOIN DEPT d ON e.deptno = d.DNO
    WHERE e.empno = v_empno;

    v_hra   := ROUND(v_basic * 0.15, 2);
    v_da    := ROUND(v_basic * 0.50, 2);
    v_pf    := ROUND(v_basic * 0.0833, 2);
    v_gross := v_basic + v_hra + v_da + v_med;
    v_net   := v_gross - v_pf;

    DBMS_OUTPUT.PUT_LINE('==================================================');
    DBMS_OUTPUT.PUT_LINE('                  SALARY SLIP                     ');
    DBMS_OUTPUT.PUT_LINE('==================================================');
    DBMS_OUTPUT.PUT_LINE('Emp No      : ' || v_empno || '        PF No: ' || v_pfno);
    DBMS_OUTPUT.PUT_LINE('Name        : ' || v_name);
    DBMS_OUTPUT.PUT_LINE('Department  : ' || v_dname || '        Designation: ' || v_desig);
    DBMS_OUTPUT.PUT_LINE('--------------------------------------------------');
    DBMS_OUTPUT.PUT_LINE('EARNINGS                       DEDUCTIONS');
    DBMS_OUTPUT.PUT_LINE('Basic   : ' || RPAD(v_basic, 15) || '      PF (8.33%): ' || v_pf);
    DBMS_OUTPUT.PUT_LINE('HRA(15%): ' || v_hra);
    DBMS_OUTPUT.PUT_LINE('DA (50%): ' || v_da);
    DBMS_OUTPUT.PUT_LINE('Medical : ' || v_med);
    DBMS_OUTPUT.PUT_LINE('--------------------------------------------------');
    DBMS_OUTPUT.PUT_LINE('Gross Salary : ' || v_gross);
    DBMS_OUTPUT.PUT_LINE('Net Salary   : ' || v_net);
    DBMS_OUTPUT.PUT_LINE('==================================================');
END;
/
