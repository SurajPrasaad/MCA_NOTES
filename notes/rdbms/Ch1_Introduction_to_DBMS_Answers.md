# Chapter 1: Introduction to Database System — Complete Answers & Examples

**Subject:** Relational Database Management System (MTCA23103) | **Weightage:** 14% (7 Hrs)

---

## 1. Define Data, Database, Database System, and DBMS.

- **Data:** Raw, unprocessed facts and figures that have no context on their own.
  - *Example:* `101`, `"Rahul"`, `85.5`.
- **Database:** An organized, integrated collection of logically related data stored electronically so it can be easily accessed, managed, and updated.
  - *Example:* A college database containing `Students`, `Courses`, and `Results` tables.
- **DBMS (Database Management System):** A software package/system that enables users to define, create, maintain, and control access to the database.
  - *Example:* MySQL, Oracle, PostgreSQL, Microsoft SQL Server.
- **Database System:** The complete combination of the **Database**, the **DBMS software**, **Application Programs**, and **Users/Administrators**.

---

## 2. Differentiate between Schema and Instance with a suitable example.

| Feature | Database Schema | Database Instance (State) |
| :--- | :--- | :--- |
| **Definition** | Overall logical design/structure of the database. | Actual data stored in the database at a particular moment in time. |
| **Change Frequency** | Rarely changes (only during structural redesign). | Changes frequently (every `INSERT`, `UPDATE`, `DELETE`). |
| **Analogy** | Variable declaration in a program (`int x;`). | Value stored in the variable at runtime (`x = 10`). |

**Example:**
- **Schema:** `STUDENT(Roll_No: INT, Name: VARCHAR(50), Dept: VARCHAR(20))`
- **Instance (at 10:00 AM):**
  - `(101, 'Aarav', 'MCA')`
  - `(102, 'Priya', 'MCA')`

---

## 3. What is Data Independence? Distinguish between Logical Data Independence and Physical Data Independence.

**Data Independence** is the capacity to change the schema at one level of a database system without having to change the schema at the next higher level.

| Feature | Logical Data Independence | Physical Data Independence |
| :--- | :--- | :--- |
| **Definition** | Ability to change the **Conceptual Schema** without changing External Schemas or application programs. | Ability to change the **Internal Schema** without changing the Conceptual Schema. |
| **Examples of Changes** | Adding a new column, splitting a table, removing an unused attribute. | Changing file organization (heap to B+ tree), adding an index, moving files to SSD. |
| **Difficulty** | Harder to achieve (applications depend heavily on logical structure). | Easier to achieve (storage details are hidden from logical view). |

---

## 4. List and briefly explain different Database Languages and DBMS Interfaces.

### Database Languages
1. **DDL (Data Definition Language):** Used to define/modify database schema (`CREATE`, `ALTER`, `DROP`, `TRUNCATE`).
2. **DML (Data Manipulation Language):** Used to retrieve and manipulate data (`SELECT`, `INSERT`, `UPDATE`, `DELETE`).
   - *Procedural DML:* User specifies *what* data is needed and *how* to get it (e.g., Relational Algebra).
   - *Non-procedural (Declarative) DML:* User specifies *what* data is needed without specifying *how* (e.g., SQL).
3. **DCL (Data Control Language):** Controls access and permissions (`GRANT`, `REVOKE`).
4. **TCL (Transaction Control Language):** Manages transactions (`COMMIT`, `ROLLBACK`, `SAVEPOINT`).
5. **VDL (View Definition Language) & SDL (Storage Definition Language):** Used in 3-schema architecture to specify user views and internal storage structures.

### DBMS Interfaces
- **Menu-based Interfaces:** For web/browsing clients (e.g., e-commerce search filters).
- **Forms-based Interfaces:** Displays a form to each user for data entry (e.g., student admission form).
- **Graphical User Interfaces (GUI):** Displays schema diagrammatically (e.g., MySQL Workbench, phpMyAdmin).
- **Natural Language Interfaces:** Accepts requests in English/natural language and translates to SQL.
- **Interfaces for Parametric Users:** Dedicated short commands/keys for repetitive tasks (e.g., bank tellers, airline booking clerks).
- **Interfaces for DBA:** Privileged commands for creating accounts, setting parameters, backup/recovery.

---

## 5. What is NoSQL? How does it differ from traditional RDBMS, and when should it be used?

**NoSQL ("Not Only SQL")** refers to non-relational, distributed database systems designed for large-scale data storage, high availability, and flexible schemas (unstructured/semi-structured data).

| Feature | RDBMS (SQL) | NoSQL |
| :--- | :--- | :--- |
| **Data Model** | Tables (rows & columns) with fixed schema | Document (MongoDB), Key-Value (Redis), Column-family (Cassandra), Graph (Neo4j) |
| **Schema** | Rigid / Predefined | Dynamic / Schema-less |
| **Scaling** | Vertical scaling (scale-up) | Horizontal scaling (scale-out across commodity servers) |
| **Consistency** | Strong consistency (ACID) | Eventual consistency (BASE — Basically Available, Soft state, Eventual consistency) |
| **Joins** | Supported natively | Generally not supported (uses denormalization/embedding) |

**When to use NoSQL:** Big Data & real-time analytics, rapidly changing schemas, social networks (Graph DB), caching/session storage (Redis), content management/JSON APIs (MongoDB).

---

## 6. Explain the characteristics of the Database Approach and compare it with the traditional file-processing system.

### Characteristics of the Database Approach
1. **Self-describing nature:** The DBMS catalog (metadata) stores the complete definition of data structures and constraints.
2. **Insulation between programs and data (Data Independence):** Program code does not need to change when storage structures change.
3. **Data Abstraction:** Hides low-level storage details and presents a conceptual view.
4. **Support of multiple views:** Different users see customized subsets of the database.
5. **Sharing of data and multi-user transaction processing:** Concurrency control ensures multiple users can access/update data safely at the same time.

### Advantages of DBMS over File-Processing System
| Aspect | File-Processing System | DBMS Approach |
| :--- | :--- | :--- |
| **Data Redundancy** | High (same data duplicated in multiple files) | Controlled/Minimized via normalization |
| **Data Inconsistency** | High (updating one file leaves others stale) | Prevented (single source of truth) |
| **Data Sharing** | Difficult across different applications | Easy, centralized & concurrent sharing |
| **Security & Integrity** | Weak; enforced in application code | Strong; enforced centrally via constraints & roles |
| **Backup & Recovery** | Manual and error-prone | Automated crash recovery via logs |

---

## 7. Draw and explain the Three-Schema Architecture of DBMS.

Proposed by **ANSI/SPARC**, it separates user applications from the physical database into three levels:

```text
+-------------------+     +-------------------+
|  External View 1  |     |  External View 2  |   <-- External Level (User Views)
+-------------------+     +-------------------+
          \                       /
           v                     v   (External / Conceptual Mapping)
      +-------------------------------+
      |       Conceptual Schema       |            <-- Conceptual Level (Logical Structure)
      +-------------------------------+
                      |
                      v              (Conceptual / Internal Mapping)
      +-------------------------------+
      |        Internal Schema        |            <-- Internal Level (Physical Storage)
      +-------------------------------+
                      |
                      v
             [ Stored Database ]
```

1. **Internal Level (Physical):** Describes physical storage structures, file organization, indexes, and access paths.
2. **Conceptual Level (Logical):** Describes the entire database structure for a community of users (entities, data types, relationships, constraints), hiding physical storage details.
3. **External Level (View):** Describes only the part of the database relevant to a particular user group, hiding the rest for security and simplicity.

**How it supports Data Independence:** Mappings between levels isolate changes—changing the Internal Schema only updates the Conceptual/Internal mapping (Physical Data Independence); changing the Conceptual Schema only updates the External/Conceptual mapping (Logical Data Independence).

---

## 8. Explain Data Models and their classifications.

A **Data Model** is a collection of concepts used to describe the structure of a database, operations on it, and constraints.

1. **High-Level / Conceptual Data Models:** Close to how users perceive data (uses entities, attributes, relationships). *Example:* **ER Model**, **EER Model**.
2. **Representational / Implementation Data Models:** Intermediate level used in commercial DBMSs.
   - **Relational Model:** Data stored in 2D tables (relations). *Example:* Oracle, MySQL.
   - **Network Model:** Records linked via graph-like pointer structures (many-to-many). *Example:* IDMS.
   - **Hierarchical Model:** Tree-like parent-child structure (one-to-many). *Example:* IBM IMS.
   - **Object-Oriented Model:** Stores data as objects with methods and inheritance.
3. **Low-Level / Physical Data Models:** Describe how data is stored on disk (record formats, access paths, indexes like B+ trees).

---

## 9. Describe the Database System Environment (Components of DBMS).

A DBMS environment consists of the following key modules:
1. **Users & Interfaces:**
   - *DBA (Database Administrator):* Uses privileged commands to manage schema, security, and tuning.
   - *Casual Users / Analysts:* Run ad-hoc queries via Interactive Query Interface.
   - *Application Programmers:* Write programs in host languages (Java, Python) with embedded SQL.
   - *Parametric / Naive Users:* Use canned transactions (pre-compiled forms).
2. **DDL Compiler:** Processes schema definitions and stores metadata in the **System Catalog (Data Dictionary)**.
3. **Query Compiler & Optimizer:** Parses SQL queries, validates against the catalog, and chooses the most efficient execution plan.
4. **Runtime Database Processor:** Executes compiled queries/transactions and interacts with the Stored Data Manager.
5. **Transaction, Concurrency Control & Recovery Managers:** Ensure ACID properties, locking/scheduling, and log-based recovery.
6. **Stored Data Manager:** Uses OS file system to read/write data pages and indexes from disk.

---

## 10. Compare Centralized DBMS and Client/Server Architecture.

| Feature | Centralized DBMS | Client/Server Architecture |
| :--- | :--- | :--- |
| **Processing** | All DBMS functions, applications, and UI run on a single mainframe/server; users connect via dumb terminals. | Processing is split: **Client** handles UI/application logic; **Server** handles database queries & storage. |
| **Scalability** | Limited by single machine's CPU/RAM. | High; multiple clients can share powerful database servers. |
| **Tiers** | Single-tier. | **2-Tier** (Client <-> DB Server) or **3-Tier** (Client <-> App/Web Server <-> DB Server). |
| **Example** | Legacy banking mainframes. | Modern web apps (Browser -> Node.js/Spring Boot -> PostgreSQL). |

---

## 11. State and explain E.F. Codd's 12 Rules for an RDBMS.

Dr. E.F. Codd proposed 13 rules (numbered **Rule 0 to Rule 12**) to define what constitutes a true Relational DBMS:

- **Rule 0 (Foundation Rule):** A system must qualify as relational, as a database, and as a management system entirely through its relational capabilities.
- **Rule 1 (Information Rule):** All information (data and metadata) is represented explicitly as values in tables (rows and columns).
- **Rule 2 (Guaranteed Access Rule):** Every single atomic value must be logically accessible using a combination of **table name, primary key value, and column name**.
- **Rule 3 (Systematic Treatment of NULL Values):** NULLs must be supported uniformly to represent missing or inapplicable information, distinct from zero or empty string.
- **Rule 4 (Dynamic Online Catalog):** The database description (metadata) is stored in relational tables and can be queried using the same SQL language.
- **Rule 5 (Comprehensive Data Sublanguage Rule):** Must support at least one relational language (e.g., SQL) covering DDL, DML, views, integrity constraints, authorization, and transactions.
- **Rule 6 (View Updating Rule):** All views that are theoretically updatable must also be updatable by the system.
- **Rule 7 (High-Level Insert, Update, and Delete):** Set-at-a-time operations must be supported (not just one row at a time).
- **Rule 8 (Physical Data Independence):** Application programs remain unaffected by changes in physical storage or access methods.
- **Rule 9 (Logical Data Independence):** Application programs remain unaffected by information-preserving logical changes (like splitting tables).
- **Rule 10 (Integrity Independence):** Integrity constraints (PK, FK, CHECK) must be defined in the relational language and stored in the catalog, not in application code.
- **Rule 11 (Distribution Independence):** End users and programs should not notice whether the database is centralized or distributed across sites.
- **Rule 12 (Non-Subversion Rule):** Low-level record-at-a-time interfaces must not bypass relational integrity or security constraints.

---

## 12. Explain the classification of DBMS.

1. **Based on Data Model:**
   - Relational (MySQL, Oracle), Object-Oriented (db4o), Object-Relational (PostgreSQL), Hierarchical (IMS), Network (IDMS), NoSQL (MongoDB, Cassandra).
2. **Based on Number of Users:**
   - *Single-user:* Supports one user at a time (e.g., MS Access, SQLite on desktop).
   - *Multi-user:* Supports hundreds/thousands of concurrent users (e.g., Oracle, SQL Server).
3. **Based on Number of Sites (Distribution):**
   - *Centralized:* Database resides on a single site.
   - *Distributed (DDBMS):* Database is distributed across multiple networked sites (*Homogeneous* if all sites use same DBMS; *Heterogeneous* if different DBMSs).
4. **Based on Cost & Usage:**
   - Open-source (PostgreSQL, MySQL) vs. Commercial (Oracle, IBM DB2); General-purpose vs. Special-purpose (OLTP vs. OLAP/Data Warehousing).
