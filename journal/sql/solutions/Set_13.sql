-- ============================================================================
-- MTCA23104: RDBMS Practical - Set 13 (DISTRIBUTOR & ITEM Database)
-- Oracle SQL Solutions
-- ============================================================================

CREATE TABLE DISTRIBUTOR (
    dno      NUMBER(4) CONSTRAINT pk_dist PRIMARY KEY,
    dname    VARCHAR2(50) NOT NULL,
    daddress VARCHAR2(100),
    dphone   VARCHAR2(15)
);

CREATE TABLE ITEM (
    itemno   VARCHAR2(10) CONSTRAINT pk_item13 PRIMARY KEY,
    itemname VARCHAR2(50) NOT NULL,
    colour   VARCHAR2(20),
    weight   NUMBER(8, 2)
);

CREATE TABLE DIST_ITEM (
    dno    NUMBER(4) CONSTRAINT fk_di_dist REFERENCES DISTRIBUTOR (dno),
    itemno VARCHAR2(10) CONSTRAINT fk_di_item REFERENCES ITEM (itemno),
    qty    NUMBER(6) CHECK (qty > 0),
    CONSTRAINT pk_dist_item PRIMARY KEY (dno, itemno)
);

-- Insert sample records
INSERT INTO DISTRIBUTOR VALUES (1, 'Alpha Builders', 'London', '9876543210');
INSERT INTO DISTRIBUTOR VALUES (2, 'Mr. Talkative', 'Surat', '1234567890');
INSERT INTO DISTRIBUTOR VALUES (3, 'Soham Traders', 'London', '1234567890');
INSERT INTO DISTRIBUTOR VALUES (4, 'Mohan & Co', 'Mumbai', NULL);

INSERT INTO ITEM VALUES ('I1', 'Bolt', 'Black', 15);
INSERT INTO ITEM VALUES ('I7', 'Nut', 'Black', 10);
INSERT INTO ITEM VALUES ('I100', 'Pipe', 'Black', 120);
INSERT INTO ITEM VALUES ('I200', 'Plate', 'Silver', 250);
INSERT INTO ITEM VALUES ('I300', 'Unused Part', 'Red', 50);

INSERT INTO DIST_ITEM VALUES (1, 'I1', 1200);
INSERT INTO DIST_ITEM VALUES (1, 'I100', 500);
INSERT INTO DIST_ITEM VALUES (2, 'I7', 200);
INSERT INTO DIST_ITEM VALUES (3, 'I200', 50);
COMMIT;

-- 1. Add a column CONTACT_PERSON to the DISTRIBUTOR table with the not null constraint.
-- (Provide a DEFAULT value when adding NOT NULL to a non-empty table)
ALTER TABLE DISTRIBUTOR ADD CONTACT_PERSON VARCHAR2(50) DEFAULT 'Manager' NOT NULL;

-- 2. Create a view LONDON_DIST on DIST_ITEM for London distributors WITH CHECK OPTION.
CREATE OR REPLACE VIEW LONDON_DIST AS
SELECT di.dno, di.itemno, di.qty
FROM DIST_ITEM di
WHERE di.dno IN (SELECT dno FROM DISTRIBUTOR WHERE LOWER(daddress) = 'london')
WITH CHECK OPTION;

-- 3. Display the details of all those items that have never been supplied.
SELECT *
FROM ITEM
WHERE itemno NOT IN (SELECT DISTINCT itemno FROM DIST_ITEM);

-- 4. Delete all those items that have been supplied only once.
DELETE FROM DIST_ITEM
WHERE itemno IN (
    SELECT itemno FROM DIST_ITEM GROUP BY itemno HAVING COUNT(*) = 1
);
DELETE FROM ITEM
WHERE itemno NOT IN (SELECT DISTINCT itemno FROM DIST_ITEM);

-- 5. List the names of distributors who have an 'A' and also a 'B' somewhere in their names.
SELECT dname
FROM DISTRIBUTOR
WHERE UPPER(dname) LIKE '%A%'
  AND UPPER(dname) LIKE '%B%';

-- 6. Count the number of items having the same colour but not having weight between 20 and 100.
SELECT colour, COUNT(*) AS item_count
FROM ITEM
WHERE weight NOT BETWEEN 20 AND 100
GROUP BY colour;

-- 7. Display all those distributors who have supplied more than 1000 parts of the same type.
SELECT DISTINCT d.*
FROM DISTRIBUTOR d
JOIN DIST_ITEM di ON d.dno = di.dno
WHERE di.qty > 1000;

-- 8. Display the average weight of items of the same colour provided at least three items have that colour.
SELECT colour, ROUND(AVG(weight), 2) AS avg_weight
FROM ITEM
GROUP BY colour
HAVING COUNT(*) >= 3;

-- 9. Display the position where a distributor name has an 'OH' in its spelling somewhere after the fourth character.
SELECT dname, INSTR(UPPER(dname), 'OH', 5) AS oh_position
FROM DISTRIBUTOR
WHERE INSTR(UPPER(dname), 'OH', 5) > 0;

-- 10. Count the number of distributors who have a phone connection and are supplying item number 'I100'.
SELECT COUNT(DISTINCT d.dno) AS dist_count
FROM DISTRIBUTOR d
JOIN DIST_ITEM di ON d.dno = di.dno
WHERE d.dphone IS NOT NULL
  AND di.itemno = 'I100';

-- 11. Create a view containing distributor name, item name and the quantity supplied.
CREATE OR REPLACE VIEW vw_dist_supply AS
SELECT d.dname, i.itemname, di.qty
FROM DISTRIBUTOR d
JOIN DIST_ITEM di ON d.dno = di.dno
JOIN ITEM i ON di.itemno = i.itemno;

-- 12. List the name, address and phone number of distributors who have the same three digits in their number as 'Mr. Talkative'.
SELECT dname, daddress, dphone
FROM DISTRIBUTOR
WHERE SUBSTR(dphone, 1, 3) = (
    SELECT SUBSTR(dphone, 1, 3) FROM DISTRIBUTOR WHERE dname = 'Mr. Talkative'
);

-- 13. List all distributor names who supply either item I1 or I7 or the quantity supplied is more than 100.
SELECT DISTINCT d.dname
FROM DISTRIBUTOR d
JOIN DIST_ITEM di ON d.dno = di.dno
WHERE di.itemno IN ('I1', 'I7')
   OR di.qty > 100;

-- 14. Display the data of the top three heaviest ITEMS.
SELECT *
FROM (
    SELECT * FROM ITEM ORDER BY weight DESC
)
WHERE ROWNUM <= 3;
