# RDBMS (MTCA23103) — Last-Minute Exam Revision Guide

> **Exam Pattern:** TEE (60 Marks) | **Tip:** Write definitions + 1 small example + neat diagram/table for full marks!

---

## Module 1: Introduction to DBMS (14%)

### 1. Key Definitions
- **Data:** Raw facts (`101`, `'Amit'`).
- **Database:** Organized collection of related data.
- **DBMS:** Software to create, manage, and secure databases (MySQL, Oracle).
- **Schema vs. Instance:**
  - *Schema:* Logical structure/design of table (rarely changes).
  - *Instance:* Actual rows/data at a given moment (changes frequently).

### 2. Three-Schema Architecture & Data Independence
```text
External Level (User Views)  <-- Logical Data Independence (change Conceptual, Views safe)
        |
Conceptual Level (Logical Schema)
        |
Internal Level (Physical Storage) <-- Physical Data Independence (change Storage, Conceptual safe)
```

### 3. DBMS vs. File System (Advantages)
- **No Redundancy & Inconsistency** (single source of truth)
- **Data Sharing & Concurrency** (multiple users safely)
- **Security & Integrity** (constraints + permissions)
- **Backup & Recovery** (automatic crash recovery)

### 4. Client/Server & NoSQL
- **2-Tier:** Client $\leftrightarrow$ DB Server. **3-Tier:** Client $\leftrightarrow$ App Server $\leftrightarrow$ DB Server.
- **NoSQL:** Non-relational, flexible schema, horizontal scaling, BASE consistency (e.g., MongoDB, Redis, Cassandra, Neo4j).

### 5. Codd's 12 Rules (Quick Memory List)
0. Foundation (pure relational) | 1. Information (all data in tables) | 2. Guaranteed Access (Table+PK+Column) | 3. NULL treatment | 4. Dynamic Catalog | 5. Comprehensive Language (SQL) | 6. View Updating | 7. High-level Insert/Update/Delete | 8. Physical Independence | 9. Logical Independence | 10. Integrity Independence | 11. Distribution Independence | 12. Non-subversion.

---

## Module 2: ER & EER Concepts (19%)

### 1. Attribute Types
- **Simple** (`Age`) vs. **Composite** (`Name` $\rightarrow$ `First, Last`)
- **Single-valued** (`DOB`) vs. **Multi-valued** (`Phone` — double oval)
- **Stored** (`DOB`) vs. **Derived** (`Age` — dashed oval)
- **Key** (`Roll_No` — underlined)

### 2. Strong vs. Weak Entity
| Strong Entity | Weak Entity |
| :--- | :--- |
| Has its own Primary Key | Has **Partial Key** (dashed underline) |
| Independent existence | Depends on **Owner Entity** (Total participation) |
| Single rectangle | **Double rectangle** & **Double diamond** |

### 3. EER: Specialization vs. Generalization
- **Specialization (Top-Down):** `EMPLOYEE` $\rightarrow$ `ENGINEER`, `CLERK`.
- **Generalization (Bottom-Up):** `CAR`, `TRUCK` $\rightarrow$ `VEHICLE`.
- **Constraints:** **Disjoint (`d`)** vs. **Overlapping (`o`)**; **Total** (double line) vs. **Partial** (single line).

### 4. ER-to-Relational Mapping (7 Exam Steps)
1. **Strong Entity:** Create table; PK = key attribute.
2. **Weak Entity:** Table = attributes + **Owner's PK** (FK); PK = Owner PK + Partial Key.
3. **$1:1$ Relationship:** Put PK of one side as FK in the other (prefer total participation side).
4. **$1:N$ Relationship:** Put PK of **$1$-side** as FK in **$N$-side** table.
5. **$M:N$ Relationship:** Create **new table** with PKs of both sides (together form PK) + relationship attributes.
6. **Multi-valued Attribute:** Create **new table** `(Entity_PK, Attribute)` — both together form PK.
7. **Ternary ($N$-ary):** Create **new table** with PKs of all participating entities + relationship attributes.

---

## Module 3: Relational Model & Relational Algebra (14%)

### 1. Relational Constraints
- **Domain:** Valid atomic values (`Age > 0`).
- **Key:** Unique tuple identification (Superkey $\rightarrow$ Candidate Key $\rightarrow$ Primary Key).
- **Entity Integrity:** **Primary Key cannot be `NULL`**.
- **Referential Integrity:** **Foreign Key** must match a PK in referenced table or be `NULL`.

### 2. Relational Algebra Cheat Sheet
| Operation | Symbol | Meaning | Example |
| :--- | :--- | :--- | :--- |
| **Select** | $\sigma_c(R)$ | Filter **rows** | $\sigma_{\text{Dept}='MCA'}(\text{STUDENT})$ |
| **Project** | $\pi_L(R)$ | Pick **columns** (no duplicates) | $\pi_{\text{Name, Age}}(\text{STUDENT})$ |
| **Union / Intersect / Diff** | $\cup, \cap, -$ | Needs **Union Compatibility** (same degree & domains) | $R \cup S$, $R - S$ |
| **Cartesian Product** | $R \times S$ | All pairs of rows | `EMP` $\times$ `DEPT` |
| **Natural Join** | $R \bowtie S$ | Join on common column name | `EMP` $\bowtie$ `DEPT` |
| **Division** | $R \div S$ | **"For ALL"** queries | $\pi_{\text{Sid, Cid}}(\text{ENROLL}) \div \pi_{\text{Cid}}(\text{COURSES})$ |

---

## Module 4: Database Design & Normalization (19%)

### 1. Anomalies (Why Normalize?)
- **Insertion:** Can't add new dept without an employee.
- **Deletion:** Deleting last employee deletes dept info.
- **Update:** Updating dept location needs updating many rows.

### 2. Normal Forms (Quick Check)
| Normal Form | Rule / Condition | How to Fix Violation |
| :--- | :--- | :--- |
| **1NF** | Atomic values only (no multi-valued/repeating groups). | Move multi-valued attribute to a new table. |
| **2NF** | In 1NF + **No Partial Dependency** (non-prime depends on *part* of a candidate key). | Split partial dependency into separate table. |
| **3NF** | In 2NF + **No Transitive Dependency** ($X \rightarrow Y$ OK if $X$ is superkey **OR** $Y$ is prime). | Move $Y \rightarrow Z$ into a separate table. |
| **BCNF** | For every $X \rightarrow Y$, **$X$ MUST be a superkey**. | Split violating FD $X \rightarrow Y$ into $(X, Y)$ and $(R - Y)$. |
| **4NF** | In BCNF + **No Multi-Valued Dependency** ($X \twoheadrightarrow Y$). | Split independent multi-valued attributes into separate tables. |
| **5NF** | In 4NF + **No Join Dependency**. | Decompose into 3+ lossless projections. |

### 3. Exam Trick: Finding Candidate Keys
1. Find **Essential Attributes** (attributes that never appear on RHS of any FD) — they *must* be in every Candidate Key.
2. Compute Attribute Closure $X^+$ using FDs. If $X^+$ contains all attributes of $R$, $X$ is a Superkey (minimal = **Candidate Key**).

---

## Module 5: Transaction Processing (14%)

### 1. ACID Properties
- **A – Atomicity:** All or nothing (handled by Recovery Manager).
- **C – Consistency:** DB remains valid before & after transaction.
- **I – Isolation:** Concurrent transactions don't interfere (Concurrency Control).
- **D – Durability:** Committed changes survive crashes.

### 2. Transaction States
`Active` $\rightarrow$ `Partially Committed` $\rightarrow$ `Committed` $\rightarrow$ `Terminated` (or `Failed` $\rightarrow$ `Aborted` $\rightarrow$ `Terminated`).

### 3. Concurrency Problems
- **Lost Update:** Two writes overwrite each other.
- **Dirty Read:** Reading uncommitted data from a transaction that later aborts.
- **Incorrect Summary:** Aggregate reads partial updates.

### 4. Recoverability Hierarchy
$$\text{Strict} \subset \text{Cascadeless (ACA)} \subset \text{Recoverable}$$
- **Recoverable:** $T_j$ commits *after* $T_i$ (from whom $T_j$ read) commits.
- **Cascadeless:** $T_j$ reads $X$ *only after* $T_i$ (who wrote $X$) **commits**.
- **Strict:** $T_j$ neither reads nor writes $X$ until $T_i$ commits/aborts.

### 5. Serializability (Exam Numerical Method)
1. Find **Conflicting Pairs** on same data item ($R$-$W$, $W$-$R$, $W$-$W$ across different transactions).
2. Draw **Precedence Graph**: If $op_i$ precedes $op_j$ and conflicts, draw edge $T_i \rightarrow T_j$.
3. **No Cycle** $\Rightarrow$ **Conflict Serializable** (topological sort gives Serial Schedule). **Cycle** $\Rightarrow$ **Not Conflict Serializable**.

---

## Module 6: SQL Concepts (20%)

### 1. SQL Command Types
- **DDL:** `CREATE`, `ALTER`, `DROP`, `TRUNCATE` (auto-commit).
- **DML:** `SELECT`, `INSERT`, `UPDATE`, `DELETE`.
- **DCL:** `GRANT`, `REVOKE`.
- **TCL:** `COMMIT`, `ROLLBACK`, `SAVEPOINT`.

### 2. Important Differences
- **`WHERE` vs `HAVING`:** `WHERE` filters rows *before* `GROUP BY` (no aggregates); `HAVING` filters groups *after* `GROUP BY` (uses aggregates).
- **`DELETE` vs `TRUNCATE` vs `DROP`:** `DELETE` removes specific rows (can rollback); `TRUNCATE` removes all rows fast (no rollback); `DROP` deletes table + data.

### 3. Must-Know SQL Queries for Exam
```sql
-- 1. CREATE TABLE with Constraints
CREATE TABLE EMP (
    Eid INT PRIMARY KEY,
    Ename VARCHAR(50) NOT NULL,
    Age INT CHECK (Age >= 18),
    Did INT FOREIGN KEY REFERENCES DEPT(Did)
);

-- 2. GROUP BY + HAVING + ORDER BY
SELECT Did, AVG(Salary) FROM EMP
GROUP BY Did
HAVING COUNT(*) > 2
ORDER BY AVG(Salary) DESC;

-- 3. 2nd Highest Salary
SELECT MAX(Salary) FROM EMP
WHERE Salary < (SELECT MAX(Salary) FROM EMP);

-- 4. Correlated Subquery (Earn > own Dept Avg)
SELECT Ename, Salary FROM EMP e
WHERE Salary > (SELECT AVG(Salary) FROM EMP WHERE Did = e.Did);

-- 5. INNER JOIN & VIEW
CREATE VIEW Emp_Dept AS
SELECT e.Ename, d.Dname FROM EMP e
INNER JOIN DEPT d ON e.Did = d.Did;
```

---
*All the best for your exam tomorrow!*
