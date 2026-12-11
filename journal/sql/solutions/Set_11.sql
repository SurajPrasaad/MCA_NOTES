-- ============================================================================
-- MTCA23104: RDBMS Practical - Set 11 (TRAIN / RAILWAY Database)
-- Oracle SQL & PL/SQL Solutions
-- ============================================================================

CREATE TABLE TRAIN_MASTER (
    TRAIN_NUMBER   VARCHAR2(6) CONSTRAINT pk_train_master PRIMARY KEY
                   CHECK (SUBSTR(TRAIN_NUMBER, -2) IN ('DN', 'UP')),
    TRAIN_NAME     VARCHAR2(25) NOT NULL,
    ARRIVAL_TIME   DATE NOT NULL,
    DEPARTURE_TIME DATE NOT NULL,
    NO_OF_HOURS    NUMBER(5, 2) NOT NULL,
    SOURCE_STATION VARCHAR2(25) NOT NULL,
    END_STATION    VARCHAR2(25) NOT NULL
);

CREATE TABLE PASSENGER_DETAILS (
    TICKET_NUMBER  NUMBER(5) CONSTRAINT pk_pass_ticket PRIMARY KEY,
    TRAIN_NUMBER   VARCHAR2(6) CONSTRAINT fk_pd_train REFERENCES TRAIN_MASTER (TRAIN_NUMBER) ON DELETE CASCADE,
    SEAT_NUMBER    NUMBER(2) NOT NULL,
    PASSENGER_NAME VARCHAR2(35) NOT NULL,
    AGE            NUMBER(3) NOT NULL,
    GENDER         CHAR(1) CHECK (GENDER IN ('M', 'F')),
    TRAVEL_DATE    DATE,
    CLASS          VARCHAR2(4) CHECK (CLASS IN ('IA', 'IIA', 'IIIA', 'IC', 'II'))
);

CREATE TABLE TRAIN_SEAT_MASTER (
    TRAIN_NUMBER VARCHAR2(6) CONSTRAINT fk_tsm_train REFERENCES TRAIN_MASTER (TRAIN_NUMBER) ON DELETE CASCADE,
    CLASS        VARCHAR2(4) CHECK (CLASS IN ('IA', 'IIA', 'IIIA', 'IC', 'II')),
    TOTAL_SEATS  NUMBER(2) CHECK (TOTAL_SEATS >= 25 AND TOTAL_SEATS <= 90),
    CONSTRAINT pk_train_seat PRIMARY KEY (TRAIN_NUMBER, CLASS)
);

CREATE TABLE TRAIN_DAY_MASTER (
    TRAIN_NUMBER VARCHAR2(6) CONSTRAINT fk_tdm_train REFERENCES TRAIN_MASTER (TRAIN_NUMBER) ON DELETE CASCADE,
    DAY          VARCHAR2(3) CHECK (DAY IN ('MON', 'TUE', 'WED', 'THU', 'FRI', 'SAT', 'SUN')),
    CONSTRAINT pk_train_day PRIMARY KEY (TRAIN_NUMBER, DAY)
);

-- Insert sample records
INSERT INTO TRAIN_MASTER VALUES ('9012DN', 'Gujarat Express', TO_DATE('2026-01-01 14:30', 'YYYY-MM-DD HH24:MI'), TO_DATE('2026-01-01 06:00', 'YYYY-MM-DD HH24:MI'), 8.5, 'Bombay', 'Ahmedabad');
INSERT INTO TRAIN_MASTER VALUES ('9013UP', 'Karnavati Exp', TO_DATE('2026-01-01 11:00', 'YYYY-MM-DD HH24:MI'), TO_DATE('2026-01-01 09:30', 'YYYY-MM-DD HH24:MI'), 7.0, 'Baroda', 'Banglore');
INSERT INTO TRAIN_MASTER VALUES ('9014DN', 'Shatabdi Exp', TO_DATE('2026-01-01 12:30', 'YYYY-MM-DD HH24:MI'), TO_DATE('2026-01-01 08:30', 'YYYY-MM-DD HH24:MI'), 6.0, 'Bombay', 'Ahmedabad');

INSERT INTO TRAIN_SEAT_MASTER VALUES ('9012DN', 'IA', 30);
INSERT INTO TRAIN_SEAT_MASTER VALUES ('9012DN', 'IIA', 60);
INSERT INTO TRAIN_SEAT_MASTER VALUES ('9012DN', 'II', 80);
INSERT INTO TRAIN_SEAT_MASTER VALUES ('9013UP', 'IC', 50);

INSERT INTO TRAIN_DAY_MASTER VALUES ('9012DN', 'TUE');
INSERT INTO TRAIN_DAY_MASTER VALUES ('9012DN', 'WED');
INSERT INTO TRAIN_DAY_MASTER VALUES ('9012DN', 'SUN');
INSERT INTO TRAIN_DAY_MASTER VALUES ('9014DN', 'MON');
INSERT INTO TRAIN_DAY_MASTER VALUES ('9014DN', 'THU');

INSERT INTO PASSENGER_DETAILS VALUES (10001, '9012DN', 12, 'Rahul', 29, 'M', DATE '2018-06-10', 'IA');
INSERT INTO PASSENGER_DETAILS VALUES (10002, '9012DN', 14, 'Priya', 25, 'F', DATE '2018-06-10', 'IIA');
COMMIT;

-- 1. Give all the train names starting from "Bombay" and going to "Ahmedabad" on Tuesday and Wednesday.
SELECT DISTINCT tm.TRAIN_NAME
FROM TRAIN_MASTER tm
JOIN TRAIN_DAY_MASTER tdm ON tm.TRAIN_NUMBER = tdm.TRAIN_NUMBER
WHERE tm.SOURCE_STATION = 'Bombay'
  AND tm.END_STATION = 'Ahmedabad'
  AND tdm.DAY IN ('TUE', 'WED');

-- 2. List all trains which is available on Sunday.
SELECT tm.*
FROM TRAIN_MASTER tm
JOIN TRAIN_DAY_MASTER tdm ON tm.TRAIN_NUMBER = tdm.TRAIN_NUMBER
WHERE tdm.DAY = 'SUN';

-- 3. Give classwise seat availability on 10-June-2018 for train 9012DN.
SELECT tsm.CLASS,
       tsm.TOTAL_SEATS,
       COUNT(pd.TICKET_NUMBER) AS booked_seats,
       (tsm.TOTAL_SEATS - COUNT(pd.TICKET_NUMBER)) AS available_seats
FROM TRAIN_SEAT_MASTER tsm
LEFT JOIN PASSENGER_DETAILS pd
       ON tsm.TRAIN_NUMBER = pd.TRAIN_NUMBER
      AND tsm.CLASS = pd.CLASS
      AND TRUNC(pd.TRAVEL_DATE) = DATE '2018-06-10'
WHERE tsm.TRAIN_NUMBER = '9012DN'
GROUP BY tsm.CLASS, tsm.TOTAL_SEATS;

-- 4. List total seats classwise for train running on Thursday.
SELECT tsm.TRAIN_NUMBER, tsm.CLASS, SUM(tsm.TOTAL_SEATS) AS total_seats
FROM TRAIN_SEAT_MASTER tsm
JOIN TRAIN_DAY_MASTER tdm ON tsm.TRAIN_NUMBER = tdm.TRAIN_NUMBER
WHERE tdm.DAY = 'THU'
GROUP BY tsm.TRAIN_NUMBER, tsm.CLASS;

-- 5. List train names which have no sleeper class ('II').
SELECT TRAIN_NAME
FROM TRAIN_MASTER
WHERE TRAIN_NUMBER NOT IN (
    SELECT TRAIN_NUMBER FROM TRAIN_SEAT_MASTER WHERE CLASS = 'II'
);

-- 6. List train number which run on Monday during 8:00 am to 1:00 pm.
SELECT tm.TRAIN_NUMBER
FROM TRAIN_MASTER tm
JOIN TRAIN_DAY_MASTER tdm ON tm.TRAIN_NUMBER = tdm.TRAIN_NUMBER
WHERE tdm.DAY = 'MON'
  AND TO_CHAR(tm.DEPARTURE_TIME, 'HH24:MI') BETWEEN '08:00' AND '13:00';

-- 7. Procedure: print all train details going from Baroda to Banglore.
CREATE OR REPLACE PROCEDURE sp_trains_baroda_banglore
IS
BEGIN
    FOR rec IN (
        SELECT * FROM TRAIN_MASTER
        WHERE LOWER(SOURCE_STATION) = 'baroda'
          AND LOWER(END_STATION) = 'banglore'
    ) LOOP
        DBMS_OUTPUT.PUT_LINE(
            'Train: ' || rec.TRAIN_NUMBER || ' | ' || rec.TRAIN_NAME ||
            ' | Dep: ' || TO_CHAR(rec.DEPARTURE_TIME, 'HH24:MI') ||
            ' | Arr: ' || TO_CHAR(rec.ARRIVAL_TIME, 'HH24:MI')
        );
    END LOOP;
END;
/

-- 8. Function: print and return arrival time and departure time for a given train.
CREATE OR REPLACE FUNCTION fn_train_timings (p_train_no IN VARCHAR2)
RETURN VARCHAR2
IS
    v_arr DATE;
    v_dep DATE;
    v_res VARCHAR2(100);
BEGIN
    SELECT ARRIVAL_TIME, DEPARTURE_TIME
    INTO v_arr, v_dep
    FROM TRAIN_MASTER
    WHERE TRAIN_NUMBER = p_train_no;

    v_res := 'Arrival: ' || TO_CHAR(v_arr, 'HH24:MI') || ', Departure: ' || TO_CHAR(v_dep, 'HH24:MI');
    DBMS_OUTPUT.PUT_LINE(v_res);
    RETURN v_res;
END;
/

-- 9. Trigger: do not allow insert or update passenger record if age is greater than 100.
CREATE OR REPLACE TRIGGER trg_check_passenger_age
BEFORE INSERT OR UPDATE ON PASSENGER_DETAILS
FOR EACH ROW
BEGIN
    IF :NEW.AGE > 100 THEN
        RAISE_APPLICATION_ERROR(-20010, 'Passenger age cannot be greater than 100.');
    END IF;
END;
/
