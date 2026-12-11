# Model Question Paper with Complete Solutions — Data Structures Using C (`MTCA23101`)

> **University:** Sarvajanik University (SCET) — MCA I Semester 1
> **Exam Type:** Term End Examination (TEE — External) | **Max Marks:** **60** | **Time:** 2.5 / 3 Hours
> **Coverage:** All 5 Units (`7% + 15% + 27% + 27% + 24% = 100%`)

---

## Marks Distribution Summary

| Section | Question Type | Marks per Q | No. of Qs | Total Marks |
|---|---|---|---|---|
| **A** | Multiple Choice Questions (MCQs) | 1 | 6 | **6** |
| **B** | Very Short Answer Questions | 1 | 4 | **4** |
| **C** | Short Answer Questions | 2 | 5 | **10** |
| **D** | Medium Answer Questions | 3 | 4 | **12** |
| **E** | Long Answer Questions | 4 | 2 | **8** |
| **F** | Comprehensive (Algorithm + Program) | 5 | 4 | **20** |
| — | **Grand Total** | — | **25** | **60 Marks** |

---

## Section A: Multiple Choice Questions (1 $\times$ 6 = 6 Marks)

1. *(Unit 1)* C stores 2D arrays in memory using:
   a) Column-Major Order &nbsp; b) Row-Major Order &nbsp; c) Linked Order &nbsp; d) Diagonal Order
   > **Answer:** **b) Row-Major Order**

2. *(Unit 2)* Which sorting algorithm guarantees $O(n \log n)$ in the worst case?
   a) Quick Sort &nbsp; b) Bubble Sort &nbsp; c) Merge Sort &nbsp; d) Insertion Sort
   > **Answer:** **c) Merge Sort**

3. *(Unit 3)* The postfix form of `(A + B) * C` is:
   a) `A B + C *` &nbsp; b) `A B C + *` &nbsp; c) `A + B C *` &nbsp; d) `* + A B C`
   > **Answer:** **a) `A B + C *`**

4. *(Unit 3)* In a Circular Queue of size `MAX`, the queue is full when:
   a) `REAR == MAX - 1` &nbsp; b) `FRONT == -1` &nbsp; c) `(REAR + 1) % MAX == FRONT` &nbsp; d) `FRONT == REAR`
   > **Answer:** **c) `(REAR + 1) % MAX == FRONT`**

5. *(Unit 4)* Time complexity to insert a node at the beginning of a Singly Linked List is:
   a) $O(1)$ &nbsp; b) $O(n)$ &nbsp; c) $O(\log n)$ &nbsp; d) $O(n^2)$
   > **Answer:** **a) $O(1)$**

6. *(Unit 5)* Which traversal of a Binary Search Tree yields sorted ascending order?
   a) Preorder &nbsp; b) Postorder &nbsp; c) Inorder &nbsp; d) BFS
   > **Answer:** **c) Inorder**

---

## Section B: 1 Mark Questions (1 $\times$ 4 = 4 Marks)

**Q1. *(Unit 1)* Define a self-referential structure in C.**
> **Answer:** A self-referential structure is a `struct` that contains at least one pointer member pointing to the same structure type (e.g., `struct Node *next;`), used in Linked Lists and Trees.

**Q2. *(Unit 2)* What is the prerequisite for applying Binary Search?**
> **Answer:** The input array must be **sorted** (in ascending or descending order).

**Q3. *(Unit 4)* What does the `next` pointer of the last node in a Circular Linked List point to?**
> **Answer:** It points back to **`HEAD`** (the first node) instead of `NULL`.

**Q4. *(Unit 5)* Write the formula for Balance Factor (BF) in an AVL tree.**
> **Answer:** $\text{BF} = \text{Height}(\text{Left Subtree}) - \text{Height}(\text{Right Subtree})$ (valid values: `-1, 0, +1`).

---

## Section C: 2 Marks Questions (2 $\times$ 5 = 10 Marks)

**Q1. *(Unit 1)* Write the Row-Major and Column-Major address calculation formulas for a 2D array `A[M][N]`.**
> **Answer:**
> - **Row-Major Order:** $\text{Address}(A[i][j]) = \text{Base} + W \times (i \times N + j)$
> - **Column-Major Order:** $\text{Address}(A[i][j]) = \text{Base} + W \times (j \times M + i)$
> *(where `Base` = base address, `W` = size of each element in bytes, `M` = rows, `N` = columns, 0-based indexing).*

**Q2. *(Unit 2)* Differentiate between Linear Search and Binary Search (any 2 points).**
> **Answer:**
> 1. **Prerequisite:** Linear Search works on both sorted and unsorted arrays; Binary Search works **only on sorted** arrays.
> 2. **Time Complexity:** Linear Search takes $O(n)$ in the worst case, whereas Binary Search takes $O(\log n)$.

**Q3. *(Unit 3)* Evaluate the postfix expression `5 6 2 + * 4 /` using a stack.**
> **Answer:**
> - Push `5`, `6`, `2` $\rightarrow$ Stack: `[5, 6, 2]`
> - Read `+`: pop `2` and `6`, push `6 + 2 = 8` $\rightarrow$ Stack: `[5, 8]`
> - Read `*`: pop `8` and `5`, push `5 * 8 = 40` $\rightarrow$ Stack: `[40]`
> - Push `4` $\rightarrow$ Stack: `[40, 4]`
> - Read `/`: pop `4` and `40`, push `40 / 4 = 10` $\rightarrow$ **Final Answer = `10`**.

**Q4. *(Unit 4)* Why is insertion/deletion faster in a Linked List compared to an Array?**
> **Answer:** In an array, inserting or deleting in the middle requires shifting subsequent elements in contiguous memory ($O(n)$). In a linked list, once the target position pointer is known, insertion or deletion only updates `next` pointers in **$O(1)$** time.

**Q5. *(Unit 5)* Differentiate between Adjacency Matrix and Adjacency List representation of graphs.**
> **Answer:**
> 1. **Adjacency Matrix:** Uses a $V \times V$ 2D array; takes $O(V^2)$ space; $O(1)$ edge lookup; best for dense graphs.
> 2. **Adjacency List:** Uses an array of $V$ linked lists; takes $O(V + E)$ space; best for sparse graphs.

---

## Section D: 3 Marks Questions (3 $\times$ 4 = 12 Marks)

**Q1. *(Unit 2)* Trace Insertion Sort step-by-step on the array `[12, 11, 13, 5, 6]`.**
> **Answer:**
> - **Initial:** `[12, 11, 13, 5, 6]`
> - **Pass 1 (`key = 11`):** `11 < 12`, shift `12` right $\rightarrow$ `[11, 12, 13, 5, 6]`
> - **Pass 2 (`key = 13`):** `13 > 12`, no shift $\rightarrow$ `[11, 12, 13, 5, 6]`
> - **Pass 3 (`key = 5`):** `5` shifts before `11, 12, 13` $\rightarrow$ `[5, 11, 12, 13, 6]`
> - **Pass 4 (`key = 6`):** `6` shifts before `11, 12, 13` $\rightarrow$ **`[5, 6, 11, 12, 13]`** (Sorted).

**Q2. *(Unit 3)* Explain Towers of Hanoi with recursive pseudocode for $N$ disks.**
> **Answer:**
> Towers of Hanoi moves $N$ disks of different sizes from Source (`SRC`) to Destination (`DEST`) using an Auxiliary (`AUX`) peg, moving one disk at a time and never placing a larger disk on a smaller one. Total moves = $2^N - 1$.
> ```text
> Algorithm TOH(N, SRC, AUX, DEST)
> 1. If N == 1:
>        Print "Move disk 1 from SRC to DEST"
>        Return
> 2. Call TOH(N - 1, SRC, DEST, AUX)
> 3. Print "Move disk N from SRC to DEST"
> 4. Call TOH(N - 1, AUX, SRC, DEST)
> ```

**Q3. *(Unit 4)* Compare Singly Linked List and Doubly Linked List with their node structures in C.**
> **Answer:**
> - **Singly Linked List (SLL):** Each node has 1 pointer (`next`), supports only forward traversal, and uses less memory.
>   ```c
>   struct Node { int data; struct Node *next; };
>   ```
> - **Doubly Linked List (DLL):** Each node has 2 pointers (`prev` and `next`), supports both forward and backward traversal, and allows $O(1)$ deletion when a node pointer is given, at the cost of extra memory for `prev`.
>   ```c
>   struct DNode { int data; struct DNode *prev, *next; };
>   ```

**Q4. *(Unit 5)* Explain the 3 cases of Deletion in a Binary Search Tree (BST).**
> **Answer:**
> 1. **Case 1 — Leaf Node (0 children):** Simply unlink and `free()` the node; return `NULL` to parent.
> 2. **Case 2 — Node with 1 Child:** Bypass the node by linking its parent directly to its single child, then `free()` the node.
> 3. **Case 3 — Node with 2 Children:** Find the **Inorder Successor** (minimum value in the right subtree), copy its value into the target node, and recursively delete the inorder successor.

---

## Section E: 4 Marks Questions (4 $\times$ 2 = 8 Marks)

**Q1. *(Unit 3)* Write algorithms (pseudocode) for Circular Queue Insertion (`C_ENQUEUE`) and Deletion (`C_DEQUEUE`).**
> **Answer:**
> ```text
> Algorithm C_ENQUEUE(CQ, MAX, FRONT, REAR, ITEM)
> 1. If (REAR + 1) % MAX == FRONT:
>        Print "OVERFLOW" and Exit
> 2. If FRONT == -1:
>        Set FRONT = 0, REAR = 0
>    Else:
>        Set REAR = (REAR + 1) % MAX
> 3. Set CQ[REAR] = ITEM
> 4. Exit
>
> Algorithm C_DEQUEUE(CQ, MAX, FRONT, REAR, ITEM)
> 1. If FRONT == -1:
>        Print "UNDERFLOW" and Exit
> 2. Set ITEM = CQ[FRONT]
> 3. If FRONT == REAR:          // Only one element was present
>        Set FRONT = -1, REAR = -1
>    Else:
>        Set FRONT = (FRONT + 1) % MAX
> 4. Exit
> ```

**Q2. *(Unit 5)* Write pseudocode for BFS (using Queue) and DFS (using Recursion) graph traversals.**
> **Answer:**
> ```text
> Algorithm BFS(G, START)
> 1. Mark all vertices as unvisited; Initialize empty Queue Q
> 2. Mark START as visited and ENQUEUE(Q, START)
> 3. While Q is not empty:
>        U = DEQUEUE(Q)
>        Print U
>        For each neighbor V of U:
>            If V is unvisited:
>                Mark V as visited
>                ENQUEUE(Q, V)
> 4. Exit
>
> Algorithm DFS(G, U)
> 1. Mark U as visited
> 2. Print U
> 3. For each neighbor V of U:
>        If V is unvisited:
>            Call DFS(G, V)
> 4. Exit
> ```

---

## Section F: 5 Marks Questions (5 $\times$ 4 = 20 Marks)

**Q1. *(Unit 2)* Explain Quick Sort with `QUICK_SORT` and `PARTITION` pseudocode, C implementation, and Best/Average/Worst time complexities.**
> **Answer:**
> **Quick Sort** is a divide-and-conquer algorithm that picks a `PIVOT` element, partitions the array so elements $\le$ `PIVOT` are on its left and $>$ `PIVOT` are on its right, and recursively sorts both subarrays.
>
> **Pseudocode:**
> ```text
> Algorithm QUICK_SORT(A, LOW, HIGH)
> 1. If LOW < HIGH:
>        P = PARTITION(A, LOW, HIGH)
>        Call QUICK_SORT(A, LOW, P - 1)
>        Call QUICK_SORT(A, P + 1, HIGH)
>
> Algorithm PARTITION(A, LOW, HIGH)
> 1. Set PIVOT = A[HIGH], I = LOW - 1
> 2. For J = LOW to HIGH - 1:
>        If A[J] <= PIVOT:
>            I = I + 1
>            Swap A[I] and A[J]
> 3. Swap A[I + 1] and A[HIGH]
> 4. Return I + 1
> ```
>
> **C Implementation:**
> ```c
> int partition(int a[], int low, int high) {
>     int pivot = a[high], i = low - 1, temp;
>     for (int j = low; j < high; j++) {
>         if (a[j] <= pivot) {
>             i++;
>             temp = a[i]; a[i] = a[j]; a[j] = temp;
>         }
>     }
>     temp = a[i + 1]; a[i + 1] = a[high]; a[high] = temp;
>     return i + 1;
> }
>
> void quickSort(int a[], int low, int high) {
>     if (low < high) {
>         int p = partition(a, low, high);
>         quickSort(a, low, p - 1);
>         quickSort(a, p + 1, high);
>     }
> }
> ```
> **Complexities:** Best Case: $O(n \log n)$, Average Case: $O(n \log n)$, Worst Case: $O(n^2)$ (already sorted input with last/first element pivot), Space: $O(\log n)$.

---

**Q2. *(Unit 3)* Write the algorithm to convert an Infix expression to Postfix and trace it for `A + B * (C - D) / E`.**
> **Answer:**
> **Algorithm:**
> 1. Push `'('` onto `STACK` and append `')'` to the end of Infix `Q`.
> 2. Scan `Q` left to right:
>    - If operand $\rightarrow$ append to Postfix `P`.
>    - If `'('` $\rightarrow$ push onto `STACK`.
>    - If operator `X` $\rightarrow$ pop operators from `STACK` with precedence $\ge$ `X` into `P`, then push `X`.
>    - If `')'` $\rightarrow$ pop from `STACK` into `P` until `'('` is found; discard `'('`.
>
> **Trace for `A + B * (C - D) / E`:**
> | Symbol | Stack | Postfix `P` |
> |---|---|---|
> | `A` | `(` | `A` |
> | `+` | `( +` | `A` |
> | `B` | `( +` | `A B` |
> | `*` | `( + *` | `A B` |
> | `(` | `( + * (` | `A B` |
> | `C` | `( + * (` | `A B C` |
> | `-` | `( + * ( -` | `A B C` |
> | `D` | `( + * ( -` | `A B C D` |
> | `)` | `( + *` | `A B C D -` |
> | `/` | `( + /` | `A B C D - *` |
> | `E` | `( + /` | `A B C D - * E` |
> | `)` | empty | **`A B C D - * E / +`** |

---

**Q3. *(Unit 4)* Explain Polynomial Addition using Linked Lists with node structure, `ADD_POLY` pseudocode, and an example ($5x^3 + 4x^2 + 2$ and $3x^3 + 2x + 1$).**
> **Answer:**
> **Node Structure:**
> ```c
> struct Poly {
>     int coeff, exp;
>     struct Poly *next;
> };
> ```
> **Pseudocode:**
> ```text
> Algorithm ADD_POLY(P1, P2)
> 1. Create empty result list RES = NULL
> 2. While P1 != NULL and P2 != NULL:
>    a) If P1->exp == P2->exp:
>           SUM = P1->coeff + P2->coeff
>           If SUM != 0, append (SUM, P1->exp) to RES
>           P1 = P1->next; P2 = P2->next
>    b) Else if P1->exp > P2->exp:
>           Append (P1->coeff, P1->exp) to RES
>           P1 = P1->next
>    c) Else:
>           Append (P2->coeff, P2->exp) to RES
>           P2 = P2->next
> 3. Append remaining terms of P1 and P2 to RES
> 4. Return RES
> ```
> **Example Trace:**
> - $P_1 = 5x^3 + 4x^2 + 2x^0$
> - $P_2 = 3x^3 + 2x^1 + 1x^0$
> - Comparing exponents: $3 == 3 \rightarrow 8x^3$; $2 > 1 \rightarrow 4x^2$; $0 < 1 \rightarrow 2x^1$; $0 == 0 \rightarrow 3x^0$.
> - **Result:** $\mathbf{8x^3 + 4x^2 + 2x + 3}$.

---

**Q4. *(Unit 5)* Explain AVL Tree Rotations (LL, RR, LR, RL) and construct an AVL tree by inserting `10, 20, 30, 40, 50, 25` step-by-step.**
> **Answer:**
> **AVL Rotations** restore Balance Factor ($\text{BF} \in \{-1, 0, +1\}$):
> 1. **LL Rotation:** Single Right Rotation (left-heavy in left child).
> 2. **RR Rotation:** Single Left Rotation (right-heavy in right child).
> 3. **LR Rotation:** Left Rotate left child, then Right Rotate node.
> 4. **RL Rotation:** Right Rotate right child, then Left Rotate node.
>
> **Step-by-Step Insertion of `10, 20, 30, 40, 50, 25`:**
> 1. **Insert `10, 20, 30`:** `10` has `BF = -2` (RR imbalance) $\rightarrow$ **Left Rotate at `10`** $\rightarrow$ Root `20` (left `10`, right `30`).
> 2. **Insert `40`:** Balanced (`BF(20) = -1`, `BF(30) = -1`).
> 3. **Insert `50`:** `30` has `BF = -2` (RR imbalance) $\rightarrow$ **Left Rotate at `30`** $\rightarrow$ `40` (left `30`, right `50`), attached as right child of `20`.
> 4. **Insert `25`:** `25` goes as left child of `30`. Now `BF(20) = 1 - 3 = -2` and `BF(40) = 2 - 1 = +1` (**RL imbalance** at `20`):
>    - **Right Rotate at `40`** $\rightarrow$ `30` moves up with right child `40` (`50`) and left child `25`.
>    - **Left Rotate at `20`** $\rightarrow$ **`30` becomes the new Root**!
>    - **Final AVL Tree:** Root `30`; Left subtree `20` (`10`, `25`); Right subtree `40` (right `50`). Every node has $\text{BF} \in \{-1, 0, +1\}$.
