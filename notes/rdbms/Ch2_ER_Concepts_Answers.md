# Chapter 2: Entity Relationship (ER) Concepts — Complete Answers & Examples

**Subject:** Relational Database Management System (MTCA23103) | **Weightage:** 19% (8 Hrs)

---

## 1. Define Entity, Entity Type, and Entity Set.

- **Entity:** A real-world object or concept with an independent existence (physical like a `Student` or conceptual like a `Course`).
  - *Example:* Student `"Rahul Sharma"` with `Roll_No = 101`.
- **Entity Type:** A collection/category of entities that share the same attributes (schema/template).
  - *Example:* `STUDENT(Roll_No, Name, Email)`.
- **Entity Set:** The actual collection of all entities of a particular entity type present in the database at a given point in time (the current extension/instance).
  - *Example:* All 60 students currently enrolled in MCA Semester 1.

---

## 2. Explain different types of Attributes with examples.

1. **Simple (Atomic) Attribute:** Cannot be divided further. *Example:* `Age`, `Salary`.
2. **Composite Attribute:** Can be divided into smaller sub-parts with independent meanings. *Example:* `Name` $\rightarrow$ `(First_Name, Middle_Name, Last_Name)` or `Address` $\rightarrow$ `(Street, City, Pin)`.
3. **Single-Valued Attribute:** Holds a single value for a specific entity. *Example:* `Roll_No`, `DOB`.
4. **Multi-Valued Attribute:** Can hold multiple values for a single entity (shown with double oval). *Example:* `Phone_Numbers`, `Degrees`.
5. **Stored Attribute:** Physically stored in the database. *Example:* `Date_of_Birth`.
6. **Derived Attribute:** Computed from other stored attributes (shown with dashed oval). *Example:* `Age` (derived from `Date_of_Birth` and current date).
7. **Key Attribute:** Uniquely identifies each entity in an entity set (shown underlined). *Example:* `Student_ID`, `PAN_No`.

---

## 3. Distinguish between Strong Entity Type and Weak Entity Type.

| Feature | Strong (Regular) Entity Type | Weak Entity Type |
| :--- | :--- | :--- |
| **Primary Key** | Has its own complete key attribute(s). | Does **not** have a sufficient key of its own; has a **Partial Key (Discriminator)** (dashed underline). |
| **Dependency** | Exists independently. | Depends on an **Identifying (Owner) Entity Type** for its existence. |
| **Participation** | May have partial or total participation. | Always has **Total Participation** in the identifying relationship. |
| **ER Notation** | Single rectangle; single diamond for relationship. | **Double rectangle**; **double diamond** for identifying relationship. |

**Example:** `EMPLOYEE (Emp_ID, Name)` is a **Strong Entity**. `DEPENDENT (Dep_Name, Age, Relation)` is a **Weak Entity**—two employees can both have a dependent named `"Asha"`, so `Dep_Name` (partial key) + `Emp_ID` uniquely identifies the dependent.

---

## 4. Explain Cardinality Ratios and Participation Constraints.

### Cardinality Ratio (Maximum Cardinality)
Specifies the maximum number of relationship instances an entity can participate in:
- **$1:1$ (One-to-One):** One `Employee` manages at most one `Department`, and one `Department` is managed by one `Employee`.
- **$1:N$ (One-to-Many):** One `Department` has many `Employees`, but each `Employee` belongs to one `Department`.
- **$M:N$ (Many-to-Many):** One `Student` can enroll in many `Courses`, and one `Course` can have many `Students`.

### Participation Constraints (Minimum Cardinality)
- **Total Participation (Existence Dependency — Double Line):** Every entity in the entity set *must* participate in at least one relationship instance.
  - *Example:* Every `Employee` must work for a `Department` (minimum = 1).
- **Partial Participation (Single Line):** Some entities may not participate in any relationship instance.
  - *Example:* Not every `Employee` manages a `Department` (minimum = 0).

---

## 5. What are Ternary (or higher-degree) Relationship Types?

A **Degree** of a relationship is the number of participating entity types:
- **Unary (Recursive):** Degree 1 (e.g., `Employee` *supervises* `Employee`).
- **Binary:** Degree 2 (e.g., `Student` *enrolls_in* `Course`).
- **Ternary:** Degree 3 (three entity types participate simultaneously).

**Example where Ternary cannot be replaced by Binary:**
`SUPPLIER` supplies `PART` to `PROJECT` (`SUPPLY` ternary relationship with attribute `Quantity`).
- Three binary relationships (`CAN_SUPPLY(S, P)`, `USES(Proj, P)`, `SUPPLIES_TO(S, Proj)`) only tell us who can supply what, what a project needs, and who works with whom—they **lose** the exact fact of *which supplier supplied which specific part to which specific project*.

---

## 6. Explain the Design Phases of Database Design.

1. **Requirements Collection and Analysis:** Interview stakeholders/users to document data requirements and functional requirements.
2. **Conceptual Database Design:** Create a high-level conceptual schema (using **ER/EER diagrams**) independent of any specific DBMS.
3. **Logical Database Design (Data Model Mapping):** Map the conceptual ER/EER schema into the data model of the chosen DBMS (e.g., **Relational Tables** with PKs and FKs) and apply **Normalization**.
4. **Physical Database Design:** Choose internal storage structures, file organizations, **indexes**, partitioning, and tuning for performance.

---

## 7. What are Subclasses, Superclasses, and Inheritance in EER? Explain Specialization and Generalization.

- **Superclass & Subclass:** A superclass is a general entity type (`EMPLOYEE`), and a subclass is a specialized subgroup (`SECRETARY`, `ENGINEER`, `TECHNICIAN`).
- **Attribute & Relationship Inheritance:** Every subclass entity automatically inherits all attributes and relationships of its superclass, plus its own specific attributes (e.g., `Typing_Speed` for `SECRETARY`).

### Specialization vs. Generalization
- **Specialization (Top-Down):** Defining a set of subclasses from a single superclass based on some distinguishing characteristic.
  - *Example:* `VEHICLE` $\rightarrow$ `CAR`, `TRUCK`.
- **Generalization (Bottom-Up):** Abstracting common attributes of multiple entity types into a single generalized superclass.
  - *Example:* `CAR` and `TRUCK` share `License_Plate`, `Price` $\rightarrow$ generalized into `VEHICLE`.

### Constraints on Specialization / Generalization
1. **Disjointness Constraint:**
   - **Disjoint (`d`):** An entity can belong to *at most one* subclass (e.g., an `Account` is either `Savings` or `Current`).
   - **Overlapping (`o`):** An entity can belong to *multiple* subclasses (e.g., a `Person` can be both `Student` and `Employee`).
2. **Completeness Constraint:**
   - **Total (Double line):** Every superclass entity *must* belong to at least one subclass.
   - **Partial (Single line):** A superclass entity may not belong to any subclass.

---

## 8. Explain ER Diagram Naming Conventions and Design Issues.

- **Naming Conventions:** Entity types in **SINGULAR** uppercase nouns (`STUDENT`, `COURSE`); relationships as verbs (`ENROLLS`, `WORKS_FOR`); attributes in TitleCase (`Student_ID`).
- **Design Issues:**
  1. **Entity vs. Attribute:** Should `Phone` or `Department` be an attribute or an entity? *Rule:* If it has its own attributes (like `Dept_Name`, `Dept_Location`) or is shared, make it an **Entity**.
  2. **Entity vs. Relationship:** An `Admission` or `Enrollment` with attributes like `Grade` and `Date` can be modeled as an $M:N$ relationship or an associative entity.
  3. **Binary vs. Ternary:** Use ternary only when splitting into binary loses semantic information.

---

## 9. [Design] Draw an ER Diagram for a Library Management System.

**Entities & Attributes:**
- `BOOK` (**<u>Book_ID</u>**, Title, Author, ISBN, Copies_Available)
- `MEMBER` (**<u>Member_ID</u>**, Name, Phone, Membership_Date)
- `PUBLISHER` (**<u>Pub_ID</u>**, Pub_Name, City)
- `COPY` (*Weak Entity*, <u>Copy_No</u> [partial key], Condition) — identified by `BOOK`

```text
+-----------+     (1,N)              (1,1)     +---------+
| PUBLISHER |-------< PUBLISHES >--------------|  BOOK   |
+-----------+                                  +---------+
 (Pub_ID, Name)                                 | (Book_ID, Title, ISBN)
                                                |
                                             (1,N)
                                                |
                                        << HAS_COPY >>  (Identifying Rel.)
                                                |
                                             (1,1)  (Total)
                                           +---------+
                                           |  COPY   | (Weak Entity)
                                           +---------+
                                            | (Copy_No, Condition)
                                            |
+---------+      (0,N)                (0,N) |
| MEMBER  |---------< BORROWS >-------------+
+---------+       (Issue_Date, Return_Date)
 (Member_ID, Name, Phone)
```

---

## 10. [Application] Explain the ER-to-Relational Mapping Algorithm with a worked example.

### The 7-Step ER-to-Relational Mapping Algorithm
1. **Regular (Strong) Entities:** Create a relation $R$ for each strong entity with all simple attributes (flatten composite attributes). Choose a Primary Key.
2. **Weak Entities:** Create a relation $R$ with all simple attributes + **Primary Key of the Owner entity** as a Foreign Key. PK = Owner's PK + Partial Key.
3. **Binary $1:1$ Relationships:** Include PK of one entity as FK in the other (prefer the side with **total participation** to avoid NULLs).
4. **Binary $1:N$ Relationships:** Include the PK of the **$1$-side** as a **Foreign Key** in the **$N$-side** relation.
5. **Binary $M:N$ Relationships:** Create a **new associative relation** containing PKs of both participating entities as FKs (their combination forms the PK) + any relationship attributes.
6. **Multi-valued Attributes:** Create a **new relation** containing the multi-valued attribute + PK of the entity (both together form the PK).
7. **$N$-ary ($N > 2$) Relationships:** Create a **new relation** containing PKs of all participating entities as FKs + relationship attributes.

### Worked Example (Mapping Library ER above)
1. `PUBLISHER`(**<u>Pub_ID</u>**, Pub_Name, City) *(Step 1)*
2. `BOOK`(**<u>Book_ID</u>**, Title, ISBN, *Pub_ID*) — `Pub_ID` FK $\rightarrow$ `PUBLISHER` *(Step 1 + Step 4 for $1:N$)*
3. `COPY`(**<u>Book_ID</u>**, **<u>Copy_No</u>**, Condition) — `Book_ID` FK $\rightarrow$ `BOOK` *(Step 2: Weak Entity)*
4. `MEMBER`(**<u>Member_ID</u>**, Name, Phone) *(Step 1)*
5. `BORROWS`(**<u>Member_ID</u>**, **<u>Book_ID</u>**, **<u>Copy_No</u>**, Issue_Date, Return_Date) *(Step 5: $M:N$ Relationship)*

### Mapping EER Specialization/Generalization (4 Options)
For Superclass $C$ (PK $k$, attrs $a_1$) and Subclasses $S_1, S_2$:
- **Option 8A (Multiple relations — Superclass + Subclasses):** Table for $C(k, a_1)$, table for $S_1(k, \text{specific attrs})$, table for $S_2(k, \text{specific attrs})$. Works for *any* constraint.
- **Option 8B (Multiple relations — Subclass only):** No table for $C$; $S_1(k, a_1, \text{specific})$ and $S_2(k, a_1, \text{specific})$. Only works when **Total & Disjoint**.
- **Option 8C (Single relation with one Type attribute):** $C(k, a_1, S_1\_\text{attrs}, S_2\_\text{attrs}, \text{Type})$. Works for **Disjoint** (causes NULLs).
- **Option 8D (Single relation with multiple Boolean flags):** $C(k, a_1, \text{Is\_S1}, S_1\_\text{attrs}, \text{Is\_S2}, S_2\_\text{attrs})$. Works for **Overlapping**.
