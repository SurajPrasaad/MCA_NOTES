# Chapter 6: Most Expected SQL Queries for Exam (Hinglish + Examples)

**Subject:** RDBMS (MTCA23103) | **Chapter 6 Weightage:** 20% (Highest!)

> **Exam Tip:** Exam mein 1 ya 2 tables dekar **5 se 8 SQL queries** likhne ko aati hain (6–10 Marks). Har query ke end mein semicolon `;` lagayein aur `WHERE` vs `HAVING` ka dhyan rakhein!

---

## Set 1: `EMP` & `DEPT` Tables (90% Exam Mein Yahi Aata Hai!)

**Given Schema:**
- `DEPT(Dept_ID [PK], Dname, Location)`
- `EMP(Emp_ID [PK], Ename, Job, Mgr_ID, Hire_Date, Salary, Dept_ID [FK])`

### A. Basic, Pattern Matching (`LIKE`) & `ORDER BY`
1. **Un employees ka naam aur salary dikhao jinki salary 30,000 se zyada hai, salary ke descending order mein:**
   ```sql
   SELECT Ename, Salary
   FROM EMP
   WHERE Salary > 30000
   ORDER BY Salary DESC;
   ```
2. **Un employees ko dikhao jinka naam `'A'` se start hota hai:**
   ```sql
   SELECT * FROM EMP WHERE Ename LIKE 'A%';
   ```
3. **Un employees ko dikhao jinka naam exact 5 letters ka hai aur second letter `'a'` hai:**
   ```sql
   SELECT * FROM EMP WHERE Ename LIKE '_a___';
   ```
4. **Un employees ko dikhao jinki salary 25,000 se 50,000 ke beech hai (`BETWEEN`):**
   ```sql
   SELECT Ename, Salary FROM EMP WHERE Salary BETWEEN 25000 AND 50000;
   ```
5. **Un employees ko dikhao jinka koi manager nahi hai (`IS NULL`):**
   ```sql
   SELECT Ename FROM EMP WHERE Mgr_ID IS NULL;
   ```

### B. Aggregate Functions, `GROUP BY` & `HAVING` (Guaranteed!)
6. **Har department ki total salary, average salary aur employee count dikhao:**
   ```sql
   SELECT Dept_ID, COUNT(Emp_ID) AS Total_Emp, SUM(Salary) AS Total_Sal, AVG(Salary) AS Avg_Sal
   FROM EMP
   GROUP BY Dept_ID;
   ```
7. **Sirf un departments ko dikhao jahan 3 se zyada employees kaam karte hain (`HAVING`):**
   ```sql
   SELECT Dept_ID, COUNT(Emp_ID) AS Total_Emp
   FROM EMP
   GROUP BY Dept_ID
   HAVING COUNT(Emp_ID) > 3;
   ```
8. **Har department ki maximum salary dikhao, sirf un departments ki jahan average salary 40,000 se zyada hai:**
   ```sql
   SELECT Dept_ID, MAX(Salary) AS Max_Sal
   FROM EMP
   GROUP BY Dept_ID
   HAVING AVG(Salary) > 40000
   ORDER BY Max_Sal DESC;
   ```

### C. `JOIN` Queries (`INNER`, `LEFT`, `SELF JOIN`)
9. **Har employee ka naam aur uske department ka naam (`Dname`) dikhao:**
   ```sql
   SELECT e.Ename, d.Dname
   FROM EMP e
   INNER JOIN DEPT d ON e.Dept_ID = d.Dept_ID;
   ```
10. **`'Surat'` location mein kaam karne wale sabhi employees ke naam dikhao:**
    ```sql
    SELECT e.Ename, e.Salary
    FROM EMP e
    INNER JOIN DEPT d ON e.Dept_ID = d.Dept_ID
    WHERE d.Location = 'Surat';
    ```
11. **Har department ka naam aur usme kitne employees hain dikhao (empty departments bhi dikhne chahiye — `LEFT JOIN`):**
    ```sql
    SELECT d.Dname, COUNT(e.Emp_ID) AS Emp_Count
    FROM DEPT d
    LEFT JOIN EMP e ON d.Dept_ID = e.Dept_ID
    GROUP BY d.Dname;
    ```
12. **Har employee ka naam aur uske Manager ka naam dikhao (`SELF JOIN` — Very Important!):**
    ```sql
    SELECT e.Ename AS Employee, m.Ename AS Manager
    FROM EMP e
    LEFT JOIN EMP m ON e.Mgr_ID = m.Emp_ID;
    ```

### D. Subqueries, Correlated Subqueries & `EXISTS`/`ANY`/`ALL` (Very High Chance!)
13. **2nd Highest Salary nikalo (Most Repeated Exam Question!):**
    ```sql
    SELECT MAX(Salary) AS Second_Highest
    FROM EMP
    WHERE Salary < (SELECT MAX(Salary) FROM EMP);
    ```
14. **Highest salary paane wale employee ka naam aur salary dikhao:**
    ```sql
    SELECT Ename, Salary
    FROM EMP
    WHERE Salary = (SELECT MAX(Salary) FROM EMP);
    ```
15. **Un employees ko dikhao jo company ki overall average salary se zyada kamate hain:**
    ```sql
    SELECT Ename, Salary
    FROM EMP
    WHERE Salary > (SELECT AVG(Salary) FROM EMP);
    ```
16. **Un employees ko dikhao jo apne KHUD ke department ki average salary se zyada kamate hain (Correlated Subquery):**
    ```sql
    SELECT e1.Ename, e1.Salary, e1.Dept_ID
    FROM EMP e1
    WHERE e1.Salary > (
        SELECT AVG(e2.Salary)
        FROM EMP e2
        WHERE e2.Dept_ID = e1.Dept_ID
    );
    ```
17. **Un employees ko dikhao jinki salary Dept 20 ke SABHI employees se zyada hai (`ALL`):**
    ```sql
    SELECT Ename, Salary
    FROM EMP
    WHERE Salary > ALL (SELECT Salary FROM EMP WHERE Dept_ID = 20);
    ```
18. **Un departments ko dikhao jahan kam se kam 1 employee kaam karta hai (`EXISTS`):**
    ```sql
    SELECT d.Dname
    FROM DEPT d
    WHERE EXISTS (SELECT 1 FROM EMP e WHERE e.Dept_ID = d.Dept_ID);
    ```

### E. `UPDATE`, `DELETE` & `VIEW` Queries
19. **Dept 10 ke sabhi employees ki salary 10% badhao:**
    ```sql
    UPDATE EMP
    SET Salary = Salary * 1.10
    WHERE Dept_ID = 10;
    ```
20. **`'Sales'` department mein kaam karne wale employees ko delete karo:**
    ```sql
    DELETE FROM EMP
    WHERE Dept_ID = (SELECT Dept_ID FROM DEPT WHERE Dname = 'Sales');
    ```
21. **Ek View banao jo sirf `'MCA'` ya `'IT'` department ke employees ka naam aur salary dikhaye:**
    ```sql
    CREATE VIEW IT_Employees AS
    SELECT e.Ename, e.Salary, d.Dname
    FROM EMP e
    JOIN DEPT d ON e.Dept_ID = d.Dept_ID
    WHERE d.Dname = 'IT';
    ```

---

## Set 2: `STUDENT`, `COURSE` & `ENROLL` Tables (2nd Most Common!)

**Given Schema:**
- `STUDENT(Sid [PK], Sname, City, Age)`
- `COURSE(Cid [PK], Cname, Fees)`
- `ENROLL(Sid [FK], Cid [FK], Marks)`

1. **Course `'DBMS'` mein enrolled sabhi students ke naam dikhao:**
   ```sql
   SELECT s.Sname
   FROM STUDENT s
   JOIN ENROLL e ON s.Sid = e.Sid
   JOIN COURSE c ON e.Cid = c.Cid
   WHERE c.Cname = 'DBMS';
   ```
2. **Har course ka naam aur usme enrolled students ki sankhya dikhao:**
   ```sql
   SELECT c.Cname, COUNT(e.Sid) AS Total_Students
   FROM COURSE c
   LEFT JOIN ENROLL e ON c.Cid = e.Cid
   GROUP BY c.Cname;
   ```
3. **Un students ke naam dikhao jo kisi bhi course mein enrolled NAHI hain:**
   ```sql
   SELECT Sname FROM STUDENT
   WHERE Sid NOT IN (SELECT Sid FROM ENROLL);
   ```
4. **Har student ke average marks dikhao (sirf unke jinke average marks > 75 hain):**
   ```sql
   SELECT s.Sname, AVG(e.Marks) AS Avg_Marks
   FROM STUDENT s
   JOIN ENROLL e ON s.Sid = e.Sid
   GROUP BY s.Sid, s.Sname
   HAVING AVG(e.Marks) > 75;
   ```

---

## Exam-Day SQL Golden Rules (Galti Mat Karna!)
1. **`NULL` check karne ke liye `= NULL` nahi, `IS NULL` ya `IS NOT NULL` likhein.**
2. **`SELECT` mein jo non-aggregate column likho, woh `GROUP BY` mein hona zaroori hai.**
3. **Aggregate condition (`AVG`, `COUNT`, `SUM`) hamesha `HAVING` mein likhein, `WHERE` mein nahi.**
4. **String values hamesha single quotes `'Surat'` mein likhein.**
