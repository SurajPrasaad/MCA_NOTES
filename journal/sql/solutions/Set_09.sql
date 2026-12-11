-- ============================================================================
-- MTCA23104: RDBMS Practical - Set 9 (EXAM Database)
-- Oracle SQL & PL/SQL Solutions
-- ============================================================================

CREATE TABLE APPLICANT (
    AID       VARCHAR2(10) CONSTRAINT pk_applicant PRIMARY KEY,
    ANAME     VARCHAR2(50) NOT NULL,
    ADDR      VARCHAR2(100),
    ABIRTH_DT DATE NOT NULL
);

CREATE TABLE ENTRANCE_TEST (
    ETID      NUMBER(5) CONSTRAINT pk_etest PRIMARY KEY,
    ETNAME    VARCHAR2(50) CONSTRAINT uq_etname UNIQUE NOT NULL,
    MAX_SCORE NUMBER(4) CHECK (MAX_SCORE > 0),
    CUT_SCORE NUMBER(4) CHECK (CUT_SCORE >= 0)
);

CREATE TABLE ETEST_CENTRE (
    ETCID    NUMBER(5) CONSTRAINT pk_ecentre PRIMARY KEY,
    LOCATION VARCHAR2(40) NOT NULL,
    INCHARGE VARCHAR2(40) NOT NULL,
    CAPACITY NUMBER(4) CHECK (CAPACITY > 0)
);

CREATE TABLE ETEST_DETAILS (
    AID      VARCHAR2(10) CONSTRAINT fk_ed_app REFERENCES APPLICANT (AID),
    ETID     NUMBER(5) CONSTRAINT fk_ed_test REFERENCES ENTRANCE_TEST (ETID),
    ETCID    NUMBER(5) CONSTRAINT fk_ed_centre REFERENCES ETEST_CENTRE (ETCID),
    ETEST_DT DATE NOT NULL,
    SCORE    NUMBER(4) CHECK (SCORE >= 0),
    CONSTRAINT pk_etest_details PRIMARY KEY (AID, ETID, ETCID, ETEST_DT)
);

-- Insert sample records
INSERT INTO APPLICANT VALUES ('1123', 'Ajaykumar', 'Mumbai', DATE '2000-02-10');
INSERT INTO APPLICANT VALUES ('1124', 'Sneha', 'Chennai', DATE '2001-05-15');
INSERT INTO APPLICANT VALUES ('1125', 'Vikas', 'Mumbai', DATE '1999-10-10');
INSERT INTO APPLICANT VALUES ('1126', 'Pooja', 'Surat', DATE '2000-02-20');
INSERT INTO APPLICANT VALUES ('1127', 'Nikhil', 'Delhi', DATE '2001-08-05');

INSERT INTO ENTRANCE_TEST VALUES (1, 'ORACLE FUNDAMENTALS', 100, 50);
INSERT INTO ENTRANCE_TEST VALUES (2, 'JAVA CORE', 100, 45);
INSERT INTO ENTRANCE_TEST VALUES (3, 'PYTHON BASICS', 100, 40);

INSERT INTO ETEST_CENTRE VALUES (10, 'Mumbai', 'Mr. Sharma', 2);
INSERT INTO ETEST_CENTRE VALUES (20, 'Chennai', 'Ms. Iyer', 50);
INSERT INTO ETEST_CENTRE VALUES (30, 'Pune', 'Mr. Kulkarni', 40);

INSERT INTO ETEST_DETAILS VALUES ('1123', 1, 10, DATE '2015-10-05', 85);
INSERT INTO ETEST_DETAILS VALUES ('1124', 1, 20, DATE '2017-02-15', 85);
INSERT INTO ETEST_DETAILS VALUES ('1125', 1, 10, DATE '2015-10-05', 70);
INSERT INTO ETEST_DETAILS VALUES ('1123', 2, 10, DATE '2017-03-10', 90);
INSERT INTO ETEST_DETAILS VALUES ('1123', 3, 20, DATE '2017-04-10', 88);
COMMIT;

-- 1. Modify the APPLICANT table so that every applicant id has an 'A' before its value.
-- (Disable FK temporarily or update child first; here we use a safe update approach)
ALTER TABLE ETEST_DETAILS DISABLE CONSTRAINT fk_ed_app;
UPDATE APPLICANT SET AID = 'A' || AID WHERE AID NOT LIKE 'A%';
UPDATE ETEST_DETAILS SET AID = 'A' || AID WHERE AID NOT LIKE 'A%';
ALTER TABLE ETEST_DETAILS ENABLE CONSTRAINT fk_ed_app;

-- 2 & 10. Display test center details where no tests were conducted.
SELECT *
FROM ETEST_CENTRE
WHERE ETCID NOT IN (SELECT DISTINCT ETCID FROM ETEST_DETAILS);

-- 3. Display details about applicants who have the same score as that of Ajaykumar in 'ORACLE FUNDAMENTALS'.
SELECT DISTINCT a.*
FROM APPLICANT a
JOIN ETEST_DETAILS ed ON a.AID = ed.AID
JOIN ENTRANCE_TEST et ON ed.ETID = et.ETID
WHERE et.ETNAME = 'ORACLE FUNDAMENTALS'
  AND ed.SCORE = (
      SELECT ed2.SCORE
      FROM ETEST_DETAILS ed2
      JOIN APPLICANT a2 ON ed2.AID = a2.AID
      JOIN ENTRANCE_TEST et2 ON ed2.ETID = et2.ETID
      WHERE a2.ANAME = 'Ajaykumar'
        AND et2.ETNAME = 'ORACLE FUNDAMENTALS'
  );

-- 4. Display details of applicants who appeared for all tests.
SELECT a.*
FROM APPLICANT a
WHERE NOT EXISTS (
    SELECT et.ETID FROM ENTRANCE_TEST et
    MINUS
    SELECT ed.ETID FROM ETEST_DETAILS ed WHERE ed.AID = a.AID
);

-- 5. Display those tests where no applicant has failed.
SELECT *
FROM ENTRANCE_TEST et
WHERE ETID NOT IN (
    SELECT ed.ETID
    FROM ETEST_DETAILS ed
    JOIN ENTRANCE_TEST et2 ON ed.ETID = et2.ETID
    WHERE ed.SCORE < et2.CUT_SCORE
);

-- 6. Display details of entrance test centers which had full attendance between 1st Oct 15 and 15th Oct 15.
SELECT ec.*
FROM ETEST_CENTRE ec
JOIN ETEST_DETAILS ed ON ec.ETCID = ed.ETCID
WHERE ed.ETEST_DT BETWEEN DATE '2015-10-01' AND DATE '2015-10-15'
GROUP BY ec.ETCID, ec.LOCATION, ec.INCHARGE, ec.CAPACITY
HAVING COUNT(ed.AID) >= ec.CAPACITY;

-- 7. Display details of the applicants who scored more than the cut score in the tests they appeared in.
SELECT DISTINCT a.*, et.ETNAME, ed.SCORE
FROM APPLICANT a
JOIN ETEST_DETAILS ed ON a.AID = ed.AID
JOIN ENTRANCE_TEST et ON ed.ETID = et.ETID
WHERE ed.SCORE > et.CUT_SCORE;

-- 8. Display average and maximum score test wise of tests conducted at Mumbai.
SELECT et.ETNAME, ROUND(AVG(ed.SCORE), 2) AS avg_score, MAX(ed.SCORE) AS max_score
FROM ETEST_DETAILS ed
JOIN ENTRANCE_TEST et ON ed.ETID = et.ETID
JOIN ETEST_CENTRE ec ON ed.ETCID = ec.ETCID
WHERE LOWER(ec.LOCATION) = 'mumbai'
GROUP BY et.ETNAME;

-- 9. Display the number of applicants who have appeared for each test, test center wise.
SELECT ec.LOCATION, et.ETNAME, COUNT(ed.AID) AS total_applicants
FROM ETEST_DETAILS ed
JOIN ENTRANCE_TEST et ON ed.ETID = et.ETID
JOIN ETEST_CENTRE ec ON ed.ETCID = ec.ETCID
GROUP BY ec.LOCATION, et.ETNAME;

-- 11. For tests conducted between 2-3-17 and 23-4-17, show details of the tests as well as the test centre.
SELECT et.*, ec.*, ed.ETEST_DT
FROM ETEST_DETAILS ed
JOIN ENTRANCE_TEST et ON ed.ETID = et.ETID
JOIN ETEST_CENTRE ec ON ed.ETCID = ec.ETCID
WHERE ed.ETEST_DT BETWEEN DATE '2017-03-02' AND DATE '2017-04-23';

-- 9 (second). How many applicants appeared in the 'ORACLE FUNDAMENTALS' test at Chennai in February?
SELECT COUNT(*) AS feb_chennai_count
FROM ETEST_DETAILS ed
JOIN ENTRANCE_TEST et ON ed.ETID = et.ETID
JOIN ETEST_CENTRE ec ON ed.ETCID = ec.ETCID
WHERE et.ETNAME = 'ORACLE FUNDAMENTALS'
  AND LOWER(ec.LOCATION) = 'chennai'
  AND EXTRACT(MONTH FROM ed.ETEST_DT) = 2;

-- 10 (second). Display details about applicants who appeared for tests in the same month in which they were born.
SELECT DISTINCT a.*
FROM APPLICANT a
JOIN ETEST_DETAILS ed ON a.AID = ed.AID
WHERE EXTRACT(MONTH FROM a.ABIRTH_DT) = EXTRACT(MONTH FROM ed.ETEST_DT);

-- 11 (second). Display details about APPLICANTS who have scored the highest in each test, test centre wise.
SELECT a.*, ed.ETID, ed.ETCID, ed.SCORE
FROM APPLICANT a
JOIN ETEST_DETAILS ed ON a.AID = ed.AID
WHERE (ed.ETID, ed.ETCID, ed.SCORE) IN (
    SELECT ETID, ETCID, MAX(SCORE)
    FROM ETEST_DETAILS
    GROUP BY ETID, ETCID
);

-- 12. Design a read only view with details about applicants and the tests they appeared for.
CREATE OR REPLACE VIEW vw_applicant_tests AS
SELECT a.AID, a.ANAME, a.ADDR, et.ETID, et.ETNAME, ed.ETEST_DT, ed.SCORE
FROM APPLICANT a
JOIN ETEST_DETAILS ed ON a.AID = ed.AID
JOIN ENTRANCE_TEST et ON ed.ETID = et.ETID
WITH READ ONLY;

-- 13. Procedure: print maximum score centre wise.
CREATE OR REPLACE PROCEDURE sp_max_score_centre_wise
IS
BEGIN
    FOR rec IN (
        SELECT ec.ETCID, ec.LOCATION, NVL(MAX(ed.SCORE), 0) AS max_score
        FROM ETEST_CENTRE ec
        LEFT JOIN ETEST_DETAILS ed ON ec.ETCID = ed.ETCID
        GROUP BY ec.ETCID, ec.LOCATION
    ) LOOP
        DBMS_OUTPUT.PUT_LINE('Centre: ' || rec.LOCATION || ' | Max Score: ' || rec.max_score);
    END LOOP;
END;
/

-- 14 & 12(report). Procedure: print details of entrance test in format:
-- Centre name: ___ candidate id: ___ date: ___ score: ___
CREATE OR REPLACE PROCEDURE sp_print_etest_details
IS
BEGIN
    FOR rec IN (
        SELECT ec.LOCATION, ed.AID, ed.ETEST_DT, ed.SCORE
        FROM ETEST_DETAILS ed
        JOIN ETEST_CENTRE ec ON ed.ETCID = ec.ETCID
        ORDER BY ec.LOCATION, ed.ETEST_DT
    ) LOOP
        DBMS_OUTPUT.PUT_LINE(
            'Centre name: ' || rec.LOCATION ||
            ' candidate id: ' || rec.AID ||
            ' date: ' || TO_CHAR(rec.ETEST_DT, 'DD-MON-YYYY') ||
            ' score: ' || rec.SCORE
        );
    END LOOP;
END;
/

-- 15. Trigger: do not allow insertion / updation / deletion of ETEST_DETAILS on Sunday.
CREATE OR REPLACE TRIGGER trg_block_etest_sunday
BEFORE INSERT OR UPDATE OR DELETE ON ETEST_DETAILS
BEGIN
    IF TRIM(TO_CHAR(SYSDATE, 'DAY', 'NLS_DATE_LANGUAGE=ENGLISH')) = 'SUNDAY' THEN
        RAISE_APPLICATION_ERROR(-20008, 'DML on ETEST_DETAILS is not allowed on Sunday.');
    END IF;
END;
/
