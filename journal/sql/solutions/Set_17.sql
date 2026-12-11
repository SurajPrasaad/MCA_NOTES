-- ============================================================================
-- MTCA23104: RDBMS Practical - Set 17 (BANK Schema)
-- Oracle SQL & PL/SQL Solutions
-- Note: "DATE" is quoted because DATE is an Oracle reserved keyword.
-- ============================================================================

CREATE TABLE ACCOUNT (
    AC_NO        NUMBER(10) CONSTRAINT pk_account PRIMARY KEY,
    NAME         VARCHAR2(50) NOT NULL,
    AC_TYPE      CHAR(1) CHECK (AC_TYPE IN ('S', 'C')),
    BALANCE_AMT  NUMBER(12, 2) CHECK (BALANCE_AMT >= 0),
    BALANCE_DATE DATE NOT NULL
);

CREATE TABLE TRANSACTION (
    AC_NO        NUMBER(10) CONSTRAINT fk_tr_acc REFERENCES ACCOUNT (AC_NO),
    "DATE"       DATE NOT NULL,
    TR_TYPE      CHAR(1) CHECK (TR_TYPE IN ('D', 'W')),
    AMOUNT       NUMBER(12, 2) CHECK (AMOUNT > 0),
    PREV_BALANCE NUMBER(12, 2),
    REMARK       VARCHAR2(100)
);

-- a. Procedure to print the Bank Transaction details by passing from and to dates.
CREATE OR REPLACE PROCEDURE sp_bank_transactions (
    p_from_date IN DATE,
    p_to_date   IN DATE
)
IS
BEGIN
    DBMS_OUTPUT.PUT_LINE('Transactions from ' || TO_CHAR(p_from_date, 'DD-MON-YYYY') ||
                         ' to ' || TO_CHAR(p_to_date, 'DD-MON-YYYY'));
    DBMS_OUTPUT.PUT_LINE('------------------------------------------------------------------------');
    FOR rec IN (
        SELECT t.AC_NO, a.NAME, t."DATE" AS tr_date, t.TR_TYPE, t.AMOUNT, t.PREV_BALANCE, t.REMARK
        FROM TRANSACTION t
        JOIN ACCOUNT a ON t.AC_NO = a.AC_NO
        WHERE TRUNC(t."DATE") BETWEEN TRUNC(p_from_date) AND TRUNC(p_to_date)
        ORDER BY t."DATE"
    ) LOOP
        DBMS_OUTPUT.PUT_LINE(
            'A/C: ' || rec.AC_NO || ' | Name: ' || rec.NAME ||
            ' | Date: ' || TO_CHAR(rec.tr_date, 'DD-MON-YYYY') ||
            ' | Type: ' || rec.TR_TYPE ||
            ' | Amt: ' || rec.AMOUNT ||
            ' | Prev Bal: ' || rec.PREV_BALANCE ||
            ' | Remark: ' || rec.REMARK
        );
    END LOOP;
END;
/
