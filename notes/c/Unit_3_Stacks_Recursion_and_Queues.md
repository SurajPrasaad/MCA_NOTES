# Unit 3: Stacks, Recursion and Queues

> **Subject:** Data Structures Using C (`MTCA23101`) — MCA I Semester 1
> **Teaching Hours:** 12 Hrs | **Module Weightage:** **27%** (~16 Marks in 60-Mark TEE) | **Course Outcome:** `CO-3`

---

## 1. Stacks

### Definition & Array Representation
A **Stack** is a linear data structure that follows the **LIFO (Last In, First Out)** principle—insertions (`PUSH`) and deletions (`POP`) occur only at one end called **`TOP`**.
- Using an array `STACK[MAX]`: `TOP = -1` indicates an **empty** stack (`Underflow`), and `TOP == MAX - 1` indicates a **full** stack (`Overflow`).

### Stack Operations (Complete Pseudocode: `PUSH`, `POP`, `PEEP`, `UPDATE`, `DISPLAY`)

#### 1. `PUSH` (Insert element at `TOP`)
```text
Algorithm PUSH(STACK, MAX, TOP, ITEM)
1. If TOP == MAX - 1, then Print "STACK OVERFLOW" and Exit
2. Set TOP = TOP + 1
3. Set STACK[TOP] = ITEM
4. Exit
```

#### 2. `POP` (Remove & return element from `TOP`)
```text
Algorithm POP(STACK, TOP, ITEM)
1. If TOP == -1, then Print "STACK UNDERFLOW" and Exit
2. Set ITEM = STACK[TOP]
3. Set TOP = TOP - 1
4. Return ITEM
```

#### 3. `PEEP` (Read the $I$-th element from `TOP`, without removing; $I=1$ gives `TOP`)
```text
Algorithm PEEP(STACK, TOP, I)
1. If TOP - I + 1 < 0 or I <= 0, then Print "INVALID POSITION / UNDERFLOW" and Exit
2. Return STACK[TOP - I + 1]
```

#### 4. `UPDATE` / `CHANGE` (Modify the $I$-th element from `TOP`)
```text
Algorithm UPDATE(STACK, TOP, I, NEW_ITEM)
1. If TOP - I + 1 < 0 or I <= 0, then Print "INVALID POSITION / UNDERFLOW" and Exit
2. Set STACK[TOP - I + 1] = NEW_ITEM
3. Exit
```

#### 5. `DISPLAY` (Print all elements from `TOP` to `0`)
```text
Algorithm DISPLAY_STACK(STACK, TOP)
1. If TOP == -1, then Print "STACK IS EMPTY" and Exit
2. For K = TOP down to 0:
       Print STACK[K]
3. Exit
```

### Complete C Example (Stack: `push`, `pop`, `peep`, `update`, `display`)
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

int peep(int pos) { // pos = 1 means top element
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
    display();                        // Stack (top->bottom): 30 20 10
    printf("Peep(2): %d\n", peep(2)); // Peep(2): 20
    update(2, 99);
    display();                        // Stack (top->bottom): 30 99 10
    printf("Popped: %d\n", pop());    // Popped: 30
    return 0;
}
```

---

## 2. Applications of Stacks: Polish Notation & Expressions

### Arithmetic Expression Notations
1. **Infix:** Operator between operands (`A + B`).
2. **Prefix (Polish Notation):** Operator before operands (`+ A B`).
3. **Postfix (Reverse Polish Notation):** Operator after operands (`A B +`).

### A. Conversion of Infix to Postfix Expression
```text
Algorithm INFIX_TO_POSTFIX(Q, P)
1. Push '(' onto STACK and append ')' to the end of Infix expression Q.
2. Scan Q from left to right for each symbol X:
   a) If X is an operand, add X to Postfix P.
   b) If X is '(', push '(' onto STACK.
   c) If X is an operator:
      - Repeatedly pop from STACK and add to P each operator with
        precedence >= precedence(X).
      - Push X onto STACK.
   d) If X is ')':
      - Repeatedly pop from STACK and add to P until '(' is encountered.
      - Pop and discard '('.
3. Exit.
```
**Precedence:** `^` (highest, R$\rightarrow$L) $>$ `*`, `/` $>$ `+`, `-` (lowest, L$\rightarrow$R).

#### Example Trace: `A + B * C`
| Symbol | Stack | Postfix `P` |
|---|---|---|
| `A` | `(` | `A` |
| `+` | `( +` | `A` |
| `B` | `( +` | `A B` |
| `*` | `( + *` | `A B` |
| `C` | `( + *` | `A B C` |
| `)` | empty | `A B C * +` |

### B. Evaluation of Postfix Expression
```text
Algorithm EVAL_POSTFIX(P)
1. Scan Postfix expression P from left to right:
   a) If symbol X is an operand, push X onto STACK.
   b) If symbol X is an operator:
      - Pop top two elements: OP2 = POP(), OP1 = POP()
      - Compute RESULT = OP1 <operator> OP2
      - Push RESULT onto STACK.
2. Return POP() as final answer.
```
**Example Trace (`5 6 2 + *`):**
`5` (push) $\rightarrow$ `6` (push) $\rightarrow$ `2` (push) $\rightarrow$ `+` (pop `2`, `6`, push `6+2=8`) $\rightarrow$ `*` (pop `8`, `5`, push `5*8=40`) $\rightarrow$ **Result = `40`**.

### Important Notes
- Postfix expressions require **no parentheses** and are evaluated in a single left-to-right scan.
- `OP1` is always the **second popped** element and `OP2` is the **first popped** element (`OP1 - OP2`, `OP1 / OP2`).

---

## 3. Recursion

### Definition & Runtime Stack
**Recursion** is a programming technique where a function calls itself directly or indirectly until a **base condition** is met. Each recursive call pushes a **stack frame** (parameters, local variables, return address) onto the **Runtime Stack** and pops it upon return.

### Applications of Recursion (Pseudocode & C)

#### 1. Factorial of a Number ($N!$)
```text
Algorithm FACT(N)
1. If N == 0 or N == 1, Return 1
2. Return N * FACT(N - 1)
```
```c
int fact(int n) {
    if (n <= 1) return 1;
    return n * fact(n - 1);
}
```

#### 2. GCD (Euclidean Algorithm)
```text
Algorithm GCD(A, B)
1. If B == 0, Return A
2. Return GCD(B, A mod B)
```
```c
int gcd(int a, int b) {
    if (b == 0) return a;
    return gcd(b, a % b);
}
```

#### 3. Fibonacci Series
```text
Algorithm FIB(N)
1. If N == 0, Return 0
2. If N == 1, Return 1
3. Return FIB(N - 1) + FIB(N - 2)
```

#### 4. Towers of Hanoi ($N$ Disks from `SRC` to `DEST` using `AUX`)
```text
Algorithm TOH(N, SRC, AUX, DEST)
1. If N == 1:
       Print "Move disk 1 from SRC to DEST"
       Return
2. Call TOH(N - 1, SRC, DEST, AUX)
3. Print "Move disk N from SRC to DEST"
4. Call TOH(N - 1, AUX, SRC, DEST)
```
- **Moves required for $N$ disks:** $2^N - 1$ (e.g., for $N=3$, $2^3 - 1 = 7$ moves).

### Important Notes
- Missing a base case causes **infinite recursion** and **Stack Overflow**.

---

## 4. Queues

### Definition & Types of Queues
A **Queue** is a linear data structure following **FIFO (First In, First Out)**—insertions happen at **`REAR`** (`Enqueue`) and deletions happen at **`FRONT`** (`Dequeue`).

1. **Simple (Linear) Queue:** Basic FIFO queue (`FRONT` moves forward on delete, causing unused space at the front).
2. **Circular Queue:** Connects the last position back to the first (`(REAR + 1) % MAX`) to reuse freed space.
3. **Double-Ended Queue (Deque):** Insertions and deletions are allowed at **both** `FRONT` and `REAR`.
4. **Priority Queue:** Each element has a priority; highest-priority element is dequeued first regardless of arrival order.

### A. Simple (Linear) Queue Operations (Array)
```text
Algorithm ENQUEUE(Q, MAX, FRONT, REAR, ITEM)
1. If REAR == MAX - 1, then Print "QUEUE OVERFLOW" and Exit
2. If FRONT == -1, then Set FRONT = 0
3. Set REAR = REAR + 1
4. Set Q[REAR] = ITEM
5. Exit

Algorithm DEQUEUE(Q, FRONT, REAR, ITEM)
1. If FRONT == -1 or FRONT > REAR, then Print "QUEUE UNDERFLOW" and Exit
2. Set ITEM = Q[FRONT]
3. If FRONT == REAR:          // Reset when last element is removed
       Set FRONT = -1, REAR = -1
   Else:
       Set FRONT = FRONT + 1
4. Return ITEM

Algorithm PEEK_QUEUE(Q, FRONT, REAR)
1. If FRONT == -1 or FRONT > REAR, then Print "QUEUE IS EMPTY" and Exit
2. Return Q[FRONT]

Algorithm DISPLAY_QUEUE(Q, FRONT, REAR)
1. If FRONT == -1 or FRONT > REAR, then Print "QUEUE IS EMPTY" and Exit
2. For I = FRONT to REAR:
       Print Q[I]
3. Exit
```

### B. Circular Queue Operations (Array)
```text
Algorithm C_ENQUEUE(CQ, MAX, FRONT, REAR, ITEM)
1. If (REAR + 1) % MAX == FRONT, then Print "CIRCULAR QUEUE OVERFLOW" and Exit
2. If FRONT == -1:
       Set FRONT = 0, REAR = 0
   Else:
       Set REAR = (REAR + 1) % MAX
3. Set CQ[REAR] = ITEM
4. Exit

Algorithm C_DEQUEUE(CQ, MAX, FRONT, REAR, ITEM)
1. If FRONT == -1, then Print "CIRCULAR QUEUE UNDERFLOW" and Exit
2. Set ITEM = CQ[FRONT]
3. If FRONT == REAR:          // Only 1 element was present
       Set FRONT = -1, REAR = -1
   Else:
       Set FRONT = (FRONT + 1) % MAX
4. Return ITEM

Algorithm C_DISPLAY(CQ, MAX, FRONT, REAR)
1. If FRONT == -1, then Print "CIRCULAR QUEUE IS EMPTY" and Exit
2. Set I = FRONT
3. Repeat:
       Print CQ[I]
       If I == REAR, Break
       Set I = (I + 1) % MAX
4. Exit
```

### C. Double-Ended Queue (Deque) Operations (Pseudocode)
```text
Algorithm INSERT_FRONT(DQ, MAX, FRONT, REAR, ITEM)
1. If (FRONT == 0 and REAR == MAX - 1) or (FRONT == REAR + 1), Print "OVERFLOW" and Exit
2. If FRONT == -1: Set FRONT = 0, REAR = 0
   Else if FRONT == 0: Set FRONT = MAX - 1
   Else: Set FRONT = FRONT - 1
3. Set DQ[FRONT] = ITEM

Algorithm DELETE_REAR(DQ, MAX, FRONT, REAR, ITEM)
1. If FRONT == -1, Print "UNDERFLOW" and Exit
2. Set ITEM = DQ[REAR]
3. If FRONT == REAR: Set FRONT = -1, REAR = -1
   Else if REAR == 0: Set REAR = MAX - 1
   Else: Set REAR = REAR - 1
4. Return ITEM
```

### Complete C Example (Simple Queue & Circular Queue)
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
    printf("Circular Queue: ");
    while (1) {
        printf("%d ", cq[i]);
        if (i == rear) break;
        i = (i + 1) % MAX;
    }
    printf("\n");
}

int main() {
    cEnqueue(10); cEnqueue(20); cEnqueue(30);
    cDisplay();                              // Circular Queue: 10 20 30
    printf("Dequeued: %d\n", cDequeue());    // Dequeued: 10
    cEnqueue(40); cEnqueue(50); cEnqueue(60);
    cDisplay();                              // Circular Queue: 20 30 40 50 60
    return 0;
}
```

### Applications of Queues
- CPU scheduling (Round Robin uses Circular Queue), Disk scheduling, Printer spooling, BFS graph traversal, Call center systems.

### Important Notes
- Circular Queue solves the **false overflow** problem of Simple Queue (where `REAR == MAX - 1` even when front slots are empty).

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
  > **Ans:** Explain self-calling function + base condition + stack frames pushed/popped on the runtime stack, and give `fact(n)` C code.

### 4 Marks Questions
- **Q1. Write the algorithm for Circular Queue Insertion (`C_ENQUEUE`) and Deletion (`C_DEQUEUE`).**
  > **Ans:** *(Write `Algorithm C_ENQUEUE` and `Algorithm C_DEQUEUE` from Section 4B.)*

### 5 Marks Questions
- **Q1. Write the algorithm to convert an Infix expression to Postfix and trace it for `(A + B) * C - D / E`.**
  > **Ans:** Write `Algorithm INFIX_TO_POSTFIX` from Section 2A and show the step-by-step table producing `A B + C * D E / -`.
- **Q2. Explain Towers of Hanoi with recursive pseudocode and trace it for $N = 3$ disks.**
  > **Ans:** Write `Algorithm TOH(N, SRC, AUX, DEST)` and list all $2^3 - 1 = 7$ moves from `A` to `C` via `B`.
