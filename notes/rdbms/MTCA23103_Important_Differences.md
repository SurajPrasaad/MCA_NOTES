# RDBMS (MTCA23103) — Most Expected "Difference Between" Questions

> **Exam Tip:** University exams (TEE 60 Marks) frequently ask 3–5 mark "Differentiate between..." questions. Write **4–5 crisp points** in table format + **1 example** for full marks.

---

## Module 1: Introduction to DBMS

### 1. File Processing System vs. DBMS
| Basis | File Processing System | DBMS |
| :--- | :--- | :--- |
| **Redundancy** | High (same data duplicated across files). | Controlled/minimized via normalization. |
| **Inconsistency** | High (updating one file leaves others outdated). | Prevented (single centralized source). |
| **Data Sharing** | Difficult to share across applications. | Easy concurrent sharing among multiple users. |
| **Security & Integrity** | Weak; enforced manually in code. | Strong; enforced via constraints, `GRANT`/`REVOKE`. |
| **Backup & Recovery** | Manual and error-prone. | Automatic crash recovery via transaction logs. |

### 2. Schema vs. Instance
| Basis | Schema | Instance |
| :--- | :--- | :--- |
| **Meaning** | Overall logical design/structure of DB. | Actual data stored at a specific moment. |
| **Changes** | Rarely changes. | Changes frequently (`INSERT`, `UPDATE`, `DELETE`). |
| **Analogy** | Variable declaration (`int x;`). | Value in variable (`x = 10`). |
| **Example** | `STUDENT(Roll, Name)` | `(101, 'Aarav'), (102, 'Priya')` |

### 3. Logical Data Independence vs. Physical Data Independence
| Basis | Logical Data Independence | Physical Data Independence |
| :--- | :--- | :--- |
| **Definition** | Change **Conceptual Schema** without affecting External Views/programs. | Change **Internal Schema** without affecting Conceptual Schema. |
| **Examples** | Adding/removing a column, splitting a table. | Changing index (B+ tree), file organization, disk storage. |
| **Difficulty** | Harder to achieve. | Easier to achieve. |

### 4. Centralized DBMS vs. Client/Server Architecture
| Basis | Centralized DBMS | Client/Server Architecture |
| :--- | :--- | :--- |
| **Processing** | Single mainframe runs UI, app, and DB. | Split: Client runs UI/app; Server runs DB. |
| **Scalability** | Limited by single machine. | High (multiple clients & servers). |
| **Network Traffic** | Minimal (dumb terminals). | Higher (queries & results travel over network). |
| **Cost** | Expensive mainframe hardware. | Cost-effective commodity hardware. |

### 5. RDBMS (SQL) vs. NoSQL
| Basis | RDBMS (SQL) | NoSQL |
| :--- | :--- | :--- |
| **Data Model** | Tables (rows & columns). | Document, Key-Value, Column, or Graph. |
| **Schema** | Fixed / Predefined. | Dynamic / Schema-less. |
| **Scaling** | Vertical (scale-up). | Horizontal (scale-out). |
| **Consistency** | Strong consistency (**ACID**). | Eventual consistency (**BASE**). |
| **Examples** | MySQL, Oracle, PostgreSQL. | MongoDB, Redis, Cassandra, Neo4j. |

---

## Module 2: ER & EER Concepts

### 6. Strong Entity vs. Weak Entity
| Basis | Strong Entity | Weak Entity |
| :--- | :--- | :--- |
| **Primary Key** | Has its own complete Primary Key. | Has only a **Partial Key** (discriminator). |
| **Existence** | Independent. | Dependent on an **Owner Entity**. |
| **Participation** | Partial or Total. | Always **Total Participation** in identifying rel. |
| **ER Symbol** | Single rectangle, single diamond. | **Double rectangle**, **double diamond**. |
| **Example** | `EMPLOYEE(Emp_ID, Name)` | `DEPENDENT(Dep_Name, Age)` |

### 7. Specialization vs. Generalization
| Basis | Specialization | Generalization |
| :--- | :--- | :--- |
| **Approach** | **Top-Down** approach. | **Bottom-Up** approach. |
| **Process** | Divides a superclass into subclasses based on differences. | Combines multiple entity types with common features into a superclass. |
| **Purpose** | Adds specific attributes/relationships to subgroups. | Reduces redundancy by abstracting common attributes. |
| **Example** | `EMPLOYEE` $\rightarrow$ `ENGINEER`, `CLERK` | `CAR`, `TRUCK` $\rightarrow$ `VEHICLE` |

### 8. Total Participation vs. Partial Participation
| Basis | Total Participation | Partial Participation |
| :--- | :--- | :--- |
| **Meaning** | *Every* entity must participate in at least one relationship. | *Some* entities may not participate at all. |
| **Min Cardinality** | $1$ (Existence dependency). | $0$ (Optional). |
| **ER Line** | **Double line**. | **Single line**. |
| **Example** | Every `Employee` must work for a `Dept`. | Not every `Employee` manages a `Dept`. |

### 9. Primary Key vs. Candidate Key vs. Foreign Key
| Key Type | Meaning | `NULL` Allowed? | Duplicates? |
| :--- | :--- | :--- | :--- |
| **Candidate Key** | Minimal superkey that uniquely identifies a row. | No | No |
| **Primary Key** | The *one* chosen candidate key for the table. | **No** | **No** |
| **Foreign Key** | Column referencing PK of another (or same) table. | **Yes** (unless `NOT NULL`) | **Yes** |

---

## Module 3: Relational Model & Relational Algebra

### 10. `SELECT` ($\sigma$) vs. `PROJECT` ($\pi$)
| Basis | `SELECT` ($\sigma$) | `PROJECT` ($\pi$) |
| :--- | :--- | :--- |
| **Subset Type** | Horizontal subset (filters **rows**). | Vertical subset (picks **columns**). |
| **Duplicates** | Cannot create duplicates (since rows are unique). | **Automatically removes** duplicate tuples. |
| **Commutativity** | Commutative: $\sigma_{c1}(\sigma_{c2}(R)) = \sigma_{c2}(\sigma_{c1}(R))$. | Not commutative in general. |
| **Example** | $\sigma_{\text{Age}>20}(\text{STUDENT})$ | $\pi_{\text{Name, Dept}}(\text{STUDENT})$ |

### 11. Equijoin vs. Natural Join vs. Outer Join
| Basis | Equijoin | Natural Join | Outer Join (Left/Right/Full) |
| :--- | :--- | :--- | :--- |
| **Condition** | Explicit `=` condition (`R.A = S.B`). | Implicit `=` on all **same-named** columns. | Joins matching + **unmatched** rows. |
| **Common Column** | Appears **twice** in result. | Appears **only once** in result. | Unmatched side padded with **`NULL`**. |

---

## Module 4: Database Design & Normalization

### 12. 3NF vs. BCNF (Very High Chance!)
| Basis | 3NF | BCNF |
| :--- | :--- | :--- |
| **Condition ($X \rightarrow Y$)** | $X$ is superkey **OR** $Y$ is a **prime attribute**. | $X$ **must be a superkey**. |
| **Strictness** | Less strict. | Strictly stronger (every BCNF is 3NF, not vice versa). |
| **Dependencies** | Always **Dependency Preserving** + Lossless. | Lossless, but **may NOT preserve** all dependencies. |
| **Example** | `TEACHES(Stu, Course, Inst)` with `{Stu,Course}->Inst` & `Inst->Course` is in **3NF**, not BCNF. | — |

### 13. Partial Dependency vs. Transitive Dependency
| Basis | Partial Dependency | Transitive Dependency |
| :--- | :--- | :--- |
| **Meaning** | Non-prime attribute depends on *part* of a composite key. | Non-prime attribute depends on another *non-prime* attribute. |
| **Violates** | **2NF**. | **3NF**. |
| **Example** | Key `(Sid, Cid)`, `Sid -> Sname`. | `Eid -> Did` and `Did -> Dname`. |

### 14. 4NF vs. 5NF
| Basis | 4NF | 5NF (PJNF) |
| :--- | :--- | :--- |
| **Eliminates** | **Multi-Valued Dependency (MVD)** ($X \twoheadrightarrow Y$). | **Join Dependency (JD)**. |
| **Condition** | In BCNF + no non-trivial MVD. | In 4NF + cannot be decomposed losslessly into 3+ tables. |

---

## Module 5: Transaction Processing

### 15. Serial Schedule vs. Concurrent Schedule
| Basis | Serial Schedule | Concurrent (Non-Serial) Schedule |
| :--- | :--- | :--- |
| **Execution** | One transaction runs completely before the next starts. | Operations of multiple transactions interleave. |
| **Consistency** | Always consistent. | Consistent only if **Serializable**. |
| **Throughput** | Low (CPU idle during I/O). | High (better resource utilization). |

### 16. Conflict Serializability vs. View Serializability (Very High Chance!)
| Basis | Conflict Serializability | View Serializability |
| :--- | :--- | :--- |
| **Basis** | Swapping non-conflicting operations ($R$-$W$, $W$-$R$, $W$-$W$). | Same initial reads, reads-from, and final writes. |
| **Testing** | Easy: **Precedence Graph** (must be acyclic). | Hard: NP-Complete problem. |
| **Blind Writes** | Not allowed to reorder around blind writes. | Allows **Blind Writes** ($W(X)$ without reading $X$). |
| **Relationship** | Every Conflict Serializable is View Serializable. | View Serializable may **not** be Conflict Serializable. |

### 17. Recoverable vs. Cascadeless vs. Strict Schedule
| Schedule Type | Rule | Prevents Cascading Rollback? |
| :--- | :--- | :--- |
| **Recoverable** | $T_j$ commits *after* $T_i$ (from whom $T_j$ read) commits. | No |
| **Cascadeless (ACA)** | $T_j$ reads $X$ *only after* $T_i$ (who wrote $X$) **commits**. | **Yes** |
| **Strict** | $T_j$ neither reads nor writes $X$ until $T_i$ commits/aborts. | **Yes** (easiest recovery) |

---

## Module 6: SQL Concepts

### 18. `WHERE` vs. `HAVING` (Very High Chance!)
| Basis | `WHERE` | `HAVING` |
| :--- | :--- | :--- |
| **Filters** | Individual **rows** (before `GROUP BY`). | **Groups** (after `GROUP BY`). |
| **Aggregates** | Cannot use `SUM`, `AVG`, `COUNT`, etc. | Can use aggregate functions. |
| **Example** | `WHERE Salary > 30000` | `HAVING AVG(Salary) > 50000` |

### 19. `DELETE` vs. `TRUNCATE` vs. `DROP` (Very High Chance!)
| Basis | `DELETE` | `TRUNCATE` | `DROP` |
| :--- | :--- | :--- | :--- |
| **Type** | DML | DDL | DDL |
| **Removes** | Specific rows (`WHERE`) or all rows. | **All** rows (`WHERE` not allowed). | All rows **+ Table structure**. |
| **Rollback** | **Yes** (can rollback). | **No** (auto-commits). | **No**. |
| **Speed** | Slowest (row-by-row log). | Fast (deallocates pages). | Fastest. |

### 20. Simple Subquery vs. Correlated Subquery
| Basis | Simple Subquery | Correlated Subquery |
| :--- | :--- | :--- |
| **Dependency** | Inner query is independent of outer query. | Inner query references a column from **outer query**. |
| **Execution** | Inner query runs **once**. | Inner query runs **once per outer row**. |
| **Speed** | Faster. | Slower. |

### 21. `IN` vs. `EXISTS`
| Basis | `IN` | `EXISTS` |
| :--- | :--- | :--- |
| **Working** | Compares column value against a list/result set. | Checks if subquery returns **at least 1 row** (`TRUE`/`FALSE`). |
| **Performance** | Better when subquery result is **small**. | Better when outer table is small & subquery is **large** (stops at first match). |
| **NULLs** | `NOT IN` fails if subquery has `NULL`. | `NOT EXISTS` handles `NULL`s safely. |

### 22. Simple View vs. Complex View
| Basis | Simple View | Complex View |
| :--- | :--- | :--- |
| **Tables** | Based on a **single** table. | Based on **multiple** tables (`JOIN`). |
| **Functions/Grouping** | No `GROUP BY`, `DISTINCT`, or aggregates. | Can contain `GROUP BY`, `DISTINCT`, aggregates. |
| **DML (`INSERT`/`UPDATE`)** | Allowed (Updatable). | Generally **Not allowed** (Read-only). |

### 23. `UNION` vs. `UNION ALL`
| Basis | `UNION` | `UNION ALL` |
| :--- | :--- | :--- |
| **Duplicates** | **Removes** duplicate rows. | **Keeps** all duplicate rows. |
| **Performance** | Slower (requires sorting/deduplication). | Faster (no sorting). |
