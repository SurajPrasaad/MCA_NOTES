-- ============================================================================
-- MTCA23104: RDBMS Practical - Set 20 (DUAL & Data Dictionary Queries)
-- Oracle SQL Solutions
-- ============================================================================

-- 1. Find out the names of all the tables, views and constraints associated with current tables in the system.
SELECT table_name FROM USER_TABLES;
SELECT view_name FROM USER_VIEWS;
SELECT constraint_name, constraint_type, table_name FROM USER_CONSTRAINTS;

-- 2. Write a query to add 15 days to the current date.
SELECT SYSDATE + 15 AS date_plus_15_days FROM DUAL;

-- 3. Write a query to Add and subtract 5 months from the current month.
SELECT ADD_MONTHS(SYSDATE, 5)  AS plus_5_months,
       ADD_MONTHS(SYSDATE, -5) AS minus_5_months
FROM DUAL;

-- 4. Find out the ASCII equivalent of character 'M'.
SELECT ASCII('M') AS ascii_of_M FROM DUAL;

-- 5. Find out the character equivalent of ASCII 67, 65 and 84.
SELECT CHR(67) || CHR(65) || CHR(84) AS chars_67_65_84 FROM DUAL;

-- 6. Write a query to find the last day of the month.
SELECT LAST_DAY(SYSDATE) AS last_day_of_month FROM DUAL;

-- 7. Find out how many days are left in the current month.
SELECT LAST_DAY(TRUNC(SYSDATE)) - TRUNC(SYSDATE) AS days_left_in_month FROM DUAL;

-- 8. Write a query to calculate the Date difference between current date and 20/05/2015.
SELECT TRUNC(SYSDATE) - TO_DATE('20/05/2015', 'DD/MM/YYYY') AS days_difference FROM DUAL;

-- 9. Write a query to Calculate the number of months between current date and 03/03/2016.
SELECT ROUND(MONTHS_BETWEEN(SYSDATE, TO_DATE('03/03/2016', 'DD/MM/YYYY')), 2) AS months_difference FROM DUAL;

-- 10. Find out the second occurrence of 'or' from third position in the string 'corporate floor'.
SELECT INSTR('corporate floor', 'or', 3, 2) AS second_occ_or FROM DUAL;

-- 11. Find out log to the base 3 of 81.
SELECT LOG(3, 81) AS log_base3_81 FROM DUAL;

-- 12. Convert the string 'gujarat technological university' so that first character of each word is in capital.
SELECT INITCAP('gujarat technological university') AS title_case FROM DUAL;

-- 13. Convert the string 'jack and jue' into 'black and blue'.
SELECT REPLACE('jack and jue', 'j', 'bl') AS converted_str FROM DUAL;

-- 14. Round off the date 27-July-2016 to the current year (nearest year).
SELECT ROUND(TO_DATE('27-JUL-2016', 'DD-MON-YYYY'), 'YEAR') AS rounded_year FROM DUAL;

-- 15. Find out the user name and user id of currently logged on user.
SELECT USER AS current_username, UID AS current_user_id FROM DUAL;
