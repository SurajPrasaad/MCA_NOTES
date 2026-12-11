-- ============================================================================
-- MTCA23104: RDBMS Practical - Set 8 (THEATRE Database)
-- Oracle SQL & PL/SQL Solutions
-- Note: "CURRENT" is quoted because CURRENT is an Oracle reserved keyword.
-- ============================================================================

CREATE TABLE SCREEN (
    SCREEN_ID   VARCHAR2(10) CONSTRAINT pk_screen PRIMARY KEY
                CHECK (SCREEN_ID LIKE 'S%'),
    LOCATION    VARCHAR2(5) NOT NULL
                CHECK (LOCATION IN ('FF', 'SF', 'TF')),
    SEATING_CAP NUMBER(4) CHECK (SEATING_CAP > 0)
);

CREATE TABLE MOVIE (
    MOVIE_ID        NUMBER(5) CONSTRAINT pk_movie PRIMARY KEY,
    MOVIE_NAME      VARCHAR2(60) NOT NULL,
    DATE_OF_RELEASE DATE NOT NULL
);

CREATE TABLE "CURRENT" (
    SCREEN_ID       VARCHAR2(10) CONSTRAINT fk_cur_screen REFERENCES SCREEN (SCREEN_ID),
    MOVIE_ID        NUMBER(5) CONSTRAINT fk_cur_movie REFERENCES MOVIE (MOVIE_ID),
    DATE_OF_ARRIVAL DATE NOT NULL,
    DATE_OF_CLOSURE DATE,
    CONSTRAINT pk_current PRIMARY KEY (SCREEN_ID, MOVIE_ID, DATE_OF_ARRIVAL)
);

-- Insert sample records
INSERT INTO SCREEN VALUES ('S1', 'FF', 150);
INSERT INTO SCREEN VALUES ('S2', 'SF', 200);
INSERT INTO SCREEN VALUES ('S3', 'TF', 180);
INSERT INTO SCREEN VALUES ('S4', 'FF', 220);
INSERT INTO SCREEN VALUES ('S5', 'SF', 160);

INSERT INTO MOVIE VALUES (1, 'star wars III', DATE '2005-02-18');
INSERT INTO MOVIE VALUES (2, 'Sholay', DATE '2004-09-01');
INSERT INTO MOVIE VALUES (3, 'Horror Night', DATE '2026-10-01');
INSERT INTO MOVIE VALUES (4, 'Inception', DATE '2026-12-06');
INSERT INTO MOVIE VALUES (5, 'Conjuring Horror', DATE '2026-08-15');

INSERT INTO "CURRENT" VALUES ('S1', 1, DATE '2005-02-18', DATE '2005-04-10');
INSERT INTO "CURRENT" VALUES ('S2', 2, DATE '2004-09-01', DATE '2004-11-24');
INSERT INTO "CURRENT" VALUES ('S4', 3, DATE '2026-10-01', DATE '2026-11-15');
INSERT INTO "CURRENT" VALUES ('S4', 4, DATE '2026-11-16', DATE '2026-12-01');
INSERT INTO "CURRENT" VALUES ('S3', 5, DATE '2026-08-15', DATE '2026-10-20');
COMMIT;

-- 1. Get the name of movie which has run the longest in the multiplex so far.
SELECT m.MOVIE_NAME, (NVL(c.DATE_OF_CLOSURE, SYSDATE) - c.DATE_OF_ARRIVAL) AS days_run
FROM MOVIE m
JOIN "CURRENT" c ON m.MOVIE_ID = c.MOVIE_ID
WHERE (NVL(c.DATE_OF_CLOSURE, SYSDATE) - c.DATE_OF_ARRIVAL) = (
    SELECT MAX(NVL(DATE_OF_CLOSURE, SYSDATE) - DATE_OF_ARRIVAL) FROM "CURRENT"
);

-- 2. Get the average duration of a movie on screen number 'S4'.
SELECT ROUND(AVG(NVL(DATE_OF_CLOSURE, SYSDATE) - DATE_OF_ARRIVAL), 2) AS avg_days_on_s4
FROM "CURRENT"
WHERE SCREEN_ID = 'S4';

-- 3. Get the details of movie that closed on date 24-november-2004.
SELECT m.*
FROM MOVIE m
JOIN "CURRENT" c ON m.MOVIE_ID = c.MOVIE_ID
WHERE TRUNC(c.DATE_OF_CLOSURE) = DATE '2004-11-24';

-- 4. Movie 'star wars III' was released in the 7th week of 2005.
-- Find out the date of its release considering that a movie releases only on Friday.
SELECT NEXT_DAY(DATE '2005-01-01' + (7 - 1) * 7 - 1, 'FRIDAY') AS release_friday
FROM DUAL;

-- 5. Get the full outer join of the relations screen and current.
SELECT s.*, c.MOVIE_ID, c.DATE_OF_ARRIVAL, c.DATE_OF_CLOSURE
FROM SCREEN s
FULL OUTER JOIN "CURRENT" c ON s.SCREEN_ID = c.SCREEN_ID;

-- 6. PL/SQL function which will count total number of days horror movie last longer (longest run).
CREATE OR REPLACE FUNCTION fn_horror_max_days
RETURN NUMBER
IS
    v_days NUMBER := 0;
BEGIN
    SELECT NVL(MAX(NVL(c.DATE_OF_CLOSURE, SYSDATE) - c.DATE_OF_ARRIVAL), 0)
    INTO v_days
    FROM MOVIE m
    JOIN "CURRENT" c ON m.MOVIE_ID = c.MOVIE_ID
    WHERE LOWER(m.MOVIE_NAME) LIKE '%horror%';
    RETURN ROUND(v_days);
END;
/

-- 7. PL/SQL procedure that will display movie which is going to release today.
CREATE OR REPLACE PROCEDURE sp_movies_releasing_today
IS
BEGIN
    FOR rec IN (
        SELECT MOVIE_ID, MOVIE_NAME
        FROM MOVIE
        WHERE TRUNC(DATE_OF_RELEASE) = TRUNC(SYSDATE)
    ) LOOP
        DBMS_OUTPUT.PUT_LINE('Releasing Today: ' || rec.MOVIE_ID || ' - ' || rec.MOVIE_NAME);
    END LOOP;
END;
/

-- 8. Trigger: block insert/update in CURRENT if Date_of_closure < Date_of_arrival
-- (Note: PDF states "Date_of_arrival is less than date_of_closure" which is normal;
-- logically arrival cannot be greater than closure, i.e., closure < arrival.)
CREATE OR REPLACE TRIGGER trg_check_movie_dates
BEFORE INSERT OR UPDATE ON "CURRENT"
FOR EACH ROW
BEGIN
    IF :NEW.DATE_OF_CLOSURE IS NOT NULL AND :NEW.DATE_OF_CLOSURE < :NEW.DATE_OF_ARRIVAL THEN
        RAISE_APPLICATION_ERROR(-20007, 'DATE_OF_CLOSURE cannot be earlier than DATE_OF_ARRIVAL.');
    END IF;
END;
/
