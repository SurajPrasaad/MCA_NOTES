-- ============================================================================
-- MTCA23104: RDBMS Practical - Extra Set 4 (Orders Table)
-- Oracle SQL Solutions
-- ============================================================================

CREATE TABLE ORDERS (
    ORDER_ID NUMBER PRIMARY KEY,
    CUSTOMER_NAME VARCHAR2(50),
    ORDER_DATE DATE,
    TOTAL_AMOUNT NUMBER(10,2),
    STATUS VARCHAR2(20)
);

INSERT INTO ORDERS VALUES (101, 'Meera Patel', SYSDATE - 2, 750, 'Shipped');
INSERT INTO ORDERS VALUES (102, 'Suresh Verma', SYSDATE - 5, 1200, 'Delivered');
INSERT INTO ORDERS VALUES (103, 'Deepak Sharma', SYSDATE - 10, 450, 'Pending');
INSERT INTO ORDERS VALUES (104, 'Geeta Nair', SYSDATE - 1, 950, 'Pending');
INSERT INTO ORDERS VALUES (105, 'Aarav Shah', SYSDATE - 3, 2500, 'Delivered');
INSERT INTO ORDERS VALUES (106, 'Neelam Joshi', SYSDATE - 6, 600, 'Shipped');
COMMIT;

-- 1. Retrieve orders placed in the last 7 days.
SELECT * FROM ORDERS WHERE ORDER_DATE >= SYSDATE - 7;

-- 2. Retrieve orders where the total amount is between 400 and 1,000.
SELECT * FROM ORDERS WHERE TOTAL_AMOUNT BETWEEN 400 AND 1000;

-- 3. Retrieve orders where the customer name contains 'e' at least twice.
SELECT * FROM ORDERS WHERE LOWER(CUSTOMER_NAME) LIKE '%e%e%';

-- 4. Retrieve orders where the status is either 'Shipped' or 'Delivered'.
SELECT * FROM ORDERS WHERE STATUS IN ('Shipped', 'Delivered');

-- 5. Retrieve orders sorted by total amount in ascending order.
SELECT * FROM ORDERS ORDER BY TOTAL_AMOUNT ASC;

-- 6. Retrieve the total number of orders for each status.
SELECT STATUS, COUNT(*) AS TOTAL_ORDERS FROM ORDERS GROUP BY STATUS;

-- 7. Retrieve the order with the highest total amount.
SELECT * FROM ORDERS WHERE TOTAL_AMOUNT = (SELECT MAX(TOTAL_AMOUNT) FROM ORDERS);

-- 8. Retrieve the first 5 orders based on order date (newest orders first).
SELECT * FROM (
    SELECT * FROM ORDERS ORDER BY ORDER_DATE DESC
) WHERE ROWNUM <= 5;

-- 9. Retrieve orders where the order ID is an odd number.
SELECT * FROM ORDERS WHERE MOD(ORDER_ID, 2) <> 0;

-- 10. Retrieve the sum of total amounts for orders that are 'Pending'.
SELECT SUM(TOTAL_AMOUNT) AS PENDING_TOTAL_AMOUNT
FROM ORDERS
WHERE STATUS = 'Pending';
