# ER Diagram — Exam Steps & Important Diagrams (Hinglish + Visual SVG)

**Subject:** RDBMS (MTCA23103) | **Exam Tip:** ER question 7–10 marks ka aata hai. Entities, Primary Keys (underline), Cardinality (`1:1`, `1:N`, `M:N`), aur Weak Entities zaroor dikhayein!

---

## Part 1: Exam Mein ER Diagram Banane Ke 5 Easy Steps
1. **Entities Pahchano (Nouns):** Question padho aur main objects nikalo (e.g., `STUDENT`, `COURSE`). Strong Entity ko **Single Rectangle** aur Weak Entity ko **Double Rectangle** mein banao.
2. **Attributes & Keys Likho (Ovals):** Primary Key ko **<u>Underline</u>** karo; Multi-valued ko **Double Oval**; Derived ko **Dashed Oval** mein rakho.
3. **Relationships Jodo (Verbs in Diamond):** Entities ke beech ka relation **Diamond** mein likho (e.g., `ENROLLS`, `TREATS`). Weak Entity ke liye **Double Diamond**.
4. **Cardinality (`1:1`, `1:N`, `M:N`) & Participation:** Lines par `1`, `N`, `M` likho. Mandatory participation ke liye **Double Line** lagao.
5. **Relational Tables Mein Convert Karo:** Agar question bole, toh $1:N$ mein $1$-side ki PK ko $N$-side mein FK daalo, aur $M:N$ ke liye nayi table banao.

---

## Part 2: Top 4 Most Expected ER Diagrams (With Diagrams)

### 1. University / College Management System (Most Important!)

<svg viewBox="0 0 620 260" width="100%" style="max-width:600px;display:block;margin:10px auto;" xmlns="http://www.w3.org/2000/svg">
  <rect x="20" y="25" width="130" height="40" fill="#dbeafe" stroke="#2563eb" stroke-width="2"/>
  <text x="85" y="49" text-anchor="middle" font-size="12" font-weight="bold" fill="#1e3a8a">DEPARTMENT</text>
  <text x="85" y="16" text-anchor="middle" font-size="9.5" fill="#475569">(Dept_ID, Dname)</text>

  <line x1="150" y1="45" x2="235" y2="45" stroke="#0f172a" stroke-width="1.8"/>
  <text x="165" y="38" font-size="10" font-weight="bold">1</text>
  <polygon points="285,20 335,45 285,70 235,45" fill="#dcfce7" stroke="#16a34a" stroke-width="1.8"/>
  <text x="285" y="49" text-anchor="middle" font-size="10" font-weight="bold">EMPLOYS</text>
  <line x1="335" y1="45" x2="430" y2="45" stroke="#0f172a" stroke-width="1.8"/>
  <text x="415" y="38" font-size="10" font-weight="bold">N</text>

  <rect x="430" y="25" width="140" height="40" fill="#dbeafe" stroke="#2563eb" stroke-width="2"/>
  <text x="500" y="49" text-anchor="middle" font-size="12" font-weight="bold" fill="#1e3a8a">INSTRUCTOR</text>
  <text x="500" y="16" text-anchor="middle" font-size="9.5" fill="#475569">(Inst_ID, Name, Salary)</text>

  <line x1="85" y1="65" x2="85" y2="105" stroke="#0f172a" stroke-width="1.8"/>
  <text x="94" y="88" font-size="10" font-weight="bold">1</text>
  <polygon points="85,105 130,128 85,151 40,128" fill="#dcfce7" stroke="#16a34a" stroke-width="1.8"/>
  <text x="85" y="132" text-anchor="middle" font-size="10" font-weight="bold">HAS</text>
  <line x1="85" y1="151" x2="85" y2="190" stroke="#0f172a" stroke-width="1.8"/>
  <text x="94" y="175" font-size="10" font-weight="bold">N</text>

  <line x1="500" y1="65" x2="500" y2="105" stroke="#0f172a" stroke-width="1.8"/>
  <text x="509" y="88" font-size="10" font-weight="bold">1</text>
  <polygon points="500,105 550,128 500,151 450,128" fill="#dcfce7" stroke="#16a34a" stroke-width="1.8"/>
  <text x="500" y="132" text-anchor="middle" font-size="10" font-weight="bold">TEACHES</text>
  <line x1="500" y1="151" x2="500" y2="190" stroke="#0f172a" stroke-width="1.8"/>
  <text x="509" y="175" font-size="10" font-weight="bold">N</text>

  <rect x="20" y="190" width="130" height="40" fill="#dbeafe" stroke="#2563eb" stroke-width="2"/>
  <text x="85" y="214" text-anchor="middle" font-size="12" font-weight="bold" fill="#1e3a8a">STUDENT</text>
  <text x="85" y="246" text-anchor="middle" font-size="9.5" fill="#475569">(Roll_No, Name, DOB)</text>

  <line x1="150" y1="210" x2="235" y2="210" stroke="#0f172a" stroke-width="1.8"/>
  <text x="165" y="203" font-size="10" font-weight="bold">M</text>
  <polygon points="285,185 335,210 285,235 235,210" fill="#dcfce7" stroke="#16a34a" stroke-width="1.8"/>
  <text x="285" y="214" text-anchor="middle" font-size="10" font-weight="bold">ENROLLS</text>
  <text x="285" y="250" text-anchor="middle" font-size="9.5" fill="#475569">(Grade, Sem)</text>
  <line x1="335" y1="210" x2="430" y2="210" stroke="#0f172a" stroke-width="1.8"/>
  <text x="415" y="203" font-size="10" font-weight="bold">N</text>

  <rect x="430" y="190" width="140" height="40" fill="#dbeafe" stroke="#2563eb" stroke-width="2"/>
  <text x="500" y="214" text-anchor="middle" font-size="12" font-weight="bold" fill="#1e3a8a">COURSE</text>
  <text x="500" y="246" text-anchor="middle" font-size="9.5" fill="#475569">(Course_ID, Title, Credits)</text>
</svg>

---

### 2. Hospital Management System (With Weak Entity `TEST_REPORT`)

<svg viewBox="0 0 620 230" width="100%" style="max-width:600px;display:block;margin:10px auto;" xmlns="http://www.w3.org/2000/svg">
  <rect x="25" y="25" width="130" height="40" fill="#dbeafe" stroke="#2563eb" stroke-width="2"/>
  <text x="90" y="49" text-anchor="middle" font-size="12" font-weight="bold" fill="#1e3a8a">DOCTOR</text>
  <text x="90" y="15" text-anchor="middle" font-size="9.5" fill="#475569">(Doc_ID, Name, Spec)</text>

  <line x1="155" y1="45" x2="245" y2="45" stroke="#0f172a" stroke-width="1.8"/>
  <text x="170" y="38" font-size="10" font-weight="bold">M</text>
  <polygon points="295,20 345,45 295,70 245,45" fill="#dcfce7" stroke="#16a34a" stroke-width="1.8"/>
  <text x="295" y="49" text-anchor="middle" font-size="10" font-weight="bold">TREATS</text>
  <line x1="345" y1="45" x2="435" y2="45" stroke="#0f172a" stroke-width="1.8"/>
  <text x="418" y="38" font-size="10" font-weight="bold">N</text>

  <rect x="435" y="25" width="135" height="40" fill="#dbeafe" stroke="#2563eb" stroke-width="2"/>
  <text x="502" y="49" text-anchor="middle" font-size="12" font-weight="bold" fill="#1e3a8a">PATIENT</text>
  <text x="502" y="15" text-anchor="middle" font-size="9.5" fill="#475569">(Patient_ID, Name, Age)</text>

  <line x1="465" y1="65" x2="360" y2="115" stroke="#0f172a" stroke-width="1.8"/>
  <text x="425" y="85" font-size="10" font-weight="bold">N</text>
  <polygon points="325,110 385,135 325,160 265,135" fill="#dcfce7" stroke="#16a34a" stroke-width="1.8"/>
  <text x="325" y="139" text-anchor="middle" font-size="9.5" font-weight="bold">ADMITTED_IN</text>
  <line x1="265" y1="135" x2="155" y2="175" stroke="#0f172a" stroke-width="1.8"/>
  <text x="200" y="150" font-size="10" font-weight="bold">1</text>

  <rect x="25" y="160" width="130" height="40" fill="#dbeafe" stroke="#2563eb" stroke-width="2"/>
  <text x="90" y="184" text-anchor="middle" font-size="12" font-weight="bold" fill="#1e3a8a">WARD</text>
  <text x="90" y="216" text-anchor="middle" font-size="9.5" fill="#475569">(Ward_No, Type, Beds)</text>

  <line x1="515" y1="65" x2="515" y2="105" stroke="#0f172a" stroke-width="1.8"/>
  <text x="525" y="88" font-size="10" font-weight="bold">1</text>
  <polygon points="515,103 575,127 515,151 455,127" fill="#fce7f3" stroke="#db2777" stroke-width="1.8"/>
  <polygon points="515,109 565,127 515,145 465,127" fill="none" stroke="#db2777" stroke-width="1.3"/>
  <text x="515" y="131" text-anchor="middle" font-size="9.5" font-weight="bold">HAS_TEST</text>
  <line x1="512" y1="151" x2="512" y2="175" stroke="#0f172a" stroke-width="1.6"/>
  <line x1="518" y1="151" x2="518" y2="175" stroke="#0f172a" stroke-width="1.6"/>
  <text x="528" y="166" font-size="10" font-weight="bold">N</text>

  <rect x="440" y="175" width="150" height="40" fill="#fef3c7" stroke="#d97706" stroke-width="2"/>
  <rect x="445" y="180" width="140" height="30" fill="none" stroke="#d97706" stroke-width="1.3"/>
  <text x="515" y="199" text-anchor="middle" font-size="11" font-weight="bold" fill="#78350f">TEST_REPORT</text>
</svg>

---

### 3. Banking System (EER Specialization: `ACCOUNT` $\rightarrow$ `SAVINGS` / `CURRENT`)

<svg viewBox="0 0 620 220" width="100%" style="max-width:600px;display:block;margin:10px auto;" xmlns="http://www.w3.org/2000/svg">
  <rect x="20" y="25" width="115" height="38" fill="#dbeafe" stroke="#2563eb" stroke-width="2"/>
  <text x="77" y="48" text-anchor="middle" font-size="11.5" font-weight="bold" fill="#1e3a8a">BRANCH</text>
  <line x1="135" y1="44" x2="185" y2="44" stroke="#0f172a" stroke-width="1.8"/>
  <polygon points="225,22 265,44 225,66 185,44" fill="#dcfce7" stroke="#16a34a" stroke-width="1.8"/>
  <text x="225" y="48" text-anchor="middle" font-size="9.5" font-weight="bold">HAS</text>
  <line x1="265" y1="44" x2="310" y2="44" stroke="#0f172a" stroke-width="1.8"/>

  <rect x="310" y="25" width="120" height="38" fill="#dbeafe" stroke="#2563eb" stroke-width="2"/>
  <text x="370" y="48" text-anchor="middle" font-size="11.5" font-weight="bold" fill="#1e3a8a">ACCOUNT</text>
  <line x1="430" y1="44" x2="490" y2="44" stroke="#0f172a" stroke-width="1.8"/>
  <rect x="490" y="25" width="115" height="38" fill="#dbeafe" stroke="#2563eb" stroke-width="2"/>
  <text x="547" y="48" text-anchor="middle" font-size="11.5" font-weight="bold" fill="#1e3a8a">CUSTOMER</text>

  <line x1="367" y1="63" x2="367" y2="95" stroke="#0f172a" stroke-width="1.8"/>
  <line x1="373" y1="63" x2="373" y2="95" stroke="#0f172a" stroke-width="1.8"/>
  <circle cx="370" cy="108" r="14" fill="#fef3c7" stroke="#d97706" stroke-width="2"/>
  <text x="370" y="112" text-anchor="middle" font-size="12" font-weight="bold">d</text>
  <line x1="358" y1="117" x2="275" y2="155" stroke="#0f172a" stroke-width="1.8"/>
  <line x1="382" y1="117" x2="465" y2="155" stroke="#0f172a" stroke-width="1.8"/>

  <rect x="200" y="155" width="140" height="38" fill="#dcfce7" stroke="#16a34a" stroke-width="2"/>
  <text x="270" y="178" text-anchor="middle" font-size="11" font-weight="bold" fill="#14532d">SAVINGS_ACC</text>
  <rect x="400" y="155" width="140" height="38" fill="#dcfce7" stroke="#16a34a" stroke-width="2"/>
  <text x="470" y="178" text-anchor="middle" font-size="11" font-weight="bold" fill="#14532d">CURRENT_ACC</text>
</svg>

---

### 4. Online Shopping / E-Commerce System
- **Entities:** `CUSTOMER` (**<u>Cust_ID</u>**, Name, Email) $\xrightarrow{1:N}$ `ORDER` (**<u>Order_ID</u>**, Date, Total) $\xrightarrow{1:1}$ `PAYMENT` (**<u>Pay_ID</u>**, Mode, Status).
- **Weak Entity:** `ORDER` $\xrightarrow{1:N}$ `ORDER_ITEM` (<u>Item_No</u>, Qty, Price) $\xrightarrow{N:1}$ `PRODUCT` (**<u>Prod_ID</u>**, Pname, Stock).
- **Tables:** `CUSTOMER`, `PRODUCT`, `ORDER(Order_ID, Date, Cust_ID)`, `PAYMENT(Pay_ID, Mode, Order_ID)`, `ORDER_ITEM(Order_ID, Item_No, Qty, Prod_ID)`.
