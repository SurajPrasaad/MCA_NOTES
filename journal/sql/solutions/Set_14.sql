-- ============================================================================
-- MTCA23104: RDBMS Practical - Set 14 (PL/SQL Blocks, Functions & Procedures)
-- Oracle SQL & PL/SQL Solutions
-- ============================================================================

CREATE TABLE EMP (
    empno      NUMBER(5) CONSTRAINT pk_emp14 PRIMARY KEY,
    empnm      VARCHAR2(50) NOT NULL,
    empadd     VARCHAR2(100),
    salary     NUMBER(10, 2),
    date_birth DATE,
    joindt     DATE,
    deptno     NUMBER(4)
);

CREATE TABLE JOB (
    jobid       NUMBER(5) CONSTRAINT pk_job PRIMARY KEY,
    type_of_job VARCHAR2(40) NOT NULL,
    status      VARCHAR2(20) NOT NULL
);

CREATE TABLE ITEM (
    itemno NUMBER(5) CONSTRAINT pk_item14 PRIMARY KEY,
    name   VARCHAR2(50) NOT NULL,
    color  VARCHAR2(20),
    weight NUMBER(8, 2)
);

CREATE TABLE WORKER (
    workerid       NUMBER(5) CONSTRAINT pk_worker PRIMARY KEY,
    name           VARCHAR2(50) NOT NULL,
    wage_per_hour  NUMBER(8, 2) NOT NULL,
    specialized_in VARCHAR2(30),
    manager_id     NUMBER(5)
);

-- 1. PL/SQL block which will print Employee list (Empno and Name) from EMP table.
SET SERVEROUTPUT ON;
BEGIN
    DBMS_OUTPUT.PUT_LINE('Empno   | Name');
    DBMS_OUTPUT.PUT_LINE('-------------------------');
    FOR rec IN (SELECT empno, empnm FROM EMP ORDER BY empno) LOOP
        DBMS_OUTPUT.PUT_LINE(RPAD(rec.empno, 8) || '| ' || rec.empnm);
    END LOOP;
END;
/

-- 2. Function that returns total number of incomplete jobs using JOB table.
CREATE OR REPLACE FUNCTION fn_incomplete_jobs_count
RETURN NUMBER
IS
    v_count NUMBER := 0;
BEGIN
    SELECT COUNT(*) INTO v_count
    FROM JOB
    WHERE LOWER(status) <> 'completed';
    RETURN v_count;
END;
/

-- 3. Function which displays/returns the number of items whose weight falls between
--    a given range for a particular color using ITEM table.
CREATE OR REPLACE FUNCTION fn_count_items_by_color_weight (
    p_color      IN VARCHAR2,
    p_min_weight IN NUMBER,
    p_max_weight IN NUMBER
) RETURN NUMBER
IS
    v_count NUMBER := 0;
BEGIN
    SELECT COUNT(*) INTO v_count
    FROM ITEM
    WHERE LOWER(color) = LOWER(p_color)
      AND weight BETWEEN p_min_weight AND p_max_weight;

    DBMS_OUTPUT.PUT_LINE('Items count: ' || v_count);
    RETURN v_count;
END;
/

-- 4. Procedure to display top five highest paid workers specialized in 'PAINTING'.
CREATE OR REPLACE PROCEDURE sp_top5_painting_workers
IS
BEGIN
    FOR rec IN (
        SELECT *
        FROM (
            SELECT workerid, name, wage_per_hour
            FROM WORKER
            WHERE UPPER(specialized_in) = 'PAINTING'
            ORDER BY wage_per_hour DESC
        )
        WHERE ROWNUM <= 5
    ) LOOP
        DBMS_OUTPUT.PUT_LINE(
            'ID: ' || rec.workerid || ' | Name: ' || rec.name || ' | Wage/Hr: ' || rec.wage_per_hour
        );
    END LOOP;
END;
/
