# Chapter 5: Transaction Processing — Complete Answers & Examples

**Subject:** Relational Database Management System (MTCA23103) | **Weightage:** 14% (7 Hrs)

---

## 1. Define Transaction and draw the Transaction State Transition Diagram.

A **Transaction** is a logical unit of database processing that includes one or more database access operations (read, write, insert, delete) and must execute either completely or not at all.

```text
                  [BEGIN]
                     |
                     v
                +--------+   (Last stmt executed)   +-------------------+
                | Active |------------------------->| Partially Committed|
                +--------+                          +-------------------+
                 |      ^                             |               |
    (Fail)       |      |                (Commit OK)  |               | (Fail)
                 v      |                             v               v
            +--------+  |                       +-----------+    +--------+
            | Failed |--+--(Abort/Rollback)---->| Committed |    | Failed |
            +--------+                          +-----------+    +--------+
                 |                                    |               |
                 | (Abort)                            |               | (Abort)
                 v                                    v               v
            +---------+                         +------------+  +---------+
            | Aborted |------------------------>| Terminated |<-| Aborted |
            +---------+                         +------------+  +---------+
```

- **Active:** Initial state while reading/writing.
- **Partially Committed:** Final statement executed, awaiting flush to disk.
- **Committed:** All changes permanently saved.
- **Failed:** Normal execution cannot proceed (system crash, constraint violation).
- **Aborted:** Changes rolled back to prior consistent state.

---

## 2. Explain the ACID properties of a transaction.

1. **Atomicity ("All or Nothing"):** Either all operations of the transaction are reflected in the database, or none are. *Example:* Transferring ₹500 from A to B: if `Debit(A)` succeeds and power fails before `Credit(B)`, `Debit(A)` is rolled back.
2. **Consistency:** A transaction must take the database from one consistent state to another consistent state, preserving all integrity constraints. *Example:* Total balance `A + B` remains the same before and after transfer.
3. **Isolation:** Concurrent execution of transactions must not interfere with each other; intermediate uncommitted results of $T_1$ should not be visible to $T_2$.
4. **Durability:** Once a transaction commits, its changes persist permanently even if the system crashes immediately afterward (ensured via write-ahead logging).

---

## 3. Differentiate between Serial Schedule and Concurrent (Non-serial) Schedule.

A **Schedule ($S$)** is a chronological sequence of operations from a set of concurrent transactions.

| Feature | Serial Schedule | Concurrent (Non-serial) Schedule |
| :--- | :--- | :--- |
| **Execution** | One transaction finishes completely before the next begins. | Operations of multiple transactions are interleaved. |
| **Consistency** | Always leaves DB in a consistent state. | May cause anomalies unless **serializable**. |
| **Throughput / CPU Utilization** | Low (CPU sits idle during disk I/O). | High (better resource utilization and response time). |

---

## 4. Explain Concurrency Control Problems with examples.

1. **Lost Update Problem:** $T_1$ and $T_2$ both read `X = 100`. $T_1$ adds 10 (`110`), $T_2$ adds 20 (`120`). $T_1$ writes `110`, then $T_2$ overwrites with `120`. $T_1$'s update is lost!
2. **Dirty Read (Temporary Update):** $T_1$ updates `X` from `100` to `200`, $T_2$ reads `X = 200`, and then $T_1$ **aborts** (rolls back to `100`). $T_2$ used invalid ("dirty") data.
3. **Incorrect Summary Problem:** While $T_1$ is transferring money from `A` to `B`, an aggregate transaction $T_2$ reads `A` *after* debit and `B` *before* credit, producing an incorrect total sum.

---

## 5. Explain Recoverable, Cascadeless, and Strict Schedules with examples.

1. **Recoverable Schedule:** A transaction $T_j$ commits *only after* all transactions $T_i$ from which $T_j$ read a value have committed.
   - *Non-recoverable example:* `w1(X), r2(X), c2, a1` ($T_2$ committed before $T_1$ aborted—cannot undo $T_2$!).
2. **Cascadeless (ACA) Schedule:** A transaction can read a data item *only after* the transaction that last wrote it has **committed**. Prevents **cascading rollbacks**.
   - *Example:* `w1(X), c1, r2(X), c2`.
3. **Strict Schedule:** A transaction can neither **read** nor **write** a data item $X$ until the last transaction that wrote $X$ has committed or aborted. (Simplifies recovery via before-images).
   - *Hierarchy:* $\text{Strict} \subset \text{Cascadeless} \subset \text{Recoverable}$.

---

## 6. Differentiate between Conflict Serializability and View Serializability.

- **Conflicting Operations:** Two operations conflict if they belong to **different transactions**, access the **same data item**, and **at least one is a Write** ($R$-$W$, $W$-$R$, $W$-$W$).
- **Conflict Serializable:** A schedule $S$ is conflict serializable if it can be transformed into a serial schedule by swapping non-conflicting operations (tested via **acyclic Precedence Graph**).
- **View Serializable:** A schedule $S$ is view serializable if it is **view equivalent** to some serial schedule (same initial reads, same reads-from relationships, same final writes).
- **Key Difference:** Every Conflict Serializable schedule is View Serializable, but **not vice versa** (View Serializability allows **Blind Writes** like $W_2(X)$ without reading $X$ first).

---

## 7. [Numerical] Testing Serializability & Recoverability

**Given Schedule $S$:**
$$S: R_1(X),\; R_2(X),\; W_1(X),\; R_3(Y),\; W_2(Y),\; W_3(X),\; C_1,\; C_2,\; C_3$$

### Step 1: Build Precedence (Serialization) Graph
Nodes: $T_1, T_2, T_3$. Check conflicting pairs on $X$ and $Y$:
- On $X$:
  - $R_2(X)$ before $W_1(X)$ $\Rightarrow$ Edge **$T_2 \rightarrow T_1$**
  - $R_1(X)$ before $W_3(X)$ $\Rightarrow$ Edge **$T_1 \rightarrow T_3$**
  - $R_2(X)$ before $W_3(X)$ $\Rightarrow$ Edge **$T_2 \rightarrow T_3$**
  - $W_1(X)$ before $W_3(X)$ $\Rightarrow$ Edge **$T_1 \rightarrow T_3$**
- On $Y$:
  - $R_3(Y)$ before $W_2(Y)$ $\Rightarrow$ Edge **$T_3 \rightarrow T_2$**

### Step 2: Check for Cycles
Edges: $T_2 \rightarrow T_1$, $T_1 \rightarrow T_3$, $T_3 \rightarrow T_2$.
There is a **cycle**: $T_2 \rightarrow T_1 \rightarrow T_3 \rightarrow T_2$.
- **Conclusion:** $S$ is **NOT Conflict Serializable**.

### Step 3: Check Another Example (Serializable)
Suppose $S': R_1(X), W_1(X), R_2(X), W_2(X), C_1, C_2$.
- Conflicts: $R_1(X) \rightarrow W_2(X)$ ($T_1 \rightarrow T_2$), $W_1(X) \rightarrow R_2(X)$ ($T_1 \rightarrow T_2$), $W_1(X) \rightarrow W_2(X)$ ($T_1 \rightarrow T_2$).
- No cycle! **Equivalent Serial Schedule:** $T_1 \rightarrow T_2$.
- **Recoverability:** $T_2$ reads $X$ written by $T_1$, and $C_1$ happens before $C_2$, so $S'$ is **Recoverable** (but **not Cascadeless** because $R_2(X)$ happens before $C_1$).
