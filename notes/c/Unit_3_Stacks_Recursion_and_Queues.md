# Unit 3: Stacks, Recursion and Queues

> **Subject:** Data Structures Using C (`MTCA23101`) — MCA I Semester 1
> **Teaching Hours:** 12 Hrs | **Module Weightage:** **27%** (~16 Marks in 60-Mark TEE) | **Course Outcome:** `CO-3`

---

## 1. Stacks

### Definition
A **Stack** is a linear data structure where insertions (`PUSH`) and deletions (`POP`) happen at **one end only (`TOP`)**, following the **LIFO (Last In, First Out)** principle.

### Syntax
```c
#define MAX 5
int stack[MAX], top = -1; // top = -1 (Empty), top == MAX - 1 (Full)
```

### Algorithms (`PUSH`, `POP`, `PEEP`, `UPDATE`, `DISPLAY`)
```text
Algorithm PUSH(STACK, MAX, TOP, ITEM)
1. If TOP == MAX - 1, then Print "STACK OVERFLOW" and Exit
2. Set TOP = TOP + 1
3. Set STACK[TOP] = ITEM
4. Exit

Algorithm POP(STACK, TOP, ITEM)
1. If TOP == -1, then Print "STACK UNDERFLOW" and Exit
2. Set ITEM = STACK[TOP]
3. Set TOP = TOP - 1
4. Return ITEM

Algorithm PEEP(STACK, TOP, I)      // Read I-th element from TOP (I=1 gives TOP)
1. If TOP - I + 1 < 0 or I <= 0, then Print "INVALID POSITION / UNDERFLOW" and Exit
2. Return STACK[TOP - I + 1]

Algorithm UPDATE(STACK, TOP, I, NEW_ITEM)
1. If TOP - I + 1 < 0 or I <= 0, then Print "INVALID POSITION / UNDERFLOW" and Exit
2. Set STACK[TOP - I + 1] = NEW_ITEM
3. Exit

Algorithm DISPLAY_STACK(STACK, TOP)
1. If TOP == -1, then Print "STACK IS EMPTY" and Exit
2. For K = TOP down to 0: Print STACK[K]
3. Exit
```

### Diagram
```text
1. Empty Stack       2. After PUSH(10, 20, 30)     3. After POP() -> 30
  +----+               +----+                        +----+
  |    |               | 30 | <-- TOP = 2            |    |
  |    |               | 20 |     [2]                | 20 | <-- TOP = 1
  |    |               | 10 |     [1]                | 10 |     [1]
  +----+               +----+     [0]                +----+     [0]
  TOP = -1 (Underflow)                              (LIFO: Last In, First Out)
```

### Code
```c
#include <stdio.h>
#define MAX 5

int stack[MAX], top = -1;

void push(int val) {
    if (top == MAX - 1) printf("Stack Overflow\n");
    else stack[++top] = val;
}

int pop() {
    if (top == -1) { printf("Stack Underflow\n"); return -1; }
    return stack[top--];
}

int peep(int pos) {
    int idx = top - pos + 1;
    if (idx < 0 || pos <= 0) { printf("Invalid position\n"); return -1; }
    return stack[idx];
}

void update(int pos, int newVal) {
    int idx = top - pos + 1;
    if (idx < 0 || pos <= 0) printf("Invalid position\n");
    else stack[idx] = newVal;
}

void display() {
    if (top == -1) { printf("Stack is empty\n"); return; }
    printf("Stack (top->bottom): ");
    for (int i = top; i >= 0; i--) printf("%d ", stack[i]);
    printf("\n");
}

int main() {
    push(10); push(20); push(30);
    display();                        // 30 20 10
    printf("Peep(2): %d\n", peep(2)); // 20
    update(2, 99);
    display();                        // 30 99 10
    printf("Popped: %d\n", pop());    // 30
    return 0;
}
```

### Important Points
- `PUSH` and `POP` both run in **$O(1)$** time.
- `TOP == -1` denotes **Underflow** (empty stack); `TOP == MAX - 1` denotes **Overflow** (full stack).

### Advantages & Disadvantages
| Advantages | Disadvantages |
|---|---|
| Fast $O(1)$ push/pop; great for undo, recursion, expressions | No random access; fixed size in array form |

---

## 2. Applications of Stacks: Polish Notation & Expressions

### Definition
Writing operators before or after their operands is called **Polish Notation**. There are three ways to write an expression:
1. **Infix:** Operator is **between** operands (`A + B`).
2. **Prefix (Polish Notation):** Operator is **before** operands (`+ A B`).
3. **Postfix (Reverse Polish Notation):** Operator is **after** operands (`A B +`).

### Algorithms (`INFIX_TO_POSTFIX` & `EVAL_POSTFIX`)
```text
Algorithm INFIX_TO_POSTFIX(Q, P)
1. Push '(' onto opt_stack and append ')' to the end of Infix expression Q.
2. Scan Q from left to right for each symbol X:
   a) If X is an operand, add X to Postfix P.
   b) If X is '(', push '(' onto opt_stack.
   c) If X is an operator:
      - Repeatedly pop from opt_stack and add to P each operator with precedence >= precedence(X).
      - Push X onto opt_stack.
   d) If X is ')':
      - Repeatedly pop from opt_stack and add to P until '(' is reached; discard '('.
3. Exit.

Algorithm EVAL_POSTFIX(P)
1. Scan Postfix expression P from left to right:
   a) If X is an operand, push X onto opd_stack.
   b) If X is an operator:
      - Pop top two: OP2 = POP(), OP1 = POP()
      - Compute RESULT = OP1 <op> OP2 and push RESULT onto opd_stack.
2. Return POP() as final answer.
```

### Diagram (Trace: `A + B * C`)
| Symbol | Stack | Postfix `P` |
|---|---|---|
| `A` | `(` | `A` |
| `+` | `( +` | `A` |
| `B` | `( +` | `A B` |
| `*` | `( + *` | `A B` |
| `C` | `( + *` | `A B C` |
| `)` | empty | `A B C * +` |

- **College Practice Exercises:**
  1. `a * (b + c) / d` $\rightarrow$ **`a b c + * d /`**
  2. `(a + b) * (c + d)` $\rightarrow$ **`a b + c d + *`**
- **Postfix Evaluation Trace (`5 6 2 + *`):** `5` $\rightarrow$ `6` $\rightarrow$ `2` $\rightarrow$ `+` (`6+2=8`) $\rightarrow$ `*` (`5*8=40`) $\rightarrow$ **Result = `40`**.

### Important Points
- Precedence: `^` (highest, R$\rightarrow$L) $>$ `*`, `/` $>$ `+`, `-` (lowest, L$\rightarrow$R).
- Postfix expressions need **no parentheses** and are easily evaluated by computers in one left-to-right scan.
- `OP1` is always the **second popped** element and `OP2` is the **first popped** element (`OP1 - OP2`, `OP1 / OP2`).

---

## 3. Recursion

### Definition
**Recursion** is a technique where a function calls itself until a **base condition** is met. Each call is tracked using the **Runtime Stack**.

### Algorithms (Factorial, GCD, Fibonacci, Towers of Hanoi)
```text
Algorithm FACT(N)
1. If N == 0 or N == 1, Return 1
2. Return N * FACT(N - 1)

Algorithm GCD(A, B)
1. If B == 0, Return A
2. Return GCD(B, A mod B)

Algorithm FIB(N)
1. If N == 0, Return 0
2. If N == 1, Return 1
3. Return FIB(N - 1) + FIB(N - 2)

Algorithm TOH(N, SRC, AUX, DEST)
1. If N == 1: Print "Move disk 1 from SRC to DEST" and Return
2. Call TOH(N - 1, SRC, DEST, AUX)
3. Print "Move disk N from SRC to DEST"
4. Call TOH(N - 1, AUX, SRC, DEST)
```

### Diagram (Runtime Stack for `fact(3)`)
```text
Push Phase:  main() -> fact(3) -> fact(2) -> fact(1) [returns 1]
Pop Phase:   fact(1)=1 -> fact(2)=2*1=2 -> fact(3)=3*2=6 -> main() gets 6
```

### Code
```c
int fact(int n) {
    if (n <= 1) return 1;
    return n * fact(n - 1);
}

int gcd(int a, int b) {
    if (b == 0) return a;
    return gcd(b, a % b);
}
```

### Important Points
- Towers of Hanoi moves for $N$ disks = $2^N - 1$ (for $N=3$, $7$ moves).
- Forgetting a base condition causes **infinite recursion** and **Stack Overflow**.

### Advantages & Disadvantages
| Advantages | Disadvantages |
|---|---|
| Short, clean code for Trees, TOH, Divide & Conquer | Extra stack memory and function-call overhead |

---

## 4. Queues

### Definition
A **Queue** is a linear data structure where insertions happen at **`REAR`** (`Enqueue`) and deletions happen at **`FRONT`** (`Dequeue`), following the **FIFO (First In, First Out)** principle—just like a railway reservation counter line.

### Diagram
```text
DEQUEUE <--- [ 10 | 20 | 30 | __ | __ ] <--- ENQUEUE
            FRONT=0     REAR=2
```

### Types of Queues (Complete Algorithms & C Code)

#### 4.1 Simple (Linear) Queue
- **Definition:** Basic FIFO queue where `FRONT` moves forward on every deletion (`F = F + 1`).
- **Diagram:**
  ```text
  DEQUEUE (Delete) <--- [ __ | 20 | 30 | 40 | __ ] <--- ENQUEUE (Insert)
                         F=1            R=3   (MAX = 5)
  ```
- **Algorithms (`ENQUEUE`, `DEQUEUE`, `PEEK`, `DISPLAY`):**
  ```text
  Algorithm ENQUEUE(Q, MAX, F, R, ITEM)
  1. If R == MAX - 1, then Print "QUEUE OVERFLOW" and Exit
  2. If F == -1, then Set F = 0
  3. Set R = R + 1, Q[R] = ITEM
  4. Exit

  Algorithm DEQUEUE(Q, F, R, ITEM)
  1. If F == -1 or F > R, then Print "QUEUE UNDERFLOW" and Exit
  2. Set ITEM = Q[F]
  3. If F == R: Set F = -1, R = -1
     Else: Set F = F + 1
  4. Return ITEM

  Algorithm PEEK_QUEUE(Q, F, R)
  1. If F == -1 or F > R, then Print "QUEUE IS EMPTY" and Exit
  2. Return Q[F]

  Algorithm DISPLAY_QUEUE(Q, F, R)
  1. If F == -1 or F > R, then Print "QUEUE IS EMPTY" and Exit
  2. For I = F to R: Print Q[I]
  3. Exit
  ```
- **Code (Simple Queue):**
  ```c
  #include <stdio.h>
  #define MAX 5
  int q[MAX], f = -1, r = -1;

  void enqueue(int x) {
      if (r == MAX - 1) { printf("Overflow\n"); return; }
      if (f == -1) f = 0;
      q[++r] = x;
  }
  int dequeue() {
      if (f == -1 || f > r) { printf("Underflow\n"); return -1; }
      int item = q[f];
      if (f == r) f = r = -1;
      else f++;
      return item;
  }
  void displayQueue() {
      if (f == -1 || f > r) { printf("Empty\n"); return; }
      for (int i = f; i <= r; i++) printf("%d ", q[i]);
      printf("\n");
  }
  ```

#### 4.2 Circular Queue
- **Definition:** Connects the last cell back to the first (`(R + 1) % MAX`) so freed front slots are reused without false overflow.
- **Diagram:**
  ```text
        +---> [ 60 ] ---> [ __ ] ---> [ 20 ] --->+
        |       [0]         [1]        [2] (F)    |
        |                                         |
        +<--- [ 50 ] <--- [ 40 ] <--- [ 30 ] <----+
                [4] (R)     [3]        (Wrap-Around: (R+1)%5 == F -> Full)
  ```
- **Algorithms (`C_ENQUEUE`, `C_DEQUEUE`, `C_PEEK`, `C_DISPLAY`):**
  ```text
  Algorithm C_ENQUEUE(CQ, MAX, F, R, ITEM)
  1. If (R + 1) % MAX == F, then Print "CIRCULAR QUEUE OVERFLOW" and Exit
  2. If F == -1: Set F = 0, R = 0
     Else: Set R = (R + 1) % MAX
  3. Set CQ[R] = ITEM
  4. Exit

  Algorithm C_DEQUEUE(CQ, MAX, F, R, ITEM)
  1. If F == -1, then Print "CIRCULAR QUEUE UNDERFLOW" and Exit
  2. Set ITEM = CQ[F]
  3. If F == R: Set F = -1, R = -1
     Else: Set F = (F + 1) % MAX
  4. Return ITEM

  Algorithm C_PEEK(CQ, F)
  1. If F == -1, then Print "CIRCULAR QUEUE IS EMPTY" and Exit
  2. Return CQ[F]

  Algorithm C_DISPLAY(CQ, MAX, F, R)
  1. If F == -1, then Print "CIRCULAR QUEUE IS EMPTY" and Exit
  2. Set I = F
  3. Repeat:
         Print CQ[I]
         If I == R: Break
         Set I = (I + 1) % MAX
  4. Exit
  ```
- **Code (Circular Queue):**
  ```c
  #include <stdio.h>
  #define MAX 5
  int cq[MAX], front = -1, rear = -1;

  void cEnqueue(int x) {
      if ((rear + 1) % MAX == front) { printf("Overflow\n"); return; }
      if (front == -1) front = 0;
      rear = (rear + 1) % MAX;
      cq[rear] = x;
  }
  int cDequeue() {
      if (front == -1) { printf("Underflow\n"); return -1; }
      int item = cq[front];
      if (front == rear) front = rear = -1;
      else front = (front + 1) % MAX;
      return item;
  }
  void cDisplay() {
      if (front == -1) { printf("Empty\n"); return; }
      int i = front;
      while (1) {
          printf("%d ", cq[i]);
          if (i == rear) break;
          i = (i + 1) % MAX;
      }
      printf("\n");
  }
  ```

#### 4.3 Double-Ended Queue (Deque)
- **Definition:** A generalized queue where insertions and deletions are allowed at **both** `FRONT` (left) and `REAR` (right) ends. (Variants: *Input-Restricted* and *Output-Restricted* Deque.)
- **Diagram:**
  ```text
  insertFront --->                            ---> insertRear
                  [ 10 | 20 | 30 | 40 | __ ]
  deleteFront <--- FRONT=0        REAR=3      <--- deleteRear
  ```
- **Algorithms (All 5 Operations: `INSERT_FRONT`, `INSERT_REAR`, `DELETE_FRONT`, `DELETE_REAR`, `DISPLAY`):**
  ```text
  Algorithm INSERT_FRONT(DQ, MAX, F, R, ITEM)
  1. If (F == 0 and R == MAX - 1) or (F == R + 1), Print "DEQUE OVERFLOW" and Exit
  2. If F == -1: Set F = 0, R = 0
     Else if F == 0: Set F = MAX - 1
     Else: Set F = F - 1
  3. Set DQ[F] = ITEM

  Algorithm INSERT_REAR(DQ, MAX, F, R, ITEM)
  1. If (F == 0 and R == MAX - 1) or (F == R + 1), Print "DEQUE OVERFLOW" and Exit
  2. If F == -1: Set F = 0, R = 0
     Else if R == MAX - 1: Set R = 0
     Else: Set R = R + 1
  3. Set DQ[R] = ITEM

  Algorithm DELETE_FRONT(DQ, MAX, F, R, ITEM)
  1. If F == -1, Print "DEQUE UNDERFLOW" and Exit
  2. Set ITEM = DQ[F]
  3. If F == R: Set F = -1, R = -1
     Else if F == MAX - 1: Set F = 0
     Else: Set F = F + 1
  4. Return ITEM

  Algorithm DELETE_REAR(DQ, MAX, F, R, ITEM)
  1. If F == -1, Print "DEQUE UNDERFLOW" and Exit
  2. Set ITEM = DQ[R]
  3. If F == R: Set F = -1, R = -1
     Else if R == 0: Set R = MAX - 1
     Else: Set R = R - 1
  4. Return ITEM

  Algorithm DISPLAY_DEQUE(DQ, MAX, F, R)
  1. If F == -1, Print "DEQUE IS EMPTY" and Exit
  2. Set I = F; Repeat: Print DQ[I]; If I == R Break; I = (I + 1) % MAX
  ```
- **Code (Deque):**
  ```c
  #include <stdio.h>
  #define MAX 5
  int dq[MAX], df = -1, dr = -1;

  void insertFront(int x) {
      if ((df == 0 && dr == MAX - 1) || (df == dr + 1)) { printf("Overflow\n"); return; }
      if (df == -1) df = dr = 0;
      else if (df == 0) df = MAX - 1;
      else df--;
      dq[df] = x;
  }
  void insertRear(int x) {
      if ((df == 0 && dr == MAX - 1) || (df == dr + 1)) { printf("Overflow\n"); return; }
      if (df == -1) df = dr = 0;
      else dr = (dr + 1) % MAX;
      dq[dr] = x;
  }
  int deleteFront() {
      if (df == -1) { printf("Underflow\n"); return -1; }
      int item = dq[df];
      if (df == dr) df = dr = -1;
      else df = (df + 1) % MAX;
      return item;
  }
  int deleteRear() {
      if (df == -1) { printf("Underflow\n"); return -1; }
      int item = dq[dr];
      if (df == dr) df = dr = -1;
      else if (dr == 0) dr = MAX - 1;
      else dr--;
      return item;
  }
  ```

#### 4.4 Priority Queue
- **Definition:** A queue where every element has a **priority** (e.g., LAN printer jobs ranked `1, 2, 3, 4`); the highest-priority element is always served first regardless of arrival order.
- **Diagram:**
  ```text
  Sorted by Priority:  [ Low: P=1 | Med: P=2 | High: P=3 | Urgent: P=4 ] ---> Serve Highest (P=4) First!
  ```
- **Algorithms (`PQ_INSERT`, `PQ_DELETE_MAX`, `PQ_PEEK`, `PQ_DISPLAY`):**
  ```text
  Algorithm PQ_INSERT(PQ, MAX, N, DATA, PRIO)   // Sorted by priority (highest at end)
  1. If N == MAX, Print "PRIORITY QUEUE OVERFLOW" and Exit
  2. Set I = N - 1
  3. While I >= 0 and PQ[I].prio > PRIO:
         Set PQ[I + 1] = PQ[I]
         Set I = I - 1
  4. Set PQ[I + 1].data = DATA, PQ[I + 1].prio = PRIO
  5. Set N = N + 1

  Algorithm PQ_DELETE_MAX(PQ, N)
  1. If N == 0, Print "PRIORITY QUEUE UNDERFLOW" and Exit
  2. Set ITEM = PQ[N - 1].data
  3. Set N = N - 1
  4. Return ITEM

  Algorithm PQ_DISPLAY(PQ, N)
  1. If N == 0, Print "EMPTY" and Exit
  2. For I = N - 1 down to 0: Print PQ[I].data, PQ[I].prio
  ```
- **Code (Priority Queue):**
  ```c
  #include <stdio.h>
  #define MAX 5
  struct PQItem { int data, prio; } pq[MAX];
  int pqSize = 0;

  void pqInsert(int d, int p) {
      if (pqSize == MAX) { printf("Overflow\n"); return; }
      int i = pqSize - 1;
      while (i >= 0 && pq[i].prio > p) {
          pq[i + 1] = pq[i];
          i--;
      }
      pq[i + 1].data = d; pq[i + 1].prio = p;
      pqSize++;
  }
  int pqDeleteMax() {
      if (pqSize == 0) { printf("Underflow\n"); return -1; }
      return pq[--pqSize].data;
  }
  ```

### Important Points
- **Applications:** CPU scheduling (Round Robin uses Circular Queue), LAN Printer spooling (Priority Queue), Disk scheduling, BFS graph traversal, Railway reservation counters.
- Circular Queue solves the **false overflow** problem of Simple Queue.

### Advantages & Disadvantages
| Queue Type | Advantages | Disadvantages |
|---|---|---|
| **Linear Queue** | Simple logic | False overflow when `REAR == MAX - 1` |
| **Circular Queue** | Reuses empty front slots; no false overflow | Fixed capacity in array form |
| **Deque** | Supports both FIFO & LIFO at both ends | Slightly more boundary conditions |
| **Priority Queue** | Urgent/high-priority tasks served first | $O(n)$ insertion shift in sorted array |

---

## Exam Question Bank (Unit 3 — 27% Weightage)

### MCQs (1 Mark Each)
1. Stack works on the principle of:
   a) FIFO &nbsp; b) **LIFO** &nbsp; c) LILO &nbsp; d) Random
   **Ans:** b) LIFO
2. The postfix equivalent of `A + B * C` is:
   a) `A B + C *` &nbsp; b) **`A B C * +`** &nbsp; c) `+ A * B C` &nbsp; d) `A * B + C`
   **Ans:** b) `A B C * +`
3. Minimum number of moves in Towers of Hanoi for $N = 4$ disks is:
   a) 7 &nbsp; b) 8 &nbsp; c) **15** &nbsp; d) 16
   **Ans:** c) 15 ($2^4 - 1$)
4. In a Circular Queue of size `MAX`, the full condition is:
   a) `REAR == MAX - 1` &nbsp; b) `FRONT == REAR` &nbsp; c) **`(REAR + 1) % MAX == FRONT`** &nbsp; d) `FRONT == -1`
   **Ans:** c) `(REAR + 1) % MAX == FRONT`

### 1 Mark Questions
- **Q1. What is Stack Underflow?**
  > **Ans:** Attempting to `POP` an element from an empty stack (`TOP == -1`).
- **Q2. What is a Priority Queue?**
  > **Ans:** A queue in which each element is assigned a priority and elements are served in order of highest priority rather than FIFO.

### 2 Marks Questions
- **Q1. Differentiate between Simple Queue and Circular Queue.**
  > **Ans:** In a Simple Queue, freed spaces at the front cannot be reused once `REAR == MAX - 1` (false overflow). In a Circular Queue, `REAR` wraps around using `(REAR + 1) % MAX`, reusing empty slots efficiently.
- **Q2. Evaluate the postfix expression `6 2 3 + - 3 8 2 / + *`.**
  > **Ans:** `6 - (2+3) = 1`, `3 + (8/2) = 7`, `1 * 7 = 7`.

### 3 Marks Questions
- **Q1. Explain Recursion and the role of the Runtime Stack with a Factorial example.**
  > **Ans:** Recursion is a process where a function calls itself until a base condition is met. Each call pushes a stack frame (parameter, local variables, return address) onto the Runtime Stack, and pops it upon returning.
  > ```c
  > int fact(int n) {
  >     if (n <= 1) return 1; // Base case
  >     return n * fact(n - 1);
  > }
  > ```

### 4 Marks Questions
- **Q1. Write the algorithm for Circular Queue Insertion (`C_ENQUEUE`) and Deletion (`C_DEQUEUE`).**
  > **Ans:**
  > ```text
  > Algorithm C_ENQUEUE(CQ, MAX, F, R, ITEM)
  > 1. If (R + 1) % MAX == F, then Print "CIRCULAR QUEUE OVERFLOW" and Exit
  > 2. If F == -1: Set F = 0, R = 0
  >    Else: Set R = (R + 1) % MAX
  > 3. Set CQ[R] = ITEM
  > 4. Exit
  >
  > Algorithm C_DEQUEUE(CQ, MAX, F, R, ITEM)
  > 1. If F == -1, then Print "CIRCULAR QUEUE UNDERFLOW" and Exit
  > 2. Set ITEM = CQ[F]
  > 3. If F == R: Set F = -1, R = -1
  >    Else: Set F = (F + 1) % MAX
  > 4. Return ITEM
  > ```

### 5 Marks Questions
- **Q1. Write the algorithm to convert an Infix expression to Postfix and trace it for `(A + B) * C - D / E`.**
  > **Ans:**
  > ```text
  > Algorithm INFIX_TO_POSTFIX(Q, P)
  > 1. Push '(' onto STACK and append ')' to Q.
  > 2. Scan Q left to right for each symbol X:
  >    a) If X is operand: add X to P.
  >    b) If X is '(': push '(' onto STACK.
  >    c) If X is operator: pop operators with precedence >= precedence(X) to P; push X.
  >    d) If X is ')': pop to P until '('; discard '('.
  > ```
  > **Trace for `(A + B) * C - D / E`:**
  > - `(` $\rightarrow$ Stack: `( (` | `A` $\rightarrow$ `A` | `+` $\rightarrow$ `( ( +` | `B` $\rightarrow$ `A B` | `)` $\rightarrow$ `A B +`
  > - `*` $\rightarrow$ `( *` | `C` $\rightarrow$ `A B + C` | `-` $\rightarrow$ `( -` (`*` popped) $\rightarrow$ `A B + C *`
  > - `D` $\rightarrow$ `A B + C * D` | `/` $\rightarrow$ `( - /` | `E` $\rightarrow$ `A B + C * D E` | `)` $\rightarrow$ **`A B + C * D E / -`**
- **Q2. Explain Towers of Hanoi with recursive pseudocode and trace it for $N = 3$ disks.**
  > **Ans:**
  > ```text
  > Algorithm TOH(N, SRC, AUX, DEST)
  > 1. If N == 1: Print "Move disk 1 from SRC to DEST" and Return
  > 2. Call TOH(N - 1, SRC, DEST, AUX)
  > 3. Print "Move disk N from SRC to DEST"
  > 4. Call TOH(N - 1, AUX, SRC, DEST)
  > ```
  > **7 Moves ($2^3 - 1$) from `A` to `C` using `B`:**
  > 1. `A -> C`, 2. `A -> B`, 3. `C -> B`, 4. `A -> C`, 5. `B -> A`, 6. `B -> C`, 7. `A -> C`.
