# Chapter 6: SQL Concepts (Detailed Hinglish Q&A + Diagrams)

**Subject:** Relational Database Management System (MTCA23103) | **Weightage:** 20% (8 Hrs — Highest!)

---

### Q1. SQL Commands ko DDL, DML, DCL aur TCL mein examples ke saath classify karo.
**Answer:**

<svg viewBox="0 0 600 85" width="100%" style="max-width:580px;display:block;margin:8px auto;" xmlns="http://www.w3.org/2000/svg">
  <rect x="15" y="12" width="130" height="58" rx="6" fill="#dbeafe" stroke="#2563eb"/>
  <text x="80" y="34" text-anchor="middle" font-size="11.5" font-weight="bold" fill="#1e3a8a">DDL (Structure)</text>
  <text x="80" y="54" text-anchor="middle" font-size="9">CREATE, ALTER, DROP</text>
  <rect x="162" y="12" width="130" height="58" rx="6" fill="#dcfce7" stroke="#16a34a"/>
  <text x="227" y="34" text-anchor="middle" font-size="11.5" font-weight="bold" fill="#14532d">DML (Data)</text>
  <text x="227" y="54" text-anchor="middle" font-size="9">SELECT, INSERT, UPDATE</text>
  <rect x="309" y="12" width="130" height="58" rx="6" fill="#fef3c7" stroke="#d97706"/>
  <text x="374" y="34" text-anchor="middle" font-size="11.5" font-weight="bold" fill="#78350f">DCL (Security)</text>
  <text x="374" y="54" text-anchor="middle" font-size="9.5">GRANT, REVOKE</text>
  <rect x="456" y="12" width="130" height="58" rx="6" fill="#fce7f3" stroke="#db2777"/>
  <text x="521" y="34" text-anchor="middle" font-size="11.5" font-weight="bold" fill="#831843">TCL (Transaction)</text>
  <text x="521" y="54" text-anchor="middle" font-size="9">COMMIT, ROLLBACK</text>
</svg>

1. **DDL (Data Definition Language):** Database tables aur structure banane/badalne ke liye (`CREATE`, `ALTER`, `DROP`, `TRUNCATE`). Auto-commit hoti hain.
2. **DML (Data Manipulation Language):** Tables ke andar data insert, update, delete aur retrieve karne ke liye (`SELECT`, `INSERT`, `UPDATE`, `DELETE`).
3. **DCL (Data Control Language):** Users ko access permissions dene ya wapas lene ke liye (`GRANT`, `REVOKE`).
4. **TCL (Transaction Control Language):** DML changes ko permanently save ya undo karne ke liye (`COMMIT`, `ROLLBACK`, `SAVEPOINT`).

---

### Q2. `WHERE` vs `HAVING` aur `DELETE` vs `TRUNCATE` vs `DROP` ko detail mein samjhao.
**Answer:**

<svg viewBox="0 0 600 65" width="100%" style="max-width:580px;display:block;margin:8px auto;" xmlns="http://www.w3.org/2000/svg">
  <rect x="8" y="15" width="75" height="32" rx="4" fill="#dbeafe" stroke="#2563eb"/>
  <text x="45" y="35" text-anchor="middle" font-size="10" font-weight="bold">1. FROM</text>
  <line x1="83" y1="31" x2="103" y2="31" stroke="#0f172a" stroke-width="1.5"/>
  <rect x="103" y="15" width="82" height="32" rx="4" fill="#fef3c7" stroke="#d97706"/>
  <text x="144" y="35" text-anchor="middle" font-size="10" font-weight="bold">2. WHERE</text>
  <line x1="185" y1="31" x2="205" y2="31" stroke="#0f172a" stroke-width="1.5"/>
  <rect x="205" y="15" width="95" height="32" rx="4" fill="#dcfce7" stroke="#16a34a"/>
  <text x="252" y="35" text-anchor="middle" font-size="10" font-weight="bold">3. GROUP BY</text>
  <line x1="300" y1="31" x2="320" y2="31" stroke="#0f172a" stroke-width="1.5"/>
  <rect x="320" y="15" width="85" height="32" rx="4" fill="#fce7f3" stroke="#db2777"/>
  <text x="362" y="35" text-anchor="middle" font-size="10" font-weight="bold">4. HAVING</text>
  <line x1="405" y1="31" x2="425" y2="31" stroke="#0f172a" stroke-width="1.5"/>
  <rect x="425" y="15" width="80" height="32" rx="4" fill="#e0e7ff" stroke="#4f46e5"/>
  <text x="465" y="35" text-anchor="middle" font-size="10" font-weight="bold">5. SELECT</text>
  <line x1="505" y1="31" x2="520" y2="31" stroke="#0f172a" stroke-width="1.5"/>
  <rect x="520" y="15" width="75" height="32" rx="4" fill="#f1f5f9" stroke="#475569"/>
  <text x="557" y="35" text-anchor="middle" font-size="9.5" font-weight="bold">6. ORDER</text>
</svg>

- **`WHERE` vs `HAVING`:** `WHERE` `GROUP BY` se pehle individual **rows** filter karta hai aur isme aggregate functions (`SUM`, `AVG`) use **nahi** ho sakte. `HAVING` `GROUP BY` ke baad **groups** filter karta hai aur aggregate functions use **kar sakta** hai.
- **`DELETE` vs `TRUNCATE` vs `DROP`:**
  - `DELETE` (DML): `WHERE` condition ke saath specific rows (ya saari rows) delete karta hai; **Rollback ho sakta hai**; slow hai kyunki har row log hoti hai.
  - `TRUNCATE` (DDL): Table ki **saari rows** ek saath delete karta hai (`WHERE` allowed nahi); **Rollback nahi hota**; fast hai.
  - `DROP` (DDL): Saari rows ke saath **table ka structure** bhi permanently delete kar deta hai.

---

### Q3. SQL Joins aur Set Operations Venn Diagrams ke saath detail mein samjhao.
**Answer:**

<svg viewBox="0 0 620 110" width="100%" style="max-width:580px;display:block;margin:8px auto;" xmlns="http://www.w3.org/2000/svg">
  <g transform="translate(15,5)">
    <circle cx="40" cy="38" r="26" fill="#f1f5f9" stroke="#2563eb" stroke-width="1.8"/>
    <circle cx="70" cy="38" r="26" fill="#f1f5f9" stroke="#16a34a" stroke-width="1.8"/>
    <path d="M55 16 A26 26 0 0 1 55 60 A26 26 0 0 1 55 16 Z" fill="#93c5fd" opacity="0.85"/>
    <text x="55" y="82" text-anchor="middle" font-size="10" font-weight="bold">INNER JOIN</text>
  </g>
  <g transform="translate(165,5)">
    <circle cx="40" cy="38" r="26" fill="#93c5fd" stroke="#2563eb" stroke-width="1.8"/>
    <circle cx="70" cy="38" r="26" fill="#f1f5f9" stroke="#16a34a" stroke-width="1.8" fill-opacity="0.5"/>
    <text x="55" y="82" text-anchor="middle" font-size="10" font-weight="bold">LEFT JOIN</text>
  </g>
  <g transform="translate(315,5)">
    <circle cx="40" cy="38" r="26" fill="#f1f5f9" stroke="#2563eb" stroke-width="1.8"/>
    <circle cx="70" cy="38" r="26" fill="#86efac" stroke="#16a34a" stroke-width="1.8" fill-opacity="0.8"/>
    <text x="55" y="82" text-anchor="middle" font-size="10" font-weight="bold">RIGHT JOIN</text>
  </g>
  <g transform="translate(465,5)">
    <circle cx="40" cy="38" r="26" fill="#93c5fd" stroke="#2563eb" stroke-width="1.8" fill-opacity="0.75"/>
    <circle cx="70" cy="38" r="26" fill="#86efac" stroke="#16a34a" stroke-width="1.8" fill-opacity="0.75"/>
    <text x="55" y="82" text-anchor="middle" font-size="10" font-weight="bold">FULL OUTER</text>
  </g>
</svg>

- **`INNER JOIN`:** Dono tables mein sirf matching rows return karta hai.
- **`LEFT OUTER JOIN`:** Left table ki saari rows + right ki matching rows (unmatched ke liye `NULL`).
- **`RIGHT OUTER JOIN`:** Right table ki saari rows + left ki matching rows.
- **`FULL OUTER JOIN`:** Dono tables ki saari rows (jahan match na ho wahan `NULL`).
- **`SELF JOIN`:** Jab ek table ko khud se join karein (jaise Employee aur uske Manager ka naam: `EMP e LEFT JOIN EMP m ON e.Mgr_ID = m.Emp_ID`).
- **Set Operations:** `UNION` (distinct combined rows), `UNION ALL` (duplicates ke saath), `INTERSECT` (common rows), `MINUS`/`EXCEPT` (1st query mein ho par 2nd mein na ho).

---

### Q4. Subquery vs Correlated Subquery, `EXISTS`, `ANY`, `ALL`, `IN` aur Views detail mein samjhao.
**Answer:**
- **Simple (Non-Correlated) Subquery:** Inner query outer query se independent hoti hai aur **sirf ek baar** execute hokar apna result outer query ko deti hai.
- **Correlated Subquery:** Inner query outer query ke kisi column ko reference karti hai, isliye woh **outer table ki har ek row ke liye** baar-baar execute hoti hai.
- **`IN`:** Value ko list ya subquery ke result set se match karta hai (`Dept_ID IN (10, 20)`).
- **`EXISTS`:** Check karta hai ki subquery kam se kam 1 row return kar rahi hai ya nahi (`TRUE`/`FALSE`). `NULL` values ke saath safe hota hai.
- **`ANY` & `ALL`:** `> ANY` ka matlab hai subquery ki minimum value se bada; `> ALL` ka matlab hai subquery ki maximum value se bada.
- **View:** Ek virtual table jo stored `SELECT` query par based hoti hai (data physically store nahi karti).
  - *Simple View:* Single table par based, no `GROUP BY`/aggregates $\rightarrow$ **Updatable**.
  - *Complex View:* Multiple tables (`JOIN`) ya `GROUP BY`/aggregates $\rightarrow$ **Read-only**.
  - *Advantages:* Security (sensitive columns hide karna), Simplicity (complex joins save karna), Logical Data Independence.

---

### Q5. Integrity Constraints, Functions, TCL aur Practice SQL Queries likho.
**Answer:**
- **Integrity Constraints:** `PRIMARY KEY` (unique + not null), `FOREIGN KEY` (`ON DELETE CASCADE`/`SET NULL`), `UNIQUE` (distinct values, allows `NULL`), `NOT NULL`, `CHECK` (condition).
- **Aggregate Functions:** `COUNT(*)`, `SUM()`, `AVG()`, `MIN()`, `MAX()`.
- **Built-in Functions:** Numeric (`ABS(-5)`, `ROUND(12.56, 1)`, `CEIL(4.2)`, `MOD(10, 3)`), String (`UPPER`, `LOWER`, `LENGTH`, `SUBSTR`, `CONCAT`), Date (`SYSDATE`, `CURRENT_DATE`, `EXTRACT`, `DATEDIFF`).

```sql
-- 1. CREATE TABLE with Constraints & ALTER
CREATE TABLE EMP (
    Emp_ID INT PRIMARY KEY,
    Ename VARCHAR(50) NOT NULL,
    Email VARCHAR(100) UNIQUE,
    Age INT CHECK (Age >= 18),
    Dept_ID INT FOREIGN KEY REFERENCES DEPT(Dept_ID) ON DELETE SET NULL
);
ALTER TABLE EMP ADD Salary DECIMAL(10,2) DEFAULT 25000;

-- 2. GROUP BY + HAVING + ORDER BY
SELECT Dept_ID, SUM(Salary) AS Total_Sal FROM EMP
GROUP BY Dept_ID HAVING COUNT(Emp_ID) > 3 ORDER BY Total_Sal DESC;

-- 3. 2nd Highest Salary
SELECT MAX(Salary) FROM EMP WHERE Salary < (SELECT MAX(Salary) FROM EMP);

-- 4. Correlated Subquery (Earn > own Dept Average)
SELECT Ename, Salary FROM EMP e
WHERE Salary > (SELECT AVG(Salary) FROM EMP WHERE Dept_ID = e.Dept_ID);

-- 5. View & TCL (COMMIT, ROLLBACK, SAVEPOINT)
CREATE VIEW Surat_Emp AS
SELECT e.Ename, d.Dname FROM EMP e JOIN DEPT d ON e.Dept_ID = d.Dept_ID WHERE d.Location = 'Surat';

SAVEPOINT sp1;
DELETE FROM EMP WHERE Emp_ID = 105;
ROLLBACK TO sp1;   -- Delete cancel ho gaya
COMMIT;            -- Baaki changes permanently save
```
