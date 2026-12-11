-- ============================================================================
-- MTCA23104: RDBMS Practical - Set 7 (SHOPPING Database)
-- Oracle SQL & PL/SQL Solutions
-- ============================================================================

CREATE TABLE CUSTOMER (
    cno        NUMBER(5) CONSTRAINT pk_shop_cust PRIMARY KEY,
    cust_name  VARCHAR2(50) NOT NULL,
    cust_phone VARCHAR2(15) CONSTRAINT uq_cust_phone UNIQUE NOT NULL,
    location   VARCHAR2(40) NOT NULL,
    gender     VARCHAR2(10) CHECK (gender IN ('Male', 'Female'))
);

CREATE TABLE ITEM (
    itemno      NUMBER(5) CONSTRAINT pk_item PRIMARY KEY,
    itemname    VARCHAR2(50) NOT NULL,
    color       VARCHAR2(20),
    weight      NUMBER(8, 2) CHECK (weight > 0),
    expire_date DATE,
    price       NUMBER(10, 2) CHECK (price > 0),
    shop_name   VARCHAR2(40) NOT NULL
);

CREATE TABLE CUST_ITEM (
    cno                NUMBER(5) CONSTRAINT fk_ci_cust REFERENCES CUSTOMER (cno),
    itemno             NUMBER(5) CONSTRAINT fk_ci_item REFERENCES ITEM (itemno),
    quantity_purchased NUMBER(5) CHECK (quantity_purchased > 0),
    date_purchase      DATE DEFAULT SYSDATE,
    CONSTRAINT pk_cust_item PRIMARY KEY (cno, itemno, date_purchase)
);

-- Insert sample records
INSERT INTO CUSTOMER VALUES (1, 'Ramesh', '9912345678', 'Surat', 'Male');
INSERT INTO CUSTOMER VALUES (2, 'Suresh', '9987654321', 'Surat', 'Male');
INSERT INTO CUSTOMER VALUES (3, 'Geeta', '9811223344', 'Vadodara', 'Female');
INSERT INTO CUSTOMER VALUES (4, 'Seema', '9922334455', 'Ahmedabad', 'Female');
INSERT INTO CUSTOMER VALUES (5, 'Kiran', '9733445566', 'Rajkot', 'Male');

INSERT INTO ITEM VALUES (10, 'pen', 'black', 15, ADD_MONTHS(SYSDATE, 1), 20, 'Alpha Mart');
INSERT INTO ITEM VALUES (20, 'shirt', 'white', 250, ADD_MONTHS(SYSDATE, 6), 1200, 'Alpha Mart');
INSERT INTO ITEM VALUES (30, 'shoes', 'brown', 600, ADD_MONTHS(SYSDATE, 12), 2500, 'Beta Store');
INSERT INTO ITEM VALUES (40, 'watch', 'black', 120, DATE '2027-01-15', 4500, 'Alpha Mart');
INSERT INTO ITEM VALUES (50, 'laptop', 'silver', 1800, DATE '2028-05-01', 65000, 'Tech Hub');

INSERT INTO CUST_ITEM VALUES (1, 10, 5, DATE '2026-11-01');
INSERT INTO CUST_ITEM VALUES (1, 20, 2, DATE '2026-11-02');
INSERT INTO CUST_ITEM VALUES (2, 30, 1, DATE '2026-11-05');
INSERT INTO CUST_ITEM VALUES (3, 40, 3, DATE '2026-11-10');
INSERT INTO CUST_ITEM VALUES (4, 10, 10, DATE '2026-11-12');
COMMIT;

-- 1. Delete the items whose price is more than 50000.
DELETE FROM CUST_ITEM WHERE itemno IN (SELECT itemno FROM ITEM WHERE price > 50000);
DELETE FROM ITEM WHERE price > 50000;

-- 2. Find the names of the customer who is located in same location as that of other customer.
SELECT DISTINCT c1.cust_name
FROM CUSTOMER c1
JOIN CUSTOMER c2 ON c1.location = c2.location AND c1.cno <> c2.cno;

-- 3. Display the names of items which is black, white & brown in color.
SELECT itemname FROM ITEM WHERE LOWER(color) IN ('black', 'white', 'brown');

-- 4. Display the names of all the items whose names lies between 'p' and 's'.
SELECT itemname
FROM ITEM
WHERE LOWER(SUBSTR(itemname, 1, 1)) BETWEEN 'p' AND 's';

-- 5. Find the item which is having less weight (minimum weight).
SELECT * FROM ITEM WHERE weight = (SELECT MIN(weight) FROM ITEM);

-- 6. Add one month more to those items whose item no = 40.
UPDATE ITEM SET expire_date = ADD_MONTHS(expire_date, 1) WHERE itemno = 40;

-- 7. Count total number of items which is going to expire in next month.
SELECT COUNT(*) AS expiring_next_month
FROM ITEM
WHERE TO_CHAR(expire_date, 'YYYY-MM') = TO_CHAR(ADD_MONTHS(SYSDATE, 1), 'YYYY-MM');

-- 8. List all customers whose phone number starts with '99'.
SELECT * FROM CUSTOMER WHERE cust_phone LIKE '99%';

-- 9. Display total value (qty*price) for all items.
SELECT i.itemno, i.itemname, SUM(ci.quantity_purchased * i.price) AS total_value
FROM ITEM i
JOIN CUST_ITEM ci ON i.itemno = ci.itemno
GROUP BY i.itemno, i.itemname;

-- 10. List customer details who has purchased maximum number of items.
SELECT c.*
FROM CUSTOMER c
JOIN CUST_ITEM ci ON c.cno = ci.cno
GROUP BY c.cno, c.cust_name, c.cust_phone, c.location, c.gender
HAVING SUM(ci.quantity_purchased) = (
    SELECT MAX(SUM(quantity_purchased)) FROM CUST_ITEM GROUP BY cno
);

-- 11. Display total price item wise.
SELECT i.itemno, i.itemname, SUM(ci.quantity_purchased * i.price) AS total_price
FROM ITEM i
JOIN CUST_ITEM ci ON i.itemno = ci.itemno
GROUP BY i.itemno, i.itemname;

-- 12. List name of items, customer details and qty purchased.
SELECT i.itemname, c.cno, c.cust_name, c.cust_phone, c.location, ci.quantity_purchased
FROM CUST_ITEM ci
JOIN CUSTOMER c ON ci.cno = c.cno
JOIN ITEM i ON ci.itemno = i.itemno;

-- 13. PL/SQL procedure to display formatted shop bill report.
CREATE OR REPLACE PROCEDURE sp_shop_report (p_shop_name IN VARCHAR2)
IS
    v_line_total NUMBER;
    v_grand_total NUMBER := 0;
BEGIN
    DBMS_OUTPUT.PUT_LINE('Today''s Date: ' || TO_CHAR(SYSDATE, 'DD-MON-YYYY') || '    Shop name: ' || p_shop_name);
    DBMS_OUTPUT.PUT_LINE('--------------------------------------------------------------------------');
    DBMS_OUTPUT.PUT_LINE(
        RPAD('Item no', 10) || RPAD('Item name', 15) || RPAD('Expire date', 14) ||
        RPAD('Quantity', 10) || RPAD('Price', 10) || 'Total Rs.'
    );
    DBMS_OUTPUT.PUT_LINE('--------------------------------------------------------------------------');

    FOR rec IN (
        SELECT i.itemno, i.itemname, i.expire_date,
               NVL(SUM(ci.quantity_purchased), 0) AS qty, i.price
        FROM ITEM i
        LEFT JOIN CUST_ITEM ci ON i.itemno = ci.itemno
        WHERE LOWER(i.shop_name) = LOWER(p_shop_name)
        GROUP BY i.itemno, i.itemname, i.expire_date, i.price
    ) LOOP
        v_line_total := rec.qty * rec.price;
        v_grand_total := v_grand_total + v_line_total;
        DBMS_OUTPUT.PUT_LINE(
            RPAD(rec.itemno, 10) || RPAD(rec.itemname, 15) ||
            RPAD(TO_CHAR(rec.expire_date, 'DD-MON-YYYY'), 14) ||
            RPAD(rec.qty, 10) || RPAD(rec.price, 10) || v_line_total
        );
    END LOOP;

    DBMS_OUTPUT.PUT_LINE('--------------------------------------------------------------------------');
    DBMS_OUTPUT.PUT_LINE('Grand Total Rs. ' || v_grand_total);
END;
/

-- 14. Trigger: do not allow insertion / updation / deletion of Item details on Sunday.
CREATE OR REPLACE TRIGGER trg_block_item_sunday
BEFORE INSERT OR UPDATE OR DELETE ON ITEM
BEGIN
    IF TRIM(TO_CHAR(SYSDATE, 'DAY', 'NLS_DATE_LANGUAGE=ENGLISH')) = 'SUNDAY' THEN
        RAISE_APPLICATION_ERROR(-20006, 'DML operations on ITEM are not allowed on Sunday.');
    END IF;
END;
/
