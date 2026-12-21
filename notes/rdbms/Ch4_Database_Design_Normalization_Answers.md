# Chapter 4: Database Design & Normalization — Complete Answers & Examples

**Subject:** Relational Database Management System (MTCA23103) | **Weightage:** 19% (8 Hrs)

---

## 1. Explain the 4 Informal Design Guidelines for Relational Schemas.

1. **Clear Semantics of Attributes:** Design schemas so each relation represents a single entity or relationship type whose meaning is easy to explain. Do not mix unrelated attributes (e.g., `EMP_DEPT` mixing employee and department details).
2. **Reducing Redundant Information & Update Anomalies:** Avoid storing the same fact repeatedly, which causes:
   - *Insertion Anomaly:* Cannot insert a new department until an employee joins it.
   - *Deletion Anomaly:* Deleting the last employee of a department deletes the department's info.
   - *Modification Anomaly:* Updating `Dept_Location` requires updating multiple rows.
3. **Reducing NULL Values:** Avoid placing attributes in a relation whose values are frequently `NULL` (waste of space, ambiguity in joins/aggregates).
4. **Disallowing Spurious Tuples:** Decompose relations using **Lossless-Join Decomposition** so that joining decomposed tables back does not generate false/extra rows.

---

## 2. Define Functional Dependency (FD), Full FD, Partial FD, and Transitive FD.

- **Functional Dependency ($X \rightarrow Y$):** In a relation $R$, attribute set $Y$ is functionally dependent on $X$ if for every valid pair of tuples $t_1, t_2 \in R$, whenever $t_1[X] = t_2[X]$, we must have $t_1[Y] = t_2[Y]$.
  - *Example:* `Roll_No -> Name`.
- **Full Functional Dependency:** $X \rightarrow Y$ is a full FD if removing *any* attribute $A \in X$ breaks the dependency: $(X - \{A\}) \not\rightarrow Y$.
  - *Example:* `(Sid, Cid) -> Grade`.
- **Partial Dependency:** A non-prime attribute depends on only a *proper subset* of a candidate key.
  - *Example:* In `(Sid, Cid, Sname)`, `Sid -> Sname` is a partial dependency.
- **Transitive Dependency:** $X \rightarrow Z$ is transitive if there exists $Y$ (not a candidate key or subset of any key) such that $X \rightarrow Y$ and $Y \rightarrow Z$.
  - *Example:* `Emp_ID -> Dept_ID` and `Dept_ID -> Dept_Name` $\Rightarrow$ `Emp_ID -> Dept_Name` (transitive).

---

## 3. State Armstrong's Axioms and Derived Rules.

### Primary Axioms (Sound and Complete)
1. **Reflexivity:** If $Y \subseteq X$, then $X \rightarrow Y$ (trivial FD).
2. **Augmentation:** If $X \rightarrow Y$, then $XZ \rightarrow YZ$.
3. **Transitivity:** If $X \rightarrow Y$ and $Y \rightarrow Z$, then $X \rightarrow Z$.

### Derived Rules
4. **Union:** If $X \rightarrow Y$ and $X \rightarrow Z$, then $X \rightarrow YZ$.
5. **Decomposition:** If $X \rightarrow YZ$, then $X \rightarrow Y$ and $X \rightarrow Z$.
6. **Pseudotransitivity:** If $X \rightarrow Y$ and $WY \rightarrow Z$, then $WX \rightarrow Z$.

---

## 4. Distinguish between 3NF and BCNF with an example.

| Feature | Third Normal Form (3NF) | Boyce-Codd Normal Form (BCNF) |
| :--- | :--- | :--- |
| **Condition for $X \rightarrow Y$** | $X$ is a superkey **OR** $Y$ is a **prime attribute** (part of some candidate key). | $X$ **must be a superkey** (for every non-trivial FD). |
| **Strictness** | Less strict (allows prime attribute on RHS). | Strictly stronger than 3NF. |
| **Preservation** | Always guarantees both **Lossless Join** and **Dependency Preservation**. | Guarantees **Lossless Join**, but may **not** preserve all dependencies. |

**Example of 3NF but NOT BCNF:**
`TEACHES(Student, Course, Instructor)`
- FDs: `{Student, Course} -> Instructor` and `Instructor -> Course`.
- Candidate Keys: `{Student, Course}` and `{Student, Instructor}`.
- `Instructor -> Course`: `Course` is a prime attribute (part of `{Student, Course}`), so it is in **3NF**. However, `Instructor` is NOT a superkey, so it violates **BCNF**.

---

## 5. Define Multi-Valued Dependency (MVD) and Join Dependency (JD).

- **Multi-Valued Dependency ($X \twoheadrightarrow Y$):** Occurs when for a single value of $X$, there is a well-defined set of values for $Y$ and a set of values for $Z$ ($R = X \cup Y \cup Z$), and $Y$ and $Z$ are independent of each other.
  - *Example:* `Course` has multiple `Instructors` and multiple `Textbooks` independently $\Rightarrow$ `Course ->> Instructor` and `Course ->> Textbook`.
- **Join Dependency ($\bowtie(R_1, R_2, \dots, R_n)$):** Holds on $R$ if $R$ is guaranteed to be the lossless natural join of its projections $R_1, R_2, \dots, R_n$.

---

## 6. Explain 1NF, 2NF, 3NF, and BCNF with examples.

1. **1NF (First Normal Form):** Every attribute must hold **atomic (single)** values; no repeating groups or multi-valued attributes.
   - *Violation:* `STUDENT(Sid, Name, Phones)` where `Phones = '9811..., 9822...'`.
   - *Fix:* Split into `STUDENT(Sid, Name)` and `STUDENT_PHONE(Sid, Phone)`.
2. **2NF (Second Normal Form):** Must be in 1NF and have **no Partial Dependencies** (every non-prime attribute must be *fully* functionally dependent on the entire primary/candidate key).
   - *Violation:* `ENROLL(Sid, Cid, Sname, Grade)` with PK `(Sid, Cid)` and `Sid -> Sname`.
   - *Fix:* `STUDENT(Sid, Sname)` and `ENROLL(Sid, Cid, Grade)`.
3. **3NF (Third Normal Form):** Must be in 2NF and have **no Transitive Dependencies** of non-prime attributes on candidate keys.
   - *Violation:* `EMP(Eid, Ename, Did, Dname)` with `Eid -> Did` and `Did -> Dname`.
   - *Fix:* `EMP(Eid, Ename, Did)` and `DEPT(Did, Dname)`.
4. **BCNF (Boyce-Codd Normal Form):** For every non-trivial FD $X \rightarrow Y$, $X$ must be a **superkey**.

---

## 7. Explain Fourth Normal Form (4NF) and Fifth Normal Form (5NF).

- **4NF:** A relation is in 4NF if it is in BCNF and has **no non-trivial Multi-Valued Dependencies (MVDs)**.
  - *Example:* `COURSE_INFO(Course, Instructor, Book)` where `Course ->> Instructor` and `Course ->> Book`.
  - *4NF Decomposition:* `COURSE_INST(Course, Instructor)` and `COURSE_BOOK(Course, Book)`.
- **5NF (Project-Join Normal Form / PJNF):** A relation is in 5NF if it is in 4NF and has **no Join Dependencies** (cannot be losslessly decomposed into 3 or more smaller tables unless the decomposition is implied by candidate keys).
  - *Example:* `AGENT_COMPANY_PRODUCT(Agent, Company, Product)` where an agent sells a product for a company only if all three pairwise relationships hold. Decompose into `(Agent, Company)`, `(Company, Product)`, `(Agent, Product)`.

---

## 8. [Numerical] Worked Normalization Problem

**Given:** Relation $R(A, B, C, D, E)$ with FDs:
$$F = \{ A \rightarrow BC,\; CD \rightarrow E,\; B \rightarrow D,\; E \rightarrow A \}$$

### Step 1: Find Candidate Keys
- Compute $(A)^+$: $A \rightarrow BC$ (gives $A,B,C$) $\rightarrow$ $B \rightarrow D$ (gives $D$) $\rightarrow$ $CD \rightarrow E$ (gives $E$). Thus **$A^+ = \{A, B, C, D, E\}$** $\Rightarrow$ **$A$ is a Candidate Key**.
- Check $E$: $E \rightarrow A \Rightarrow E^+ = \{A, B, C, D, E\}$ $\Rightarrow$ **$E$ is a Candidate Key**.
- Check $BC$: $(BC)^+ = \{B, C, D\}$ (no $E$ or $A$).
- Check $CD$: $(CD)^+ = \{C, D, E, A, B\}$ $\Rightarrow$ **$CD$ is a Candidate Key**.
- Check $BD$: $(BD)^+ = \{B, D\}$ (not a key).
- **Candidate Keys:** $\{A\},\; \{E\},\; \{CD\}$.
- **Prime Attributes:** $A, C, D, E$. **Non-Prime Attribute:** $B$.

### Step 2: Determine Highest Normal Form
- Check $A \rightarrow BC$: $A$ is a superkey (OK for BCNF).
- Check $CD \rightarrow E$: $CD$ is a superkey (OK for BCNF).
- Check $E \rightarrow A$: $E$ is a superkey (OK for BCNF).
- Check $B \rightarrow D$:
  - Is $B$ a superkey? **No** (fails BCNF).
  - Is $D$ a prime attribute? **Yes** ($D \in CD$, so it passes 3NF!).
  - Is there any partial dependency on a key? Keys are $A, E, CD$. Only $CD$ is composite, and $C \not\rightarrow B$, $D \not\rightarrow B$.
- **Highest Normal Form:** **3NF** (not in BCNF due to $B \rightarrow D$).

### Step 3: Decompose into BCNF (Lossless Join)
- Violating FD: $B \rightarrow D$.
- Split $R(A, B, C, D, E)$ into:
  - $R_1(B, D)$ with FD $B \rightarrow D$ (Key: $B$, in BCNF).
  - $R_2(A, B, C, E)$ with FDs $A \rightarrow BC$, $E \rightarrow A$ (Keys: $A, E$, in BCNF).
- Note: $CD \rightarrow E$ is not preserved in $R_1$ or $R_2$ individually (classic BCNF trade-off).
