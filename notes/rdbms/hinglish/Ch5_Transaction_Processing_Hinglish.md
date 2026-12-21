# Chapter 5: Transaction Processing (Detailed Hinglish Q&A + Diagrams)

**Subject:** Relational Database Management System (MTCA23103) | **Weightage:** 14% (7 Hrs)

---

### Q1. Transaction kya hai? State Transition Diagram draw karke har state ko detail mein samjhao.
**Answer:**
**Transaction** database processing ka ek logical unit hai jisme ek ya ek se zyada read/write operations hote hain. Yeh ya toh **poora execute** hota hai (commit) ya **bilkul nahi** (abort/rollback), taaki database hamesha consistent rahe.

<svg viewBox="0 0 600 175" width="100%" style="max-width:580px;display:block;margin:8px auto;" xmlns="http://www.w3.org/2000/svg">
  <rect x="30" y="65" width="90" height="34" rx="17" fill="#dbeafe" stroke="#2563eb" stroke-width="2"/>
  <text x="75" y="86" text-anchor="middle" font-size="11" font-weight="bold" fill="#1e3a8a">Active</text>
  <line x1="120" y1="82" x2="195" y2="82" stroke="#0f172a" stroke-width="1.8"/>
  <rect x="195" y="65" width="135" height="34" rx="17" fill="#fef3c7" stroke="#d97706" stroke-width="2"/>
  <text x="262" y="86" text-anchor="middle" font-size="10.5" font-weight="bold" fill="#78350f">Partially Committed</text>
  <line x1="330" y1="82" x2="400" y2="82" stroke="#16a34a" stroke-width="1.8"/>
  <rect x="400" y="65" width="95" height="34" rx="17" fill="#dcfce7" stroke="#16a34a" stroke-width="2"/>
  <text x="447" y="86" text-anchor="middle" font-size="11" font-weight="bold" fill="#14532d">Committed</text>
  <line x1="75" y1="99" x2="135" y2="132" stroke="#dc2626" stroke-width="1.6"/>
  <line x1="262" y1="99" x2="195" y2="132" stroke="#dc2626" stroke-width="1.6"/>
  <rect x="125" y="130" width="85" height="32" rx="16" fill="#fee2e2" stroke="#dc2626" stroke-width="2"/>
  <text x="167" y="150" text-anchor="middle" font-size="11" font-weight="bold" fill="#991b1b">Failed</text>
  <line x1="210" y1="146" x2="290" y2="146" stroke="#dc2626" stroke-width="1.8"/>
  <rect x="290" y="130" width="90" height="32" rx="16" fill="#f3e8ff" stroke="#9333ea" stroke-width="2"/>
  <text x="335" y="150" text-anchor="middle" font-size="11" font-weight="bold" fill="#6b21a8">Aborted</text>
  <line x1="495" y1="82" x2="535" y2="108" stroke="#475569" stroke-width="1.5"/>
  <line x1="380" y1="146" x2="510" y2="128" stroke="#475569" stroke-width="1.5"/>
  <rect x="500" y="104" width="90" height="32" rx="16" fill="#f1f5f9" stroke="#475569" stroke-width="2"/>
  <text x="545" y="124" text-anchor="middle" font-size="10.5" font-weight="bold">Terminated</text>
</svg>

1. **Active:** Transaction shuru hone ke baad initial state, jab tak read/write operations execute ho rahe hain.
2. **Partially Committed:** Jab transaction ka final statement execute ho chuka hota hai aur changes disk par permanently write hone ka wait kar rahe hote hain.
3. **Committed:** Sabhi changes disk par successfully aur permanently save ho chuke hain.
4. **Failed:** Agar normal execution mein koi hardware/software error ya constraint violation aa jaaye.
5. **Aborted:** Transaction ke saare changes rollback karke database ko purani consistent state mein wapas laya jaata hai.
6. **Terminated:** Transaction system se exit ho jaata hai (commit ya abort ke baad).

---

### Q2. Transaction ki ACID Properties ko examples ke saath detail mein samjhao.
**Answer:**

<svg viewBox="0 0 600 85" width="100%" style="max-width:580px;display:block;margin:8px auto;" xmlns="http://www.w3.org/2000/svg">
  <rect x="15" y="12" width="130" height="58" rx="6" fill="#dbeafe" stroke="#2563eb"/>
  <text x="80" y="34" text-anchor="middle" font-size="11.5" font-weight="bold" fill="#1e3a8a">A - Atomicity</text>
  <text x="80" y="54" text-anchor="middle" font-size="9.5">All or Nothing</text>
  <rect x="162" y="12" width="130" height="58" rx="6" fill="#dcfce7" stroke="#16a34a"/>
  <text x="227" y="34" text-anchor="middle" font-size="11.5" font-weight="bold" fill="#14532d">C - Consistency</text>
  <text x="227" y="54" text-anchor="middle" font-size="9.5">Valid State Always</text>
  <rect x="309" y="12" width="130" height="58" rx="6" fill="#fef3c7" stroke="#d97706"/>
  <text x="374" y="34" text-anchor="middle" font-size="11.5" font-weight="bold" fill="#78350f">I - Isolation</text>
  <text x="374" y="54" text-anchor="middle" font-size="9.5">No Interference</text>
  <rect x="456" y="12" width="130" height="58" rx="6" fill="#fce7f3" stroke="#db2777"/>
  <text x="521" y="34" text-anchor="middle" font-size="11.5" font-weight="bold" fill="#831843">D - Durability</text>
  <text x="521" y="54" text-anchor="middle" font-size="9.5">Survives Crashes</text>
</svg>

1. **Atomicity ("All or Nothing"):** Ya toh transaction ke saare operations database mein reflect honge ya ek bhi nahi. *Example:* Account A se B mein ₹500 transfer karte waqt agar `Debit(A)` ke baad power fail ho jaaye aur `Credit(B)` na ho, toh `Debit(A)` rollback ho jaayega. (Recovery Manager ensure karta hai).
2. **Consistency:** Transaction database ko ek valid/consistent state se doosri consistent state mein le jaata hai, sabhi integrity constraints preserve karte hue. *Example:* Transfer se pehle aur baad mein `A + B` ka total balance same rehna chahiye.
3. **Isolation:** Jab multiple transactions ek saath (concurrently) chal rahe hon, toh ek ka intermediate uncommitted result doosre ko nahi dikhna chahiye. (Concurrency Control Manager ensure karta hai).
4. **Durability:** Ek baar transaction commit ho gaya, toh uske changes permanently store ho jaate hain aur turant baad system crash hone par bhi lost nahi hote (Write-Ahead Logging ke through).

---

### Q3. Serial vs Concurrent Schedule aur Concurrency Problems ko detail mein samjhao.
**Answer:**
- **Serial Schedule:** Isme ek transaction poora khatam hone ke baad hi doosra transaction start hota hai. Yeh hamesha consistent hota hai par CPU/throughput kam rehta hai kyunki disk I/O ke time CPU idle rehta hai.
- **Concurrent (Non-Serial) Schedule:** Multiple transactions ke operations interleave hote hain, jisse CPU utilization aur throughput badhta hai — par agar control na ho toh 3 problems aati hain:
  1. **Lost Update Problem:** $T_1$ aur $T_2$ dono `X = 100` read karte hain. $T_1$ `+10` karke `110` write karta hai, aur $T_2$ `+20` karke `120` overwrite kar deta hai — $T_1$ ka update lost ho gaya!
  2. **Dirty Read (Temporary Update):** $T_1$ `X` ko `100` se `200` update karta hai, $T_2$ `200` read kar leta hai, aur phir $T_1$ **abort** (rollback to `100`) ho jaata hai. $T_2$ ne galat ("dirty") data use kar liya.
  3. **Incorrect Summary Problem:** Jab $T_1$ account `A` se `B` mein paise transfer kar raha ho, tab ek aggregate transaction $T_2$ `A` ko debit ke baad aur `B` ko credit se pehle read kar le toh total sum galat aayega.

---

### Q4. Recoverable, Cascadeless aur Strict Schedules ko examples ke saath detail mein samjhao.
**Answer:**

<svg viewBox="0 0 460 110" width="100%" style="max-width:440px;display:block;margin:8px auto;" xmlns="http://www.w3.org/2000/svg">
  <ellipse cx="230" cy="55" rx="200" ry="46" fill="#eff6ff" stroke="#2563eb" stroke-width="1.8"/>
  <text x="365" y="58" text-anchor="middle" font-size="10" font-weight="bold" fill="#1e3a8a">Recoverable</text>
  <ellipse cx="190" cy="55" rx="135" ry="34" fill="#dcfce7" stroke="#16a34a" stroke-width="1.8"/>
  <text x="275" y="58" text-anchor="middle" font-size="10" font-weight="bold" fill="#14532d">Cascadeless</text>
  <ellipse cx="145" cy="55" rx="68" ry="22" fill="#fef3c7" stroke="#d97706" stroke-width="1.8"/>
  <text x="145" y="59" text-anchor="middle" font-size="10.5" font-weight="bold" fill="#78350f">Strict</text>
</svg>

1. **Recoverable Schedule:** Ek transaction $T_j$ tabhi commit kare jab har woh transaction $T_i$ (jiska likha data $T_j$ ne read kiya) pehle commit ho jaaye. *Non-recoverable example:* `w1(X), r2(X), c2, a1` ($T_2$ pehle commit ho gaya aur $T_1$ baad mein abort hua — ab $T_2$ ko undo nahi kar sakte!).
2. **Cascadeless (ACA - Avoids Cascading Aborts) Schedule:** Koi transaction kisi data item ko tabhi read kar sakta hai jab us par likhne wala last transaction **commit** ho chuka ho (*Example:* `w1(X), c1, r2(X), c2`). Isse cascading rollbacks ruk jaate hain.
3. **Strict Schedule:** Koi transaction na toh read kar sakta hai aur na hi write kar sakta hai kisi data item $X$ ko jab tak last writer $T_i$ commit ya abort na ho jaaye. Yeh recovery ko sabse easy banata hai.

---

### Q5. Conflict vs View Serializability aur Solved Precedence Graph Numerical detail mein samjhao.
**Answer:**
- **Conflicting Operations:** Do operations conflict karte hain jab woh **alag transactions** ke hon, **same data item** par hon, aur **kam se kam ek Write** ho ($R$-$W$, $W$-$R$, $W$-$W$).
- **Conflict Serializability:** Agar non-conflicting operations ko swap karke schedule ko kisi serial schedule mein badla ja sake. Ise **Precedence Graph** se test karte hain — agar graph mein **cycle nahi** hai toh woh Conflict Serializable hai.
- **View Serializability:** Agar schedule kisi serial schedule ke **view equivalent** ho (same initial reads, same reads-from, same final writes). Har Conflict Serializable schedule View Serializable hota hai, par ulta zaroori nahi kyunki View Serializability **Blind Writes** ($W(X)$ bina read kiye) allow karti hai.

<svg viewBox="0 0 560 105" width="100%" style="max-width:540px;display:block;margin:8px auto;" xmlns="http://www.w3.org/2000/svg">
  <rect x="10" y="8" width="250" height="90" rx="6" fill="#f0fdf4" stroke="#16a34a" stroke-width="1.5"/>
  <text x="135" y="25" text-anchor="middle" font-size="10.5" font-weight="bold" fill="#166534">No Cycle = Serializable (T1→T2→T3)</text>
  <circle cx="65" cy="62" r="16" fill="#dcfce7" stroke="#16a34a" stroke-width="2"/>
  <text x="65" y="66" text-anchor="middle" font-size="10.5" font-weight="bold">T1</text>
  <line x1="81" y1="62" x2="125" y2="62" stroke="#0f172a" stroke-width="1.8"/>
  <circle cx="145" cy="62" r="16" fill="#dcfce7" stroke="#16a34a" stroke-width="2"/>
  <text x="145" y="66" text-anchor="middle" font-size="10.5" font-weight="bold">T2</text>
  <line x1="161" y1="62" x2="205" y2="62" stroke="#0f172a" stroke-width="1.8"/>
  <circle cx="225" cy="62" r="16" fill="#dcfce7" stroke="#16a34a" stroke-width="2"/>
  <text x="225" y="66" text-anchor="middle" font-size="10.5" font-weight="bold">T3</text>

  <rect x="290" y="8" width="260" height="90" rx="6" fill="#fef2f2" stroke="#dc2626" stroke-width="1.5"/>
  <text x="420" y="25" text-anchor="middle" font-size="10.5" font-weight="bold" fill="#991b1b">Cycle = NOT Serializable</text>
  <circle cx="360" cy="58" r="16" fill="#fee2e2" stroke="#dc2626" stroke-width="2"/>
  <text x="360" y="62" text-anchor="middle" font-size="10.5" font-weight="bold">T1</text>
  <circle cx="480" cy="58" r="16" fill="#fee2e2" stroke="#dc2626" stroke-width="2"/>
  <text x="480" y="62" text-anchor="middle" font-size="10.5" font-weight="bold">T2</text>
  <path d="M 376 50 Q 420 32 464 50" fill="none" stroke="#dc2626" stroke-width="1.8"/>
  <path d="M 464 66 Q 420 84 376 66" fill="none" stroke="#dc2626" stroke-width="1.8"/>
</svg>

**Solved Example:** $S: R_1(X), R_2(X), W_1(X), R_3(Y), W_2(Y), W_3(X), C_1, C_2, C_3$
1. **Conflicting Edges:**
   - $X$ par: $R_2(X) \rightarrow W_1(X)$ ($T_2 \rightarrow T_1$), $R_1(X) \rightarrow W_3(X)$ ($T_1 \rightarrow T_3$), $W_1(X) \rightarrow W_3(X)$ ($T_1 \rightarrow T_3$), $R_2(X) \rightarrow W_3(X)$ ($T_2 \rightarrow T_3$).
   - $Y$ par: $R_3(Y) \rightarrow W_2(Y)$ ($T_3 \rightarrow T_2$).
2. **Cycle Check:** $T_2 \rightarrow T_1 \rightarrow T_3 \rightarrow T_2$ ek **cycle** ban raha hai $\Rightarrow$ **$S$ Conflict Serializable NAHI hai**.
