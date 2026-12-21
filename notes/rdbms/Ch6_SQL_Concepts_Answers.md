# Chapter 6: SQL Concepts — Complete Answers & Examples

**Subject:** Relational Database Management System (MTCA23103) | **Weightage:** 20% (8 Hrs)

---

## 1. Classify SQL commands into DDL, DML, DCL, and TCL with examples.

| Category | Purpose | Commands & Examples |
| :--- | :--- | :--- |
| **DDL** (Data Definition) | Defines/modifies database structure | `CREATE TABLE emp (...);`, `ALTER TABLE emp ADD age INT;`, `DROP TABLE emp;` |
| **DML** (Data Manipulation) | Inserts, updates, deletes, queries data | `INSERT INTO emp VALUES (...);`, `UPDATE emp SET sal=5000;`, `SELECT * FROM emp;` |
| **DCL** (Data Control) | Manages user permissions & security | `GRANT SELECT ON emp TO user1;`, `REVOKE SELECT ON emp FROM user1;` |
| **TCL** (Transaction Control) | Manages transaction commits/rollbacks | `COMMIT;`, `ROLLBACK;`, `SAVEPOINT sp1;` |

---

## 2. Differentiate between `WHERE` and `HAVING` clauses.

| Feature | `WHERE` | `HAVING` |
| :--- | :--- | :--- |
| **Purpose** | Filters **individual rows** before grouping. | Filters **groups** after `GROUP BY`. |
| **Aggregate Functions** | Cannot use `SUM`, `COUNT`, `AVG`, etc. | Can use aggregate functions. |
| **Execution Order** | Runs *before* `GROUP BY`. | Runs *after* `GROUP BY`. |

```sql
SELECT Dept_ID, AVG(Salary)
FROM EMP
WHERE Status = 'Active'        -- Filters rows first
GROUP BY Dept_ID
HAVING AVG(Salary) > 50000;    -- Filters groups after aggregation
```

---

## 3. Differentiate between `DELETE`, `TRUNCATE`, and `DROP`.

| Feature | `DELETE` | `TRUNCATE` | `DROP` |
| :--- | :--- | :--- | :--- |
| **Type** | DML | DDL | DDL |
| **Scope** | Removes specific rows (with `WHERE`) or all rows. | Removes **all** rows at once (`WHERE` not allowed). | Removes all rows **and** the table structure. |
| **Rollback** | Can be rolled back (`ROLLBACK`). | Cannot be rolled back (auto-commits). | Cannot be rolled back. |
| **Speed** | Slower (logs each row deletion). | Faster (deallocates data pages). | Fastest. |

---

## 4. Distinguish between Sub-query and Correlated Sub-query with examples.

- **Simple (Non-Correlated) Sub-query:** Inner query executes **once** independently, and its result is passed to the outer query.
  ```sql
  -- Employees earning more than the overall average salary
  SELECT Ename, Salary FROM EMP
  WHERE Salary > (SELECT AVG(Salary) FROM EMP);
  ```
- **Correlated Sub-query:** Inner query references a column from the **outer query**, so it executes **once for every row** processed by the outer query.
  ```sql
  -- Employees earning more than their OWN department's average salary
  SELECT e1.Ename, e1.Salary, e1.Dept_ID
  FROM EMP e1
  WHERE e1.Salary > (
      SELECT AVG(e2.Salary) FROM EMP e2 WHERE e2.Dept_ID = e1.Dept_ID
  );
  ```

---

## 5. Explain `EXISTS`, `ANY`, `ALL`, and `IN` operators with examples.

- **`IN`:** Checks if a value matches any value in a list or subquery result.
  ```sql
  SELECT Ename FROM EMP WHERE Dept_ID IN (10, 20, 30);
  ```
- **`EXISTS`:** Returns `TRUE` if the subquery returns at least one row (commonly used with correlated subqueries).
  ```sql
  SELECT Dname FROM DEPT d
  WHERE EXISTS (SELECT 1 FROM EMP e WHERE e.Dept_ID = d.Dept_ID);
  ```
- **`ANY`:** Returns `TRUE` if the comparison is true for **at least one** value returned by the subquery (`> ANY` means greater than the minimum).
  ```sql
  SELECT Ename FROM EMP WHERE Salary > ANY (SELECT Salary FROM EMP WHERE Dept_ID = 20);
  ```
- **`ALL`:** Returns `TRUE` if the comparison is true for **every** value returned by the subquery (`> ALL` means greater than the maximum).
  ```sql
  SELECT Ename FROM EMP WHERE Salary > ALL (SELECT Salary FROM EMP WHERE Dept_ID = 20);
  ```

---

## 6. What is a View in SQL? Explain its types and advantages.

A **View** is a virtual table based on the result-set of a stored `SELECT` query. It does not store data physically (except Materialized Views).

```sql
CREATE VIEW MCA_Students AS
SELECT Roll_No, Name, CGPA FROM STUDENT WHERE Dept = 'MCA';
```

- **Types:**
  1. **Simple View:** Created from a single table without aggregate functions, `GROUP BY`, or `DISTINCT`. Supports `INSERT`/`UPDATE`/`DELETE` (Updatable).
  2. **Complex View:** Created from multiple tables (`JOIN`) or uses `GROUP BY`/aggregates. Generally **Read-only**.
- **Advantages:** Security (hides sensitive columns), simplicity (saves complex joins), logical data independence.

---

## 7. Explain Integrity Constraints in SQL with `CREATE` and `ALTER` syntax.

1. `PRIMARY KEY`: Uniquely identifies each row; cannot be `NULL`.
2. `FOREIGN KEY`: Links to a `PRIMARY KEY` in another table (`ON DELETE CASCADE` / `ON DELETE SET NULL`).
3. `UNIQUE`: Ensures all values in a column are distinct (allows `NULL`).
4. `NOT NULL`: Prevents `NULL` values.
5. `CHECK`: Enforces a boolean condition on column values.

```sql
CREATE TABLE EMP (
    Emp_ID INT PRIMARY KEY,
    Ename VARCHAR(50) NOT NULL,
    Email VARCHAR(100) UNIQUE,
    Age INT CHECK (Age >= 18),
    Dept_ID INT,
    CONSTRAINT fk_dept FOREIGN KEY (Dept_ID) REFERENCES DEPT(Dept_ID) ON DELETE SET NULL
);

-- Altering table to add a column and constraint
ALTER TABLE EMP ADD Salary DECIMAL(10,2) DEFAULT 25000;
ALTER TABLE EMP ADD CONSTRAINT chk_sal CHECK (Salary > 0);
```

---

## 8. Explain Aggregate Functions and Built-in Functions with examples.

### Aggregate Functions (operate on multiple rows, return 1 value)
- `COUNT(*)`, `SUM(Salary)`, `AVG(Salary)`, `MIN(Salary)`, `MAX(Salary)`.
  ```sql
  SELECT COUNT(*) AS Total_Emp, AVG(Salary) AS Avg_Sal FROM EMP;
  ```

### Built-in Scalar Functions
- **Numeric:** `ABS(-15)` $\rightarrow$ `15`, `ROUND(12.567, 2)` $\rightarrow$ `12.57`, `CEIL(4.2)` $\rightarrow$ `5`, `MOD(10, 3)` $\rightarrow$ `1`.
- **String:** `UPPER('mca')` $\rightarrow$ `'MCA'`, `LOWER('SQL')` $\rightarrow$ `'sql'`, `LENGTH('RDBMS')` $\rightarrow$ `5`, `SUBSTR('Database', 1, 4)` $\rightarrow$ `'Data'`, `CONCAT('A', 'B')` $\rightarrow$ `'AB'`.
- **Date:** `SYSDATE` / `CURRENT_DATE`, `EXTRACT(YEAR FROM Join_Date)`, `MONTHS_BETWEEN(d1, d2)` / `DATEDIFF(d1, d2)`.

---

## 9. Explain SQL Joins and Set Operations with examples.

### SQL Joins
- **`INNER JOIN`:** Returns only matching rows from both tables.
  ```sql
  SELECT e.Ename, d.Dname FROM EMP e INNER JOIN DEPT d ON e.Dept_ID = d.Dept_ID;
  ```
- **`LEFT OUTER JOIN`:** All rows from left table + matching rows from right (else `NULL`).
- **`RIGHT OUTER JOIN`:** All rows from right table + matching rows from left (else `NULL`).
- **`FULL OUTER JOIN`:** All rows from both tables, matched where possible.
- **`SELF JOIN`:** Joining a table to itself (e.g., Employee and Manager in `EMP`):
  ```sql
  SELECT e.Ename AS Employee, m.Ename AS Manager
  FROM EMP e LEFT JOIN EMP m ON e.Mgr_ID = m.Emp_ID;
  ```

### Set Operations (require same number & compatible types of columns)
- `UNION` (distinct combined rows), `UNION ALL` (includes duplicates), `INTERSECT` (common rows), `MINUS` / `EXCEPT` (in first query, not in second).
  ```sql
  SELECT City FROM CUSTOMERS
  UNION
  SELECT City FROM SUPPLIERS;
  ```

---

## 10. Explain Transaction Control Commands (`COMMIT`, `ROLLBACK`, `SAVEPOINT`).

- **`COMMIT`:** Permanently saves all changes made in the current transaction.
- **`SAVEPOINT <name>`:** Creates a bookmark inside a transaction to roll back partially.
- **`ROLLBACK`:** Undoes uncommitted changes (entire transaction or back to a `SAVEPOINT`).

```sql
INSERT INTO ACCOUNT VALUES (101, 5000);
SAVEPOINT sp1;
UPDATE ACCOUNT SET Balance = 4000 WHERE Acc_No = 101;
ROLLBACK TO sp1;   -- Reverts update, keeps INSERT
COMMIT;            -- Permanently saves INSERT
```

---

## 11. [Query Writing] Practice SQL Queries

**Schema:**
- `EMP(Emp_ID, Ename, Job, Salary, Dept_ID)`
- `DEPT(Dept_ID, Dname, Location)`

1. **Department-wise total salary for departments having more than 3 employees, sorted descending:**
   ```sql
   SELECT Dept_ID, SUM(Salary) AS Total_Sal
   FROM EMP
   GROUP BY Dept_ID
   HAVING COUNT(Emp_ID) > 3
   ORDER BY Total_Sal DESC;
   ```
2. **Find the 2nd highest salary:**
   ```sql
   SELECT MAX(Salary) FROM EMP
   WHERE Salary < (SELECT MAX(Salary) FROM EMP);
   ```
3. **Find employees who earn more than the average salary of their own department:**
   ```sql
   SELECT Ename, Salary, Dept_ID FROM EMP e
   WHERE Salary > (SELECT AVG(Salary) FROM EMP WHERE Dept_ID = e.Dept_ID);
   ```
4. **Create a view showing Employee Name, Department Name, and Salary for employees in `'Surat'`:**
   ```sql
   CREATE VIEW Surat_Employees AS
   SELECT e.Ename, d.Dname, e.Salary
   FROM EMP e JOIN DEPT d ON e.Dept_ID = d.Dept_ID
   WHERE d.Location = 'Surat';
   ```
