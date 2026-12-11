-- ============================================================================
-- MTCA23104: RDBMS Practical - Set 10 (BUS TRANSPORT Database)
-- Oracle SQL & PL/SQL Solutions
-- ============================================================================

CREATE TABLE CATEGORY (
    CAT_CODE NUMBER(3) CONSTRAINT pk_category PRIMARY KEY,
    CATDESC  VARCHAR2(20) NOT NULL
             CONSTRAINT chk_catdesc CHECK (UPPER(CATDESC) IN ('DELUXE', 'SUPERDELUXE', 'SUPERFAST', 'NORMAL'))
);

CREATE TABLE ROUTEMASTER (
    ROUTENO     NUMBER(4) CONSTRAINT pk_routemaster PRIMARY KEY,
    ORIGIN      VARCHAR2(30) NOT NULL,
    DESTINATION VARCHAR2(30) NOT NULL,
    FARE        NUMBER(8, 2) CHECK (FARE > 0),
    DISTANCE    NUMBER(6) CHECK (DISTANCE > 0),
    CAPACITY    NUMBER(3) CONSTRAINT chk_bus_cap CHECK (CAPACITY > 0 AND CAPACITY <= 60),
    DAY         VARCHAR2(10),
    CAT_CODE    NUMBER(3) CONSTRAINT fk_rm_cat REFERENCES CATEGORY (CAT_CODE),
    CONSTRAINT chk_origin_dest CHECK (UPPER(ORIGIN) <> UPPER(DESTINATION))
);

CREATE TABLE TICKETHEADER (
    TICKETNO     NUMBER(6) CONSTRAINT pk_ticketheader PRIMARY KEY,
    DATEOFISSUE  DATE NOT NULL,
    DATEOFTRAVEL DATE NOT NULL,
    BOARDPLACE   VARCHAR2(30) NOT NULL,
    ROUTENO      NUMBER(4) CONSTRAINT fk_th_route REFERENCES ROUTEMASTER (ROUTENO)
);

CREATE TABLE TICKET_DETAILS (
    TICKETNO NUMBER(6) CONSTRAINT fk_td_th REFERENCES TICKETHEADER (TICKETNO),
    NAME     VARCHAR2(40) NOT NULL,
    SEX      CHAR(1) CHECK (SEX IN ('M', 'F')),
    AGE      NUMBER(3) CHECK (AGE > 0),
    FARE     NUMBER(8, 2) CHECK (FARE >= 0)
);

-- Insert sample records
INSERT INTO CATEGORY VALUES (1, 'DELUXE');
INSERT INTO CATEGORY VALUES (2, 'SUPERDELUXE');
INSERT INTO CATEGORY VALUES (3, 'SUPERFAST');
INSERT INTO CATEGORY VALUES (4, 'NORMAL');

INSERT INTO ROUTEMASTER VALUES (101, 'Surat', 'Ahmedabad', 350, 265, 50, 'MON', 1);
INSERT INTO ROUTEMASTER VALUES (102, 'Surat', 'Mumbai', 500, 280, 45, 'TUE', 2);
INSERT INTO ROUTEMASTER VALUES (103, 'Vadodara', 'Rajkot', 400, 290, 55, 'WED', 3);

INSERT INTO TICKETHEADER VALUES (23, DATE '2026-10-01', DATE '2026-12-01', 'Surat Central', 101);
INSERT INTO TICKETHEADER VALUES (24, DATE '2026-11-01', DATE '2026-11-20', 'Surat Central', 101);
INSERT INTO TICKETHEADER VALUES (25, DATE '2026-11-05', DATE '2026-12-05', 'Vadodara Bus Stand', 103);

INSERT INTO TICKET_DETAILS VALUES (23, 'Aarav', 'M', 28, 350);
INSERT INTO TICKET_DETAILS VALUES (23, 'Priya', 'F', 25, 350);
INSERT INTO TICKET_DETAILS VALUES (24, 'Rohan', 'M', 32, 350);
INSERT INTO TICKET_DETAILS VALUES (25, 'Meera', 'F', 22, 400);
COMMIT;

-- 1. Display the total number of people traveled on each ticket group by ticket no 23.
SELECT TICKETNO, COUNT(*) AS total_passengers
FROM TICKET_DETAILS
WHERE TICKETNO = 23
GROUP BY TICKETNO;

-- 2. Give the total collection of fare for each route.
SELECT th.ROUTENO, SUM(td.FARE) AS total_fare_collection
FROM TICKETHEADER th
JOIN TICKET_DETAILS td ON th.TICKETNO = td.TICKETNO
GROUP BY th.ROUTENO;

-- 3. Give the number of months between issue date and travel date of each ticket issued.
SELECT TICKETNO, ROUND(MONTHS_BETWEEN(DATEOFTRAVEL, DATEOFISSUE), 2) AS months_diff
FROM TICKETHEADER;

-- 4. Count number of person boarding from the same place and same route.
SELECT th.BOARDPLACE, th.ROUTENO, COUNT(td.NAME) AS passenger_count
FROM TICKETHEADER th
JOIN TICKET_DETAILS td ON th.TICKETNO = td.TICKETNO
GROUP BY th.BOARDPLACE, th.ROUTENO;

-- 5. Display count of person who has traveled in each category.
SELECT c.CATDESC, COUNT(td.NAME) AS total_travelers
FROM CATEGORY c
JOIN ROUTEMASTER rm ON c.CAT_CODE = rm.CAT_CODE
JOIN TICKETHEADER th ON rm.ROUTENO = th.ROUTENO
JOIN TICKET_DETAILS td ON th.TICKETNO = td.TICKETNO
GROUP BY c.CATDESC;

-- 6. Trigger: allow to insert or update the bus capacity only greater than zero and less than 60.
CREATE OR REPLACE TRIGGER trg_check_bus_capacity
BEFORE INSERT OR UPDATE ON ROUTEMASTER
FOR EACH ROW
BEGIN
    IF :NEW.CAPACITY <= 0 OR :NEW.CAPACITY >= 60 THEN
        RAISE_APPLICATION_ERROR(-20009, 'Bus capacity must be > 0 and < 60.');
    END IF;
END;
/

-- 7. Procedure: print tour details a driver is going to take (pass route_no as parameter).
CREATE OR REPLACE PROCEDURE sp_tour_details (p_routeno IN ROUTEMASTER.ROUTENO%TYPE)
IS
BEGIN
    FOR rec IN (
        SELECT rm.ROUTENO, rm.ORIGIN, rm.DESTINATION, rm.CAPACITY,
               MIN(th.DATEOFTRAVEL) AS start_date,
               COUNT(DISTINCT th.DATEOFTRAVEL) AS total_days
        FROM ROUTEMASTER rm
        LEFT JOIN TICKETHEADER th ON rm.ROUTENO = th.ROUTENO
        WHERE rm.ROUTENO = p_routeno
        GROUP BY rm.ROUTENO, rm.ORIGIN, rm.DESTINATION, rm.CAPACITY
    ) LOOP
        DBMS_OUTPUT.PUT_LINE('Route No: ' || rec.ROUTENO || '    Vehicle number: GJ-05-BT-' || rec.ROUTENO);
        DBMS_OUTPUT.PUT_LINE('Transport Details');
        DBMS_OUTPUT.PUT_LINE(
            RPAD('Source', 15) || RPAD('Destination', 15) ||
            RPAD('Start date', 14) || RPAD('Total days', 12) || 'Capacity'
        );
        DBMS_OUTPUT.PUT_LINE(
            RPAD(rec.ORIGIN, 15) || RPAD(rec.DESTINATION, 15) ||
            RPAD(NVL(TO_CHAR(rec.start_date, 'DD-MON-YYYY'), 'N/A'), 14) ||
            RPAD(rec.total_days, 12) || rec.CAPACITY
        );
    END LOOP;
END;
/
