-- ============================================================================
-- MTCA23104: RDBMS Practical - Set 18 (BRANCH & MEMBERS Procedures)
-- Oracle SQL & PL/SQL Solutions
-- ============================================================================

CREATE TABLE BRANCH (
    branch_no NUMBER(4) CONSTRAINT pk_branch PRIMARY KEY,
    area      VARCHAR2(40) NOT NULL,
    city      VARCHAR2(40) NOT NULL
);

CREATE TABLE MEMBERS (
    mno        NUMBER(5) CONSTRAINT pk_members PRIMARY KEY,
    name       VARCHAR2(50) NOT NULL,
    branch_no  NUMBER(4) CONSTRAINT fk_mem_branch REFERENCES BRANCH (branch_no),
    salary     NUMBER(10, 2) CHECK (salary > 0),
    manager_no NUMBER(5) CONSTRAINT fk_mem_mgr REFERENCES MEMBERS (mno)
);

-- 1. Procedure: list the name of members who earn more than their managers.
CREATE OR REPLACE PROCEDURE sp_members_earning_more_than_mgr
IS
BEGIN
    FOR rec IN (
        SELECT m.name AS member_name, m.salary AS member_sal,
               mgr.name AS manager_name, mgr.salary AS manager_sal
        FROM MEMBERS m
        JOIN MEMBERS mgr ON m.manager_no = mgr.mno
        WHERE m.salary > mgr.salary
    ) LOOP
        DBMS_OUTPUT.PUT_LINE(
            rec.member_name || ' (' || rec.member_sal || ') earns more than manager ' ||
            rec.manager_name || ' (' || rec.manager_sal || ')'
        );
    END LOOP;
END;
/

-- 2. Procedure: give details of employee having maximum salary branch wise.
CREATE OR REPLACE PROCEDURE sp_max_salary_branch_wise
IS
BEGIN
    FOR rec IN (
        SELECT b.branch_no, b.area, b.city, m.mno, m.name, m.salary
        FROM BRANCH b
        JOIN MEMBERS m ON b.branch_no = m.branch_no
        WHERE (m.branch_no, m.salary) IN (
            SELECT branch_no, MAX(salary)
            FROM MEMBERS
            GROUP BY branch_no
        )
        ORDER BY b.branch_no
    ) LOOP
        DBMS_OUTPUT.PUT_LINE(
            'Branch: ' || rec.branch_no || ' (' || rec.area || ', ' || rec.city || ')' ||
            ' | MNo: ' || rec.mno || ' | Name: ' || rec.name || ' | Max Salary: ' || rec.salary
        );
    END LOOP;
END;
/
