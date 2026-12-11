-- ============================================================================
-- MTCA23104: RDBMS Practical - Extra Set 5 (Hostel PL/SQL, Triggers & Functions)
-- Oracle SQL & PL/SQL Solutions
-- ============================================================================

CREATE TABLE HOSTEL (
    HNO NUMBER(3) PRIMARY KEY,
    HNAME VARCHAR2(40) NOT NULL,
    HADDR VARCHAR2(100) NOT NULL,
    TOTAL_CAPACITY NUMBER(4) CHECK (TOTAL_CAPACITY > 0),
    WARDEN VARCHAR2(40) NOT NULL
);

CREATE TABLE ROOM (
    HNO NUMBER(3) REFERENCES HOSTEL (HNO),
    RNO NUMBER(4),
    LOCATION VARCHAR2(30),
    NoofStudents NUMBER(2) DEFAULT 0,
    Status VARCHAR2(15) CHECK (LOWER(Status) IN ('occupied', 'vacant')),
    PRIMARY KEY (HNO, RNO)
);

CREATE TABLE STUDENT (
    SID NUMBER(5) PRIMARY KEY,
    SNAME VARCHAR2(50) NOT NULL,
    MOBILENO VARCHAR2(15) NOT NULL,
    GENDER VARCHAR2(10) CHECK (GENDER IN ('Male', 'Female')),
    FACULTY VARCHAR2(30) NOT NULL,
    DEPT VARCHAR2(30) NOT NULL,
    CLASS VARCHAR2(20),
    HNO NUMBER(3),
    RNO NUMBER(4),
    FOREIGN KEY (HNO, RNO) REFERENCES ROOM (HNO, RNO)
);

-- 1. PL/SQL block with proper exception handling to display total number of students gender wise.
SET SERVEROUTPUT ON;
DECLARE
    v_male NUMBER := 0;
    v_female NUMBER := 0;
BEGIN
    SELECT COUNT(*) INTO v_male FROM STUDENT WHERE GENDER = 'Male';
    SELECT COUNT(*) INTO v_female FROM STUDENT WHERE GENDER = 'Female';
    DBMS_OUTPUT.PUT_LINE('Male Students: ' || v_male || ' students and Female Students: ' || v_female || ' students');
EXCEPTION
    WHEN NO_DATA_FOUND THEN
        DBMS_OUTPUT.PUT_LINE('No student records found.');
    WHEN OTHERS THEN
        DBMS_OUTPUT.PUT_LINE('Error: ' || SQLERRM);
END;
/

-- 2. PL/SQL block with proper exception handling to display details of hostels where total capacity > 10 and students studying in Science faculty.
SET SERVEROUTPUT ON;
DECLARE
    CURSOR c_hostel IS
        SELECT DISTINCT h.HNO, h.HNAME, h.HADDR, h.TOTAL_CAPACITY, h.WARDEN
        FROM HOSTEL h
        JOIN STUDENT s ON h.HNO = s.HNO
        WHERE h.TOTAL_CAPACITY > 10
          AND LOWER(s.FACULTY) = 'science';
    v_found BOOLEAN := FALSE;
BEGIN
    FOR rec IN c_hostel LOOP
        v_found := TRUE;
        DBMS_OUTPUT.PUT_LINE('Hostel: ' || rec.HNO || ' | ' || rec.HNAME || ' | Cap: ' || rec.TOTAL_CAPACITY || ' | Warden: ' || rec.WARDEN);
    END LOOP;
    IF NOT v_found THEN
        RAISE NO_DATA_FOUND;
    END IF;
EXCEPTION
    WHEN NO_DATA_FOUND THEN
        DBMS_OUTPUT.PUT_LINE('No matching hostel found.');
    WHEN OTHERS THEN
        DBMS_OUTPUT.PUT_LINE('Error: ' || SQLERRM);
END;
/

-- 3. PL/SQL block with proper exception handling to display room details where Status is Occupied.
SET SERVEROUTPUT ON;
DECLARE
    CURSOR c_room IS
        SELECT HNO, RNO, LOCATION, NoofStudents, Status
        FROM ROOM
        WHERE LOWER(Status) = 'occupied';
    v_found BOOLEAN := FALSE;
BEGIN
    FOR rec IN c_room LOOP
        v_found := TRUE;
        DBMS_OUTPUT.PUT_LINE('Hostel: ' || rec.HNO || ' | Room: ' || rec.RNO || ' | Loc: ' || rec.LOCATION || ' | Students: ' || rec.NoofStudents);
    END LOOP;
    IF NOT v_found THEN
        RAISE NO_DATA_FOUND;
    END IF;
EXCEPTION
    WHEN NO_DATA_FOUND THEN
        DBMS_OUTPUT.PUT_LINE('No occupied rooms found.');
    WHEN OTHERS THEN
        DBMS_OUTPUT.PUT_LINE('Error: ' || SQLERRM);
END;
/

-- 4. Trigger which does not allow insert or update student records if mobile_no length is less than 10 digits.
CREATE OR REPLACE TRIGGER trg_student_mobileno_len
BEFORE INSERT OR UPDATE ON STUDENT
FOR EACH ROW
BEGIN
    IF LENGTH(TRIM(:NEW.MOBILENO)) < 10 THEN
        RAISE_APPLICATION_ERROR(-20011, 'Mobile number length cannot be less than 10 digits.');
    END IF;
END;
/

-- 5. Trigger which does not allow delete the Room where Status is Occupied.
CREATE OR REPLACE TRIGGER trg_room_no_delete_occupied
BEFORE DELETE ON ROOM
FOR EACH ROW
BEGIN
    IF LOWER(:OLD.Status) = 'occupied' THEN
        RAISE_APPLICATION_ERROR(-20012, 'Cannot delete a Room whose Status is Occupied.');
    END IF;
END;
/

-- 6. Function to display/return total number of rooms that are presently vacant.
CREATE OR REPLACE FUNCTION fn_vacant_rooms_count
RETURN NUMBER
IS
    v_count NUMBER := 0;
BEGIN
    SELECT COUNT(*) INTO v_count
    FROM ROOM
    WHERE LOWER(Status) = 'vacant';
    DBMS_OUTPUT.PUT_LINE('Total Vacant Rooms: ' || v_count);
    RETURN v_count;
END;
/

-- 7. Function to display/return total count of students in Computer faculty and CO department.
CREATE OR REPLACE FUNCTION fn_comp_co_students_count
RETURN NUMBER
IS
    v_count NUMBER := 0;
BEGIN
    SELECT COUNT(*) INTO v_count
    FROM STUDENT
    WHERE LOWER(FACULTY) = 'computer'
      AND UPPER(DEPT) = 'CO';
    DBMS_OUTPUT.PUT_LINE('Total Students (Computer / CO): ' || v_count);
    RETURN v_count;
END;
/
