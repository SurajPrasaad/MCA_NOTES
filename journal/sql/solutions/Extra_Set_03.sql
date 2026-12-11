-- ============================================================================
-- MTCA23104: RDBMS Practical - Extra Set 3 (Products Table)
-- Oracle SQL Solutions
-- ============================================================================

CREATE TABLE PRODUCTS (
    PRODUCT_ID NUMBER PRIMARY KEY,
    PRODUCT_NAME VARCHAR2(50),
    CATEGORY VARCHAR2(30),
    PRICE NUMBER(10,2),
    STOCK_QUANTITY NUMBER
);

INSERT INTO PRODUCTS VALUES (1, 'Office Chair', 'Furniture', 4500, 150);
INSERT INTO PRODUCTS VALUES (2, 'Wooden Dining Table', 'Furniture', 18000, 40);
INSERT INTO PRODUCTS VALUES (3, 'Smart Phone X', 'Electronics', 25000, 220);
INSERT INTO PRODUCTS VALUES (4, 'Wireless Earbuds', 'Electronics', 2500, 280);
INSERT INTO PRODUCTS VALUES (5, 'Study Desk', 'Furniture', 6500, 120);
INSERT INTO PRODUCTS VALUES (6, 'Feature Phone', 'Electronics', 1800, 95);
COMMIT;

-- 1. Retrieve all products that belong to the 'Furniture' category.
SELECT * FROM PRODUCTS WHERE CATEGORY = 'Furniture';

-- 2. Retrieve products that have a price less than 5,000.
SELECT * FROM PRODUCTS WHERE PRICE < 5000;

-- 3. Retrieve products where stock quantity is more than 100 but less than 300.
SELECT * FROM PRODUCTS WHERE STOCK_QUANTITY > 100 AND STOCK_QUANTITY < 300;

-- 4. Retrieve products sorted by price in descending order.
SELECT * FROM PRODUCTS ORDER BY PRICE DESC;

-- 5. Retrieve products that have the word 'Phone' in their name.
SELECT * FROM PRODUCTS WHERE PRODUCT_NAME LIKE '%Phone%';

-- 6. Retrieve the total number of products in each category.
SELECT CATEGORY, COUNT(*) AS TOTAL_PRODUCTS FROM PRODUCTS GROUP BY CATEGORY;

-- 7. Retrieve the most expensive product.
SELECT * FROM PRODUCTS WHERE PRICE = (SELECT MAX(PRICE) FROM PRODUCTS);

-- 8. Retrieve the least expensive product in the 'Electronics' category.
SELECT * FROM PRODUCTS
WHERE CATEGORY = 'Electronics'
  AND PRICE = (SELECT MIN(PRICE) FROM PRODUCTS WHERE CATEGORY = 'Electronics');

-- 9. Retrieve products where the stock quantity is an even number.
SELECT * FROM PRODUCTS WHERE MOD(STOCK_QUANTITY, 2) = 0;

-- 10. Retrieve the average price of products in the 'Furniture' category.
SELECT ROUND(AVG(PRICE), 2) AS AVG_FURNITURE_PRICE
FROM PRODUCTS
WHERE CATEGORY = 'Furniture';
