# Chapter 3: Relational Model Concepts & The Relational Algebra — Complete Answers & Examples

**Subject:** Relational Database Management System (MTCA23103) | **Weightage:** 14% (7 Hrs)

---

## 1. Define Domain, Tuple, Attribute, Degree, and Cardinality.

Consider a relation `STUDENT(Roll_No, Name, Age)`:

| Roll_No | Name | Age |
| :--- | :--- | :--- |
| 101 | Aarav | 21 |
| 102 | Priya | 22 |

- **Domain:** Set of atomic (indivisible) allowed values for an attribute. *Example:* `Age` domain = integers between 17 and 60.
- **Attribute:** A named column of a relation (`Roll_No`, `Name`, `Age`).
- **Tuple:** A single row/record in a relation. *Example:* `(101, 'Aarav', 21)`.
- **Degree (Arity):** Number of attributes (columns) in a relation. Here, **Degree = 3**.
- **Cardinality:** Number of tuples (rows) in a relation instance. Here, **Cardinality = 2**.

---

## 2. Explain Relational Model Constraints.

1. **Domain Constraint:** Every value of an attribute $A$ must be an atomic value from $\text{dom}(A)$. *Example:* Inserting `'abc'` into `Age (INT)` violates domain constraint.
2. **Key Constraint:** Every relation must have a **Superkey** (and a minimal **Candidate Key**, one chosen as **Primary Key**) such that no two distinct tuples have the same key value.
3. **Entity Integrity Constraint:** No **Primary Key** attribute can contain a `NULL` value, because PKs uniquely identify tuples.
4. **Referential Integrity Constraint:** A **Foreign Key** value in a referencing relation must either match an existing Primary Key value in the referenced relation or be `NULL`.
   - *Example:* `EMP(Emp_ID, Dept_No)` where `Dept_No` references `DEPT(Dept_No)`. You cannot insert `Dept_No = 99` into `EMP` if `99` does not exist in `DEPT`.

---

## 3. What is Union Compatibility? Which operations require it?

Two relations $R(A_1, A_2, \dots, A_n)$ and $S(B_1, B_2, \dots, B_m)$ are **Union Compatible** (Type Compatible) if:
1. They have the **same degree** ($n = m$).
2. Corresponding attributes have the **same (or compatible) domains**: $\text{dom}(A_i) = \text{dom}(B_i)$ for all $1 \le i \le n$.

**Operations requiring Union Compatibility:**
- **UNION ($\cup$)**
- **INTERSECTION ($\cap$)**
- **SET DIFFERENCE ($-$)**

---

## 4. Explain the DIVISION ($\div$) operation with a suitable example.

**Division ($R \div S$)** is used for queries involving **"for all"** / universal quantification.
If $R(A, B)$ and $S(B)$ are relations, then $R \div S$ returns all values of $A$ in $R$ that are associated with **every** value of $B$ in $S$.

**Example:** Find students who have enrolled in **all** courses listed in `REQ_COURSES`.

- `ENROLLED(Sid, Cid)`: `(S1, C1), (S1, C2), (S2, C1)`
- `REQ_COURSES(Cid)`: `(C1), (C2)`
- `ENROLLED` $\div$ `REQ_COURSES` = `{(S1)}` (since only `S1` has both `C1` and `C2`).

---

## 5. Explain Unary Relational Operations (`SELECT` and `PROJECT`) with examples.

1. **`SELECT` ($\sigma_{\text{condition}}(R)$):**
   - Selects **rows (tuples)** that satisfy a boolean condition (horizontal subset).
   - *Properties:* Commutative ($\sigma_{c_1}(\sigma_{c_2}(R)) = \sigma_{c_2}(\sigma_{c_1}(R))$).
   - *Example:* $\sigma_{\text{Dept}='MCA' \land \text{Age}>20}(\text{STUDENT})$

2. **`PROJECT` ($\pi_{\text{attr\_list}}(R)$):**
   - Selects specific **columns (attributes)** and automatically **eliminates duplicate tuples** (vertical subset).
   - *Properties:* Not commutative ($\pi_{\text{L1}}(\pi_{\text{L2}}(R))$ only works if $L_1 \subseteq L_2$).
   - *Example:* $\pi_{\text{Name, Dept}}(\text{STUDENT})$

---

## 6. Explain Set Theory Operations in Relational Algebra with examples.

Let $R = \{(1, A), (2, B)\}$ and $S = \{(2, B), (3, C)\}$ (both Union Compatible):
1. **UNION ($R \cup S$):** Tuples in $R$ or $S$ or both (duplicates removed).
   - Result: $\{(1, A), (2, B), (3, C)\}$
2. **INTERSECTION ($R \cap S$):** Tuples present in **both** $R$ and $S$.
   - Result: $\{(2, B)\}$
3. **SET DIFFERENCE ($R - S$):** Tuples in $R$ but **not** in $S$.
   - Result: $\{(1, A)\}$
4. **CARTESIAN PRODUCT ($R \times S$):** Combines every tuple of $R$ with every tuple of $S$ (no union compatibility needed). If $R$ has $m$ rows and $S$ has $n$ rows, result has $m \times n$ rows.

---

## 7. Explain Binary Relational Operations (`JOIN` and its types) with examples.

1. **Theta Join ($R \bowtie_{\theta} S$):** Equivalent to $\sigma_{\theta}(R \times S)$, where $\theta$ is any comparison ($=, <, >, \le, \ge, \ne$).
   - *Example:* `EMP` $\bowtie_{\text{EMP.Salary} > \text{DEPT.Budget}}$ `DEPT`
2. **Equijoin:** A Theta Join using only the equality ($=$) operator. Both join columns appear in the result.
3. **Natural Join ($R \bowtie S$):** Automatically joins on all attributes with the **same name** in $R$ and $S$, and keeps only **one copy** of the common attribute.
   - *Example:* `EMP` $\bowtie$ `DEPT` (joins on `Dept_No`).
4. **Outer Joins:** Preserve unmatched tuples by padding with `NULL`:
   - **Left Outer Join ($R \mathbin{\text{⟕}} S$):** Keeps all tuples of $R$; unmatched tuples get `NULL` for $S$'s attributes.
   - **Right Outer Join ($R \mathbin{\text{⟖}} S$):** Keeps all tuples of $S$; unmatched tuples get `NULL` for $R$'s attributes.
   - **Full Outer Join ($R \mathbin{\text{⟗}} S$):** Keeps all tuples of both $R$ and $S$.

---

## 8. Explain Additional Relational Operations.

1. **Generalized Projection ($\pi_{F_1, F_2, \dots, F_n}(R)$):** Extends projection to allow arithmetic/string expressions on attributes.
   - *Example:* $\pi_{\text{Emp\_ID, Salary} \times 12 \text{ AS Annual\_Sal}}(\text{EMP})$
2. **Aggregate Functions & Grouping ($_{\text{G}}\mathcal{F}_{\text{agg\_func}}(R)$):** Groups tuples by $G$ and applies `SUM`, `AVG`, `COUNT`, `MIN`, `MAX`.
   - *Example:* $_{\text{Dept\_No}}\mathcal{F}_{\text{COUNT(Emp\_ID), AVG(Salary)}}(\text{EMP})$
3. **Recursive Closure:** Queries involving hierarchical/self-referencing relationships of arbitrary depth (e.g., finding all direct and indirect subordinates of a manager).

---

## 9. [Application] Relational Algebra Query Examples

**Schema:**
- `EMPLOYEE(Eid, Ename, Salary, Dno)`
- `DEPARTMENT(Dno, Dname, Mgr_Eid)`
- `PROJECT(Pno, Pname, Dno)`
- `WORKS_ON(Eid, Pno, Hours)`

**Q1. Find names and salaries of employees working in the `'Research'` department:**
$$\pi_{\text{Ename, Salary}}(\text{EMPLOYEE} \bowtie (\sigma_{\text{Dname}='Research'}(\text{DEPARTMENT})))$$

**Q2. Find names of employees who do NOT work on any project:**
$$\pi_{\text{Ename}}(\text{EMPLOYEE} \bowtie (\pi_{\text{Eid}}(\text{EMPLOYEE}) - \pi_{\text{Eid}}(\text{WORKS\_ON})))$$

**Q3. Find `Eid` of employees who work on ALL projects controlled by department 5:**
$$P5 \leftarrow \pi_{\text{Pno}}(\sigma_{\text{Dno}=5}(\text{PROJECT}))$$
$$\text{Result} \leftarrow \pi_{\text{Eid, Pno}}(\text{WORKS\_ON}) \div P5$$

**Q4. Find average salary of each department:**
$$_{\text{Dno}}\mathcal{F}_{\text{AVG(Salary)}}(\text{EMPLOYEE})$$
