# Chapter 4: Database Design & Normalization (Detailed Hinglish Q&A + Diagrams)

**Subject:** Relational Database Management System (MTCA23103) | **Weightage:** 19% (8 Hrs)

---

### Q1. 4 Informal Design Guidelines aur Anomalies ko detail mein samjhao.
**Answer:**
Ek achha relational schema design karne ke liye 4 informal guidelines follow ki jaati hain:
1. **Clear Semantics of Attributes:** Har relation ko is tarah design karo ki woh sirf ek single entity ya relationship type ko represent kare. Unrelated attributes ko ek hi table mein mix mat karo (jaise `EMP_DEPT` mein employee aur department dono ki details ek saath rakhna).
2. **Reducing Redundant Information & Update Anomalies:** Ek hi fact ko baar-baar store karne se storage waste hoti hai aur 3 anomalies aati hain:
   - **Insertion Anomaly:** Jab tak kisi department mein koi employee join na kare, hum naye department ka record insert nahi kar sakte (kyunki `Emp_ID` PK hai aur `NULL` nahi ho sakta).
   - **Deletion Anomaly:** Agar kisi department ka last employee delete ho jaaye, toh us department ki poori information (jaise `Dept_Name`, `Location`) bhi delete ho jaati hai.
   - **Modification (Update) Anomaly:** Agar ek department ki location change ho, toh us department ke sabhi 100 employees ki rows update karni padengi; ek bhi row chhoot gayi toh data inconsistent ho jaayega.
3. **Reducing `NULL` Values:** Table mein aise attributes rakhne se bacho jinki value zyada tar `NULL` rehti ho (is se space waste hoti hai aur `COUNT`/`AVG` jaise aggregates mein confusion hota hai).
4. **Disallowing Spurious Tuples:** Tables ko is tarah split karo (**Lossless-Join Decomposition**) ki jab unhe wapas join kiya jaaye toh koi false ya extra rows generate na hon.

---

### Q2. Functional Dependency, Full FD, Partial FD, Transitive FD aur Armstrong's Axioms detail mein likho.
**Answer:**
- **Functional Dependency ($X \rightarrow Y$):** Kisi relation $R$ mein attribute set $Y$, $X$ par functionally dependent hota hai agar kisi bhi 2 tuples $t_1, t_2 \in R$ ke liye jab bhi $t_1[X] = t_2[X]$ ho, tab $t_1[Y] = t_2[Y]$ hona zaroori hai. *Example:* `Roll_No -> Name`.
- **Full Functional Dependency:** $X \rightarrow Y$ tab full FD kehlata hai jab $X$ mein se kisi bhi attribute $A$ ko hatane par dependency toot jaaye: $(X - \{A\}) \not\rightarrow Y$. *Example:* `(Sid, Cid) -> Grade`.
- **Partial Dependency:** Jab koi non-prime attribute composite candidate key ke sirf ek *proper subset* (chhote hisse) par depend kare. *Example:* `(Sid, Cid, Sname)` mein `Sid -> Sname` ek partial dependency hai.
- **Transitive Dependency:** Jab $X \rightarrow Y$ aur $Y \rightarrow Z$ ho (jahan $Y$ koi candidate key ya key ka part nahi hai) toh $X \rightarrow Z$ ek transitive dependency hoti hai. *Example:* `Eid -> Did` aur `Did -> Dname` $\Rightarrow$ `Eid -> Dname`.

<svg viewBox="0 0 600 110" width="100%" style="max-width:580px;display:block;margin:8px auto;" xmlns="http://www.w3.org/2000/svg">
  <rect x="15" y="8" width="270" height="92" rx="6" fill="#fef3c7" stroke="#d97706" stroke-width="1.5"/>
  <text x="150" y="26" text-anchor="middle" font-size="11" font-weight="bold" fill="#78350f">Partial Dependency (Violates 2NF)</text>
  <rect x="35" y="40" width="90" height="26" rx="4" fill="#fff" stroke="#d97706"/>
  <text x="80" y="57" text-anchor="middle" font-size="10" font-weight="bold">Sid + Cid (PK)</text>
  <rect x="180" y="40" width="85" height="26" rx="4" fill="#fff" stroke="#d97706"/>
  <text x="222" y="57" text-anchor="middle" font-size="10">Sname</text>
  <line x1="125" y1="53" x2="180" y2="53" stroke="#dc2626" stroke-width="1.6"/>
  <text x="150" y="86" text-anchor="middle" font-size="9.5" fill="#92400e">Sirf Sid → Sname (Part of Key)</text>

  <rect x="310" y="8" width="275" height="92" rx="6" fill="#dbeafe" stroke="#2563eb" stroke-width="1.5"/>
  <text x="447" y="26" text-anchor="middle" font-size="11" font-weight="bold" fill="#1e3a8a">Transitive Dependency (Violates 3NF)</text>
  <rect x="325" y="43" width="60" height="24" rx="4" fill="#fff" stroke="#2563eb"/>
  <text x="355" y="59" text-anchor="middle" font-size="10" font-weight="bold">Eid</text>
  <line x1="385" y1="55" x2="415" y2="55" stroke="#0f172a" stroke-width="1.5"/>
  <rect x="415" y="43" width="60" height="24" rx="4" fill="#fff" stroke="#2563eb"/>
  <text x="445" y="59" text-anchor="middle" font-size="10">Did</text>
  <line x1="475" y1="55" x2="505" y2="55" stroke="#0f172a" stroke-width="1.5"/>
  <rect x="505" y="43" width="65" height="24" rx="4" fill="#fff" stroke="#2563eb"/>
  <text x="537" y="59" text-anchor="middle" font-size="10">Dname</text>
  <text x="447" y="86" text-anchor="middle" font-size="9.5" fill="#1e40af">Eid → Did aur Did → Dname ⇒ Eid → Dname</text>
</svg>

- **Armstrong's Axioms (Inference Rules):**
  - *Primary Rules:* **Reflexivity** (Agar $Y \subseteq X \Rightarrow X \rightarrow Y$), **Augmentation** ($X \rightarrow Y \Rightarrow XZ \rightarrow YZ$), **Transitivity** ($X \rightarrow Y, Y \rightarrow Z \Rightarrow X \rightarrow Z$).
  - *Derived Rules:* **Union** ($X \rightarrow Y, X \rightarrow Z \Rightarrow X \rightarrow YZ$), **Decomposition** ($X \rightarrow YZ \Rightarrow X \rightarrow Y$ & $X \rightarrow Z$), **Pseudotransitivity** ($X \rightarrow Y, WY \rightarrow Z \Rightarrow WX \rightarrow Z$).

---

### Q3. 1NF, 2NF, 3NF, BCNF, 4NF aur 5NF ko examples aur diagram se detail mein samjhao.
**Answer:**

<svg viewBox="0 0 600 110" width="100%" style="max-width:580px;display:block;margin:8px auto;" xmlns="http://www.w3.org/2000/svg">
  <rect x="10" y="18" width="85" height="65" rx="6" fill="#fee2e2" stroke="#dc2626" stroke-width="1.8"/>
  <text x="52" y="41" text-anchor="middle" font-size="12" font-weight="bold" fill="#991b1b">1NF</text>
  <text x="52" y="61" text-anchor="middle" font-size="9.5">Atomic Values</text>
  <line x1="95" y1="50" x2="112" y2="50" stroke="#0f172a" stroke-width="1.8"/>
  <rect x="112" y="18" width="85" height="65" rx="6" fill="#fef3c7" stroke="#d97706" stroke-width="1.8"/>
  <text x="154" y="41" text-anchor="middle" font-size="12" font-weight="bold" fill="#92400e">2NF</text>
  <text x="154" y="61" text-anchor="middle" font-size="9">No Partial Dep</text>
  <line x1="197" y1="50" x2="214" y2="50" stroke="#0f172a" stroke-width="1.8"/>
  <rect x="214" y="18" width="85" height="65" rx="6" fill="#dbeafe" stroke="#2563eb" stroke-width="1.8"/>
  <text x="256" y="41" text-anchor="middle" font-size="12" font-weight="bold" fill="#1e40af">3NF</text>
  <text x="256" y="61" text-anchor="middle" font-size="9">No Transitive</text>
  <line x1="299" y1="50" x2="316" y2="50" stroke="#0f172a" stroke-width="1.8"/>
  <rect x="316" y="18" width="85" height="65" rx="6" fill="#dcfce7" stroke="#16a34a" stroke-width="1.8"/>
  <text x="358" y="41" text-anchor="middle" font-size="12" font-weight="bold" fill="#166534">BCNF</text>
  <text x="358" y="61" text-anchor="middle" font-size="9">LHS=Superkey</text>
  <line x1="401" y1="50" x2="418" y2="50" stroke="#0f172a" stroke-width="1.8"/>
  <rect x="418" y="18" width="80" height="65" rx="6" fill="#f3e8ff" stroke="#9333ea" stroke-width="1.8"/>
  <text x="458" y="41" text-anchor="middle" font-size="12" font-weight="bold" fill="#6b21a8">4NF</text>
  <text x="458" y="61" text-anchor="middle" font-size="9.5">No MVD</text>
  <line x1="498" y1="50" x2="515" y2="50" stroke="#0f172a" stroke-width="1.8"/>
  <rect x="515" y="18" width="75" height="65" rx="6" fill="#fce7f3" stroke="#db2777" stroke-width="1.8"/>
  <text x="552" y="41" text-anchor="middle" font-size="12" font-weight="bold" fill="#9d174d">5NF</text>
  <text x="552" y="61" text-anchor="middle" font-size="9.5">No Join Dep</text>
</svg>

1. **1NF (First Normal Form):** Har attribute mein sirf **atomic (single)** value honi chahiye; repeating groups ya multi-valued attributes allowed nahi. *Example:* `STUDENT(Sid, Name, Phones)` ko `STUDENT(Sid, Name)` aur `STUDENT_PHONE(Sid, Phone)` mein split karo.
2. **2NF (Second Normal Form):** Relation 1NF mein ho aur usme **koi Partial Dependency na ho** (har non-prime attribute poori candidate key par depend kare). *Example:* `ENROLL(Sid, Cid, Sname, Grade)` mein `Sid -> Sname` partial hai $\Rightarrow$ `STUDENT(Sid, Sname)` alag karo.
3. **3NF (Third Normal Form):** Relation 2NF mein ho aur **koi Transitive Dependency na ho**. Formal rule: Har non-trivial FD $X \rightarrow Y$ ke liye ya toh **$X$ Superkey ho** YA **$Y$ Prime Attribute ho**.
4. **BCNF (Boyce-Codd Normal Form):** 3NF ka stricter version — har non-trivial FD $X \rightarrow Y$ ke liye **$X$ ka Superkey hona zaroori hai**.  
   *3NF vs BCNF Example:* `TEACHES(Student, Course, Instructor)` jahan `{Student, Course} -> Instructor` aur `Instructor -> Course` hai. Yahan `Course` prime attribute hai isliye yeh **3NF mein hai**, par `Instructor` superkey nahi hai isliye **BCNF mein nahi hai**.
5. **4NF (Fourth Normal Form):** Relation BCNF mein ho aur usme **koi non-trivial Multi-Valued Dependency (MVD)** ($X \twoheadrightarrow Y$) na ho. *Example:* `COURSE_INFO(Course, Instructor, Book)` ko `COURSE_INST(Course, Instructor)` aur `COURSE_BOOK(Course, Book)` mein split karo.
6. **5NF (PJNF - Fifth Normal Form):** Relation 4NF mein ho aur usme **koi Join Dependency** na ho (3 ya zyada binary tables mein lossless split karke join karne par spurious rows na aayein).

---

### Q4. Solved Numerical: Candidate Keys, Highest Normal Form & BCNF Decomposition
**Given:** $R(A, B, C, D, E)$ aur $F = \{A \rightarrow BC,\; CD \rightarrow E,\; B \rightarrow D,\; E \rightarrow A\}$.
**Answer:**
1. **Candidate Keys Nikalna:**
   - $A^+ = \{A\} \rightarrow \{A,B,C\} \rightarrow \{A,B,C,D\} \rightarrow \{A,B,C,D,E\}$ $\Rightarrow$ **$A$** Candidate Key hai.
   - $E^+ = \{E,A,B,C,D\}$ $\Rightarrow$ **$E$** Candidate Key hai.
   - $(CD)^+ = \{C,D,E,A,B\}$ $\Rightarrow$ **$CD$** Candidate Key hai.
   - **Prime Attributes:** $A, C, D, E$ | **Non-Prime Attribute:** $B$.
2. **Highest Normal Form Check:**
   - $A \rightarrow BC$, $CD \rightarrow E$, $E \rightarrow A$: Teeno ka LHS superkey hai (BCNF OK).
   - $B \rightarrow D$: $B$ superkey nahi hai (**BCNF fail**), par $D$ prime attribute hai ($D \in CD$, so **3NF pass!**).
   - **Conclusion:** Highest Normal Form = **3NF**.
3. **BCNF Decomposition (Lossless Join):** Violating FD $B \rightarrow D$ ke base par split karo:

<svg viewBox="0 0 480 90" width="100%" style="max-width:460px;display:block;margin:8px auto;" xmlns="http://www.w3.org/2000/svg">
  <rect x="165" y="6" width="150" height="28" rx="4" fill="#fee2e2" stroke="#dc2626" stroke-width="1.5"/>
  <text x="240" y="24" text-anchor="middle" font-size="11" font-weight="bold">R(A, B, C, D, E) [3NF]</text>
  <line x1="210" y1="34" x2="120" y2="54" stroke="#0f172a" stroke-width="1.5"/>
  <line x1="270" y1="34" x2="360" y2="54" stroke="#0f172a" stroke-width="1.5"/>
  <rect x="45" y="54" width="150" height="28" rx="4" fill="#dcfce7" stroke="#16a34a" stroke-width="1.5"/>
  <text x="120" y="72" text-anchor="middle" font-size="10.5" font-weight="bold">R1(B, D) [BCNF]</text>
  <rect x="285" y="54" width="155" height="28" rx="4" fill="#dcfce7" stroke="#16a34a" stroke-width="1.5"/>
  <text x="362" y="72" text-anchor="middle" font-size="10.5" font-weight="bold">R2(A, B, C, E) [BCNF]</text>
</svg>
