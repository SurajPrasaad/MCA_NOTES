# ER Diagram — Exam Steps & Most Important Diagrams (MTCA23103)

> **Exam Tip:** ER Diagram questions carry **7–10 Marks**. Always show: **(1) Entities, (2) Primary Keys (underlined), (3) Cardinality (`1:1`, `1:N`, `M:N`), (4) Weak Entities (if any), and (5) Relational Table Mapping** for full marks!

---

## Part 1: 5 Easy Steps to Draw Any ER Diagram in the Exam

### Step 1: Identify Entities (Nouns)
Read the problem statement and pick the main objects/nouns (e.g., `STUDENT`, `COURSE`, `DOCTOR`, `PATIENT`).
- Draw **Strong Entities** in a **Single Rectangle** `[ ENTITY ]`.
- If an entity cannot exist without another (e.g., `DEPENDENT` of an employee, `ORDER_ITEM` of an order), draw it as a **Weak Entity** in a **Double Rectangle** `[[ WEAK_ENTITY ]]`.

### Step 2: Identify Attributes & Primary Keys (Ovals)
List properties of each entity:
- **Primary Key:** **<u>Underline</u>** it (e.g., <u>`Emp_ID`</u>).
- **Partial Key (Weak Entity):** **Dashed underline** (e.g., `Dep_Name`).
- **Multi-valued Attribute:** **Double Oval** `((Phone_No))`.
- **Derived Attribute:** **Dashed Oval** `(Age)` derived from `DOB`.
- **Composite Attribute:** Oval branching into sub-ovals (e.g., `Name` $\rightarrow$ `First`, `Last`).

### Step 3: Identify Relationships (Verbs)
Find how entities interact (e.g., *enrolls in*, *works for*, *treats*, *places*):
- Draw in a **Diamond** `< REL >` (use **Double Diamond** `<< REL >>` for Weak Entity's identifying relationship).
- Add **relationship attributes** if needed (e.g., `Grade` on `ENROLLS`, `Date` on `BORROWS`).

### Step 4: Add Cardinality Ratios & Participation
- **Cardinality:** Write `1` or `N` / `M` on the lines connecting entities to the diamond:
  - `1:1` (e.g., `Department` — `Manager`)
  - `1:N` (e.g., `Department` — `Employee`)
  - `M:N` (e.g., `Student` — `Course`)
- **Participation:**
  - **Double Line (`===`)** = Total Participation (mandatory, e.g., every `Employee` *must* belong to a `Department`).
  - **Single Line (`---`)** = Partial Participation (optional).

### Step 5: Quick Symbol Cheat-Sheet
| Concept | ER Symbol | Example |
| :--- | :--- | :--- |
| Strong Entity | Single Rectangle | `STUDENT` |
| Weak Entity | Double Rectangle | `DEPENDENT` |
| Key Attribute | Oval with **<u>Underline</u>** | <u>`Roll_No`</u> |
| Multi-valued Attribute | Double Oval | `((Phone))` |
| Derived Attribute | Dashed Oval | `(Age)` |
| Relationship | Diamond | `< ENROLLS >` |
| Identifying Relationship | Double Diamond | `<< HAS >>` |

---

## Part 2: Top 4 Most Important ER Diagrams for Exam

### 1. University / College Management System (Highest Probability!)

**Entities & Attributes:**
- `DEPARTMENT` (**<u>Dept_ID</u>**, Dept_Name, Location)
- `INSTRUCTOR` (**<u>Inst_ID</u>**, Name, Salary, *Dept_ID*)
- `STUDENT` (**<u>Roll_No</u>**, Name, DOB, (Age), ((Phone)))
- `COURSE` (**<u>Course_ID</u>**, Title, Credits)

```text
+------------+   (1)             (N)   +------------+
| DEPARTMENT |======< EMPLOYS >--------| INSTRUCTOR |
+------------+                         +------------+
 (Dept_ID, Name)                        (Inst_ID, Name, Sal)
      |                                       |
     (1)                                     (1)
      |                                       |
  < OFFERS >                             < TEACHES >
      |                                       |
     (N)                                     (N)
+------------+   (M)             (N)   +------------+
|  STUDENT   |------< ENROLLS >--------|   COURSE   |
+------------+     (Semester, Grade)   +------------+
 (Roll_No, Name,                        (Course_ID, Title,
  DOB, (Age), ((Phone)))                 Credits)
```

**Converted Relational Tables (Bonus Marks in Exam):**
1. `DEPARTMENT`(**<u>Dept_ID</u>**, Dept_Name, Location)
2. `INSTRUCTOR`(**<u>Inst_ID</u>**, Name, Salary, *Dept_ID* [FK])
3. `STUDENT`(**<u>Roll_No</u>**, Name, DOB)
4. `STUDENT_PHONE`(**<u>Roll_No</u>**, **<u>Phone</u>**) *(Multi-valued attribute)*
5. `COURSE`(**<u>Course_ID</u>**, Title, Credits, *Dept_ID* [FK], *Inst_ID* [FK])
6. `ENROLLS`(**<u>Roll_No</u>**, **<u>Course_ID</u>**, Semester, Grade) *($M:N$ relationship)*

---

### 2. Hospital Management System

**Entities & Attributes:**
- `PATIENT` (**<u>Patient_ID</u>**, Name, Age, Gender, Address)
- `DOCTOR` (**<u>Doc_ID</u>**, Name, Specialization, Phone)
- `WARD` (**<u>Ward_No</u>**, Ward_Type, Total_Beds)
- `TEST_REPORT` (*Weak Entity* — <u>Report_No</u> [partial key], Test_Name, Result, Date)

```text
+-----------+   (M)             (N)   +-----------+
|  DOCTOR   |------< TREATS >---------|  PATIENT  |
+-----------+     (Diagnosis)         +-----------+
 (Doc_ID, Name,                        (Patient_ID, Name, Age)
  Specialization)                       |       |
                                       (N)     (1)
                                        |       |
                                < ADMITTED_IN > << HAS_REPORT >>
                                        |       |
                                       (1)     (N) (Total)
                                    +------+  +-------------+
                                    | WARD |  | TEST_REPORT | (Weak)
                                    +------+  +-------------+
                                  (Ward_No,    (Report_No, Test_Name,
                                   Ward_Type)   Result, Date)
```

**Converted Relational Tables:**
1. `DOCTOR`(**<u>Doc_ID</u>**, Name, Specialization, Phone)
2. `WARD`(**<u>Ward_No</u>**, Ward_Type, Total_Beds)
3. `PATIENT`(**<u>Patient_ID</u>**, Name, Age, Gender, *Ward_No* [FK])
4. `TREATS`(**<u>Doc_ID</u>**, **<u>Patient_ID</u>**, Diagnosis)
5. `TEST_REPORT`(**<u>Patient_ID</u>**, **<u>Report_No</u>**, Test_Name, Result, Date)

---

### 3. Banking System (With EER Specialization!)

> **Why Important:** Examiners love asking **EER (Superclass/Subclass)** using `ACCOUNT` $\rightarrow$ `SAVINGS` / `CURRENT`!

**Entities & Attributes:**
- `BRANCH` (**<u>Branch_ID</u>**, Bname, City)
- `CUSTOMER` (**<u>Cust_ID</u>**, Name, Phone, Address)
- `ACCOUNT` (**<u>Acc_No</u>**, Balance) — *Superclass* (**Disjoint `d`**, **Total**)
  - `SAVINGS_ACC` (Interest_Rate) — *Subclass*
  - `CURRENT_ACC` (Overdraft_Limit) — *Subclass*
- `LOAN` (**<u>Loan_No</u>**, Amount)

```text
+----------+   (1)           (N)   +-----------+   (M)           (N)   +----------+
|  BRANCH  |-----< MAINTAINS >-----|  ACCOUNT  |-----< HELD_BY >-------| CUSTOMER |
+----------+                       +-----------+                       +----------+
 (Branch_ID,                        (Acc_No, Balance)                   (Cust_ID,
  Bname, City)                           ||                              Name, Phone)
                                         || (Total, Disjoint)                 |
                                        ( d )                                (M)
                                       /     \                                |
                            +-------------+ +-------------+              < BORROWS >
                            | SAVINGS_ACC | | CURRENT_ACC |                   |
                            +-------------+ +-------------+                  (N)
                            (Interest_Rate) (Overdraft_Limit)           +----------+
                                                                        |   LOAN   |
                                                                        +----------+
                                                                         (Loan_No, Amt)
```

---

### 4. Online Shopping / E-Commerce System

**Entities & Attributes:**
- `CUSTOMER` (**<u>Cust_ID</u>**, Name, Email, Address)
- `ORDER` (**<u>Order_ID</u>**, Order_Date, Total_Amount)
- `ORDER_ITEM` (*Weak Entity* — <u>Item_No</u> [partial key], Qty, Price)
- `PRODUCT` (**<u>Prod_ID</u>**, Pname, Stock, Price)
- `PAYMENT` (**<u>Pay_ID</u>**, Pay_Mode, Status, Pay_Date)

```text
+----------+   (1)            (N)   +---------+   (1)            (1)   +---------+
| CUSTOMER |------< PLACES >--------|  ORDER  |=======< PAID_BY >======| PAYMENT |
+----------+                        +---------+                        +---------+
 (Cust_ID, Name,                     (Order_ID,                         (Pay_ID, Mode,
  Email, Address)                     Order_Date, Total)                 Status)
                                         |
                                        (1)
                                         |
                                  << CONTAINS >>
                                         |
                                        (N) (Total)
                                  +------------+   (N)            (1)  +---------+
                                  | ORDER_ITEM |------< FOR_PROD >-----| PRODUCT |
                                  +------------+                       +---------+
                                  (Item_No, Qty,                        (Prod_ID, Pname,
                                   Price)                                Stock, Price)
```

**Converted Relational Tables:**
1. `CUSTOMER`(**<u>Cust_ID</u>**, Name, Email, Address)
2. `PRODUCT`(**<u>Prod_ID</u>**, Pname, Stock, Price)
3. `ORDER`(**<u>Order_ID</u>**, Order_Date, Total_Amount, *Cust_ID* [FK])
4. `PAYMENT`(**<u>Pay_ID</u>**, Pay_Mode, Status, Pay_Date, *Order_ID* [FK])
5. `ORDER_ITEM`(**<u>Order_ID</u>**, **<u>Item_No</u>**, Qty, Price, *Prod_ID* [FK])
