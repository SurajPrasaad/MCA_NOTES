-- ============================================================================
-- MTCA23104: RDBMS Practical - Set 12 (CUSTOMER & ORDER Database)
-- Oracle SQL & PL/SQL Solutions
-- Note: "ORDER" is quoted because ORDER is an Oracle reserved keyword.
-- ============================================================================

CREATE TABLE CUSTOMER (
    cid     NUMBER(5) CONSTRAINT pk_cust12 PRIMARY KEY,
    fname   VARCHAR2(30) NOT NULL,
    lname   VARCHAR2(30) NOT NULL,
    city    VARCHAR2(30),
    country VARCHAR2(30) NOT NULL,
    phone   VARCHAR2(15)
);

CREATE TABLE "ORDER" (
    oid          NUMBER(5) CONSTRAINT pk_ord12 PRIMARY KEY,
    oDate        DATE NOT NULL,
    oNumber      VARCHAR2(20) UNIQUE NOT NULL,
    cid          NUMBER(5) CONSTRAINT fk_ord_cust REFERENCES CUSTOMER (cid),
    oTotalAmount NUMBER(10, 2) CHECK (oTotalAmount >= 0)
);

-- Insert sample records
INSERT INTO CUSTOMER VALUES (1, 'Aarav', 'Shah', 'Surat', 'India', '9876543210');
INSERT INTO CUSTOMER VALUES (2, 'John', 'Doe', 'New York', 'USA', '1234567890');
INSERT INTO CUSTOMER VALUES (3, 'Wei', 'Chen', 'Beijing', 'China', '8612345678');
INSERT INTO CUSTOMER VALUES (4, 'Priya', 'Patel', 'Ahmedabad', 'India', '9876501234');
INSERT INTO CUSTOMER VALUES (5, 'Sara', 'Ali', 'London', 'UK', '4412345678');

INSERT INTO "ORDER" VALUES (101, DATE '2026-01-15', 'ORD-001', 1, 5500);
INSERT INTO "ORDER" VALUES (102, DATE '2026-02-20', 'ORD-002', 1, 6000);
INSERT INTO "ORDER" VALUES (103, DATE '2026-02-25', 'ORD-003', 2, 5200);
INSERT INTO "ORDER" VALUES (104, DATE '2026-03-10', 'ORD-004', 4, 8000);
COMMIT;

-- 1. List the number of customers in each country. Only include countries with more than 100 customers.
SELECT country, COUNT(*) AS customer_count
FROM CUSTOMER
GROUP BY country
HAVING COUNT(*) > 100;

-- 2. List the number of customers in each country, except China, sorted high to low.
--    Only include countries with 5 or more customers.
SELECT country, COUNT(*) AS customer_count
FROM CUSTOMER
WHERE LOWER(country) <> 'china'
GROUP BY country
HAVING COUNT(*) >= 5
ORDER BY customer_count DESC;

-- 3. List all customers with average orders between Rs.5000 and Rs.6500.
SELECT c.cid, c.fname, c.lname, AVG(o.oTotalAmount) AS avg_order
FROM CUSTOMER c
JOIN "ORDER" o ON c.cid = o.cid
GROUP BY c.cid, c.fname, c.lname
HAVING AVG(o.oTotalAmount) BETWEEN 5000 AND 6500;

-- 4. Create a trigger that executes whenever country is updated in CUSTOMER table.
CREATE OR REPLACE TRIGGER trg_cust_country_update
AFTER UPDATE OF country ON CUSTOMER
FOR EACH ROW
BEGIN
    DBMS_OUTPUT.PUT_LINE(
        'Customer ' || :OLD.cid || ' country changed from ' || :OLD.country || ' to ' || :NEW.country
    );
END;
/

-- 5. Create a function to return customer (cid) with maximum orders.
CREATE OR REPLACE FUNCTION fn_max_order_customer
RETURN NUMBER
IS
    v_cid CUSTOMER.cid%TYPE;
BEGIN
    SELECT cid INTO v_cid
    FROM (
        SELECT cid, COUNT(*) AS cnt
        FROM "ORDER"
        GROUP BY cid
        ORDER BY cnt DESC
    )
    WHERE ROWNUM = 1;
    RETURN v_cid;
END;
/

-- 6. Create a procedure to display unique month names of dates of ORDER table.
CREATE OR REPLACE PROCEDURE sp_unique_order_months
IS
BEGIN
    FOR rec IN (
        SELECT DISTINCT TO_CHAR(oDate, 'Month') AS month_name
        FROM "ORDER"
    ) LOOP
        DBMS_OUTPUT.PUT_LINE(TRIM(rec.month_name));
    END LOOP;
END;
/
