# Chapter 3: Relational Model & Relational Algebra (Detailed Hinglish Q&A + Diagrams)

**Subject:** Relational Database Management System (MTCA23103) | **Weightage:** 14% (7 Hrs)

---

### Q1. Domain, Tuple, Attribute, Degree aur Cardinality ko detail mein define karo.
**Answer:**
- **Domain:** Kisi attribute ke liye allowed **atomic (indivisible)** values ka set. *Example:* `Age` ka domain = integers 17 se 60.
- **Attribute:** Relation (table) ka ek named column (`Roll_No`, `Name`, `Age`).
- **Tuple:** Relation ki ek single row/record. *Example:* `(101, 'Aarav', 21)`.
- **Degree (Arity):** Relation mein total columns/attributes ki sankhya (niche table mein **Degree = 3**).
- **Cardinality:** Relation instance mein total rows/tuples ki sankhya (niche table mein **Cardinality = 2**).

<svg viewBox="0 0 580 140" width="100%" style="max-width:560px;display:block;margin:8px auto;" xmlns="http://www.w3.org/2000/svg">
  <rect x="80" y="32" width="350" height="26" fill="#dbeafe" stroke="#2563eb" stroke-width="1.5"/>
  <rect x="80" y="58" width="350" height="25" fill="#ffffff" stroke="#94a3b8"/>
  <rect x="80" y="83" width="350" height="25" fill="#f8fafc" stroke="#94a3b8"/>
  <line x1="196" y1="32" x2="196" y2="108" stroke="#94a3b8"/>
  <line x1="312" y1="32" x2="312" y2="108" stroke="#94a3b8"/>
  <text x="138" y="49" text-anchor="middle" font-size="11" font-weight="bold" fill="#1e3a8a">Roll_No</text>
  <text x="254" y="49" text-anchor="middle" font-size="11" font-weight="bold" fill="#1e3a8a">Name</text>
  <text x="371" y="49" text-anchor="middle" font-size="11" font-weight="bold" fill="#1e3a8a">Age</text>
  <text x="138" y="75" text-anchor="middle" font-size="10.5">101</text>
  <text x="254" y="75" text-anchor="middle" font-size="10.5">Aarav</text>
  <text x="371" y="75" text-anchor="middle" font-size="10.5">21</text>
  <text x="138" y="100" text-anchor="middle" font-size="10.5">102</text>
  <text x="254" y="100" text-anchor="middle" font-size="10.5">Priya</text>
  <text x="371" y="100" text-anchor="middle" font-size="10.5">22</text>
  <text x="255" y="20" text-anchor="middle" font-size="11" font-weight="bold" fill="#dc2626">← Degree = 3 (Columns) →</text>
  <text x="505" y="80" text-anchor="middle" font-size="10.5" font-weight="bold" fill="#16a34a">Cardinality = 2</text>
  <text x="505" y="95" text-anchor="middle" font-size="9.5" fill="#16a34a">(Total Rows)</text>
</svg>

---

### Q2. Relational Model Constraints ko detail mein samjhao.
**Answer:**
1. **Domain Constraint:** Har attribute value atomic honi chahiye aur apne domain `dom(A)` ke andar honi chahiye. *Example:* `Age (INT)` mein `'abc'` insert nahi kar sakte.
2. **Key Constraint:** Har relation mein ek minimal **Candidate Key** (aur ek chosen **Primary Key**) honi chahiye taaki kisi bhi 2 rows ki key value same na ho.
3. **Entity Integrity Constraint:** **Primary Key ka koi bhi attribute `NULL` nahi ho sakta**, kyunki PK har tuple ko uniquely identify karta hai.
4. **Referential Integrity Constraint:** Ek table (`EMP`) ki **Foreign Key (`Dept_No`)** ya toh referenced table (`DEPT`) ki existing Primary Key se match karegi, ya phir `NULL` hogi. Agar `DEPT` mein `99` nahi hai toh `EMP` mein `Dept_No = 99` insert nahi ho sakta.

<svg viewBox="0 0 560 110" width="100%" style="max-width:540px;display:block;margin:8px auto;" xmlns="http://www.w3.org/2000/svg">
  <rect x="20" y="12" width="210" height="80" rx="5" fill="#f8fafc" stroke="#2563eb" stroke-width="1.5"/>
  <text x="125" y="31" text-anchor="middle" font-size="11" font-weight="bold" fill="#1e3a8a">EMP (Referencing)</text>
  <text x="125" y="53" text-anchor="middle" font-size="10">Eid (PK) | Ename | Dept_No (FK)</text>
  <text x="125" y="73" text-anchor="middle" font-size="10" fill="#dc2626">101 | Amit | 10  (Valid)</text>
  <rect x="330" y="12" width="210" height="80" rx="5" fill="#f0fdf4" stroke="#16a34a" stroke-width="1.5"/>
  <text x="435" y="31" text-anchor="middle" font-size="11" font-weight="bold" fill="#14532d">DEPT (Referenced)</text>
  <text x="435" y="53" text-anchor="middle" font-size="10">Dept_No (PK) | Dname</text>
  <text x="435" y="73" text-anchor="middle" font-size="10" fill="#16a34a">10 | MCA  (PK ≠ NULL)</text>
  <path d="M 230 69 L 328 69" stroke="#dc2626" stroke-width="1.8" stroke-dasharray="4,3"/>
  <text x="279" y="62" text-anchor="middle" font-size="9.5" font-weight="bold" fill="#dc2626">FK → PK</text>
</svg>

---

### Q3. Union Compatibility, Unary Operations (`SELECT`, `PROJECT`) aur Set Theory Operations detail mein samjhao.
**Answer:**
- **Union Compatibility:** Do relations $R$ aur $S$ union compatible tab kehlate hain jab: (1) Dono ki **Degree (columns count) same** ho, aur (2) Corresponding columns ka **Domain same** ho. Yeh **`UNION` ($\cup$), `INTERSECTION` ($\cap$), aur `SET DIFFERENCE` ($-$)** ke liye zaroori hai.
  - *Example:* $R = \{(1, A), (2, B)\}$, $S = \{(2, B), (3, C)\}$ $\Rightarrow$ $R \cup S = \{(1,A),(2,B),(3,C)\}$, $R \cap S = \{(2,B)\}$, $R - S = \{(1,A)\}$.
- **Cartesian Product ($R \times S$):** Union compatibility zaroori nahi. $R$ ki har row ko $S$ ki har row se combine karta hai (agar $R$ mein $m$ aur $S$ mein $n$ rows hon toh result mein $m \times n$ rows aayengi).

<svg viewBox="0 0 580 105" width="100%" style="max-width:560px;display:block;margin:8px auto;" xmlns="http://www.w3.org/2000/svg">
  <rect x="20" y="10" width="250" height="85" rx="6" fill="#eff6ff" stroke="#2563eb" stroke-width="1.5"/>
  <text x="145" y="30" text-anchor="middle" font-size="11.5" font-weight="bold" fill="#1e3a8a">SELECT (σ) — Horizontal</text>
  <rect x="55" y="43" width="180" height="14" fill="#93c5fd"/>
  <rect x="55" y="62" width="180" height="14" fill="#dbeafe"/>
  <text x="145" y="88" text-anchor="middle" font-size="9.5">Rows filter karta hai (Commutative)</text>
  <rect x="310" y="10" width="250" height="85" rx="6" fill="#f0fdf4" stroke="#16a34a" stroke-width="1.5"/>
  <text x="435" y="30" text-anchor="middle" font-size="11.5" font-weight="bold" fill="#14532d">PROJECT (π) — Vertical</text>
  <rect x="375" y="40" width="35" height="36" fill="#86efac"/>
  <rect x="425" y="40" width="35" height="36" fill="#dcfce7" stroke="#16a34a"/>
  <rect x="475" y="40" width="35" height="36" fill="#86efac"/>
  <text x="435" y="88" text-anchor="middle" font-size="9.5">Columns pick + Duplicates remove</text>
</svg>

- **`SELECT` ($\sigma_{\text{cond}}(R)$):** Condition satisfy karne wali **rows** select karta hai (horizontal subset). Yeh commutative hai: $\sigma_{c1}(\sigma_{c2}(R)) = \sigma_{c2}(\sigma_{c1}(R))$.
- **`PROJECT` ($\pi_{\text{cols}}(R)$):** Sirf specific **columns** pick karta hai aur automatically **duplicate rows hata deta hai** (vertical subset).

---

### Q4. Binary Operations (`JOIN` types & `DIVISION`) aur Additional Operations detail mein samjhao.
**Answer:**
1. **Theta Join ($R \bowtie_{\theta} S$):** Equivalent to $\sigma_{\theta}(R \times S)$ jahan $\theta$ koi bhi comparison operator ($=, <, >, \le, \ge, \ne$) ho sakta hai.
2. **Equijoin:** Sirf equality ($=$) use karne wala Theta Join. Isme dono tables ke join columns result mein **2 baar** aate hain.
3. **Natural Join ($R \bowtie S$):** Same naam wale attributes par automatically join karta hai aur common attribute ki **sirf ek copy** rakhta hai.
4. **Outer Joins:** Unmatched tuples ko bhi result mein rakhte hain aur missing side par **`NULL`** fill karte hain — **Left ($\mathbin{\text{⟕}}$)**, **Right ($\mathbin{\text{⟖}}$)**, **Full ($\mathbin{\text{⟗}}$)**.
5. **DIVISION ($R \div S$):** **"For All"** (universal quantification) queries ke liye use hota hai.  
   *Example:* `ENROLLED(Sid, Cid)` = `{(S1,C1), (S1,C2), (S2,C1)}` aur `REQ_COURSES(Cid)` = `{(C1), (C2)}`.  
   `ENROLLED` $\div$ `REQ_COURSES` = `{(S1)}` kyunki sirf `S1` ne dono courses liye hain.
6. **Additional Operations:**
   - *Generalized Projection:* Arithmetic expressions allow karta hai, e.g., $\pi_{\text{Eid, Salary}\times 12}(\text{EMP})$.
   - *Aggregate & Grouping:* $_{\text{Dno}}\mathcal{F}_{\text{COUNT(Eid), AVG(Salary)}}(\text{EMP})$.
   - *Recursive Closure:* Self-referencing hierarchy (jaise employee ke saare direct/indirect managers) nikalne ke liye.

---

### Q5. Exam Relational Algebra Queries (Solved Examples)
**Schema:** `EMPLOYEE(Eid, Ename, Salary, Dno)`, `DEPARTMENT(Dno, Dname, Mgr_Eid)`, `PROJECT(Pno, Pname, Dno)`, `WORKS_ON(Eid, Pno, Hours)`
1. `'Research'` dept ke employees ke naam aur salary:
   $$\pi_{\text{Ename, Salary}}(\text{EMPLOYEE} \bowtie (\sigma_{\text{Dname}='Research'}(\text{DEPARTMENT})))$$
2. Jo employees kisi bhi project par kaam **nahi** karte:
   $$\pi_{\text{Ename}}(\text{EMPLOYEE} \bowtie (\pi_{\text{Eid}}(\text{EMPLOYEE}) - \pi_{\text{Eid}}(\text{WORKS\_ON})))$$
3. Jo employees Dept 5 ke **SAARE** projects par kaam karte hain:
   $$\pi_{\text{Eid, Pno}}(\text{WORKS\_ON}) \div \pi_{\text{Pno}}(\sigma_{\text{Dno}=5}(\text{PROJECT}))$$
4. Har department ki average salary:
   $$_{\text{Dno}}\mathcal{F}_{\text{AVG(Salary)}}(\text{EMPLOYEE})$$
