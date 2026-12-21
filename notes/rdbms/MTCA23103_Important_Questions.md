# Relational Database Management System (MTCA23103) — Chapter-wise Important Questions

**University:** Sarvajanik University (SCET — MCA Semester 1)  
**Exam Pattern:** TEE (60 Marks) + CAT (40 Marks)  
**Bloom's Taxonomy Focus:** Remembrance & Understanding (40%), Application & Analysis (25%), Evaluation & Creation (35%)

---

## Chapter 1: Introduction to Database System (Weightage: 14% | 7 Hrs)

> **Complete Answers & Examples:** [Ch1_Introduction_to_DBMS_Answers.md](file:///c:/Users/Lenovo/Desktop/notes/notes/rdbms/Ch1_Introduction_to_DBMS_Answers.md)

### Short / Conceptual Questions (2–4 Marks)
1. Define **Data**, **Database**, **Database System**, and **DBMS**.
2. Differentiate between **Schema** and **Instance** with a suitable example.
3. What is **Data Independence**? Distinguish between **Logical Data Independence** and **Physical Data Independence**.
4. List and briefly explain different **Database Languages** (DDL, DML, DCL, VDL, SDL) and **DBMS Interfaces**.
5. What is **NoSQL**? How does it differ from traditional RDBMS, and when should it be used?

### Long / Descriptive Questions (5–7 Marks)
6. Explain the **characteristics of the Database Approach** and compare it with the traditional file-processing system (advantages of DBMS).
7. Draw and explain the **Three-Schema Architecture** of DBMS. How does it support data independence?
8. Explain **Data Models** and their classifications (Hierarchical, Network, Relational, Object-Oriented, ER).
9. Describe the **Database System Environment** (components of DBMS) with a neat diagram.
10. Compare **Centralized DBMS** and **Client/Server Architecture** (2-tier and 3-tier).
11. State and explain **E.F. Codd's 12 Rules** for a Relational Database Management System.
12. Explain the **classification of DBMS** based on data model, number of users, and site distribution.

---

## Chapter 2: Entity Relationship (ER) Concepts (Weightage: 19% | 8 Hrs)

> **Complete Answers & Examples:** [Ch2_ER_Concepts_Answers.md](file:///c:/Users/Lenovo/Desktop/notes/notes/rdbms/Ch2_ER_Concepts_Answers.md)

### Short / Conceptual Questions (2–4 Marks)
1. Define **Entity**, **Entity Type**, and **Entity Set**.
2. Explain different types of **Attributes** (Simple, Composite, Single-valued, Multi-valued, Stored, Derived, Key) with examples.
3. Distinguish between **Strong Entity Type** and **Weak Entity Type** (including identifying relationship and partial key).
4. Explain **Cardinality Ratios** ($1:1$, $1:N$, $M:N$) and **Participation Constraints** (Total vs. Partial) in ER modeling.
5. What are **Ternary (or higher-degree) Relationship Types**? Give an example where a ternary relationship cannot be replaced by binary relationships.

### Long / Design & Application Questions (5–8 Marks)
6. Explain the **Design Phases of Database Design** (Requirements analysis, Conceptual, Logical, and Physical design).
7. What are **Subclasses, Superclasses, and Inheritance** in EER? Explain **Specialization** and **Generalization** with constraints (Disjointness and Completeness).
8. Explain **ER Diagram naming conventions and design issues** (e.g., entity vs. attribute, entity vs. relationship, binary vs. ternary).
9. **[Create / Design]** Draw an **ER / EER Diagram** for a real-world scenario (e.g., *University Management System*, *Hospital Management System*, *Library Management System*, or *Online Banking System*) showing keys, cardinality, participation, and weak entities.
10. **[Application]** Explain the **7-step algorithm for ER-to-Relational Mapping** and **EER-to-Relational Mapping** (mapping specialization/generalization options) with a worked example.

---

## Chapter 3: Relational Model Concepts & The Relational Algebra (Weightage: 14% | 7 Hrs)

> **Complete Answers & Examples:** [Ch3_Relational_Model_Algebra_Answers.md](file:///c:/Users/Lenovo/Desktop/notes/notes/rdbms/Ch3_Relational_Model_Algebra_Answers.md)

### Short / Conceptual Questions (2–4 Marks)
1. Define **Domain**, **Tuple**, **Attribute**, **Degree**, and **Cardinality** of a relation.
2. Explain **Relational Model Constraints**: Domain constraints, Key constraints, Entity Integrity, and Referential Integrity.
3. What is **Union Compatibility**? Which relational algebra operations require it?
4. Explain the **DIVISION ($\div$)** operation in Relational Algebra with a suitable example.

### Long / Problem-Solving Questions (5–7 Marks)
5. Explain **Unary Relational Operations** (`SELECT` $\sigma$ and `PROJECT` $\pi$) with their syntax, properties (commutativity), and examples.
6. Explain **Set Theory Operations** in Relational Algebra (`UNION`, `INTERSECTION`, `SET DIFFERENCE`, `CARTESIAN PRODUCT`) with examples.
7. Explain **Binary Relational Operations**: `JOIN` (Theta Join, Equijoin, Natural Join, Outer Joins — Left, Right, Full) with examples.
8. Explain **Additional Relational Operations**: Generalized Projection, Aggregate Functions and Grouping, and Recursive Closure.
9. **[Application / Analyze]** Given a relational schema (e.g., `Employee`, `Department`, `Project`, `Works_On`), write **Relational Algebra queries** for complex retrieval requirements (e.g., *"Find names of employees who work on all projects controlled by department 5"*).

---

## Chapter 4: Database Design & Normalization (Weightage: 19% | 8 Hrs)

> **Complete Answers & Examples:** [Ch4_Database_Design_Normalization_Answers.md](file:///c:/Users/Lenovo/Desktop/notes/notes/rdbms/Ch4_Database_Design_Normalization_Answers.md)

### Short / Conceptual Questions (2–4 Marks)
1. Explain the **4 Informal Design Guidelines** for Relational Schemas (semantics of attributes, reducing redundant values, reducing NULLs, disallowing spurious tuples).
2. Define **Functional Dependency (FD)**, **Full Functional Dependency**, **Partial Dependency**, and **Transitive Dependency**.
3. State **Armstrong's Axioms** (Inference Rules for FDs) and derived rules.
4. Distinguish between **3NF** and **BCNF** with an example of a relation that is in 3NF but not in BCNF.
5. Define **Multi-Valued Dependency (MVD)** and **Join Dependency (JD)**.

### Long / Numerical & Design Questions (5–8 Marks)
6. What is **Normalization**? Why is it needed? Explain **1NF, 2NF, 3NF, and BCNF** with suitable examples showing how anomalies (Insertion, Deletion, Update) are eliminated.
7. Explain **Fourth Normal Form (4NF)** and **Fifth Normal Form (5NF)** with appropriate examples.
8. **[Numerical / Analyze]** Given a relation $R$ and a set of Functional Dependencies $F$:
   - Find all **Candidate Keys** of $R$.
   - Compute the **Closure of Attribute Sets** ($X^+$) and **Canonical / Minimal Cover** of $F$.
   - Determine the **highest Normal Form** of $R$ and decompose it into **3NF / BCNF** preserving lossless-join and dependency preservation properties.

---

## Chapter 5: Transaction Processing (Weightage: 14% | 7 Hrs)

> **Complete Answers & Examples:** [Ch5_Transaction_Processing_Answers.md](file:///c:/Users/Lenovo/Desktop/notes/notes/rdbms/Ch5_Transaction_Processing_Answers.md)

### Short / Conceptual Questions (2–4 Marks)
1. Define **Transaction** and draw the **Transaction State Transition Diagram** (Active, Partially Committed, Failed, Aborted, Committed, Terminated).
2. Explain the **ACID properties** of a transaction (Atomicity, Consistency, Isolation, Durability).
3. What is a **Schedule**? Differentiate between **Serial Schedule** and **Concurrent (Non-serial) Schedule**.
4. Why is concurrency control needed? Explain problems like **Lost Update**, **Dirty Read (Temporary Update)**, and **Incorrect Summary**.

### Long / Analytical Questions (5–7 Marks)
5. Explain **Characterizing Schedules based on Recoverability**: Recoverable, Cascadeless (ACA), and Strict schedules with examples.
6. What is **Serializability**? Differentiate between **Conflict Serializability** and **View Serializability** with examples.
7. **[Numerical / Evaluate]** Given a concurrent schedule $S$ of transactions $T_1, T_2, T_3$:
   - Draw the **Precedence (Serialization) Graph** to test whether $S$ is **Conflict Serializable**.
   - If serializable, find an equivalent **Serial Schedule**.
   - Check whether the schedule is **Recoverable** or **Cascadeless**.

---

## Chapter 6: SQL Concepts (Weightage: 20% | 8 Hrs)

> **Complete Answers & Examples:** [Ch6_SQL_Concepts_Answers.md](file:///c:/Users/Lenovo/Desktop/notes/notes/rdbms/Ch6_SQL_Concepts_Answers.md)

### Short / Conceptual Questions (2–4 Marks)
1. Classify SQL commands into **DDL**, **DML**, **DCL**, and **TCL** with two examples of each.
2. Differentiate between **`WHERE`** and **`HAVING`** clauses in SQL.
3. Differentiate between **`DELETE`**, **`TRUNCATE`**, and **`DROP`** commands.
4. Distinguish between **Sub-query** and **Correlated Sub-query** with examples.
5. Explain **`EXISTS`**, **`ANY`**, **`ALL`**, and **`IN`** operators in SQL with examples.
6. What is a **View** in SQL? Explain its types (Simple vs. Complex / Updatable vs. Read-only) and advantages.

### Long / Practical & Query Writing Questions (5–8 Marks)
7. Explain **Integrity Constraints in SQL** (`PRIMARY KEY`, `FOREIGN KEY` with `ON DELETE CASCADE`/`SET NULL`, `UNIQUE`, `NOT NULL`, `CHECK`) with `CREATE TABLE` and `ALTER TABLE` syntax.
8. Explain **Aggregate Functions** (`COUNT`, `SUM`, `AVG`, `MIN`, `MAX`) and **Built-in Functions** (Numeric, String, and Date functions) with examples.
9. Explain **SQL Joins** (`INNER JOIN`, `LEFT OUTER JOIN`, `RIGHT OUTER JOIN`, `FULL OUTER JOIN`, `SELF JOIN`) and **Set Operations** (`UNION`, `INTERSECT`, `MINUS`/`EXCEPT`) with examples.
10. Explain **Transaction Control Commands** (`COMMIT`, `ROLLBACK`, `SAVEPOINT`) with an SQL execution scenario.
11. **[Create / Query Writing]** Given sample tables (e.g., `EMP`, `DEPT`, `PROJECT` or `STUDENT`, `COURSE`, `ENROLL`), write SQL queries involving:
    - `GROUP BY`, `HAVING`, and `ORDER BY`
    - Multi-table `JOIN`s and `SELF JOIN`
    - Correlated subqueries (e.g., *find Nth highest salary*, *employees earning more than department average*)
    - Creating and querying a `VIEW`
