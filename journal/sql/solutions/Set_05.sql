-- ============================================================================
-- MTCA23104: RDBMS Practical - Set 5 (STUD / Hostel Database)
-- Oracle SQL & PL/SQL Solutions
-- ============================================================================

CREATE TABLE HOSTEL (
    HNO            NUMBER(3) CONSTRAINT pk_hostel PRIMARY KEY,
    HNAME          VARCHAR2(40) CONSTRAINT uq_hname UNIQUE NOT NULL,
    HADDR          VARCHAR2(100) NOT NULL,
    TOTAL_CAPACITY NUMBER(4) CHECK (TOTAL_CAPACITY > 0),
    WARDEN         VARCHAR2(40) NOT NULL
);

CREATE TABLE CHARGES (
    HNO     NUMBER(3) CONSTRAINT fk_chg_hostel REFERENCES HOSTEL (HNO),
    RTYPE   VARCHAR2(20) CHECK (LOWER(RTYPE) IN ('single', 'double', 'triple')),
    CHARGES NUMBER(8, 2) CHECK (CHARGES > 0),
    CONSTRAINT pk_charges PRIMARY KEY (HNO, RTYPE)
);

CREATE TABLE ROOM (
    HNO            NUMBER(3),
    RNO            NUMBER(4),
    RTYPE          VARCHAR2(20),
    LOCATION       VARCHAR2(30),
    NO_OF_STUDENTS NUMBER(2) DEFAULT 0 CHECK (NO_OF_STUDENTS >= 0),
    STATUS         VARCHAR2(10) CHECK (LOWER(STATUS) IN ('occupied', 'vacant')),
    CONSTRAINT pk_room PRIMARY KEY (HNO, RNO),
    CONSTRAINT fk_room_charges FOREIGN KEY (HNO, RTYPE) REFERENCES CHARGES (HNO, RTYPE)
);

CREATE TABLE STUDENT (
    SID       NUMBER(5) CONSTRAINT pk_stud PRIMARY KEY,
    SNAME     VARCHAR2(50) NOT NULL,
    MOBILE_NO VARCHAR2(15) NOT NULL,
    GENDER    VARCHAR2(10) CHECK (GENDER IN ('Male', 'Female')),
    FACULTY   VARCHAR2(30) NOT NULL,
    DEPT      VARCHAR2(30) NOT NULL,
    CLASS     VARCHAR2(20),
    HNO       NUMBER(3),
    RNO       NUMBER(4),
    CONSTRAINT fk_stud_room FOREIGN KEY (HNO, RNO) REFERENCES ROOM (HNO, RNO)
);

CREATE TABLE FEES (
    SID     NUMBER(5) CONSTRAINT fk_fees_stud REFERENCES STUDENT (SID),
    FDATE   DATE NOT NULL,
    FAMOUNT NUMBER(8, 2) CHECK (FAMOUNT > 0),
    CONSTRAINT pk_fees PRIMARY KEY (SID, FDATE)
);

-- Insert sample records (at least 5 per table)
INSERT INTO HOSTEL VALUES (1, 'Chanakya Hostel', 'Campus East', 400, 'Mr. Patel');
INSERT INTO HOSTEL VALUES (2, 'Tagore Hostel', 'Campus West', 250, 'Mrs. Desai');
INSERT INTO HOSTEL VALUES (3, 'Nehru Hostel', 'Campus North', 350, 'Mr. Joshi');
INSERT INTO HOSTEL VALUES (4, 'Sarojini Hostel', 'Campus South', 200, 'Ms. Shah');
INSERT INTO HOSTEL VALUES (5, 'Raman Hostel', 'Campus Central', 320, 'Mr. Mehta');

INSERT INTO CHARGES VALUES (1, 'single', 15000);
INSERT INTO CHARGES VALUES (1, 'double', 10000);
INSERT INTO CHARGES VALUES (2, 'single', 12000);
INSERT INTO CHARGES VALUES (3, 'single', 18000);
INSERT INTO CHARGES VALUES (4, 'double', 9500);
INSERT INTO CHARGES VALUES (5, 'single', 14000);

INSERT INTO ROOM VALUES (1, 101, 'single', '1st Floor', 1, 'occupied');
INSERT INTO ROOM VALUES (1, 102, 'double', '1st Floor', 2, 'occupied');
INSERT INTO ROOM VALUES (2, 201, 'single', '2nd Floor', 0, 'vacant');
INSERT INTO ROOM VALUES (3, 301, 'single', '3rd Floor', 1, 'occupied');
INSERT INTO ROOM VALUES (4, 401, 'double', '1st Floor', 0, 'vacant');

INSERT INTO STUDENT VALUES (1, 'Amit', '9876543210', 'Male', 'Science', 'Computer Science', 'MCA-1', 1, 101);
INSERT INTO STUDENT VALUES (2, 'Neha', '9876543211', 'Female', 'Medical', 'MBBS', 'FY', 1, 102);
INSERT INTO STUDENT VALUES (3, 'Raj', '9876543212', 'Male', 'Science', 'Physics', 'MSc-1', 1, 102);
INSERT INTO STUDENT VALUES (4, 'Pooja', '9876543213', 'Female', 'Engineering', 'IT', 'BE-3', 3, 301);
INSERT INTO STUDENT VALUES (5, 'Dev', '9876543214', 'Male', 'Science', 'Chemistry', 'BSc-2', 3, 301);

INSERT INTO FEES VALUES (1, DATE '2017-11-10', 15000);
INSERT INTO FEES VALUES (2, DATE '2017-11-15', 10000);
INSERT INTO FEES VALUES (3, DATE '2018-01-05', 20000);
INSERT INTO FEES VALUES (4, DATE '2017-11-20', 18000);
COMMIT;

-- 1. Display the total number of rooms that are presently vacant.
SELECT COUNT(*) AS vacant_rooms FROM ROOM WHERE LOWER(STATUS) = 'vacant';

-- 2. Display number of students of each faculty and department wise staying in each hostel.
SELECT h.HNAME, s.FACULTY, s.DEPT, COUNT(s.SID) AS total_students
FROM HOSTEL h
JOIN STUDENT s ON h.HNO = s.HNO
GROUP BY h.HNAME, s.FACULTY, s.DEPT
ORDER BY h.HNAME, s.FACULTY, s.DEPT;

-- 3. Display hostels, which have at least one single-seated room.
SELECT DISTINCT h.*
FROM HOSTEL h
JOIN ROOM r ON h.HNO = r.HNO
WHERE LOWER(r.RTYPE) = 'single';

-- 4. Display the warden name and hostel address of students of Computer Science department.
SELECT DISTINCT h.WARDEN, h.HADDR
FROM HOSTEL h
JOIN STUDENT s ON h.HNO = s.HNO
WHERE s.DEPT = 'Computer Science';

-- 5. Display those hostel details where single seated or double-seated rooms are vacant.
SELECT DISTINCT h.*
FROM HOSTEL h
JOIN ROOM r ON h.HNO = r.HNO
WHERE LOWER(r.STATUS) = 'vacant'
  AND LOWER(r.RTYPE) IN ('single', 'double');

-- 6. Display details of hostels occupied by medical students.
SELECT DISTINCT h.*
FROM HOSTEL h
JOIN STUDENT s ON h.HNO = s.HNO
WHERE LOWER(s.FACULTY) = 'medical';

-- 7. Display hostels, which are totally occupied to its fullest capacity.
SELECT h.*
FROM HOSTEL h
JOIN STUDENT s ON h.HNO = s.HNO
GROUP BY h.HNO, h.HNAME, h.HADDR, h.TOTAL_CAPACITY, h.WARDEN
HAVING COUNT(s.SID) >= h.TOTAL_CAPACITY;

-- 8. List details about students who are staying in the double-seated rooms of Chanakya Hostel.
SELECT s.*
FROM STUDENT s
JOIN HOSTEL h ON s.HNO = h.HNO
JOIN ROOM r ON s.HNO = r.HNO AND s.RNO = r.RNO
WHERE h.HNAME = 'Chanakya Hostel'
  AND LOWER(r.RTYPE) = 'double';

-- 9. Display the total number of students staying in each room type of each hostel.
SELECT h.HNAME, r.RTYPE, SUM(r.NO_OF_STUDENTS) AS total_students
FROM HOSTEL h
JOIN ROOM r ON h.HNO = r.HNO
GROUP BY h.HNAME, r.RTYPE;

-- 10. Display details about students who have paid fees in the month of Nov. 2017.
SELECT DISTINCT s.*
FROM STUDENT s
JOIN FEES f ON s.SID = f.SID
WHERE TO_CHAR(f.FDATE, 'MON-YYYY') = 'NOV-2017';

-- 11. For those hostels where total capacity is more than 300, display details of students studying in Science faculty.
SELECT s.*
FROM STUDENT s
JOIN HOSTEL h ON s.HNO = h.HNO
WHERE h.TOTAL_CAPACITY > 300
  AND LOWER(s.FACULTY) = 'science';

-- 12. Display hostel details where there are at least 10 vacant rooms.
SELECT h.*
FROM HOSTEL h
JOIN ROOM r ON h.HNO = r.HNO
WHERE LOWER(r.STATUS) = 'vacant'
GROUP BY h.HNO, h.HNAME, h.HADDR, h.TOTAL_CAPACITY, h.WARDEN
HAVING COUNT(r.RNO) >= 10;

-- 13. Display details of students who have still not paid fees.
SELECT *
FROM STUDENT
WHERE SID NOT IN (SELECT DISTINCT SID FROM FEES);

-- 14. Display those hostels where single-seated room is the costliest.
SELECT h.*
FROM HOSTEL h
JOIN CHARGES c ON h.HNO = c.HNO
WHERE LOWER(c.RTYPE) = 'single'
  AND c.CHARGES = (
      SELECT MAX(CHARGES) FROM CHARGES WHERE LOWER(RTYPE) = 'single'
  );

-- 15. Trigger: do not allow to insert or update student record if mobile_no length is less than 10 digits.
CREATE OR REPLACE TRIGGER trg_check_mobile_len
BEFORE INSERT OR UPDATE ON STUDENT
FOR EACH ROW
BEGIN
    IF LENGTH(TRIM(:NEW.MOBILE_NO)) < 10 THEN
        RAISE_APPLICATION_ERROR(-20004, 'Mobile number must be at least 10 digits.');
    END IF;
END;
/

-- 16. PL/SQL block: count total number of student's gender wise.
SET SERVEROUTPUT ON;
DECLARE
    v_male   NUMBER := 0;
    v_female NUMBER := 0;
BEGIN
    SELECT COUNT(*) INTO v_male FROM STUDENT WHERE GENDER = 'Male';
    SELECT COUNT(*) INTO v_female FROM STUDENT WHERE GENDER = 'Female';
    DBMS_OUTPUT.PUT_LINE('Male Students: ' || v_male || ' students Female Students: ' || v_female || ' students');
END;
/
